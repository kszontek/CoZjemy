//
//  Shake.swift
//  CoZjemy
//

import SwiftUI
import UIKit

// Nazwa naszego powiadomienia: "telefon został potrząśnięty"
extension Notification.Name {
    static let deviceDidShake = Notification.Name("deviceDidShake")
}

// iOS zgłasza potrząśnięcie oknu aplikacji (UIWindow).
// Dopisujemy oknu: gdy wykryjesz potrząśnięcie, wyślij powiadomienie.
extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            NotificationCenter.default.post(name: .deviceDidShake, object: nil)
        }
    }
}
