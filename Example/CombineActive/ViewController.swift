//
//  ViewController.swift
//  CombineActive
//
//  Created by bug-fixer-sz on 10/02/2025.
//  Copyright (c) 2025 bug-fixer-sz. All rights reserved.
//

import UIKit
import PinLayout
import CombineActive

class ViewController: UIViewController {
    
    private let button: UIButton = {
        let btn = UIButton()
        btn.setTitle("button 1", for: .normal)
        btn.setTitleColor(.black, for: .normal)
        btn.layer.cornerRadius = 4
        btn.layer.borderWidth = 1
        btn.layer.borderColor = UIColor.lightGray.cgColor
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        self.title = "CombinActive Example 1"
        view.backgroundColor = .white
        view.addSubview(button)
        weak var weak_self = self
        button.cx.tap.sink(onNext: {
            debugPrint("on tap \($0)")
            weak_self?.navigationController?.pushViewController(SecondViewController(), animated: true)
        }).disposed(by: cx.disposeBag)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        button.pin.center().width(200).height(44)
    }
}

