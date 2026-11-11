//
//  WeatherHelper.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/12/26.
//

//To Call: WeatherHelper.shared.weatherDelegate = self
//WeatherHelper.shared.findLocationAndFetchWeather()

//NOT BEING USED

import Foundation
import CoreLocation
import WeatherKit

protocol WeatherProtocol: NSObject {
    //func weather_currentTemperature(currentTempF: Double)
  
    
    func weather_current(_ current: CurrentWeather)
    func weather_hourly(_ forecast: Forecast<HourWeather>)
    func weather_daily(_ forecast: Forecast<DayWeather>)
 
    func weather_failed(message: String)
}


class WeatherHelper : NSObject {
    public static let shared: WeatherHelper = WeatherHelper()
 
    weak var weatherDelegate: WeatherProtocol?

    let locationManager = CLLocationManager()
    var requestLocation: Bool = false

    var currentLocation : CLLocation? = nil
    
    func findLocationAndFetchWeather() {
        
        if locationManager.authorizationStatus == .denied || locationManager.authorizationStatus == .restricted {
            weatherDelegate?.weather_failed(message: "Location services are disabled for this app. Please re-enable them in Settings -> Privacy.")
            return
        }

        //if !CLLocationManager.locationServicesEnabled() {
            //delegate?.showLocationError(text: "Location services are disabled on your device. Please re-enable them in Settings -> Privacy.")
        //    return
        //}
        
        locationManager.delegate = self
        requestLocation = true
        if locationManager.authorizationStatus == .notDetermined {
            locationManager.requestWhenInUseAuthorization()
            return
        }
        
        findLocation()
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        findLocation()
    }
    
    func findLocation() {
        if locationManager.authorizationStatus == .authorizedWhenInUse || locationManager.authorizationStatus == .authorizedAlways {
            if requestLocation {
                locationManager.startUpdatingLocation()
            }
            requestLocation = false
        }
        else {
            weatherDelegate?.weather_failed(message: "Location not authorized")
        }
    }
    
    func showError() {
        //delegate?.showLocationError(text: "Your street address could not be determined. Please type it instead.")
    }
    
    func checkCurrentWeatherFromLocation() async {
        
        if let location = self.currentLocation {
            
            do {
                let weather = try await WeatherService().weather(for: location, including: .current)

                weatherDelegate?.weather_current(weather)
                return
            } catch {
                print(error)
            }
        }
        weatherDelegate?.weather_failed(message: "Weather information not available")
    }

    func checkHourlyForecastFromLocation() async {
        
        if let location = self.currentLocation {
            
            do {
                let hourlyForecast = try await WeatherService().weather(for: location, including: .hourly)
       
                weatherDelegate?.weather_hourly( hourlyForecast)
                return
            } catch {
                print(error)
            }
        }
        weatherDelegate?.weather_failed(message: "Weather information not available")
    }

    func checkDailyForecastFromLocation() async {
        
        if let location = self.currentLocation {
        
            do {
                let dailyForecast = try await WeatherService().weather(for: location, including: .daily)

                weatherDelegate?.weather_daily(dailyForecast)
                return
            } catch {
                print(error)
            }
        }
        weatherDelegate?.weather_failed(message: "Weather information not available")
    }

    
    
    func fetchCurrentTemperature(currentTemperature : NSMeasurement) -> Double?
    {
        if(currentTemperature.unit == UnitTemperature.fahrenheit)
        {
            return currentTemperature.doubleValue
        }
        else{
            let currentTempF =  currentTemperature.converting(to: UnitTemperature.fahrenheit) as NSMeasurement
            return currentTempF.doubleValue
        }
    }
}

extension WeatherHelper : CLLocationManagerDelegate
{
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.first {
            self.locationManager.stopUpdatingLocation()
            self.locationManager.delegate = nil
            
            self.currentLocation = location
            
            Task {
                await checkCurrentWeatherFromLocation()
            }
        }
        else {
            weatherDelegate?.weather_failed(message: "Location not found")
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
    }
}
