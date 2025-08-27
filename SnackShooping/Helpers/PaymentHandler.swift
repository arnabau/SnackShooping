//
//  PaymentHandler.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import SwiftUI
import PassKit

class PaymentHandler: NSObject {
    func startPayment(items: [Product], total: Double, completion: @escaping (Bool) -> Void) {
        let request = PKPaymentRequest()
        request.merchantIdentifier = "merchant.com.snackshooping"
        request.supportedNetworks = [.visa, .masterCard, .amex]
        request.merchantCapabilities = .threeDSecure
        request.countryCode = "US"
        request.currencyCode = "USD"
        request.paymentSummaryItems = items.map { item in
            PKPaymentSummaryItem(label: item.name, amount: NSDecimalNumber(value: item.price))
        }
        request.paymentSummaryItems.append(PKPaymentSummaryItem(label: "Total", amount: NSDecimalNumber(value: total)))
        
        let controller = PKPaymentAuthorizationViewController(paymentRequest: request)
        if let controller = controller {
            controller.delegate = self
            
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = scene.windows.first,
               let rootViewController = window.rootViewController {
                rootViewController.present(controller, animated: true, completion: nil)
            }
        } else {
            completion(false)
        }
    }
}

extension PaymentHandler: PKPaymentAuthorizationViewControllerDelegate {
    func paymentAuthorizationViewControllerDidFinish(_ controller: PKPaymentAuthorizationViewController) {
        controller.dismiss(animated: true, completion: nil)
    }
    
    func paymentAuthorizationViewController(_ controller: PKPaymentAuthorizationViewController, didAuthorizePayment payment: PKPayment, completion: @escaping (PKPaymentAuthorizationStatus) -> Void) {
        completion(.success)
    }
}
