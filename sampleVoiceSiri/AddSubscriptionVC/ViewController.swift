//
//  ViewController.swift
//  sampleVoiceSiri
//
//  Created by KSMACMINI-019 on 26/08/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func secondVCBtnActn(_sender:UIButton){
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let SecondVC = storyBoard.instantiateViewController(withIdentifier: "SecondVC") as! SecondVC
        self.navigationController?.pushViewController(SecondVC, animated:true)
    }
}
