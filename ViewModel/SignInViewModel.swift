//
//  SignInViewModel.swift
//  Movies_Team11_Morning
//
//  Created by dana on 16/07/1447 AH.
//

import Foundation
import Combine

final class SignInViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isPasswordVisible: Bool = false

    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil

    func signIn() {
        errorMessage = nil

        let e = email.trimmingCharacters(in: .whitespacesAndNewlines)
        if e.isEmpty || password.isEmpty {
            errorMessage = "Please enter email and password."
            return
        }

        
        // حالياً ما فيه محاكاة ولا تحقق يدوي
        print("Ready for API sign in:", e)
    }
}
