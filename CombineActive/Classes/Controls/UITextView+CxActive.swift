//
//  UITextView+CxActive.swift
//  CombineLib
//
//  Created by lalawue on 2025/10/1.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit
import Combine

extension CombineActive where Base: UITextView {
    
    public var text: AnyPublisherN<String> {
        AnyPublisherN<String>.create { subscriber in
            let proxy = self.getDelegate()
            proxy.valueCallbackFn = {
                subscriber.send($0)
            }
            return AnyCancellable {
                proxy.valueCallbackFn = nil
                self.rmDelegate()
            }
        }
    }
    
    public var attrText: AnyPublisherN<NSAttributedString> {
        AnyPublisherN<NSAttributedString>.create { subscriber in
            let proxy = self.getDelegate()
            proxy.attrValueCallbackFn = {
                subscriber.send($0)
            }
            return AnyCancellable {
                proxy.attrValueCallbackFn = nil
                self.rmDelegate()
            }
        }
    }
    
    public var didBegin: AnyPublisherN<Void> {
        AnyPublisherN<Void>.create { subscriber in
            let proxy = self.getDelegate()
            proxy.didBeginEditingCallbackFn = {
                subscriber.send(())
            }
            return AnyCancellable {
                proxy.didBeginEditingCallbackFn = nil
                self.rmDelegate()
            }
        }
    }
    
    public var didEnd: AnyPublisherN<Void> {
        AnyPublisherN<Void>.create { subscriber in
            let proxy = self.getDelegate()
            proxy.didEndEditingCallbackFn = {
                subscriber.send(())
            }
            return AnyCancellable {
                proxy.didEndEditingCallbackFn = nil
                self.rmDelegate()
            }
        }
    }
    
    public var didSelect: AnyPublisherN<NSRange> {
        AnyPublisherN<NSRange>.create { subscriber in
            let proxy = self.getDelegate()
            proxy.selectionCallbackFn = {
                subscriber.send($0)
            }
            return AnyCancellable {
                proxy.selectionCallbackFn = nil
                self.rmDelegate()
            }
        }
    }
    
    public var didTapUrl: AnyPublisherN<(url: URL, range: NSRange)> {
        AnyPublisherN<(url: URL, range: NSRange)>.create { subscriber in
            let proxy = self.getDelegate()
            proxy.interactUrlFn = {
                subscriber.send(($0, $1))
            }
            return AnyCancellable {
                proxy.interactUrlFn = nil
                self.rmDelegate()
            }
        }
    }
    
    // MARK: -
    
    private func getDelegate() -> CxTextViewDelegate {
        let delegate: CxTextViewDelegate
        if let obj = base.delegate as? CxTextViewDelegate {
            delegate = obj
        } else {
            delegate = CxTextViewDelegate()
            base.delegate = delegate
        }
        return delegate
    }
    
    private func rmDelegate() {
        if let proxy = self.base.delegate as? CxTextViewDelegate,
           !proxy.hasCallbackFn()
        {
            self.base.delegate = nil
        }
    }
}

fileprivate class CxTextViewDelegate: NSObject, UITextViewDelegate {
    
    var valueCallbackFn: ((String) -> Void)?
    var attrValueCallbackFn: ((NSAttributedString) -> Void)?
    var didBeginEditingCallbackFn: (() -> Void)?
    var didEndEditingCallbackFn: (() -> Void)?
    var selectionCallbackFn: ((NSRange) -> Void)?
    var interactUrlFn: ((URL, NSRange) -> Void)?
    
    deinit {
        debugPrint("\(self) deinit")
    }
    
    func textViewDidChange(_ textView: UITextView) {
        valueCallbackFn?(textView.text)
        attrValueCallbackFn?(textView.attributedText)
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        didBeginEditingCallbackFn?()
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        didEndEditingCallbackFn?()
    }
    
    func textViewDidChangeSelection(_ textView: UITextView) {
        selectionCallbackFn?(textView.selectedRange)
    }

    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange) -> Bool {
        interactUrlFn?(URL, characterRange)
        return false
    }
    
    func hasCallbackFn() -> Bool {
        ((valueCallbackFn != nil) ||
         (attrValueCallbackFn != nil) ||
         (didBeginEditingCallbackFn != nil) ||
         (didEndEditingCallbackFn != nil) ||
         (selectionCallbackFn != nil) ||
         (interactUrlFn != nil))
    }
}
