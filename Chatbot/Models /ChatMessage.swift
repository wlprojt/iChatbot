//
//  ChatMessage.swift
//  Chatbot
//
//  Created by Ricky Vishwas on 20/01/26.
//

import Foundation

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}
