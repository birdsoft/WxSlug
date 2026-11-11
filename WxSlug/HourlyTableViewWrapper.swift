//
//  HourlyTableViewWrapper.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/15/26.
//

import UIKit
import SwiftUI
import WeatherKit

struct HourlyTableViewWrapper: UIViewRepresentable {
    @Binding var forecast: Forecast<HourWeather>?
    var onSelect: (HourWeather) -> Void
    
    func makeUIView(context: Context) -> UITableView {
        let tableView = UITableView(frame: .zero, style: .plain)
        //tableView.separatorStyle = .none
        tableView.dataSource = context.coordinator
        tableView.delegate = context.coordinator
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "hourlyCell")
        return tableView
    }
    
    func updateUIView(_ tableView: UITableView, context: Context) {
  
        context.coordinator.parent = self
        tableView.reloadData()
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UITableViewDataSource, UITableViewDelegate {
        
        var parent: HourlyTableViewWrapper
        
        init(_ parent: HourlyTableViewWrapper) {
            self.parent = parent
        }
        
        // MARK: - UITableViewDataSource
        
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            
            if let forecast = parent.forecast?.forecast {
                return forecast.count
            }
            return 0
        }
        
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 56
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "hourlyCell", for: indexPath)
            cell.selectionStyle = .none

            let hourly = parent.forecast?.forecast[indexPath.row]
        
            cell.contentConfiguration = UIHostingConfiguration {
                HourlyRowView(hourly: hourly)
             }
            
            return cell
        }
        
        // MARK: - UITableViewDelegate
        
        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            tableView.deselectRow(at: indexPath, animated: true)
            if let selectedHourly = parent.forecast?.forecast[indexPath.row] {
                parent.onSelect(selectedHourly)
            }
        }
    }
}

