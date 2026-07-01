import SwiftUI

struct ContentView: View {
    @State private var showUpload = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    VStack(spacing: 8) {
                        Image(systemName: "printer.fill.and.paper.fill")
                            .font(.system(size: 80))
                            .foregroundColor(Theme.gold)
                        
                        Text("Printi UAE")
                            .font(Theme.Typography.title)
                            .foregroundColor(Theme.gold)
                        
                        Text("Fast, Private Document Printing for Dubai")
                            .font(Theme.Typography.body)
                            .foregroundColor(Theme.secondaryText)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 20) {
                        FeatureRow(icon: "lock.fill", title: "Privacy First", subtitle: "We never see your documents.")
                        FeatureRow(icon: "timer", title: "Lightning Fast", subtitle: "Printed and delivered in minutes.")
                        FeatureRow(icon: "map.fill", title: "Dubai Exclusive", subtitle: "Serving select areas in Dubai.")
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    Button(action: {
                        showUpload = true
                    }) {
                        Text("Start Print Job")
                    }
                    .primaryButtonStyle()
                    .padding(.horizontal, 30)
                    .padding(.bottom, 20)
                }
            }
            .sheet(isPresented: $showUpload) {
                // Upload view will go here
                DocumentUploadContainerView()
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(Theme.gold)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(Theme.Typography.subtitle)
                    .foregroundColor(Theme.text)
                Text(subtitle)
                    .font(Theme.Typography.body)
                    .foregroundColor(Theme.secondaryText)
            }
            Spacer()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
