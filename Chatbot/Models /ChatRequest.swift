//
//  ChatRequest.swift
//  Chatbot
//
//  Created by Ricky Vishwas on 20/01/26.
//

import Foundation

struct ChatRequest: Codable {
    let message: String
    let sessionId: String
}
