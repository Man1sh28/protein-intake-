import SwiftUI

struct ContentView: View {
    @State private var userInput: String = ""
    @State private var selectedWeight = 50
    let weights = Array(30...150)
    @State private var selectedHeight = 165
    let height = Array(150...220)
    @State private var selectedAge = 18
    let age = Array(5...98)
    @State private var showError = false
    @State private var isLoggedIn = false

    var body: some View {
        if isLoggedIn {
            HomePage()
                .transition(.opacity)
            
        } else {
            loginView
        }
    }

    var loginView: some View {
        ZStack {
            // Background gradient
            Color.black
                .ignoresSafeArea()
            
            // Background pattern
            Circle()
                .fill(Color.white.opacity(0.1))
                .offset(x: 150, y: -300)
                .scaleEffect(1.5)
            
            Circle()
                .fill(Color.white.opacity(0.1))
                .offset(x: -150, y: 300)
                .scaleEffect(1.8)

            VStack {
                // Logo and title
                Image(systemName: "figure.run.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                    .padding(.top, 60)
                
                Text("PROFIT")
                    .font(.system(size: 32, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 10)

                // Input fields container
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color.black.opacity(0.7))
                        .background(.ultraThinMaterial)
                        .cornerRadius(25)
                        .frame(width: 380, height: 550)
                        .shadow(color: Color.black.opacity(0.2), radius: 15, x: 0, y: 10)
                    
                    VStack(alignment: .leading, spacing: 15) {  
                        Text("Name")
                            .font(.title3)
                            .bold()
                            .foregroundColor(.white)

                        TextField("Enter your name", text: $userInput)
                            .padding()
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(15)
                            .textFieldStyle(PlainTextFieldStyle())
                            .foregroundColor(.white)
                        
                        Text("AGE")
                            .font(.title3)
                            .bold()
                            .foregroundColor(.white)

                        Picker("Age", selection: $selectedAge) {
                            ForEach(age, id: \.self) { age in
                                Text("\(age) years").tag(age)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(15)
                        .foregroundColor(.white)

                        Text("Weight")
                            .font(.title3)
                            .bold()
                            .foregroundColor(.white)

                        Picker("Weight", selection: $selectedWeight) {
                            ForEach(weights, id: \.self) { weight in
                                Text("\(weight) kg").tag(weight)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(15)
                        .foregroundColor(.white)

                        Text("Height")
                            .font(.title3)
                            .bold()
                            .foregroundColor(.white)

                        Picker("Height", selection: $selectedHeight) {
                            ForEach(height, id: \.self) { cm in
                                Text("\(cm) cm").tag(cm)
                        
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(15)
                        .foregroundColor(.white)
                    }
                    .padding(10)
                }
                .padding(.top, 10)  

                // Submit button
                Button(action: {
                    if userInput.isEmpty {
                        showError = true
                    } else {
                        showError = false
                        saveUserData()
                        withAnimation(.easeInOut(duration: 0.5)) {
                            isLoggedIn = true
                        }
                    }
                }) {
                    Text("GET STARTED")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 280, height: 50)
                        .background(Color.black.opacity(0.6))
                        .cornerRadius(25)
                        .shadow(color: Color.black.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.top, 1)
                .padding()
                
                if showError {
                    Text("Name cannot be empty!")
                        .foregroundColor(.red)
                        .font(.subheadline)
                        .bold()
                }

                Spacer()
            }
        }
    }

    
    private func saveUserData() {
        UserDefaults.standard.set(userInput, forKey: "userName")
        UserDefaults.standard.set(selectedWeight, forKey: "userWeight")
        UserDefaults.standard.set(selectedHeight, forKey: "userHeight")
        
        print("Data saved: \(userInput), \(selectedWeight)kg, \(selectedHeight)cm")
    }
}


#Preview {
    ContentView()
}


