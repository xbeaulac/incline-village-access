//
//  NewIDName.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct NewIDName: View {
    @ObservedObject var newIdData: AddNewIDData
    var body: some View {
        VStack {
            Text("Type A Name For Your IVGID ID or Punchcard")
                .font(.custom("Manrope-Bold", size: 32))
                .multilineTextAlignment(.center)
                .padding()
            TextField("Name", text: $newIdData.name)
                .textContentType(.name)
                .font(.custom("Manrope-Light", size: 30))
                .foregroundColor(self.newIdData.name == "" ? .gray : .black)
                .frame(height: UIScreen.screenHeight/10)
                .padding(.leading)
                .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
            Button(action: {
                withAnimation {
                    self.newIdData.newIDPage = .type
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(newIdData.name == "" ? .gray : .blue)
                    Text("Done")
                        .foregroundColor(.white)
                        .font(.custom("Manrope-Bold", size: 28))
                        .multilineTextAlignment(.center)
                }
                .frame(width: UIScreen.screenWidth/3, height: UIScreen.screenHeight/12)
                .shadow(radius: 10)
                .padding(.vertical, 50)
            }
            .buttonStyle(ShrinkingButtonStyle())
            .disabled(newIdData.name == "" ? true : false)
            Spacer()
        }
    }
}

struct NewIDName_Previews: PreviewProvider {
    static var previews: some View {
        NewIDName(newIdData: AddNewIDData())
    }
}
