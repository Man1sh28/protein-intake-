import SwiftUI
import PhotosUI

enum Tab: String, CaseIterable {
    case home = "house"
    case progress = "chart.bar"
    case settings = "gear"
}

struct HomePage: View {
    @State private var selectedTab: Tab = .home
    @State private var userName: String = UserDefaults.standard.string(forKey: "userName") ?? ""
    @State private var userWeight: Int = UserDefaults.standard.integer(forKey: "userWeight")
    @State private var userHeight: Int = UserDefaults.standard.integer(forKey: "userHeight")
    @State private var userAge: Int = UserDefaults.standard.integer(forKey: "userAge")
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data?
    
    private var BMR: Double {
        (10 * Double(userWeight)) + (6.25 * Double(userHeight)) - (5 * Double(userAge)) + 5
    }

    var profileImage: Image {
        if let selectedImageData,
           let uiImage = UIImage(data: selectedImageData) {
            return Image(uiImage: uiImage)
        } else {
            return Image(systemName: "person.circle.fill")
        }
    }

    var body: some View {
        ZStack {
           
            LinearGradient(gradient: Gradient(colors: [.black, Color(white: 0.12)]),
                         startPoint: .top,
                         endPoint: .bottom)
                .ignoresSafeArea()
            
           
            Group {
                Circle()
                    .fill(Color.white.opacity(0.03))
                    .frame(width: 300, height: 300)
                    .offset(x: 150, y: -100)
                    .blur(radius: 30)
                
                Circle()
                    .fill(Color.white.opacity(0.03))
                    .frame(width: 300, height: 300)
                    .offset(x: -150, y: 150)
                    .blur(radius: 30)
            }
            
            ScrollView {
                VStack(spacing: 30) {
                   
                    VStack {
                        PhotosPicker(selection: $selectedItem, matching: .images) {
                            profileImage
                                .resizable()
                                .scaledToFill()
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white.opacity(0.8), lineWidth: 2))
                                .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)
                        }
                        .onChange(of: selectedItem) {
                            Task {
                                if let data = try? await selectedItem?.loadTransferable(type: Data.self) {
                                    selectedImageData = data
                                }
                            }
                        }
                        
                        Text(userName)
                            .font(.system(size: 28, weight: .bold, design: .default))
                            .foregroundColor(.white)
                    }
                    .padding(.top, 40)
                    
                    Group {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Your Profile")
                                .font(.title2)
                                .bold()
                                .foregroundColor(.white)
                            
                            Divider()
                                .background(Color.white.opacity(0.5))
                            
                            ProfileRow(icon: "scalemass.fill", title: "Weight", value: "\(userWeight) kg")
                            ProfileRow(icon: "ruler", title: "Height", value: "\(userHeight) cm")
                            ProfileRow(icon: "calendar", title: "Age", value: "\(userAge) years")
                        }
                        .padding()
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(15)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 15) {
                            Text("DAILY REQUIREMENTS")
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            
                            Divider()
                                .background(Color.white.opacity(0.5))
                            
                            ProfileRow(icon: "drop.fill", title: "Water", value: "3.7L")
                            ProfileRow(icon: "fork.knife", title: "Protein", value: "\(Int(Double(userWeight) * 1.04))g")
                            ProfileRow(icon: "flame.fill", title: "Calories", value: "\(Int(BMR * 1.375)) kcal")
                            ProfileRow(icon: "figure.walk", title: "Exercise", value: "30 min")
                            ProfileRow(icon: "bed.double.fill", title: "Sleep", value: "7-9 hrs")
                        }
                        .padding()
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(15)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)
                        .padding(.horizontal)
                    }
                }
                .padding(.bottom, 70)
            }
            
            // Enhanced bottom tab bar
            VStack {
                Spacer()
                HStack {
                    ForEach(Tab.allCases, id: \.self) { tab in
                        Spacer()
                        VStack(spacing: 4) {
                            Image(systemName: tab.rawValue)
                                .font(.system(size: 22))
                                .foregroundColor(selectedTab == tab ? .white : .gray.opacity(0.7))
                            
                           
                        }
                        .frame(maxWidth: .infinity)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedTab = tab
                            }
                        }
                        Spacer()
                    }
                }
                .frame(height: 60)
                .background(Color.black.opacity(1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                .padding(.horizontal)
                .padding(.bottom, 8)
            }
        }
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white)
                .frame(width: 30)

            Text(title)
                .foregroundColor(.white)

            Spacer()

            Text(value)
                .foregroundColor(.gray)
        }
        .padding(.vertical, 5)
    }
}

#Preview {
    HomePage()
}
