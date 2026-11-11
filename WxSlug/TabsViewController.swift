//
//  TabsViewController.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/12/26.
//

import UIKit
import SwiftUI

class TabsViewController: UITabBarController {

    var settingsNavController : UINavigationController?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //Tab
        let todayView = TodayWeatherView(viewModel: TodayWeatherViewModel())
        let weatherVC = UIHostingController(rootView: todayView)
        weatherVC.title = "Today"
        weatherVC.tabBarItem = UITabBarItem(title: "Today", image: UIImage(systemName: "sun.max"), tag: 0)
        
        weatherVC.navigationItem.titleView = getTitleImageView()
        
        let wxNavController = UINavigationController(rootViewController: weatherVC)
 
        //Tab
        let dailyView = DailyWeatherView(viewModel: DailyWeatherViewModel())
        let dailyVC = UIHostingController(rootView: dailyView)
        dailyVC.title = "Daily"
        dailyVC.tabBarItem = UITabBarItem(title: "Daily", image: UIImage(systemName: "cloud.sun"), tag: 0)
        
        dailyVC.navigationItem.titleView = getTitleImageView()
        
        let dailyNavController = UINavigationController(rootViewController: dailyVC)

        
        //Tab
        let settingsView = SettingsView(onPushViewController: { [weak self] in
            
            //could also just setup a delegate
            self?.showDetailsScreen()
        })
        
        let settingsVC = UIHostingController(rootView: settingsView)
        settingsVC.tabBarItem = UITabBarItem(title: "About", image: UIImage(systemName: "cloud.bolt"), tag: 1)
        
        settingsNavController = UINavigationController(rootViewController: settingsVC)
        
        if let settingsNavController = settingsNavController {
            self.viewControllers = [wxNavController, dailyNavController, settingsNavController]
        }
    }
    
    func showDetailsScreen() {
        
        let wxView = ThugView()
        let wxVC = UIHostingController(rootView: wxView)
        settingsNavController?.pushViewController(wxVC, animated: true)
    }
    
    func getTitleImageView() -> UIView {
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 150, height: 44))
        
        let titleImageView = UIImageView(image: UIImage(named: "wxslugcrop"))
        titleImageView.contentMode = .scaleAspectFit
        titleImageView.frame = containerView.bounds
        
        containerView.addSubview(titleImageView)

        return containerView
    }
}
