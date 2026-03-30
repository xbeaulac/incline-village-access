//
//  PictureIdView.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import CoreImage.CIFilterBuiltins
import SwiftUI

struct PictureIdView: View {
    @EnvironmentObject private var userState: UserState
    @Binding var showQrCode: Bool
    @Binding var isExpanded: Bool
    @Binding var keyboardShowing: Bool
    var identityDataItem: IdentityDataItem
    
    
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()
    let filter2 = CIFilter.code128BarcodeGenerator()
    
    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray)
                    .frame(width: UIScreen.screenWidth*0.9, height: UIScreen.screenHeight*0.4)
                VStack {
                    HStack(spacing: 0) {
                        VStack(spacing: 0) {
                            Image(uiImage: identityDataItem.idPic ?? UIImage(named: "AppIcon")!)
                                .interpolation(.none)
                                .resizable()
                                .scaledToFill()
                                .frame(width: UIScreen.screenWidth*0.35, height: UIScreen.screenHeight*0.14)
                                .clipped()
//                                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                            Text("\(identityDataItem.name)")
                                .font(.custom("Manrope-Light", size: 20))
                                .padding(.top, 5)
                            if showQrCode {
                                Image(uiImage: generateQRCode(from: "\(identityDataItem.barcodeText)"))
                                    .interpolation(.none)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: UIScreen.screenWidth*0.35, height: UIScreen.screenHeight*0.14)
                            }
                            else {
                                Image(uiImage: generateBarcode(from: "\(identityDataItem.barcodeText)"))
                                    .interpolation(.none)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: UIScreen.screenWidth*0.35, height: UIScreen.screenHeight*0.14)
                            }
                        }
                        
                        VStack {
                            VStack(spacing: 0) {
                                HStack {
                                    Spacer()
                                    Button(action: {
                                        withAnimation {
                                            self.isExpanded.toggle()
                                        }
                                    }) {
                                        Image(systemName: "ellipsis")
                                            .foregroundColor(.gray)
                                            .imageScale(.large)
                                            .padding(.vertical)
                                    }
                                }
                                Image("iva-icon")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: UIScreen.screenHeight*0.06)
                                    .padding(10)
                                Text("IVAccess")
                                    .font(.custom("Manrope-Bold", size: 32))
                            }
                            Spacer()
                            Text("IVACCESS PASS")
                                .font(.custom("Manrope-Light", size: 20))
                            //.foregroundColor(.blue)
                            Spacer()
                            Text(identityDataItem.convertToIdentityType().rawValue)
                                .font(.custom("Manrope-Light", size: 20))
                                .multilineTextAlignment(.center)
                                .foregroundColor(.blue)
                            if (identityDataItem.idType == IdType.dayUsePass) {
                                Text("Valid")
                                    .font(.custom("Manrope-Light", size: 16))
                                    .foregroundColor(.blue)
                                
                                Text(identityDataItem.getValidDateRangeString())
                                    .font(.custom("Manrope-Light", size: 14))
                                    .foregroundColor(.blue)
                            }
                            Spacer()
                        }
                        .frame(width: UIScreen.screenWidth/3+50)
                    }
                    Text("www.inclinerecreation.com")
                        .font(.custom("Roboto-Regular", size: 14))
                        .foregroundColor(.gray)
                        .padding(.bottom, 5)
                }
                .frame(width: UIScreen.screenWidth*0.9, height: UIScreen.screenHeight*0.4)
                
            }
            if isExpanded == true {
                VStack {
                    Button(action: {
                        withAnimation {
                            self.keyboardShowing = true
                        }
                    }) {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                                .imageScale(.large)
                                .padding(.bottom, 5)
                            Text("Share this card")
                                .font(.custom("Manrope-Regular", size: 18))
                            Spacer()
                        }
                        .padding(.bottom, -5)
                    }
                    HStack {
                        Text("Owner:")
                            .font(.custom("Manrope-Regular", size: 18))
                            .foregroundColor(.gray)
                        Text("\(identityDataItem.name)")
                            .font(.custom("Manrope-Regular", size: 18))
                        Spacer()
                    }
                    HStack {
                        Text("Type:")
                            .font(.custom("Manrope-Regular", size: 18))
                            .foregroundColor(.gray)
                        Text("\(identityDataItem.convertToIdentityType().rawValue)")
                            .font(.custom("Manrope-Regular", size: 18))
                        Spacer()
                    }
                }
            }
        }
        .frame(width: UIScreen.screenWidth*0.9)
    }
    
    func generateQRCode(from string: String) -> UIImage {
        let data = Data(string.utf8)
        filter.setValue(data, forKey: "inputMessage")
        
        if let outputImage = filter.outputImage {
            if let cgimg = context.createCGImage(outputImage, from: outputImage.extent) {
                return UIImage(cgImage: cgimg)
            }
        }
        
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
    func generateBarcode(from string: String) -> UIImage {
        let data = string.data(using: String.Encoding.ascii)
        
        filter2.setValue(data, forKey: "inputMessage")
        
        if let outputImage = filter2.outputImage {
            if let cgimg = context.createCGImage(outputImage, from: outputImage.extent) {
                return UIImage(cgImage: cgimg)
            }
        }
        
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
}

struct PictureIdView_Previews: PreviewProvider {
    static var previews: some View {
        let identityDI1: IdentityDataItem = IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .allAccessPictureId, idPic: UIImage(named: "skiing1"))
        
        let identityDI2: IdentityDataItem = IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .restrictedAccessPictureId, idPic: UIImage(named: "skiing1"))
        
        let identityDI3: IdentityDataItem = IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .allAccessPunchCard, idPic: UIImage(named: "skiing1"))
        
        let identityDI4: IdentityDataItem = IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .restrictedAccessPunchCard, idPic: UIImage(named: "skiing1"))
        
        var identityDI5: IdentityDataItem = IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .dayUsePass, idPic: UIImage(named: "skiing1"))
        identityDI5.setDefaultValidDates()
        
        return Group {
            PictureIdView(showQrCode: .constant(false), isExpanded: .constant(false), keyboardShowing: .constant(false), identityDataItem: identityDI1)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
            PictureIdView(showQrCode: .constant(true), isExpanded: .constant(false), keyboardShowing: .constant(false), identityDataItem: identityDI2)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
            PictureIdView(showQrCode: .constant(true), isExpanded: .constant(false), keyboardShowing: .constant(false), identityDataItem: identityDI3)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
            PictureIdView(showQrCode: .constant(true), isExpanded: .constant(false), keyboardShowing: .constant(false), identityDataItem: identityDI4)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
            PictureIdView(showQrCode: .constant(true), isExpanded: .constant(false), keyboardShowing: .constant(false), identityDataItem: identityDI5)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
        }
    }
}
