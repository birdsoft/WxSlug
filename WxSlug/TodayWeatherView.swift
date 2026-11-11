//
//  TodayWeatherView.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/12/26.
//

import SwiftUI

struct TodayWeatherView: View {
 
    @State private var viewModel : TodayWeatherViewModel
    @State private var showingErrorAlert = false
    @State private var alertMessage = ""

    init(viewModel: TodayWeatherViewModel) {
         _viewModel = State(wrappedValue: viewModel)
    }
  
    var body: some View {
     
        Group {
            if viewModel.isLoading {
                
                VStack(spacing: 20) {
                    Image("wxthug1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                    ProgressView("Loading Weather...")
                }
                
            } else {
 
                Text("Today")
                    .bold()
                    .font(.title2)
                    .foregroundStyle(Color("AccentColor"))
                    .padding(.vertical,1)

                VStack() {
                    
                    HStack {
                        
                        Image(systemName: viewModel.currentSymbol)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                                     .foregroundColor(.secondary)

                        Text(viewModel.currentTemperature)
                            .font(.system(size: 64, weight: .medium))
                    }

                    Text(viewModel.weatherCondition)
                        .font(.title2)
                        .foregroundColor(.secondary)

                    let tempString = String(format: "Low: %@   High: %@",viewModel.lowTemperature,viewModel.highTemperature)
        
                    Text(tempString)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.primary)
                        .padding(.vertical,4)

                    HStack {
                        Image(systemName: "wind")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                                     .foregroundColor(.secondary)

                        Text(viewModel.currentWind)
                            .font(.system(size: 14, weight: .regular))
                    }

                    
                }//vstack
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .cornerOverlay(radius: 20)
                .padding(.horizontal, 16)
                .padding(.vertical, 3)

                Text("Hourly Forecast")
                    .bold()
                    .font(.title3)
                    .foregroundStyle(Color("AccentColor"))
                    .padding(.vertical,1)

                @Bindable var vm = viewModel
                 
                HourlyTableViewWrapper(forecast: $vm.hourlyForecast) { clickedHourly in
                        //do a tap?
                }
                Divider().padding(-6)
                Image(viewModel.currentSlug)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .padding(.bottom,4)
            }
        }
        .onAppear {
 
            viewModel.onUpdateSequenceCompleted = { success, errorDescription in
                if success {
                    print("Complete. Location and Current Weather fetched.")
                } else if let errorDescription {
                    self.alertMessage = errorDescription
                    self.showingErrorAlert = true
                    
                    Task {
                        try? await Task.sleep(for: .seconds(3))
                        self.showingErrorAlert = false
                    }
                }
            }
            
            Task {
                await viewModel.fetchWeatherPipeline()
            }
        }
        .alert("Weather Update Failed", isPresented: $showingErrorAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
} 

#Preview {
    TodayWeatherView(viewModel: TodayWeatherViewModel())
}
