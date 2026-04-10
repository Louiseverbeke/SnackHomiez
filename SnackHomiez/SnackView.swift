//
//  SnackView.swift
//  SnackHomiez
//
//  Created by Louise Verbeke on 10/04/2026.
//

import SwiftUI

struct SnackView: View {
    let snack: String
    let fontSize: CGFloat
    let frameWidth: CGFloat
    let frameHeight: CGFloat
    
    var body: some View {
        ZStack {
        RoundedRectangle(cornerRadius: 15)
            .foregroundStyle(.white)
            .overlay {
                RoundedRectangle(cornerRadius: 15)
                    .stroke(.gray, lineWidth: 2)
            }
        
        Text(snack)
            .font(.system(size: fontSize))
    }
    .frame(width: frameWidth, height: frameHeight)
    }
}

#Preview {
    SnackView(snack: "🍩", fontSize: 120, frameWidth: 150, frameHeight: 150)
}
