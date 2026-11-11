//
//  TodayWeatherViewModel.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/14/26.
//

import Foundation
import WeatherKit
import CoreLocation
import SwiftUI

@Observable
@MainActor
final class DailyWeatherViewModel : WeatherBaseViewModel {

    var dailyForecast: Forecast<DayWeather>? = nil
    
 
    override func requestAndFeedWeather(location: CLLocation) async throws {
         
        self.dailyForecast = try await weatherService.weather(for: location, including: .daily)
 
        //Purposely showing progress screen for a bit
        try? await Task.sleep(for: .seconds(0.5))

        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            self.isLoading = false
         }
    }
    
}


