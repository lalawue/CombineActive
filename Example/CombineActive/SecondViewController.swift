//
//  SecondViewController.swift
//  CombineActive
//
//  Created by lalawue on 2025/10/2.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import CombineActive
import PinLayout

class SecondViewController: UIViewController {
    
    private let button: UIButton = {
        let btn = UIButton()
        btn.setTitle("button 2", for: .normal)
        btn.setTitleColor(.black, for: .normal)
        btn.layer.cornerRadius = 4
        btn.layer.borderWidth = 1
        btn.layer.borderColor = UIColor.lightGray.cgColor
        return btn
    }()
    
    public let slider: UISlider = {
        let s = UISlider()
        return s
    }()
    
    public let switcher = UISwitch()
    
    public let textField: UITextField = {
        let t = MyTextField()
        t.layer.cornerRadius = 4
        t.layer.borderWidth = 1
        t.layer.borderColor = UIColor.lightGray.cgColor
        t.placeholder = "placeholder"
        return t
    }()
    
    public let textView: UITextView = {
        let v = UITextView()
        v.layer.cornerRadius = 4
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor.lightGray.cgColor
        v.text = "default text"
        return v
    }()
    
    private var disposeBag = CxDisposeBag()
    
    deinit {
        debugPrint("\(self) deinit")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        self.title = "CombineActive Example 2"
        view.backgroundColor = .white
        view.addSubview(button)
        view.addSubview(switcher)
        view.addSubview(slider)
        view.addSubview(textField)
        view.addSubview(textView)
        var count = 0
        weak var weak_self = self
        do {
            button.cx.tap.sink(onNext: {
                count += 1
                debugPrint("on tap 1: \($0) \(count)")
            }).disposed(by: disposeBag)
            button.cx.tap.sink(onNext: {
                count += 1
                debugPrint("on tap 2: \($0) \(count)")
                weak_self?.disposeBag = CxDisposeBag()
            }).disposed(by: cx.disposeBag)
        }
//        do {
//            button.cx.onTap.sink(onNext: {
//                count += 1
//                debugPrint("on tap 1: \($0) \(count)")
//            }).disposed(by: disposeBag)
//            button.cx.onTap.sink(onNext: {
//                count += 1
//                debugPrint("on tap 2: \($0) \(count)")
//                weak_self?.disposeBag = CxDisposeBag()
//            }).disposed(by: cx.disposeBag)
//        }
//        do {
//            button.cx.onLongPress.sink(onNext: { _ in
//                count += 1
//                debugPrint("on tap 1: \(count)")
//            }).disposed(by: disposeBag)
//            button.cx.onLongPress.sink(onNext: { _ in
//                count += 1
//                debugPrint("on tap 2: \(count)")
//                weak_self?.disposeBag = CxDisposeBag()
//            }).disposed(by: cx.disposeBag)
//        }
//        do {
//            button.cx.onPan.sink(onNext: { _ in
//                count += 1
//                debugPrint("on tap 1: \(count)")
//            }).disposed(by: disposeBag)
//            button.cx.onPan.sink(onNext: { _ in
//                count += 1
//                debugPrint("on tap 2: \(count)")
//                weak_self?.disposeBag = CxDisposeBag()
//            }).disposed(by: cx.disposeBag)
//        }
        do {
            switcher.cx.value.sink(onNext: {
                debugPrint("is on: \($0)")
            }).disposed(by: cx.disposeBag)
            slider.cx.value.sink(onNext: {
                debugPrint("on value: \($0)")
            }).disposed(by: cx.disposeBag)
        }
        do {
            weak var tf = textField
            textField.cx.didBegin.sink(onNext: {
                debugPrint("did begin")
                DispatchQueue.main.asyncAfter(deadline: .now() + 5, execute: {
                    tf?.resignFirstResponder()
                })
            }).disposed(by: cx.disposeBag)
            
            textField.cx.didEnd.sink(onNext: {
                debugPrint("did end")
            }).disposed(by: cx.disposeBag)
            
            textField.cx.didReturn.sink(onNext: {
                debugPrint("did return")
            }).disposed(by: cx.disposeBag)
            
            textField.cx.attrText.sink(onNext: {
                debugPrint("text: \($0?.string ?? "nil")")
            }).disposed(by: cx.disposeBag)
        }
        do {
            //sweak var tv = textView
            
            textView.cx.didBegin.sink(onNext: {
                debugPrint("did bebin")
            }).disposed(by: cx.disposeBag)
            
            textView.cx.didEnd.sink(onNext: {
                debugPrint("did end")
            }).disposed(by: cx.disposeBag)

            textView.cx.text.sink(onNext: {
                debugPrint("text: \($0)")
            }).disposed(by: cx.disposeBag)
            
            textView.cx.attrText.sink(onNext: {
                debugPrint("attr text: \($0.string)")
            }).disposed(by: cx.disposeBag)
            
            textView.cx.didSelect.sink(onNext: {
                debugPrint("select: \($0)")
            }).disposed(by: cx.disposeBag)
            
            textView.cx.didTapUrl.sink(onNext: {
                debugPrint("url: \($0.url), range: \($0.range)")
            }).disposed(by: cx.disposeBag)
        }
        do {
            Timer.intervalMain(2)
                .sink(onNext: {
                    debugPrint("timer value: \($0)")
                })
                .disposed(by: cx.disposeBag)
        }
        do {
            let label: UILabel = {
                let label = UILabel()
                label.textColor = .gray
                label.font = .systemFont(ofSize: 14)
                label.text = "Info"
                return label
            }()
            let item = UIBarButtonItem(customView: label)
            navigationItem.rightBarButtonItem = item
            item.cx.tap.sink {
                debugPrint("on tap bar item")
            }.disposed(by: cx.disposeBag)
        }
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        button.pin.top(200).hCenter().width(200).height(44)
        switcher.pin.top(to: button.edge.bottom).marginTop(20)
            .hCenter(to: button.edge.hCenter)
            .height(32)
            .width(51)
        slider.pin.top(to: switcher.edge.bottom).marginTop(20)
            .left(16)
            .right(16)
            .height(20)
        textField.pin.top(to: slider.edge.bottom).marginTop(20)
            .left(20)
            .right(20)
            .height(44)
        textView.pin.top(to: textField.edge.bottom).marginTop(20)
            .left(20)
            .right(20)
            .height(100)
    }
    
    @objc func onTap() {
        
    }
}

fileprivate class MyTextField: UITextField {
    
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.insetBy(dx: 10, dy: 0)
    }
    
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.insetBy(dx: 10, dy: 0)
    }
}
