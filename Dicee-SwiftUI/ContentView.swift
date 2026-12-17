//
//  ContentView.swift
//  Dicee-SwiftUI
//
//  Created by melina  on 17.12.26.
//

import SwiftUI

struct ContentView: View {
    @State var leftDiceNumber = 1
    @State var rightDiceNumber = 1
    var body: some View {
        ZStack {
            Image("background").resizable().scaledToFill().ignoresSafeArea()
            VStack {
                Image("diceeLogo")
                Spacer()
                HStack {
                    DiceView(n : leftDiceNumber)
                    DiceView(n : rightDiceNumber)
                }
                Spacer()
                Button("Role") {
                    leftDiceNumber = Int.random(in : 1...6)
                    rightDiceNumber = Int.random(in: 1...6)
                }.font(.system(size: 50)).fontWeight(.heavy).foregroundStyle(Color.white).padding(.horizontal).background(Color.red).cornerRadius(10)
            }
            
        }
        
    }
}

struct DiceView : View {
    let n : Int
    var body: some View {
        
        Image("dice\(n)").resizable().frame(width: 120,height: 120,alignment: .center).aspectRatio(1,contentMode: .fit).padding()
    }
}


#Preview {
    ContentView()
}
