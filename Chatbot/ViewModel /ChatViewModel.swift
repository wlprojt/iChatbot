//
//  ChatViewModel.swift
//  Chatbot
//
//  Created by Ricky Vishwas on 20/01/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class ChatViewModel: ObservableObject {

    @Published var messages: [ChatMessage] = []
    @Published var isTyping: Bool = false   // 👈 typing state

    private let sessionId: String
    private let apiURL: URL

    init() {
        self.sessionId = UUID().uuidString
        self.apiURL = URL(string: "http://192.168.29.136:3000/api/chat")!
    }

    func sendMessage(_ text: String) async {
        messages.append(ChatMessage(text: text, isUser: true))

        let requestBody = ChatRequest(
            message: text,
            sessionId: sessionId
        )

        isTyping = true                     // 👈 show typing
        defer { isTyping = false }          // 👈 always hide typing

        do {
            var request = URLRequest(url: apiURL)
            request.httpMethod = "POST"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try JSONEncoder().encode(requestBody)

            let (data, _) = try await URLSession.shared.data(for: request)
            let response = try JSONDecoder().decode(ChatResponse.self, from: data)

            messages.append(
                ChatMessage(text: response.reply, isUser: false)
            )
        } catch {
            messages.append(
                ChatMessage(
                    text: "Error: \(error.localizedDescription)",
                    isUser: false
                )
            )
        }
    }
}
