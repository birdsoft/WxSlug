//
//  DailyWeatherView.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/12/26.
//

import SwiftUI

struct DailyWeatherView: View {
 
    @State private var viewModel : DailyWeatherViewModel
    @State private var showingErrorAlert = false
    @State private var alertMessage = ""

    init(viewModel: DailyWeatherViewModel) {
         _viewModel = State(wrappedValue: viewModel)
    }
  
    var body: some View {
     
        Group {
            
            ZStack() {
                VStack() {
                    
                    Text("Daily Forecast")
                        .bold()
                        .font(.title3)
                        .foregroundStyle(Color("AccentColor"))
                        .padding(.vertical,1)
                    
                    @Bindable var vm = viewModel
                    
                    DailyTableViewWrapper(forecast: $vm.dailyForecast) { clickedDaily in
                        //do a tap?
                    }
                    
                    Image("wxthug1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                        .padding(.bottom,4)
                }
                
                if viewModel.isLoading {
                    
                    ZStack {
                        VStack(spacing: 20) {
                            Image("wxthug1")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 120, height: 120)
                            ProgressView("Loading Weather...")
                        }
                        .frame(width: 220, height: 220)
                        .background(Color.white)
                        .cornerRadius(20.0)
                        .shadow(radius: 3.0)
                        .cornerOverlay(radius: 20)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea()
                    //.transition(.move(edge: .bottom)) //correct this.
                }
            }
            
        }
        .onAppear {
 
            viewModel.onUpdateSequenceCompleted = { success, errorDescription in
                if success {
                    print("Complete. Location and Daily Weather fetched.")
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
    DailyWeatherView(viewModel: DailyWeatherViewModel())
}
