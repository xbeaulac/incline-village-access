//
//  QRCode.swift
//  ivaccess
//
//  Created by Xander Beaulac on 4/30/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import CoreImage.CIFilterBuiltins
import SwiftUI

struct MyIdentityView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject private var keyboard = KeyboardResponder()
    @State var cardIndex = 0
    @State var showQrCode = true
    @State var dragAmount = CGSize.zero
    @State var isEditing = false
    @State var isExpanded = false
    @State var keyboardShowing = false
    @State var names = " "
    
    var body: some View {
        var idlist: [IdentityDataItem] = []
        idlist = userState.parcel?.photoIds as! [IdentityDataItem]
        
        return ZStack {
            VStack(spacing: 0) {
                
                if idlist.count > 0 {
                    VStack {
                        HStack {
                            Button(action: {
                                withAnimation {
                                    self.isEditing.toggle()
                                }
                            }) {
                                if self.isEditing == false {
                                    Text("Edit")
                                        .font(.custom("Manrope-Light", size: 20))
                                        .foregroundColor(.blue)
                                } else {
                                    Text("Done")
                                        .font(.custom("Manrope-Light", size: 20))
                                        .foregroundColor(.blue)
                                }
                            }
                            .padding(.leading)
                            Spacer()
                        }
                        HStack(spacing: 0) {
                            //                            if self.isEditing == true && !userState.myIdList[cardIndex].primary {
                            if self.isEditing == true {
                                Button(action: {
                                    self.userState.removeIdCard(forIndex: self.cardIndex)
                                    if self.cardIndex > 0 {
                                        self.cardIndex = self.cardIndex - 1
                                    }
                                }) {
                                    Image(systemName: "minus.circle.fill")
                                        .imageScale(.large)
                                        .foregroundColor(.red)
                                }
                                .padding()
                            }
                            PictureIdView(showQrCode: $showQrCode, isExpanded: $isExpanded, keyboardShowing: $keyboardShowing, identityDataItem: (idlist[cardIndex]))
                                .animation(.spring())
                                .offset(x: dragAmount.width)
                                .onLongPressGesture(minimumDuration: 0.35, maximumDistance: 20, perform: expand)
                                .gesture(
                                    DragGesture()
                                        .onChanged({ value in
                                            self.dragAmount = value.translation
                                        })
                                        .onEnded({ value in
                                            if self.dragAmount.width < -90 || self.dragAmount.width > 90 {
                                                if self.dragAmount.width > 90 {
                                                    self.decCardIndex()
                                                } else {
                                                    self.incCardIndex()
                                                }
                                                self.dragAmount = .zero
                                            } else {
                                                self.dragAmount = .zero
                                            }
                                        })
                            )
                            
                        }
                    }
                    Text("\(cardIndex + 1 ) of \(idlist.count)")
                        .font(.custom("Manrope-Light", size: 20))
                        .padding(.vertical)
                    Toggle(isOn: $showQrCode) {
                        Text("QR")
                            .font(.custom("Manrope-Light", size: 20))
                    }
                    .padding(.horizontal)
                    .frame(width: 120)
                }
                else {
                    if self.userState.profileData.profile.userType == .allAccessId {
                        Spacer()
                        Text("Oh no!")
                            .font(.custom("Lato-Regular", size: 20))
                            .padding(.vertical)
                        Text("You don't have any digital IDs yet")
                            .font(.custom("Lato-Regular", size: 20))
                        Text("Tap the plus button to add IDs")
                            .font(.custom("Lato-Regular", size: 20))
                            .padding(.vertical)
                        Spacer()
                    } else {
                        Text("Oh no!")
                            .font(.custom("Lato-Regular", size: 20))
                            .padding(.vertical)
                        Text("You don't have any digital IDs yet")
                            .font(.custom("Lato-Regular", size: 20))
                        Text("A resident of Incline Village will be able to send you your IDs")
                            .font(.custom("Lato-Regular", size: 20))
                            .padding(.vertical)
                    }
                }
            }
            VStack(spacing: 0) {
                if keyboardShowing {
                    Rectangle()
                        .offset(y: -keyboard.currentHeight + UIScreen.screenHeight/10)
                        .animation(.default)
                        .foregroundColor(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.45))
                        .onTapGesture {
                            withAnimation {
                                self.keyboardShowing = false
                            }
                    }
                    HStack {
                        Text("Type names, emails, or phone numbers.")
                            .font(.custom("Manrope-Regular", size: 18))
                            .padding()
                        Spacer()
                    }
                    .background(Color(.white))
                    .offset(y: -keyboard.currentHeight + UIScreen.screenHeight/10)
                    .animation(.easeOut(duration: 0.3))
                    CustomTextField(text: $names, placeholder: "", isFirstResponder: keyboardShowing)
                        .textContentType(.name)
                        .frame(height: UIScreen.screenHeight/15)
                        .padding(.leading)
                        .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 0.95))
                        .offset(y: -keyboard.currentHeight + UIScreen.screenHeight/10)
                        .animation(.easeOut(duration: 0.3))
                }
            }
        }
    }
    
    func incCardIndex() {
        guard let idlist = userState.parcel?.photoIds else {
            return
        }
        if self.cardIndex == idlist.count - 1 {
            self.cardIndex = 0
        } else {
            self.cardIndex = self.cardIndex + 1
        }
    }
    
    func decCardIndex() {
        guard let idlist = userState.parcel?.photoIds else {
            return
        }
        if self.cardIndex == 0 {
            self.cardIndex = idlist.count - 1
        } else {
            self.cardIndex = self.cardIndex - 1
        }
    }
    
    func expand() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        withAnimation {
            self.isExpanded.toggle()
        }
    }
}

struct CustomTextField: UIViewRepresentable {
    
    class Coordinator: NSObject, UITextFieldDelegate {
        
        @Binding var text: String
        var didBecomeFirstResponder = false
        
        init(text: Binding<String>) {
            _text = text
        }
        
        func textFieldDidChangeSelection(_ textField: UITextField) {
            text = textField.text ?? ""
        }
        
    }
    
    @Binding var text: String
    @State var placeholder: String
    var isFirstResponder: Bool = false
    
    func makeUIView(context: UIViewRepresentableContext<CustomTextField>) -> UITextField {
        let textField = UITextField(frame: .zero)
        textField.delegate = context.coordinator
        return textField
    }
    
    func makeCoordinator() -> CustomTextField.Coordinator {
        return Coordinator(text: $text)
    }
    
    func updateUIView(_ uiView: UITextField, context: UIViewRepresentableContext<CustomTextField>) {
        uiView.text = text
        uiView.placeholder = placeholder
        if isFirstResponder && !context.coordinator.didBecomeFirstResponder  {
            uiView.becomeFirstResponder()
            context.coordinator.didBecomeFirstResponder = true
        }
    }
}

struct MyIdentityView_Previews: PreviewProvider {
    static var previews: some View {
        let userState = UserState()
        var ids: [IdentityDataItem] = []
        ids.append(IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .allAccessPictureId, idPic: UIImage(named: "skiing1")))
        ids.append(IdentityDataItem(barcodeText: "200445234", name: "Xander Beaulac", idType: .allAccessPunchCard, idPic: UIImage(named: "skiing1")))
        var parcel = Parcel(parcelNumber: "abc123", physicalLocation: nil)
        parcel.photoIds!.append(contentsOf: ids)
        userState.parcel = parcel
        
        let viewWithQR = MyIdentityView(cardIndex: 0, showQrCode: true)
        
        
        return Group {
            MyIdentityView()
                .previewDevice(PreviewDevice(rawValue: "iPhone 8"))
                .previewDisplayName("iPhone 8")
                .environmentObject(UserState())
            
            MyIdentityView()
                .previewDevice(PreviewDevice(rawValue: "iPhone 8"))
                .previewDisplayName("iPhone 8")
                .environmentObject(userState)
            
            viewWithQR
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(userState)
        }
    }
}
