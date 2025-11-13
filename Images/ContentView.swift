//
//  ContentView.swift
//  Images
//
//  Created by BARRALES, ROXY on 11/13/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var message = ""//"" means the string is empty
    @State private var imageName = ""
    @State private var lastMessageNumber = -1
    @State private var lastImageNumber = -1
    
    var body: some View {
        
        VStack {
            
            Text(message)
                .font(.largeTitle)
                .fontWeight(.heavy)
                .foregroundStyle(.red)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
                .frame(height: 120)
                .animation(.easeInOut(duration: 0.15), value: message)
            
            Image(imageName)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .shadow(radius: 30)
                .animation(.default, value: imageName)
            
            
            Spacer()
            
            
            Button("Show Message"){
                //constants run faster than variables
                let messages = ["You Are Awsome",
                                "You are Great",
                                "Fabulous? That's You!",
                                "You Are Bonita",
                                "You Have Mad Skills",
                                "YOU ARE EVIL >:3"
                                ,"You Make Me Smile",]
                
                var messageNumeber = Int.random(in: 0...messages.count-1)
                while messageNumeber == lastMessageNumber {
                    messageNumeber = Int.random(in: 0...messages.count-1)
                }
                
                
                message = messages[messageNumeber]
                lastMessageNumber = messageNumeber
                
                var imageNumber = Int.random(in: 0...9)
                while imageNumber == lastImageNumber {
                    imageNumber = Int.random(in: 0...9)
                }
                
                imageName = "image\(imageNumber)"
                lastImageNumber = imageNumber
                
                
            }
            
            .buttonStyle(.borderedProminent)
            .font(.title2)
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
