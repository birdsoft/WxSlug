//
//  TodayWeatherViewModel.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/14/26.
//

import Foundation
import WeatherKit
import CoreLocation

@Observable
@MainActor
final class TodayWeatherViewModel : WeatherBaseViewModel {

    var currentTemperature: String = "--"
    var highTemperature: String = ""
    var lowTemperature: String = ""
    var currentSymbol: String = ""
    var currentWind: String = ""
    var currentSlug: String = ""
    var weatherCondition: String = "Locating..."
   
    var hourlyForecast: Forecast<HourWeather>? = nil
        
    
    override func requestAndFeedWeather(location: CLLocation) async throws {
 
        #if NOTPARELEL
        let currentWeather = try await weatherService.weather(for: location, including: .current)
        setCurrentWeatherDisplay(currentWeather: currentWeather)
        
        self.hourlyForecast = try await weatherService.weather(for: location, including: .hourly)
        
        let dailyForecast = try await weatherService.weather(for: location, including: .daily)
        setDailyHighLowDisplay(dailyForecast: dailyForecast)
        #else
        
        
        async let currentWeatherLoad = weatherService.weather(for: location, including: .current)
        
        async let curHourlyForecastLoad = weatherService.weather(for: location, including: .hourly)
        
        async let  dailyForecastLoad = weatherService.weather(for: location, including: .daily)
        
        
        let currentWeather = try await currentWeatherLoad
        self.hourlyForecast = try await curHourlyForecastLoad
        let dailyForecast = try await dailyForecastLoad
 
        setCurrentWeatherDisplay(currentWeather: currentWeather)
        setDailyHighLowDisplay(dailyForecast: dailyForecast)
        #endif
 
        self.isLoading = false
    }
 
    
    func setDailyHighLowDisplay(dailyForecast: Forecast<DayWeather>) {
 
        if let todayForecast = dailyForecast.forecast.first {
            let high = todayForecast.highTemperature
            let low = todayForecast.lowTemperature
            
            self.lowTemperature = String(format: "%.0f°", low.converted(to: .fahrenheit).value)
            
            self.highTemperature = String(format: "%.0f°", high.converted(to: .fahrenheit).value)
        }
    }
    
    func setCurrentWeatherDisplay(currentWeather : CurrentWeather) {
        
        let temperature = currentWeather.temperature
        self.currentTemperature = String(format: "%.0f°", temperature.converted(to: .fahrenheit).value)

        self.weatherCondition = currentWeather.condition.description
        self.currentSymbol = currentWeather.symbolName

        self.currentWind = currentWeather.wind.speed.formatted(.measurement(width: .abbreviated, usage: .general))
        self.currentSlug = getSlugImageForWeatherCondition(currentWeather.condition, currentWeather.isDaylight)
    }
    
    override func clearOnFailure() {
        self.weatherCondition = "Unavailable"
        self.currentTemperature = "--"
    }
}

