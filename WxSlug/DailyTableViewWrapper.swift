//
//  DailyTableViewWrapper.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/15/26.
//

import UIKit
import SwiftUI
import WeatherKit

struct DailyTableViewWrapper: UIViewRepresentable {
    @Binding var forecast: Forecast<DayWeather>?
    var onSelect: (DayWeather) -> Void
    
    func makeUIView(context: Context) -> UITableView {
        let tableView = UITableView(frame: .zero, style: .plain)
        //tableView.separatorStyle = .none
        tableView.dataSource = context.coordinator
        tableView.delegate = context.coordinator
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "dailyCell")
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
        
        var parent: DailyTableViewWrapper
        
        init(_ parent: DailyTableViewWrapper) {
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
            return 64
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "dailyCell", for: indexPath)
            cell.selectionStyle = .none
            let daily = parent.forecast?.forecast[indexPath.row]
        
            cell.contentConfiguration = UIHostingConfiguration {
                DailyRowView(daily: daily)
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

