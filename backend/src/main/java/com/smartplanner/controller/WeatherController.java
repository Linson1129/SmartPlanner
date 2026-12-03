package com.smartplanner.controller;

import com.smartplanner.domain.WeatherProvince;
import com.smartplanner.dto.WeatherDto;
import com.smartplanner.service.WeatherCityCatalog;
import com.smartplanner.service.WeatherService;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.Clock;
import java.time.LocalDate;

@RestController
@RequestMapping("/api/weather")
public class WeatherController {

    private final WeatherService weatherService;
    private final WeatherCityCatalog weatherCityCatalog;
    private final Clock clock;

    public WeatherController(
            WeatherService weatherService,
            WeatherCityCatalog weatherCityCatalog,
            Clock clock
    ) {
        this.weatherService = weatherService;
        this.weatherCityCatalog = weatherCityCatalog;
        this.clock = clock;
    }

    @GetMapping
    public WeatherDto forecast(
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to,
            @RequestParam(defaultValue = "MACAU") WeatherProvince province,
            @RequestParam(required = false) String city
    ) {
        LocalDate start = from != null ? from : LocalDate.now(clock);
        LocalDate end = to != null ? to : start.plusDays(6);
        return weatherService.forecast(start, end, province, city);
    }

    @GetMapping("/cities")
    public java.util.List<WeatherCityCatalog.City> cities() {
        return weatherCityCatalog.all();
    }
}
