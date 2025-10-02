//
//  UIBarButtonItem+CxActive.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/2.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine
import CombineExt

extension CombineActive where Base: UIBarButtonItem {
    
    public var tap: AnyPublisherN<Void> {
        AnyPublisherN<Void>.create { subscriber in
            if let cview = self.base.customView {
                let gesture = UITapGestureRecognizer()
                let obj = GestureEvent(gesture: gesture, eventPubFn: { _ in
                    subscriber.send(())
                })
                let cviewEnabled = cview.isUserInteractionEnabled
                cview.addGestureRecognizer(gesture)
                cview.isUserInteractionEnabled = true
                return AnyCancellable {
                    obj.closeEvent(gesture)
                    cview.removeGestureRecognizer(gesture)
                    cview.isUserInteractionEnabled = cviewEnabled
                }
            } else {
                let obj = TargetEvent(eventFn: {
                    subscriber.send(())
                })
                self.base.target = obj
                self.base.action = #selector(obj.onTargetEvent)
                return AnyCancellable {
                    self.base.target = nil
                    self.base.action = nil
                    obj.closeEvent()
                }
            }
        }
    }
}
