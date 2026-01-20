//
//  TypingIndicatorBubble.swift
//  Chatbot
//
//  Created by Ricky Vishwas on 20/01/26.
//

import SwiftUI

struct TypingIndicatorBubble: View {
    @State private var animate = false

    var body: some View {
        HStack {
            HStack(spacing: 6) {
                ForEach(0..<3) { index in
                    Circle()
                        .frame(width: 8, height: 8)
                        .scaleEffect(animate ? 1 : 0.4)
                        .animation(
                            .easeInOut(duration: 0.6)
                                .repeatForever()
                                .delay(Double(index) * 0.2),
                            value: animate
                        )
                }
            }
            .padding(12)
            .background(Color(.systemGray5))
            .clipShape(RoundedRectangle(cornerRadius: 18))

            Spacer()
        }
        .padding(.horizontal)
        .onAppear { animate = true }
    }
}


#Preview {
    TypingIndicatorBubble()
}
