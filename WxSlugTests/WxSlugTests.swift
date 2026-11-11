//
//  WxSlugTests.swift
//  WxSlugTests
//
//  Created by Brian Heilman on 10/15/26.
//

import Testing
@testable import WxSlug

struct WxSlugTests {

    @Test func testDailyForecastLoad() async throws {
        
        let viewModel = await DailyWeatherViewModel()
        await viewModel.fetchWeatherPipeline()
        
        if let dailyForecast = await viewModel.dailyForecast {
            #expect(dailyForecast.count > 0)
        }
    }

}
