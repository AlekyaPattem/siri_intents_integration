//
//  SecondVC.swift
//  sampleVoiceSiri
//
//  Created by KSMACMINI-019 on 01/09/25.
//

import UIKit

class SecondVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func backBtnActn(_sender:UIButton){
        self.navigationController?.popViewController(animated: true)
    }

}
