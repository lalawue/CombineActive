//
//  Combine+Active.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

public struct CombineActive<Base> {

    /// Base object to extend.
    public let base: Base

    /// Creates extensions with base object.
    ///
    /// - parameter base: Base object.
    public init(_ base: Base) {
        self.base = base
    }
}

/// A type that has CombineActive extensions.
public protocol CombineActiveCompatible {
    
    /// Extended type
    associatedtype CombineActiveBase

    /// CombineActive extensions.
    static var cx: CombineActive<CombineActiveBase>.Type { get set }

    /// CombineActive extensions.
    var cx: CombineActive<CombineActiveBase> { get set }
}

extension CombineActiveCompatible {
    
    /// CombineActive extensions.
    public static var cx: CombineActive<Self>.Type {
        get { CombineActive<Self>.self }
        // this enables using CombineActive to "mutate" base type
        // swiftlint:disable:next unused_setter_value
        set { }
    }

    /// CombineActive extensions.
    public var cx: CombineActive<Self> {
        get { CombineActive(self) }
        // this enables using CombineActive to "mutate" base object
        // swiftlint:disable:next unused_setter_value
        set { }
    }
}

import Foundation

/// Extend NSObject with `cx` proxy.
extension NSObject: CombineActiveCompatible { }
