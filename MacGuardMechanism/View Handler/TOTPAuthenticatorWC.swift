//
//  TOTPAuthenticatorWC.swift
//  MacGuardMechanism
//
//  Created by Jithin Renny Mathew on 20/10/26.
//

import Cocoa

class TOTPAuthenticatorWC: NSWindowController {
    
    var didAuthenticationComplete: (() -> Void)?

    override func windowDidLoad() {
        super.windowDidLoad()

        // Implement this method to handle any initialization after your window controller's window has been loaded from its nib file.
    }
    
    func didTOTPVerified() {
        didAuthenticationComplete?()
    }
}
