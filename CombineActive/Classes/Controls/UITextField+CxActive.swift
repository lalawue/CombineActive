//
//  UITextField+CxActive.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine

extension CombineActive where Base: UITextField {
    
    public var text: AnyPublisherN<String?> {
        controlEvent([.allEditingEvents, .valueChanged]).map({ $0.text }).eraseToAnyPublisher()
    }
    
    public var attrText: AnyPublisherN<NSAttributedString?> {
        controlEvent([.allEditingEvents, .valueChanged]).map({ $0.attributedText }).eraseToAnyPublisher()
    }
    
    public var didBegin: AnyPublisherN<Void> {
        controlEvent(.editingDidBegin).map({ _ in }).eraseToAnyPublisher()
    }
    
    public var didEnd: AnyPublisherN<Void> {
        controlEvent(.editingDidEnd).map({ _ in }).eraseToAnyPublisher()
    }
    
    public var didReturn: AnyPublisherN<Void> {
        controlEvent(.editingDidEndOnExit).map({ _ in }).eraseToAnyPublisher()
    }
}
