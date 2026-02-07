//
//  GlassyBackground.swift
//  HabitBloom
//
//  Created for Swift Student Challenge
//

import SwiftUI

struct GlassyBackground: View {
    @State private var animateGradient = false
    
    var body: some View {
        ZStack {
            // Base color
            Color(hex: "F0F4F8").ignoresSafeArea()
            
            // Animated Gradients
            LinearGradient(colors: [
                Constants.Colors.softBlue.opacity(0.6),
                Constants.Colors.softMint.opacity(0.6),
                Constants.Colors.softLavender.opacity(0.6)
            ], startPoint: animateGradient ? .topLeading : .bottomLeading,
               endPoint: animateGradient ? .bottomTrailing : .topTrailing)
                .ignoresSafeArea()
                .blur(radius: 60)
                .onAppear {
                    withAnimation(.easeInOut(duration: 5.0).repeatForever(autoreverses: true)) {
                        animateGradient.toggle()
                    }
                }
            
            // Overlay for depth
            Rectangle()
                .fill(.ultraThinMaterial)
                .opacity(0.3)
                .ignoresSafeArea()
        }
    }
}

struct GlassyBackground_Previews: PreviewProvider {
    static var previews: some View {
        GlassyBackground()
    }
}
