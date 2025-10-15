import SwiftUI

struct HomeView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // MARK: - Header
                VStack(spacing: 8) {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 80)
                        .padding(.top, 10)
                    
                
                }
                
                // MARK: - Main Video Section
                VStack(alignment: .leading, spacing: 8) {
                    Image("mainVideo") // Replace with your video thumbnail image
                        .resizable()
                        .aspectRatio(16/9, contentMode: .fit)
                        .cornerRadius(12)
                        .overlay(
                            Image(systemName: "play.circle.fill")
                                .resizable()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.red)
                        )
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Japji Sahib Path")
                            .font(.system(size: 16, weight: .semibold))
                        Text("Gurmat Jeevan Jaach")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 8)
                    .padding(.bottom, 8)
                    .background(RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.blue.opacity(0.4), lineWidth: 2))
                }
                .padding(.horizontal)
                
                // MARK: - Connect With Us
                VStack(spacing: 12) {
                    Text("Connect With Us")
                        .font(.system(size: 18, weight: .bold))
                        .padding(.top, 8)
                    
                    // Grid of Buttons
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        SocialButton(icon: "youtube", title: "Youtube", subtitle: "Watch Videos", color: .colorPrimary)
                        SocialButton(icon: "whatsapp", title: "WhatsApp", subtitle: "Join Group", color: .colorPrimary)
                        SocialButton(icon: "telegram", title: "Telegram", subtitle: "Join Channel", color: .colorPrimary)
                        SocialButton(icon: "facebook", title: "Facebook", subtitle: "Join Group", color: .colorPrimary)
                        SocialButton(icon: "instagram", title: "Instagram", subtitle: "Join Group", color: .colorPrimary)
                        SocialButton(icon: "music_colored", title: "Audio", subtitle: "Listen", color: .colorPrimary)
                    }
                    .padding(.horizontal)
                }
                
                Spacer(minLength: 60)
            }
            .padding(.vertical)
        }
        .background(Color("colorBg").ignoresSafeArea())
        .overlay(alignment: .bottom) {
            BottomAudioBar()
        }
    }
}

struct SocialButton: View {
    var icon: String
    var title: String
    var subtitle: String
    var color: Color
    
    var body: some View {
        VStack(spacing: 6) {
            if icon.contains(".") {
                Image(systemName: icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
            } else {
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
            }
            
            Text(title)
                .font(.system(size: 14, weight: .semibold))
            
            Text(subtitle)
                .font(.system(size: 12))
                .padding(.vertical, 4)
                .frame(maxWidth: .infinity)
                .background(color.opacity(0.9))
                .foregroundColor(.white)
                .cornerRadius(6)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
    }
}

struct BottomAudioBar: View {
    var body: some View {
        HStack {
            Image(systemName: "music.note")
                .foregroundColor(.blue)
                .padding(.leading, 10)
            
            Text("Jaapji Sahib Path (128k) - By Amarjit Singh Ji")
                .font(.system(size: 14))
                .lineLimit(1)
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "play.circle.fill")
                    .resizable()
                    .frame(width: 30, height: 30)
                    .foregroundColor(.black)
                    .padding(.trailing, 10)
            }
        }
        .frame(height: 50)
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 2)
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}
