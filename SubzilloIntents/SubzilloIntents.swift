//
//  SubzilloIntents.swift
//  SubzilloIntents
//
//  Created by KSMACMINI-019 on 26/08/25.
//

import AppIntents

struct SubzilloIntents: AppIntent {
    static var title: LocalizedStringResource { "SubzilloIntents" }
    
    func perform() async throws -> some IntentResult {
        return .result()
    }
}


//
//  AddSubscriptionIntent.swift
//  SubzilloIntents
//
//  Created by KSMACMINI-019 on 26/08/25.
//

//import Foundation
//import AppIntents
//import UIKit
//
//struct SubzilloIntents: AppIntent {
//    static var title: LocalizedStringResource = "Add Subscription"
//    
//    static var description =
//    IntentDescription("Add a subscription by specifying name, plan, price, and billing cycle.")
//    
//    // 👇 This makes Siri recognize natural language commands
//    static var openAppWhenRun: Bool = true
//    
//    static var parameterSummary: some ParameterSummary {
//        Summary("Add subscription for \(\.$serviceName) with plan \(\.$planName) at \(\.$price) billed \(\.$billingCycle)")
//    }
//    
//    static var suggestedInvocationPhrases: [LocalizedStringResource] {
//        [
//            "Add subscription",
//            "Add subscription in subzillo",
//            "Add subscription for Netflix",
//            "Track new subscription",
//            "Add prime subscription"
//        ]
//    }
//    
//    // 👇 This makes it appear in Siri without a manual Shortcut
//    static var appShortcuts: [AppShortcut] {
//        [
//            AppShortcut(
//                intent: SubzilloIntents(),
//                phrases: ["Add subscription in \(.applicationName)",
//                          "Track subscription with \(.applicationName)",
//                          "Create subscription in \(.applicationName)"]
//            )
//        ]
//    }
//    
//    @Parameter(title: "Service Name")
//    var serviceName: String
//    
//    @Parameter(title: "Plan Name")
//    var planName: String
//    
//    @Parameter(title: "Price")
//    var price: Double
//    
//    @Parameter(title: "Billing Cycle")
//    var billingCycle: String
//    
////    func perform() async throws -> some IntentResult & ReturnsValue<String> {
////        print("Service: \(serviceName), Plan: \(planName), Price: \(price), Cycle: \(billingCycle)")
////        return .result(value: "Subscription added for \(serviceName) at \(price) \(billingCycle).")
////    } // this is working
//    
//    //MARK: - Tried to pass the data
//    /*func perform() async throws -> some IntentResult {
//     print("Service: \(serviceName), Plan: \(planName), Price: \(price), Cycle: \(billingCycle)")
//     // Store the data in UserDefaults (or shared storage)
//     // so the app can pick it up when launched
//     let details: [String: Any] = [
//     "serviceName": serviceName,
//     "planName": planName,
//     "price":price,
//     "billingCycle":billingCycle
//     ]
//     
//     let defaults = UserDefaults(suiteName: "com.krify.sampleDemo.addSubscription")
//     defaults?.set(details, forKey: "PendingSubscription")
//     defaults?.synchronize()
//     
//     NotificationCenter.default.post(
//     name: Notification.Name("OpenAddSubscription"),
//     object: nil,
//     userInfo: details
//     )
//     
//     return .result()
//     }*/
//    
//    func perform() async throws -> some IntentResult {
////       let url = URL(string: "myapp://addSubscription?serviceName=\(serviceName)&planName=\(planName)&price=\(price)&billingCycle=\(billingCycle)")!
//////            await UIApplication.shared.open(url)  // launches app with data
////        DispatchQueue.main.async {
////            UIApplication.shared.open(url, options: [:], completionHandler: nil)
////        }
//        
//        let details: [String: Any] = [
//        "serviceName": serviceName,
//        "planName": planName,
//        "price":price,
//        "billingCycle":billingCycle
//        ]
//        let defaults = UserDefaults(suiteName: "com.krify.sampleDemo.Siri")
//        defaults?.set(details, forKey: "PendingSubscription")
//        defaults?.synchronize()
//        
//        DispatchQueue.main.async {
//            if let url = URL(string: "subzillo://addSubscription?serviceName=\(serviceName)&planName=\(planName)&price=\(price)&billingCycle=\(billingCycle)") {
//                UIApplication.shared.open(url, options: [:]) { success in
//                    print("Opened: \(success)")
//                }
//            }
//        }
//        print("Service: \(serviceName), Plan: \(planName), Price: \(price), Cycle: \(billingCycle)")
////        if let rootVC = await UIApplication.shared.windows.first?.rootViewController {
////            print("root")
////            let addVC = await AddSubscriptionVC()
////            print("addVC")
////            await rootVC.navigationController?.pushViewController(addVC, animated: true)
////        }
//        
//        return .result()
//    }
//}
//
//struct SubzilloShortcuts: AppShortcutsProvider {
//    static var appShortcuts: [AppShortcut] {
//        AppShortcut(
//            intent: SubzilloIntents(),
//            phrases: [
//                "Add subscription in \(.applicationName)",
//                "Track subscription with \(.applicationName)",
//                "Add \(\.$serviceName) subscription in \(.applicationName)",
//                "\(.applicationName) add \(\.$serviceName)",
//                "Add a \(\.$serviceName) subscription in \(.applicationName)",
//                "In \(.applicationName), add subscription for \(\.$serviceName)"
//            ],
//            shortTitle: "Add Subscription",
//            systemImageName: "plus.circle"
//        )
//    }
//}
