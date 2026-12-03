package com.smartplanner.service;

import com.smartplanner.common.BadRequestException;
import com.smartplanner.common.EngineUnavailableException;
import com.smartplanner.dto.EngineDtos;
import com.smartplanner.domain.WeatherProvince;
import com.smartplanner.dto.WeatherDto;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class WeatherService {

    private static final int MAX_DAYS = 15;
    private static final Duration TTL = Duration.ofMinutes(30);

    private final EngineClient engineClient;
    private final WeatherCityCatalog cityCatalog;
    private final ConcurrentHashMap<String, CacheEntry> cache = new ConcurrentHashMap<>();

    public WeatherService(EngineClient engineClient, WeatherCityCatalog cityCatalog) {
        this.engineClient = engineClient;
        this.cityCatalog = cityCatalog;
    }

    public WeatherDto forecast(LocalDate from, LocalDate to, WeatherProvince province) {
        return forecast(from, to, province, null);
    }

    public WeatherDto forecast(LocalDate from, LocalDate to, WeatherProvince province, String cityCode) {
        if (to.isBefore(from)) {
            throw new BadRequestException("天气日期范围不正确");
        }
        if (from.plusDays(MAX_DAYS - 1).isBefore(to)) {
            throw new BadRequestException("天气最多查询未来 15 天");
        }
        WeatherCityCatalog.City city = null;
        if (cityCode != null && !cityCode.isBlank()) {
            city = cityCatalog.find(cityCode)
                    .orElseThrow(() -> new BadRequestException("未知的城市"));
            if (!city.provinceCode().equals(province.name())) {
                throw new BadRequestException("城市与省份不匹配");
            }
        }
        String key = from + ":" + to + ":" + province.name() + ":" + (city == null ? "-" : city.cityCode());
        CacheEntry cached = cache.get(key);
        if (cached != null && cached.createdAt().plus(TTL).isAfter(Instant.now())) {
            return cached.value();
        }
        try {
            double latitude = city == null ? province.latitude() : city.latitude();
            double longitude = city == null ? province.longitude() : city.longitude();
            String timezone = city == null ? province.timezone() : city.timezone();
            String label = city == null ? province.label() : city.cityName();
            EngineDtos.WeatherResponse response = engineClient.weather(
                    from,
                    to,
                    latitude,
                    longitude,
                    timezone,
                    label
            );
            List<WeatherDto.Day> days = response.days() == null ? List.of() : response.days().stream()
                    .map(day -> new WeatherDto.Day(
                            day.date(),
                            day.code(),
                            day.condition(),
                            day.tempMax(),
                            day.tempMin(),
                            day.precipitationProbability(),
                            day.windSpeedMax(),
                            day.rainy(),
                            day.snowy(),
                            day.stormy()
                    ))
                    .toList();
            WeatherDto value = new WeatherDto(
                    response.available(),
                    response.city() == null ? label : response.city(),
                    response.latitude(),
                    response.longitude(),
                    response.timezone() == null ? timezone : response.timezone(),
                    days,
                    response.message(),
                    response.fetchedAt()
            );
            cache.put(key, new CacheEntry(Instant.now(), value));
            return value;
        } catch (EngineUnavailableException ex) {
            return new WeatherDto(
                    false,
                    city == null ? province.label() : city.cityName(),
                    city == null ? province.latitude() : city.latitude(),
                    city == null ? province.longitude() : city.longitude(),
                    city == null ? province.timezone() : city.timezone(),
                    List.of(),
                    ex.getMessage(),
                    null
            );
        }
    }

    private record CacheEntry(Instant createdAt, WeatherDto value) {
    }
}
