//
//  OptionalClient.swift
//  MacGuardHelper
//
//  Created by Jithin Renny Mathew on 03/10/26.
//

import Foundation
@objc protocol XPCUIListner: NSObjectProtocol {
    func ping(completion: @escaping (Bool) -> Void)
}

@objc protocol XPCUIClientProtocol: NSObjectProtocol {
}

@objc protocol XPCMechanismListner: NSObjectProtocol {
    func ping(completion: @escaping (Bool) -> Void)
    func authenticate(totp: String, completion: (Bool) -> Void)
}
