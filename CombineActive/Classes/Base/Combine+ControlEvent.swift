//
//  Combine+UIControl.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine
import CombineExt

extension CombineActive where Base: UIControl {
    
    public func controlEvent(_ event: UIControlEvents) -> AnyPublisherN<Base> {
        AnyPublisherN<Base>.create { subscriber in
            let obj = ControlEvent(target: self.base, event: event, eventPubFn: {
                subscriber.send($0)
            })
            return AnyCancellable {
                obj.closeEvent()
            }
        }
    }
}

private class ControlEvent<T: UIControl>: NSObject {

    private weak var target: T?
    private let event: UIControl.Event
    private let eventPubFn: (T) -> Void

    deinit {
        debugPrint("\(self) deinit")
    }
    
    init(target: T, event: UIControl.Event, eventPubFn: @escaping (T) -> Void) {
        self.target = target
        self.event = event
        self.eventPubFn = eventPubFn
        super.init()
        target.addTarget(self, action: #selector(onEventHandler(_:)), for: event);
    }
    
    func closeEvent() {
        target?.removeTarget(self, action: #selector(onEventHandler(_:)), for: event)
    }
    
    @objc func onEventHandler(_ sender: UIControl) {
        guard let s = sender as? T else { return }
        eventPubFn(s)
    }
}
