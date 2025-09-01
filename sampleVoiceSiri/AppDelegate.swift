//
//  AppDelegate.swift
//  sampleVoiceSiri
//
//  Created by KSMACMINI-019 on 26/08/25.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    var navigationController = UINavigationController()
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        return true
    }
    
    // MARK: UISceneSession Lifecycle
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
    
    func application(_ app: UIApplication, open url: URL,
                     options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if url.scheme == "subzillo" {
            let components = URLComponents(url: url, resolvingAgainstBaseURL: false)
            let queryItems = components?.queryItems
            //            let serviceName = queryItems?.first(where: { $0.serviceName == "serviceName" })?.value
            //            let planName = queryItems?.first(where: { $0.planName == "planName" })?.value
            //            let price = queryItems?.first(where: { $0.price == "price" })?.value
            //            let billingCycle = queryItems?.first(where: { $0.planName == "billingCycle" })?.value
            //
            print("Received from Intent:-----")
            if let nav = UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.rootViewController as? UINavigationController {
                let storyboard = UIStoryboard(name: "Main", bundle: nil)
                if let vc = storyboard.instantiateViewController(withIdentifier: "AddSubscriptionVC") as? AddSubscriptionVC {
                    nav.pushViewController(vc, animated: true)
                }
            }else{
                print("no stackkk")
            }
        }
        return true
    }
}

