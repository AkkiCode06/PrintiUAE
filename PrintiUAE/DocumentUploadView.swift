import SwiftUI
import UniformTypeIdentifiers

struct DocumentUploadContainerView: View {
    @State private var isPickerPresented = false
    @State private var selectedFileURL: URL?
    @State private var isUploading = false
    @State private var showCheckout = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    Image(systemName: "doc.badge.plus")
                        .font(.system(size: 60))
                        .foregroundColor(Theme.gold)
                    
                    Text("Upload Document")
                        .font(Theme.Typography.title)
                        .foregroundColor(Theme.text)
                    
                    Text("Select any document (PDF, Word, Images) to print.")
                        .font(Theme.Typography.body)
                        .foregroundColor(Theme.secondaryText)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    if let fileURL = selectedFileURL {
                        VStack(spacing: 10) {
                            Text("Selected File:")
                                .font(Theme.Typography.subtitle)
                                .foregroundColor(Theme.text)
                            
                            Text(fileURL.lastPathComponent)
                                .font(Theme.Typography.body)
                                .foregroundColor(Theme.gold)
                                .lineLimit(1)
                                .truncationMode(.middle)
                            
                            Button("Proceed to Checkout") {
                                // Simulate prepare and proceed
                                isUploading = true
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                    isUploading = false
                                    showCheckout = true
                                }
                            }
                            .primaryButtonStyle()
                            .padding(.top, 20)
                            
                            if isUploading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: Theme.gold))
                                    .padding()
                            }
                        }
                        .padding()
                        .background(Theme.secondaryBackground)
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    
                    Spacer()
                    
                    Button("Browse Files") {
                        isPickerPresented = true
                    }
                    .font(Theme.Typography.button)
                    .foregroundColor(Theme.gold)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.gold, lineWidth: 2)
                    )
                    .padding(.bottom, 20)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $isPickerPresented) {
                DocumentPicker(selectedURL: $selectedFileURL)
            }
            .sheet(isPresented: $showCheckout) {
                CheckoutView()
            }
        }
    }
}

struct DocumentPicker: UIViewControllerRepresentable {
    @Binding var selectedURL: URL?
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let supportedTypes: [UTType] = [.pdf, .text, .image, .rtf, .plainText, UTType(filenameExtension: "doc")!, UTType(filenameExtension: "docx")!]
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: supportedTypes, asCopy: true)
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: DocumentPicker
        
        init(_ parent: DocumentPicker) {
            self.parent = parent
        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            parent.selectedURL = url
            
            // Note: PrivacyManager would ideally intercept here
            PrivacyManager.shared.securelyPrepareDocument(at: url) { success in
                print("Document preparation: \(success ? "Secured" : "Failed")")
            }
        }
    }
}
