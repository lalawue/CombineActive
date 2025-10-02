//
//  Combine+GestureEvent.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine
import CombineExt

extension CombineActive where Base: UIView {
    
    public func gestureEvent<T: UIGestureRecognizer>(_ gesture: T) -> AnyPublisherN<T> {
        AnyPublisherN<T>.create { subscriber in
            let obj = GestureEvent(gesture: gesture, eventPubFn: {
                subscriber.send($0)
            })
            self.base.addGestureRecognizer(gesture)
            return AnyCancellable {
                obj.closeEvent(gesture)
                self.base.removeGestureRecognizer(gesture)
            }
        }
    }
}

class GestureEvent<T: UIGestureRecognizer>: NSObject, UIGestureRecognizerDelegate {
    
    private weak var target: T?
    private let eventPubFn: (T) -> Void

    deinit {
        debugPrint("\(self) deinit")
    }
    
    init(gesture: T, eventPubFn: @escaping (T) -> Void) {
        self.eventPubFn = eventPubFn
        super.init()
        gesture.addTarget(self, action: #selector(onGestureHandler(_:)))
        gesture.delegate = self
    }
    
    func closeEvent(_ gesture: T) {
        gesture.removeTarget(self, action: #selector(onGestureHandler(_:)))
    }
    
    @objc func onGestureHandler(_ guesture: UIGestureRecognizer) {
        guard let gr = guesture as? T else { return }
        eventPubFn(gr)
    }
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
}
