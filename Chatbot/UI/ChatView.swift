//
//  ChatView.swift
//  Chatbot
//
//  Created by Ricky Vishwas on 20/01/26.
//

import SwiftUI

struct ChatView: View {
    @StateObject private var vm = ChatViewModel()
    @State private var input = ""

    var body: some View {
        NavigationStack {
            VStack {
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 8) {
                            ForEach(vm.messages) { msg in
                                ChatBubble(message: msg)
                                    .id(msg.id)
                            }

                            if vm.isTyping {
                                TypingIndicatorBubble()
                                    .transition(.opacity)
                            }

                        }
                        .padding(.top)
                    }
                    .onChange(of: vm.isTyping) {
                        if vm.isTyping {
                            withAnimation {
                                proxy.scrollTo(vm.messages.last?.id, anchor: .bottom)
                            }
                        }
                    }
                }

                Divider()

                HStack(spacing: 8) {
                    TextField("Message...", text: $input)
                        .textFieldStyle(.roundedBorder)

                    Button {
                        let text = input
                        input = ""
                        Task { await vm.sendMessage(text) }
                    } label: {
                        Image(systemName: "paperplane.fill")
                    }
                }
                .padding()
            }
            .navigationTitle("Wish Light AI")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ChatView()
}
