//
//  StepsView.swift
//  104-step-counter-app
//
//  Created by Samantha Roman on 10/8/25.
//

import SwiftUI

struct StepsView: View {
    var body: some View {
        ZStack {
            Color.purple.opacity(0.9) //
                .ignoresSafeArea() //
            VStack(spacing: 40) {
                Text("Goal Achieved! \n Share with friends")
                    .multilineTextAlignment(.center)
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(Color.white.opacity(0.9))
                //padding
                
                VStack(spacing: 16){
                    
                    HStack{
                        Image("profile-picture")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 40, height: 40)
                            .clipShape(.circle)
                            .padding(.vertical)
                        
                        Text("Sara Steps")
                            .font(.system(size: 16, weight: .bold))
                        
                        Spacer()

                        Image(systemName: "waveform.path.ecg")
                            .font(.system(size: 24))
                            .foregroundStyle(Color.purple)
                        
                    } // END - HStack Top Bar
                    .padding(.horizontal)
                    
                    ZStack {
                        Circle() // the path it will fill
                            .stroke(lineWidth: 12)
                            .foregroundStyle(Color.purple.opacity(0.5))
                        
                        Circle() // tracks growth
                            .trim(from:0, to: 0.58)
                            .stroke(style: StrokeStyle(lineWidth: 12, lineCap: .round))
                            .rotationEffect(.degrees(-90))
                            .foregroundStyle(Color.purple)
                        
                        VStack {
                            Image(systemName: "figure.walk")
                                .font(.system(size: 32))
                                .foregroundStyle(Color.gray)
                            
                            Text("8,000")
                                .font(.system(size: 32, weight: .bold))
                            
                            Text("Steps Today")
                                .font(.system(size: 14))
                                .foregroundStyle(Color.gray)
                            
                        } // END VStack - Steps
                    } // END ZStack - circle
                    .frame(width: 200)
                    
                    HStack {
                        VStack {
                            Text("1,300 cal")
                                .font(.system(size: 16, weight: .bold))
                            Text("Cal Burned")
                                .font(.system(size: 14))
                                .foregroundStyle(Color.gray)
                            
                        }// End VStack - Cal Burned info
                        
                        Spacer()
                        
                        Divider()
                            .frame(height: 40)
                            .background()
                        
                        Spacer()
                        
                        VStack {
                            Text("8,000")
                                .font(.system(size: 16, weight: .bold))
                            Text("Daily Goal")
                                .font(.system(size: 14))
                                .foregroundStyle(Color.gray)
                            
                        } // END VStack Daily Goal info
                        
                    } // END HStack for bottom bar
                    .padding()
                    
                } // END - VStack Progress Card
                .background(Color.white)
                .cornerRadius(16)
                .shadow(radius: 8)
                .padding(24)
                
                HStack {
                    VStack(spacing: 16) {
                        Text("Use our hashtag #momotaro on instagram twitter")
                            .font(.system(size: 16))
                            .foregroundStyle(Color.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                            .padding()
                            
                        Button(action:{
                            //Dismiss or cancel
                        }) {
                            Text("Share with Friends")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.purple)
                                .cornerRadius(32)
                                .padding(.horizontal)
                                
                        } // END - Share Button
                        
                        Button(action:{
                            //Dismiss or cancel
                        }) {
                            Text("Not Now")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(Color.white.opacity(0.8))
                                .padding()

                                
                        } // END - Dismiss Button
                        
                    } // END - VStack Share Details
                    
                } // END - ZStack - Share Background Container Color
                
            } // END - VStack Main Container
            
        } // End: ZStack - Purple Background Color
        
    } // END - body
    
} // END - StepsView

#Preview {
    StepsView()
}
