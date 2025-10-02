//
//  Combine+Timer.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import Foundation
import Combine

extension Timer {
    
    public static func intervalMain(_ interval: TimeInterval,
                                    mode: RunLoop.Mode = .commonModes,
                                    immediately: Bool = false)
        -> AnyPublisherN<TimeInterval>
    {
        let pub = publish(every: interval, on: .main, in: mode)
            .autoconnect()
            .scan(TimeInterval(0)) { prev, _ in prev + interval }
            .eraseToAnyPublisher()
        if immediately {
            return AnyPublisherN<TimeInterval>.create { subscriber in
                subscriber.send(0)
                return pub.sink(onNext: {
                    subscriber.send($0)
                })
            }
        } else {
            return pub
        }
    }
}
