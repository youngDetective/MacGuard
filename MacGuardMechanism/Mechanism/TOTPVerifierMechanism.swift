//
//  TOTPVerifier.swift
//  MacGuard
//
//  Created by Jithin Renny Mathew on 22/02/26.
//

import Foundation
import Cocoa


class TOTPVerifierMechanism: MacGuardMechanism{
    
    @objc func run() {
        NSApp.activate(ignoringOtherApps: true)
        XPCMechanismClientManager.shared.connect { status in
            guard status else {
                self.allowLogin()
                return
            }
            let viewController = TOTPAuthenticatorWC(windowNibName: NSNib.Name("TOTPAuthenticatorWC"))
            viewController.didAuthenticationComplete = { [weak self] in
                self?.allowLogin()
            }
            NSApp.runModal(for: viewController.window!)
        }
    }
}
