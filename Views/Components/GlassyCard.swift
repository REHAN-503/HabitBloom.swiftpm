//
//  GlassyCard.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

struct GlassyCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(Constants.Dimensions.paddingLarge)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusLarge))
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
            .overlay(
                RoundedRectangle(cornerRadius: Constants.Dimensions.cornerRadiusLarge)
                    .stroke(LinearGradient(colors: [.white.opacity(0.5), .white.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1)
            )
    }
}

struct GlassyCard_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            GlassyBackground()
            GlassyCard {
                VStack {
                    Text("Glassy Card")
                        .font(.title)
                    Text("This is content inside a glassy card.")
                        .font(.body)
                }
            }
            .padding()
        }
    }
}
