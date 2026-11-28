//
//  Shake.swift
//  CoZjemy
//

import SwiftUI
import UIKit

extension Notification.Name {// Notificaiton name to typ od apple który ozancza nazwę ogłsozenia na tablicyw notifcationcenter  extension czyli rozszerzamy ten typ o cos
    static let deviceDidShake = Notification.Name("deviceDidShake") //  Notification.Name("deviceDidShake") tworzy nwoe ogłoszenie
    //static bo należy do samego typu a nie do obiektu pojedynczego
}

extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {  // do typuj okna naapdisuje funkcję jego gdy zaoknczy się ruch jakiś to dodstaje paramtr jaki to ruch i informajce dodaotkowe jakies
        if motion == .motionShake {
            NotificationCenter.default.post(name: .deviceDidShake, object: nil) // wieszanie ogłsozenia na tablicy
        }
    }
}
