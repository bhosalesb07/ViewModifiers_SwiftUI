//
//  ContentView.swift
//  ViewModifiers_SwiftUI
//
//  Created by Mac on 22/11/25.
//

import SwiftUI

struct CustomeViewModifier: View {
    var body: some View {
        VStack(spacing: 20) {
           Text("Test 1")
                .defaultTextViewModifierView(BGColor: .orange)
            Text("Test 2")
                .defaultTextViewModifierView() //Default is Blue
            Text("Test 3")
                .defaultTextViewModifierView(BGColor: .yellow)
               
        }
        .padding()
    }
}


struct defaultTextViewModifier:ViewModifier{
    let BGColor: Color
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .foregroundColor(.white)
            .cornerRadius(10)
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .background(BGColor)
            .cornerRadius(10)
            .shadow(radius: 10)
    }
}

extension View{
    func defaultTextViewModifierView(BGColor:Color = .blue) -> some View{
        modifier(defaultTextViewModifier(BGColor: BGColor))
    }
}




struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        CustomeViewModifier()
    }
}
