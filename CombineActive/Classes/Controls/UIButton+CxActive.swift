//
//  UIButton+CxActive.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine

extension CombineActive where Base: UIButton {

    public var tap: AnyPublisherN<Base> {
        controlEvent(.touchUpInside)
    }
}
