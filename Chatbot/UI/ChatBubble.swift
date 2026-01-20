//
//  ChatBubble.swift
//  Chatbot
//
//  Created by Ricky Vishwas on 20/01/26.
//

import Foundation
import SwiftUI

struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isUser { Spacer() }

            Text(message.text)
                .padding(12)
                .background {
                    if message.isUser {
                        LinearGradient(
                            colors: [.purple, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    } else {
                        Color(.systemGray5)
                    }
                }
                .foregroundColor(
                    message.isUser ? .white : .primary
                )
                .clipShape(RoundedRectangle(cornerRadius: 18))

            if !message.isUser { Spacer() }
        }
        .padding(.horizontal)
    }
}


