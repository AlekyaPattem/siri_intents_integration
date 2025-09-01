//
//  AddSubscriptionVC.swift
//  sampleVoiceSiri
//
//  Created by KSMACMINI-019 on 30/08/25.
//

import UIKit

class AddSubscriptionVC: UIViewController {

    @IBOutlet weak var subscriptionDetailsLbl : UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getSubscriptionDetails()
    }
    
    func getSubscriptionDetails(){
        let defaults = UserDefaults(suiteName: "com.krify.sampleDemo.Siri")
        defaults?.synchronize()
        if let subscription = defaults?.dictionary(forKey: "PendingSubscription") {
            // Clear it after reading
            UserDefaults.standard.removeObject(forKey: "PendingSubscription")
            print("sunscription details in SubscriptionVC \(subscription)")
            subscriptionDetailsLbl.text = "\(subscription)"
        }
    }
    
    @IBAction func backBtnActn(_sender:UIButton){
        self.navigationController?.popViewController(animated: true)
    }

}
