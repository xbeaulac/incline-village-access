//
//  NewIDScan.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct NewIDScan: View {
    @EnvironmentObject var userState: UserState
    @ObservedObject var newIdData: AddNewIDData
    @Binding var showMyIds: Bool
    @State var isShowingScanner = false
    
    func scannerCompletionHandler(scannedText: String) {
        print("NewIDScan scannerCompletionHandler running scanned text \(scannedText)")
        let cardIdHelper = IvgidIdOwnerBD()
        // canScanCard returns a Future. Create a sink and process result
        cardIdHelper.canScanCard(scannedText: scannedText)
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("canScanCard SINK Failed: \(String(describing: error))")
                //self.subscriptions.removeAll()
                case .finished:
                    print("canScanCard SINK finished")
                }
            }, receiveValue: { result in
                if result {
                    DispatchQueue.main.async {
                        print("scannerCompletionHandler setting page to .pic")
                        if self.newIdData.identityData.idTypeName == .allAccessPunchCard || self.newIdData.identityData.idTypeName == .restrictedAccessPunchCard {
                            let newId = IdentityDataItem(barcodeText: scannedText, name: self.newIdData.name, idType: self.newIdData.identityData.convertToIdType(), idPic: UIImage(named: "beach2"))
                            self.userState.addNewId(id: newId)
                        } else {
                            let newId = IdentityDataItem(barcodeText: scannedText, name: self.newIdData.name, idType: self.newIdData.identityData.convertToIdType(), idPic: self.newIdData.photo)
                            self.userState.addNewId(id: newId)
                        }
                        // Update ID list in the cloud
                        self.userState.updateIdList()
                        // Change some vars that affect UI
                        self.showMyIds = true
                        self.userState.isShowingTabs = true
                        self.newIdData.addingDuplicate = false
                    }
                }
                else {
                    DispatchQueue.main.async {
                        print("scannerCompletionHandler dupe ID detected")
                        self.newIdData.addingDuplicate = true
                        self.isShowingScanner = false
                    }
                }
            })
            .store(in: &newIdData.subscriptions)
    }
    
    
    var body: some View {
        print("Rendering NewIDScan")
        return VStack {
            if self.isShowingScanner == true {
                ScannerView(isShowingScanner: $isShowingScanner, completionHandler: scannerCompletionHandler)
            } else {
                HStack {
                    Button(action: {
                        withAnimation {
                            self.newIdData.newIDPage = .type
                        }
                    }) {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .accentColor(.blue)
                            .frame(width: 16)
                            .padding(5)
                            .padding(.horizontal)
                    }
                    Spacer()
                }
                .frame(height: userState.headerHeight)
                Spacer()
                VStack {
                    Text("Please Scan The Barcode On Your Card")
                        .font(.custom("Manrope-Bold", size: 32))
                        .padding(.horizontal)
                    if self.newIdData.addingDuplicate == true {
                        Text("A user owns this pass already.")
                            .font(.custom("Manrope-Bold", size: 18))
                            .foregroundColor(.red)
                            .padding(.horizontal)
                    }
                    Button(action: {
                        withAnimation {
                            self.isShowingScanner = true
                        }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 36)
                                .foregroundColor(.blue)
                            HStack(spacing: 0) {
                                Text("Scan")
                                    .foregroundColor(.white)
                                    .font(.custom("Manrope-Bold", size: 28))
                                    .multilineTextAlignment(.center)
                                Image(systemName: "barcode.viewfinder")
                                    .resizable()
                                    .scaledToFit()
                                    .foregroundColor(.white)
                                    .frame(width: 32)
                                    .padding(5)
                            }
                        }
                        .frame(width: UIScreen.screenWidth/3, height: UIScreen.screenHeight/12)
                        .shadow(radius: 10)
                        .padding(.vertical)
                    }
                    .buttonStyle(ShrinkingButtonStyle())
                }
                .padding(.bottom, 100)
                Spacer()
            }
        }
    }
}

struct NewIDScan_Previews: PreviewProvider {
    static var previews: some View {
        PreviewWrapper()
    }
    
    struct PreviewWrapper: View {
        @ObservedObject var newIdData = AddNewIDData()
        
        var body: some View {
            NewIDScan(newIdData: newIdData, showMyIds: .constant(false)).environmentObject(UserState())
        }
    }
}
