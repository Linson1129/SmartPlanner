package com.smartplanner.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.smartplanner.domain.WeatherProvince;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Component
public class WeatherCityCatalog {

    public record City(
            String provinceCode,
            String provinceName,
            String cityCode,
            String cityName,
            double latitude,
            double longitude,
            String timezone
    ) {
    }

    private final List<City> cities;
    private final Map<String, City> byCode;

    public WeatherCityCatalog(ObjectMapper mapper) throws IOException {
        try (InputStream stream = new ClassPathResource("weather-cities.json").getInputStream()) {
            cities = List.copyOf(mapper.readValue(stream, new TypeReference<List<City>>() {
            }));
        }
        Map<String, City> index = new LinkedHashMap<>();
        for (City city : cities) {
            index.put(city.cityCode(), city);
        }
        byCode = Map.copyOf(index);
    }

    public List<City> all() {
        return cities;
    }

    public Optional<City> find(String cityCode) {
        return cityCode == null ? Optional.empty() : Optional.ofNullable(byCode.get(cityCode));
    }

    public Optional<City> capitalOf(WeatherProvince province) {
        return cities.stream()
                .filter(city -> city.provinceCode().equals(province.name()))
                .findFirst();
    }
}
