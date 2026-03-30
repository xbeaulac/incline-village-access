//
//  CustomLoginViewController.swift
//  ivaccess
//
//  Created by Chad Beaulac on 6/25/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import FirebaseUI

struct CustomLoginViewController : UIViewControllerRepresentable {
    
    var dismiss : (_ error : Error? ) -> Void
    let provider = FUIOAuth.appleAuthProvider()
    
    
    func makeCoordinator() -> CustomLoginViewController.Coordinator {
        Coordinator(self)
    }
    
    func makeUIViewController(context: Context) -> UIViewController
    {
        let authUI = FUIAuth.defaultAuthUI()
        
        var providers : [FUIAuthProvider] = [
            FUIEmailAuth(),
            FUIGoogleAuth(),
            FUIOAuth.appleAuthProvider(),
            FUIFacebookAuth(),
        ]
        // Phone auth via push notification is less secure. Not doing it right now.
        //        if let authUI = authUI {
        //            let phoneAuth = FUIPhoneAuth(authUI: authUI)
        //            providers.append(phoneAuth)
        //        }
        
        authUI?.providers = providers
        authUI?.delegate = context.coordinator
        
        let authViewController = authUI?.authViewController()
        
        
        return authViewController!
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: UIViewControllerRepresentableContext<CustomLoginViewController>)
    {
        
    }
    
    //coordinator
    class Coordinator : NSObject, FUIAuthDelegate {
        var parent : CustomLoginViewController
        
        init(_ customLoginViewController : CustomLoginViewController) {
            self.parent = customLoginViewController
        }
        
        // MARK: FUIAuthDelegate
        func authUI(_ authUI: FUIAuth, didSignInWith authDataResult: AuthDataResult?, error: Error?)
        {
            if let error = error {
                parent.dismiss(error)
            }
            else {
                
                parent.dismiss(nil)
            }
        }
        
        func authUI(_ authUI: FUIAuth, didFinish operation: FUIAccountSettingsOperationType, error: Error?)
        {
        }
    }
}
