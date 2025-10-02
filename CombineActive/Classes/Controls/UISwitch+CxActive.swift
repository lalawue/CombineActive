//
//  UISwitch+CxActive.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine

extension CombineActive where Base: UISwitch {
    
    public var value: AnyPublisherN<Bool> {
        controlEvent([.allEditingEvents, .valueChanged]).map({ $0.isOn }).eraseToAnyPublisher()
    }
}
