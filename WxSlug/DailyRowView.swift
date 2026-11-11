//
//  DailyRowView.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/15/26.
//

import SwiftUI
import WeatherKit

struct DailyRowView: View {
    
    let daily: DayWeather?

    var body: some View {
        
        if let daily = daily {
            HStack {
                
                VStack(alignment: .leading, spacing: 4) {
              
                    HStack {
                        
                        Image(systemName: daily.symbolName)
                            .foregroundColor(.primary)
                    
                        let weatherCondition = daily.condition.description
                        
                        Text(weatherCondition)
                            .font(.headline)
                            .foregroundColor(.primary)

                    }
                    
                    let high = daily.highTemperature
                    let low = daily.lowTemperature
     
                    let tempString = String(format: "Lo: %.0f°  Hi: %.0f°", low.converted(to: .fahrenheit).value,high.converted(to: .fahrenheit).value)

                    Text(tempString)
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                }
                Spacer()
                if(daily.date.isToday)
                {
                    Text("Today")
                        .font(.headline)
                        .foregroundColor(.primary)

                } else {
                    let dateString = daily.date.formatted(date: .abbreviated, time: .omitted)
                    VStack() {
                        
                        Text(daily.date, format: .dateTime.weekday(.wide))
                            .font(.subheadline)
                            .foregroundColor(.primary)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .padding(.vertical,1)
                        Text(dateString)
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity, alignment: .trailing)                               }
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
