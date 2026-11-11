//
//  SettingsView.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/12/26.
//

import SwiftUI

struct SettingsView: View {
  
    let onPushViewController: () -> Void

    var body: some View {

        VStack(spacing: 20) {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 250, height: 250)
          
            Button(action: {
                onPushViewController()
            }) {
                Text("Details")
                    .bold()
                    .padding()
                    .background(Color("AccentColor"))
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
    }
}

#Preview {
    SettingsView(onPushViewController: {})
}
