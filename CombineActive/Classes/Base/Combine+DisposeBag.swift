//
//  Combine+DisposeBag.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import Foundation
import Combine

extension AnyCancellable {
    
    public func disposed(by bag: CxDisposeBag) {
        self.store(in: &bag._collection)
    }
}

public final class CxDisposeBag {
    
    fileprivate var _collection = [AnyCancellable]()
    
    deinit {
        debugPrint("\(self) deinit")
    }
    
    public init() {        
    }
}

private var _DisposeBagKey = UInt8(0)

extension CombineActive where Base: NSObject {
    
    public var disposeBag: CxDisposeBag {
        let bag: CxDisposeBag
        if let obj = objc_getAssociatedObject(base, &_DisposeBagKey) as? CxDisposeBag {
            bag = obj
        } else {
            bag = CxDisposeBag()
            objc_setAssociatedObject(base, &_DisposeBagKey, bag, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
        return bag
    }
}
