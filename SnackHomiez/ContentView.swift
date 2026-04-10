//
//  ContentView.swift
//  SnackHomiez
//
//  Created by Louise Verbeke on 10/04/2026.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    @State private var selectedSnack = ""
    @State private var quantity = 0
    @State private var audioPlayer: AVAudioPlayer!
    private let snacks = ["🥨", "🥞", "🍔", "🍟", "🍕", "🌭", "🥪", "🌮", "🌯", "🍣","🍬", "🍫", "🍩", "🍪","🧋","🍦", "🥧", "🧁", "🍿"]
    private let sounds = ["cool_as_hell", "chopped", "cooked", "crazy", "dawg", "fire_2", "fire_thats_fire", "fire", "i_dont_know", "i_think_its_kinda_goated", "like_they_valid", "low_key_be_a_fruit", "low_key_chopped", "low_key_chopped_not_gonna_lie", "naw", "so_fire", "thats_fire", "thats_so_tough", "thats_tough_as_hell",  "theyre_cooked", "valid", "whoa", "yeesh", "yo_these_are_fire"]
    var body: some View {
        VStack {
            HStack {
                Button {
                    playSound(soundName: "what_is_your_goated_snack")
                } label: {
                    Image(systemName: "questionmark")
                }
                .buttonStyle(.bordered)
                .tint(.purple)
                .font(.title)
                
                Spacer()
                
                Text ("Snack Homiez!")
                    .font(.largeTitle)
                    .foregroundStyle(.purple)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .onTapGesture {
                        playSound(soundName: "theme")
                    }
                
                Spacer()
                
                Button("🧊") {
                    playSound(soundName: "zesty_ass")
                }
                .buttonStyle(.bordered)
                .tint(.purple)
                .font(.title)
            }
            .fontWeight(.black)
            
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 65))], spacing: 10) {
                    ForEach(snacks, id: \.self) { snack in
                        SnackView(snack: snack, fontSize: 40, frameWidth: 60, frameHeight: 48)
                        .onTapGesture {
                            selectedSnack = snack
                        }
                    }
                }
                .padding(.top, 8)
                .padding(.horizontal, 4)
            }
            .background(.purple.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .fixedSize(horizontal: false, vertical: true)
            
            if selectedSnack.isEmpty {
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .foregroundStyle(.white)
                        .overlay {
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(.gray, lineWidth: 2)
                        }
                    Text("no snack selected")
                        .font(.title)
                        .fontWeight(.heavy)
                        .foregroundStyle(.gray)
                }
                .frame(width: 150, height: 150)
            } else {
                SnackView(snack: selectedSnack, fontSize: 120, frameWidth: 150, frameHeight: 150)
            }
            
            Stepper("Qty Consumed:\(quantity)", value: $quantity, in: 0...500)
                .font(.title2)
                .bold()
                .padding(.horizontal)
            
            GroupBox {
                ScrollView{
                    LazyVStack(spacing:0) {
                        ForEach(sounds, id: \.self) { sound in
                            Button(formatButtonTitle(sound: sound)) {
                                playSound(soundName: sound)
                            }
                            .font(.title2)
                            .buttonStyle(.glassProminent)
                            .tint(.purple)
                            .padding(.top, 4)
                        }
                    }
                }
                .background(.purple.opacity(0.2))
            } label: {
                Text("Rating:")
                    .font(.title2)
                    .bold()
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .padding(.horizontal)
        .onAppear {
            playSound(soundName: "dum_dum")
        }
    }
    func playSound(soundName: String) {
        // stop if sound is playing
        if audioPlayer != nil && audioPlayer.isPlaying {
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("😡Could not read file named \(soundName)")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("😡 ERROR: \(error.localizedDescription) creating audioPlayer")
        }
    }
    func formatButtonTitle(sound: String) -> String {
         sound.replacingOccurrences(of: "_", with: "").capitalized
    }
}
#Preview {
    ContentView()
}
