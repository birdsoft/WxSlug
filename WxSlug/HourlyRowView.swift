//
//  HourlyRowView.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/15/26.
//

import SwiftUI
import WeatherKit

extension Date {
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }
}

struct HourlyRowView: View {
    
    let hourly: HourWeather?

    var body: some View {
        
        if let hourly = hourly {
            HStack {
                
                VStack(alignment: .leading, spacing: 4) {
              
                    HStack {
                        
                        Image(systemName: hourly.symbolName)
                            .foregroundColor(.primary)
                        
                        let temperature = hourly.temperature
                        let tempString = String(format: "%.0f°", temperature.converted(to: .fahrenheit).value)

                        Text(tempString)
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    

                    let weatherCondition = hourly.condition.description
                    
                    Text(weatherCondition)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
                
                let timeString = hourly.date.formatted(date: .omitted, time: .shortened)
                if(hourly.date.isToday) {
                    Text(timeString)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                } else {
                    Text(timeString)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
            }
            .padding(.vertical, 4)
            .padding(.horizontal, 16)
        } else {
            Text("No Weather Found")
                .font(.headline)
                .foregroundColor(.primary)
        }
    }
}
