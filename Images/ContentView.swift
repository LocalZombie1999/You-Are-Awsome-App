//
//  ContentView.swift
//  Images
//
//  Created by BARRALES, ROXY on 11/13/25.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    
    @State private var message = ""//"" means the string is empty
    @State private var imageName = ""
    @State private var lastMessageNumber = -1
    @State private var lastImageNumber = -1
    
    @State private var auidoPlayer: AVAudioPlayer!
    @State private var lastSoundNumber = -1
    
    @State private var soundIsOn = true
    

    let numberOfImages = 10
    let numberOfSound = 6
    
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
            
            
            HStack {
                
                Text("Sound On:")
                Toggle("", isOn: $soundIsOn)
                    .labelsHidden()
                    .onChange(of: soundIsOn, {
                        if auidoPlayer != nil && auidoPlayer.isPlaying{
                            auidoPlayer.stop()
                        }
                    })
                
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
                    
                    lastMessageNumber = nonRepeatingRandom(lastNumber: lastMessageNumber, upperBound: messages.count-1)
                    
                    message = messages[lastMessageNumber]
                    
                    lastImageNumber = nonRepeatingRandom(lastNumber: lastImageNumber, upperBound: numberOfImages-1)
                    
                    imageName = "image\(lastImageNumber)"
                    
                    lastSoundNumber = nonRepeatingRandom(lastNumber: lastSoundNumber, upperBound: numberOfSound-1)
                    if soundIsOn{
                        playSound(soundName: "sound\(lastSoundNumber)")
                    }
         }
                
                .buttonStyle(.borderedProminent)
                .font(.title2)
            }
            
        }
        .padding()
    }
    
    func playSound(soundName: String){
        
        if auidoPlayer != nil && auidoPlayer.isPlaying{
            auidoPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print (" ={ Could not read file \(soundName) ")
            return
        }
                        
        do{
            auidoPlayer = try AVAudioPlayer(data: soundFile.data)
            auidoPlayer.play()
        }catch{
            print (" ={ Error: \(error.localizedDescription) creating audioPlayer")                }
    }
    
    func nonRepeatingRandom(lastNumber: Int, upperBound: Int) -> Int{
        
        var newNumber: Int
        
        repeat{

            newNumber = Int.random(in: 0...upperBound)
        }while newNumber == lastImageNumber
        
        return newNumber
            }
}

#Preview {
    ContentView()
}
