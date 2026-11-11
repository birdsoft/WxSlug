//
//  WeatherBaseViewModel.swift
//  WxSlug
//
//  Created by Brian Heilman on 11/2/26.
//

import UIKit
import WeatherKit
import CoreLocation

@Observable
@MainActor
class WeatherBaseViewModel: NSObject {

    private let locationManager = CLLocationManager()
    let weatherService = WeatherService.shared
    var isLoading = false

    var onUpdateSequenceCompleted: ((_ success: Bool, _ errorMsg: String?) -> Void)?
    
    private var permissionContinuation: CheckedContinuation<CLAuthorizationStatus, Never>?
    
    override init() {
          
        super.init()
        locationManager.delegate = self
    }
 
    func fetchWeatherPipeline() async {
        isLoading = true
        
        let status = await requestLocationPermissionIfNeeded()
      
        guard status == .authorizedWhenInUse || status == .authorizedAlways else {
            handleFailure(errorMsg: "This app needs permission to read your current location.")
            return
        }
        
        do {
            let updates = CLLocationUpdate.liveUpdates()
            
            var firstLocation: CLLocation?
            for try await update in updates {
                if let location = update.location {
                    firstLocation = location
                    break
                }
            }

            guard let location = firstLocation else {
                handleFailure(errorMsg: "Can't find location.")
                return
            }

            try await requestAndFeedWeather(location: location)

            onUpdateSequenceCompleted?(true, nil)
            
        } catch {
            handleFailure(errorMsg: "Pipeline error: \(error.localizedDescription)")
        }
    }

    func requestAndFeedWeather(location: CLLocation) async throws {
        //override
    }
    
    
    func requestLocationPermissionIfNeeded() async -> CLAuthorizationStatus {
        let currentStatus = locationManager.authorizationStatus
        
        guard currentStatus == .notDetermined else {
            return currentStatus
        }
        
        return await withCheckedContinuation { continuation in

            self.permissionContinuation = continuation
            locationManager.requestWhenInUseAuthorization()
        }
    }

    func handleFailure(errorMsg: String) {
        self.isLoading = false
  
        clearOnFailure()
        
        onUpdateSequenceCompleted?(false, errorMsg)
    }
    
    func clearOnFailure() {
        //override this
    }
    
    func getSlugImageForWeatherCondition(_ condition: WeatherCondition, _ daylight : Bool = false) -> String {
   
        switch condition {
        case .blizzard :
            return "wxslugsnow1"
        case .blowingSnow :
            return "wxslugsnow1"
        case .snow :
            return "wxslugsnow1"
        case .wintryMix :
            return "wxslugsnow1"
        case .heavySnow :
            return "wxslugsnow1"
        case .flurries :
            return "wxslugsnow1"
        case .rain :
            return "wxslugrain1"
        case .heavyRain :
            return "wxslugrain1"
        case .freezingRain :
            return "wxslugrain1"
        case .drizzle :
            return "wxslugrain1"
        case .freezingDrizzle :
            return "wxslugrain1"
        case .windy :
            return "wxslugwind1"
        case .breezy :
            return "wxslugwind1"
        case .clear :
            if (daylight){
                return "wxslugsun1"
            } else {
                return "wxslugmoon1"
            }
        default:
            return "wxthug1"
        }
    }
}

extension WeatherBaseViewModel : CLLocationManagerDelegate {
 
    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let newStatus = manager.authorizationStatus
        
        guard newStatus != .notDetermined else { return }
        
        Task { @MainActor in
            if let continuation = self.permissionContinuation {
                continuation.resume(returning: newStatus)
                self.permissionContinuation = nil
            }
        }
    }
}
