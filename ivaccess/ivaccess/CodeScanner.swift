//
//  CodeScanner.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/2/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct CodeScanner: UIViewControllerRepresentable {
    @Binding var isShowingScanner: Bool
    var completionHandler: (_ scannedText: String) -> Void


    func updateUIViewController(_ uiViewController: ScannerViewController, context: Context) {
    }
    
    func makeUIViewController(context: UIViewControllerRepresentableContext<CodeScanner>) -> ScannerViewController {
        let scanner = ScannerViewController()
        scanner.isShowingScanner = isShowingScanner
        scanner.completionHandler = completionHandler
        return scanner
    }
}
