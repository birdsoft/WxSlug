//
//  CornerOverlay.swift
//  WxSlug
//
//  Created by Brian Heilman on 10/16/26.
//

import Foundation
import SwiftUI

struct CornerOverlay: ViewModifier {
     
    var radius : CGFloat

    func body(content: Content) -> some View {
 
        content
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                .stroke(Color("lightGrayBorder").opacity(0.9), lineWidth: 1.5)
            )
    }
}

extension View {
    func cornerOverlay(radius: CGFloat) -> some View {
        modifier(CornerOverlay(radius: radius))
    }
}
