//
//  Combine+TargetEvent.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/2.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine
import CombineExt

class TargetEvent<T: NSObject>: NSObject {
    
    private var eventFn: (() -> Void)?
    
    init(eventFn: @escaping () -> Void) {
        self.eventFn = eventFn
    }
    
    func closeEvent() {
        self.eventFn = nil
    }

    @objc func onTargetEvent() {
        self.eventFn?()
    }
}
