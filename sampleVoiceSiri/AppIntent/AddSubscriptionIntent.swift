//
//  AddSubscriptionIntent.swift
//  SubzilloIntents
//
//  Created by KSMACMINI-019 on 26/08/25.
//

import Foundation
import AppIntents
import UIKit

struct AddSubscriptionIntent: AppIntent {
    static var title: LocalizedStringResource = "Add Subscription"
    
    static var description =
    IntentDescription("Add a subscription by specifying name, plan, price, and billing cycle.")
    
    // 👇 This makes Siri recognize natural language commands
    static var openAppWhenRun: Bool = true
    
    static var parameterSummary: some ParameterSummary {
        Summary("Add subscription in Subzillo for \(\.$serviceName) with \(\.$planName) at \(\.$price) billed \(\.$billingCycle)")
    }
    
    static var suggestedInvocationPhrases: [LocalizedStringResource] {
        [
            "Add subscription",
            "Create subscription",
            "Add subscription in Subzillo",
            "Create subscription in Subzillo",
            "Add subscription for Netflix in Subzillo",
            "Add prime subscription in Subzillo"
        ]
    }
    
    // 👇 This makes it appear in Siri without a manual Shortcut
    static var appShortcuts: [AppShortcut] {
        [
            AppShortcut(
                intent: AddSubscriptionIntent(),
                phrases: ["Add subscription in \(.applicationName)",
//                          "Track subscription in \(.applicationName)",
                          "Create subscription in \(.applicationName)"]
            )
        ]
    }
    
    @Parameter(title: "Service Name")
    var serviceName: String
    
    @Parameter(title: "Plan Name")
    var planName: String
    
    @Parameter(title: "Price")
    var price: Double
    
    @Parameter(title: "Billing Cycle")
    var billingCycle: String
    
    //    func perform() async throws -> some IntentResult & ReturnsValue<String> {
    //        print("Service: \(serviceName), Plan: \(planName), Price: \(price), Cycle: \(billingCycle)")
    //        return .result(value: "Subscription added for \(serviceName) at \(price) \(billingCycle).")
    //    } // this is working
    
    func perform() async throws -> some IntentResult {
        //       let url = URL(string: "myapp://addSubscription?serviceName=\(serviceName)&planName=\(planName)&price=\(price)&billingCycle=\(billingCycle)")!
        ////            await UIApplication.shared.open(url)  // launches app with data
        //        DispatchQueue.main.async {
        //            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        //        }
        
        print("Service: \(serviceName), Plan: \(planName), Price: \(price), Cycle: \(billingCycle)")
        
        //Saving details in userdefaults
        let details: [String: Any] = [
            "serviceName": serviceName,
            "planName": planName,
            "price":price,
            "billingCycle":billingCycle
        ]
        let defaults = UserDefaults(suiteName: "com.krify.sampleDemo.Siri")
        defaults?.set(details, forKey: "PendingSubscription")
        defaults?.synchronize()
        
        //Passing the data through deep link
        DispatchQueue.main.async {
            if let url = URL(string: "subzillo://addSubscription?serviceName=\(serviceName)&planName=\(planName)&price=\(price)&billingCycle=\(billingCycle)") {
                UIApplication.shared.open(url, options: [:]) { success in
                    print("Opened: \(success)")
                }
            }
        }
        return .result()
    }
}

struct SubzilloShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: AddSubscriptionIntent(),
            phrases: [
                "Add subscription in \(.applicationName)",
//                "Track subscription in \(.applicationName)",
                "Create subscription in \(.applicationName)",
//                "Add \(\.$serviceName) subscription in \(.applicationName)",
//                "In \(.applicationName), add subscription for \(\.$serviceName)"
            ],
            shortTitle: "Add Subscription",
            systemImageName: "plus.circle"
        )
    }
}
