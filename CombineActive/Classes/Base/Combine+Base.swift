//
//  Combine+Base.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import Foundation
import Combine

public typealias AnyPublisherN<T> = AnyPublisher<T, Never>
public typealias PassthroughSubjectN<T> = PassthroughSubject<T, Never>
public typealias CurrentValueSubjectN<T> = CurrentValueSubject<T, Never>
public typealias CurrentValuePublisherN<T> = CurrentValuePublisher<T, Never>

/// Publisher which hold current value
public class CurrentValuePublisher<Output, Failure>: Publisher where Failure: Error {
    
    public var value: Output {
        _value
    }
    
    private var _value: Output
    private let _subject: CurrentValueSubject<Output, Failure>
    private var _store = [AnyCancellable]()
    
    public init(value: Output) {
        self._value = value
        self._subject = CurrentValueSubject<Output, Failure>(value)
        weak var weak_self = self
        self._subject.sink(receiveCompletion: { _ in
            
        }, receiveValue: {
            weak_self?._value = $0
        })
        .store(in: &_store)
    }
    
    final public func receive<S>(subscriber: S) where Output == S.Input, Failure == S.Failure, S : Subscriber {
        _subject.receive(subscriber: subscriber)
    }
}

extension AnyPublisher {
    
    public func sink(onNext: @escaping (Output) -> Void,
                     onCompletion: (() -> Void)? = nil,
                     onError: ((Failure) -> Void)? = nil) -> AnyCancellable {
        sink(receiveCompletion: {
            switch $0 {
            case  .finished:
                onCompletion?()
            case .failure(let err):
                onError?(err)
            }
        }, receiveValue: {
            onNext($0)
        })
    }
    
    public func bind<S: Subject>(to subjects: S...) -> AnyCancellable where S.Output == Output, S.Failure == Failure {
        sink(receiveCompletion: { value in
            subjects.forEach({ $0.send(completion: value) })
        }, receiveValue: { value in
            subjects.forEach({ $0.send(value) })
        })
    }
}

extension AnyPublisher where Failure == Never {
    
    public func sink(onNext: @escaping (Output) -> Void) -> AnyCancellable {
        sink(receiveValue: {
            onNext($0)
        })
    }
}

extension AnyPublisher {
    
    public func delayMain(_ interval: TimeInterval) -> Publishers.Delay<Self, DispatchQueue> {
        delay(for: .seconds(interval), scheduler: DispatchQueue.main)
    }
    
    public func debounceMain(_ interval: TimeInterval) ->  Publishers.Debounce<Self, DispatchQueue> {
        debounce(for: .seconds(interval), scheduler: DispatchQueue.main)
    }

    public func throttleMain(_ interval: TimeInterval) -> Publishers.Throttle<Self, DispatchQueue> {
        throttle(for: .seconds(interval), scheduler: DispatchQueue.main, latest: true)
    }
}

extension Publishers {

    public struct CombineLatest5<A, B, C, D, E> : Publisher where A : Publisher, B : Publisher, C : Publisher, D : Publisher, E: Publisher, A.Failure == B.Failure, B.Failure == C.Failure, C.Failure == D.Failure, D.Failure == E.Failure {

        public typealias Output = (A.Output, B.Output, C.Output, D.Output, E.Output)

        public typealias Failure = A.Failure

        public let a: A
        public let b: B
        public let c: C
        public let d: D
        public let e: E
        
        public init(_ a: A, _ b: B, _ c: C, _ d: D, _ e: E) {
            self.a = a
            self.b = b
            self.c = c
            self.d = d
            self.e = e
        }
        
        public func receive<S>(subscriber: S) where S : Subscriber, B.Failure == S.Failure, S.Input == (A.Output, B.Output, C.Output, D.Output, E.Output) {
            CombineLatest(CombineLatest3(a, b, c), CombineLatest(d, e))
                .map({ ($0.0, $0.1, $0.2, $1.0, $1.1) })
                .receive(subscriber: subscriber)
        }
    }
    
    public struct CombineLatest6<A, B, C, D, E, F> : Publisher where A : Publisher, B : Publisher, C : Publisher, D : Publisher, E: Publisher, F : Publisher, A.Failure == B.Failure, B.Failure == C.Failure, C.Failure == D.Failure, D.Failure == E.Failure, E.Failure == F.Failure {

        public typealias Output = (A.Output, B.Output, C.Output, D.Output, E.Output, F.Output)

        public typealias Failure = A.Failure

        public let a: A
        public let b: B
        public let c: C
        public let d: D
        public let e: E
        public let f: F
        
        public init(_ a: A, _ b: B, _ c: C, _ d: D, _ e: E, _ f: F) {
            self.a = a
            self.b = b
            self.c = c
            self.d = d
            self.e = e
            self.f = f
        }
        
        public func receive<S>(subscriber: S) where S : Subscriber, B.Failure == S.Failure, S.Input == (A.Output, B.Output, C.Output, D.Output, E.Output, F.Output) {
            CombineLatest(CombineLatest3(a, b, c), CombineLatest3(d, e, f))
                .map({ ($0.0, $0.1, $0.2, $1.0, $1.1, $1.2) })
                .receive(subscriber: subscriber)
        }
    }
    
    public struct CombineLatest7<A, B, C, D, E, F, G> : Publisher where A : Publisher, B : Publisher, C : Publisher, D : Publisher, E: Publisher, F : Publisher, G : Publisher, A.Failure == B.Failure, B.Failure == C.Failure, C.Failure == D.Failure, D.Failure == E.Failure, E.Failure == F.Failure, F.Failure == G.Failure {

        public typealias Output = (A.Output, B.Output, C.Output, D.Output, E.Output, F.Output, G.Output)

        public typealias Failure = A.Failure

        public let a: A
        public let b: B
        public let c: C
        public let d: D
        public let e: E
        public let f: F
        public let g: G
        
        public init(_ a: A, _ b: B, _ c: C, _ d: D, _ e: E, _ f: F, _ g: G) {
            self.a = a
            self.b = b
            self.c = c
            self.d = d
            self.e = e
            self.f = f
            self.g = g
        }
        
        public func receive<S>(subscriber: S) where S : Subscriber, B.Failure == S.Failure, S.Input == (A.Output, B.Output, C.Output, D.Output, E.Output, F.Output, G.Output) {
            CombineLatest(CombineLatest3(a, b, c), CombineLatest4(d, e, f, g))
                .map({ ($0.0, $0.1, $0.2, $1.0, $1.1, $1.2, $1.3) })
                .receive(subscriber: subscriber)
        }
    }
    
    public struct CombineLatest8<A, B, C, D, E, F, G, H> : Publisher where A : Publisher, B : Publisher, C : Publisher, D : Publisher, E: Publisher, F : Publisher, G : Publisher, H : Publisher, A.Failure == B.Failure, B.Failure == C.Failure, C.Failure == D.Failure, D.Failure == E.Failure, E.Failure == F.Failure, F.Failure == G.Failure, G.Failure == H.Failure {

        public typealias Output = (A.Output, B.Output, C.Output, D.Output, E.Output, F.Output, G.Output, H.Output)

        public typealias Failure = A.Failure

        public let a: A
        public let b: B
        public let c: C
        public let d: D
        public let e: E
        public let f: F
        public let g: G
        public let h: H
        
        public init(_ a: A, _ b: B, _ c: C, _ d: D, _ e: E, _ f: F, _ g: G, _ h: H) {
            self.a = a
            self.b = b
            self.c = c
            self.d = d
            self.e = e
            self.f = f
            self.g = g
            self.h = h
        }
        
        public func receive<S>(subscriber: S) where S : Subscriber, B.Failure == S.Failure, S.Input == (A.Output, B.Output, C.Output, D.Output, E.Output, F.Output, G.Output, H.Output) {
            CombineLatest(CombineLatest4(a, b, c, d), CombineLatest4(e, f, g, h))
                .map({ ($0.0, $0.1, $0.2, $0.3,  $1.0, $1.1, $1.2, $1.3) })
                .receive(subscriber: subscriber)
        }
    }
}
