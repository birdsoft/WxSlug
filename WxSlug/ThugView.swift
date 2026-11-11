//
//  ThugView.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/12/26.
//

import SwiftUI

struct ThugView: View {
    var body: some View {
     
        VStack() {
            Image("wxthug1")
                .resizable()
                .scaledToFit()
                .frame(width: 250, height: 250)
            Text("Your Weather Thug").bold().font(.title)
            Spacer()
            VStack(spacing: 4) {
                Text("Powered by").font(.system(size:14))
                HStack(spacing: 4) {
                    Image(systemName: "apple.logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                    Text("Apple Weather").bold()
                }
            }.padding(6)
  
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
        //.ignoresSafeArea()
    }
}

#Preview {
    ThugView()
}
