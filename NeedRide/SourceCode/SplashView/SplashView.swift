//
//  SplashView.swift
//  Created by GaliSrikanth on 09/05/25.

import SwiftUI

struct SplashView: View {
    @State var start = false
    
    var body: some View {
        ZStack {
            Text("Need Ride")
                .font(.largeTitle.bold())
                .foregroundStyle(.black)
            
            Text("Need Ride")
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
                .frame(width: 200, height: 50)
                .background(.black)
                .mask {
                    Circle()
                        .frame(width: 40, height: 40)
                        .offset(x: start ? -60 : 60)
                }
            
            Circle()
                .stroke(.black, lineWidth: 3)
                .frame(width: 40, height: 40)
                .offset(x: start ? -60 : 60)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                start = true
            }
        }
    }
}

#Preview {
    SplashView()
}

