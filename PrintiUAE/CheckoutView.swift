import SwiftUI
import PassKit

struct CheckoutView: View {
    @State private var address: String = ""
    @State private var deliveryStatus: String? = nil
    @State private var isAddressValid = false
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Text("Delivery Details")
                        .font(Theme.Typography.title)
                        .foregroundColor(Theme.text)
                        .padding(.top, 40)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Dubai Delivery Address")
                            .font(Theme.Typography.body)
                            .foregroundColor(Theme.secondaryText)
                        
                        TextField("e.g. Marina Gate, Dubai Marina", text: $address)
                            .padding()
                            .background(Theme.secondaryBackground)
                            .cornerRadius(8)
                            .foregroundColor(Theme.text)
                            .onChange(of: address) { newValue in
                                validateAddress()
                            }
                    }
                    .padding(.horizontal)
                    
                    if let status = deliveryStatus {
                        Text(status)
                            .font(Theme.Typography.body)
                            .foregroundColor(isAddressValid ? .green : .red)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                    
                    if isAddressValid {
                        ApplePayButton(action: {
                            processApplePay()
                        })
                        .frame(height: 50)
                        .padding(.horizontal, 30)
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationBarItems(leading: Button("Cancel") {
                presentationMode.wrappedValue.dismiss()
            }.foregroundColor(Theme.gold))
        }
    }
    
    private func validateAddress() {
        if address.isEmpty {
            deliveryStatus = nil
            isAddressValid = false
            return
        }
        
        let isValid = LocationVerificationManager.shared.isAddressSupported(address)
        isAddressValid = isValid
        
        if isValid {
            deliveryStatus = "Delivery is available to this location! 🚀"
        } else {
            deliveryStatus = "Sorry, we currently do not deliver to this area."
        }
    }
    
    private func processApplePay() {
        ApplePayService.shared.startPayment()
    }
}

// MARK: - Apple Pay Service
class ApplePayService: NSObject, PKPaymentAuthorizationControllerDelegate {
    static let shared = ApplePayService()
    var paymentController: PKPaymentAuthorizationController?
    
    func startPayment() {
        let paymentRequest = PKPaymentRequest()
        // Note: You must replace this with your actual Merchant ID set up in Apple Developer Portal
        paymentRequest.merchantIdentifier = "merchant.com.printiuae.app"
        paymentRequest.supportedNetworks = [.visa, .masterCard, .amex, .mada]
        paymentRequest.merchantCapabilities = .capability3DS
        paymentRequest.countryCode = "AE"
        paymentRequest.currencyCode = "AED"
        
        let totalAmount = NSDecimalNumber(string: "15.00")
        paymentRequest.paymentSummaryItems = [
            PKPaymentSummaryItem(label: "Document Print & Delivery", amount: totalAmount)
        ]
        
        paymentController = PKPaymentAuthorizationController(paymentRequest: paymentRequest)
        paymentController?.delegate = self
        paymentController?.present(completion: { presented in
            if !presented {
                print("Failed to present Apple Pay controller.")
            }
        })
    }
    
    func paymentAuthorizationControllerDidFinish(_ controller: PKPaymentAuthorizationController) {
        controller.dismiss(completion: nil)
    }
    
    func paymentAuthorizationController(_ controller: PKPaymentAuthorizationController, didAuthorizePayment payment: PKPayment, handler completion: @escaping (PKPaymentAuthorizationResult) -> Void) {
        // Here you would send the payment token to your server for processing (e.g. Stripe)
        print("Payment Authorized: \(payment.token)")
        completion(PKPaymentAuthorizationResult(status: .success, errors: nil))
    }
}

// MARK: - Apple Pay Button Wrapper
struct ApplePayButton: UIViewRepresentable {
    var action: () -> Void
    
    func makeUIView(context: Context) -> PKPaymentButton {
        let button = PKPaymentButton(paymentButtonType: .checkout, paymentButtonStyle: .whiteOutline)
        button.addTarget(context.coordinator, action: #selector(Coordinator.buttonTapped), for: .touchUpInside)
        return button
    }
    
    func updateUIView(_ uiView: PKPaymentButton, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(action: action)
    }
    
    class Coordinator: NSObject {
        var action: () -> Void
        init(action: @escaping () -> Void) {
            self.action = action
        }
        @objc func buttonTapped() {
            action()
        }
    }
}
