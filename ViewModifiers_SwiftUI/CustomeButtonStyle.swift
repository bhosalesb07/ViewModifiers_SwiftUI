//
//  CustomeButtonStyle.swift
//  ViewModifiers_SwiftUI
//
//  Created by Mac on 22/11/25.
//

import SwiftUI

struct CustomeButtonStyle: View {
    var body: some View {
        Button {
            
        } label: {
            Text("click me")
                .defaultTextViewModifierView()
        
        }
        .defaultCustomeButton(scale: 1.2)
        .padding()

    }
}

extension View{
    func defaultCustomeButton(scale:CGFloat = 0.9) -> some  View{
        buttonStyle(ButtonPressableStyle(scale: scale))
    }
}

struct ButtonPressableStyle: ButtonStyle{
    
    let scale:CGFloat
    
    init(scale: CGFloat) {
        self.scale = scale
    }
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1.0)
           // .brightness(configuration.isPressed ? 0.05 : 0)
            .opacity(configuration.isPressed ? 0.9 : 1.0)
    }
}

struct CustomeButtonStyle_Previews: PreviewProvider {
    static var previews: some View {
        CustomeButtonStyle()
    }
}
