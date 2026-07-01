import Foundation

class LocationVerificationManager {
    static let shared = LocationVerificationManager()
    
    private init() {}
    
    // Hardcoded supported areas for Printi UAE MVP
    private let supportedAreas = [
        "Dubai Marina",
        "Jumeirah Lakes Towers",
        "JLT",
        "Downtown Dubai",
        "Business Bay",
        "DIFC",
        "Palm Jumeirah",
        "Internet City",
        "Media City"
    ]
    
    /// Checks if the provided address is within the supported Printi delivery zones.
    func isAddressSupported(_ address: String) -> Bool {
        let normalizedAddress = address.lowercased()
        
        for area in supportedAreas {
            if normalizedAddress.contains(area.lowercased()) {
                return true
            }
        }
        
        return false
    }
}
