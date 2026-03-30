//
//  AppDelegate.swift
//
//  Created by Chad Beaulac on 10/13/19.
//  Copyright © 2019 Incline Village Tech LLC. All rights reserved.
//

import UIKit
import Firebase
import FirebaseFirestore
import FirebaseCore

import SDWebImageSwiftUI
import SDWebImage
import SDWebImageWebPCoder
import SDWebImagePDFCoder
import SDWebImageSVGCoder
import SDWebImagePhotosPlugin

let bgcolor = UIColor.init(displayP3Red: 1.0, green: 0.4, blue: 0.0, alpha: 1.0)


@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        firebaseInit()
        // Initialize and cache the db instance
        _ = Firestore.firestore()


        // Add WebP/SVG/PDF support
        SDImageCodersManager.shared.addCoder(SDImageWebPCoder.shared)
        SDImageCodersManager.shared.addCoder(SDImageSVGCoder.shared)
        SDImageCodersManager.shared.addCoder(SDImagePDFCoder.shared)
        
        // Add default HTTP header
        SDWebImageDownloader.shared.setValue("image/webp,image/apng,image/*,*/*;q=0.8", forHTTPHeaderField: "Accept")
        
        // Add multiple caches
        let cache = SDImageCache(namespace: "tiny")
        cache.config.maxMemoryCost = 100 * 1024 * 1024 // 100MB memory
        cache.config.maxDiskSize = 50 * 1024 * 1024 // 50MB disk
        SDImageCachesManager.shared.addCache(cache)
        SDWebImageManager.defaultImageCache = SDImageCachesManager.shared
        
        // Add multiple loaders with Photos Asset support
        SDImageLoadersManager.shared.addLoader(SDImagePhotosLoader.shared)
        SDWebImageManager.defaultImageLoader = SDImageLoadersManager.shared
        return true
    }
    
    func firebaseInit() {
        FirebaseApp.configure()
        // Checking if unit tests are running
        // Don't like instrumenting code for unit tests but this seems to be the best way to get these unit tests with firestore working
        if ProcessInfo.processInfo.environment["unit_tests"] == "true" {
          print("Setting up Firebase emulator localhost:8585")
          let settings = Firestore.firestore().settings
          settings.host = "localhost:8585"
          settings.isPersistenceEnabled = false
          settings.isSSLEnabled = false
          Firestore.firestore().settings = settings
        }
    }
    
    
    // MARK: UISceneSession Lifecycle
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
}
