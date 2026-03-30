//
//  ScannerView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/2/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI


struct ScannerView: View {
    @EnvironmentObject private var userState: UserState
    @Binding var isShowingScanner: Bool

    var completionHandler: (_ scannedText: String) -> Void
    let width: CGFloat = 256
    
    var body: some View {
        ZStack {
            CodeScanner(isShowingScanner: $isShowingScanner, completionHandler: completionHandler)
                .edgesIgnoringSafeArea(.all)
            
            Image(systemName: "viewfinder")
                .resizable()
                .frame(width: UIScreen.screenWidth/3*2, height: UIScreen.screenHeight/8)
                .foregroundColor(.white)
                .offset(y: -20)
        }
    }
}

struct ScannerView_Previews: PreviewProvider {
    static var previews: some View {
        PreviewWrapper()
    }
    
    struct PreviewWrapper: View {
        
        var body: some View {
            return ScannerView(isShowingScanner: .constant(true), completionHandler: { code in
                print("Got code \(code)")
            })
        }
    }
}

