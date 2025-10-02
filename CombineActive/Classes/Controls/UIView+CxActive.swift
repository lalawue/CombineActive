//
//  UIView+CxActive.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine

extension CombineActive where Base: UIView {
    
    public var onTap: AnyPublisherN<UITapGestureRecognizer> {
        gestureEvent(UITapGestureRecognizer())
    }
    
    public var onLong: AnyPublisherN<UILongPressGestureRecognizer> {
        gestureEvent(UILongPressGestureRecognizer())
    }
    
    public var onPan: AnyPublisherN<UIPanGestureRecognizer> {
        gestureEvent(UIPanGestureRecognizer())
    }
}
