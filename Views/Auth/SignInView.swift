//
//  SignInView.swift
//  Movies_Team11_Morning
//
//  Created by dana on 16/07/1447 AH.
//

import SwiftUI
import UIKit

struct SignInView: View {
    @StateObject private var vm = SignInViewModel()
    @FocusState private var focusedField: Field?

    private enum Field {
        case email
        case password
    }

    var body: some View {
        ZStack {
            // Background img
            GeometryReader { geo in
                ZStack(alignment: .top) {
                    Color("BGlayer")
                        .ignoresSafeArea()

                    Image("SignInBg")
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .offset(y: UI.bgTopOffset)
                        .clipped()
                        .ignoresSafeArea()
                }
            }
            .ignoresSafeArea()

            // BG layer
            GeometryReader { geo in
                LinearGradient(
                    stops: [
                        .init(color: Color("BGlayer").opacity(0.10), location: 0.00),
                        .init(color: Color("BGlayer").opacity(0.35), location: 0.35),
                        .init(color: Color("BGlayer").opacity(0.90), location: 0.70),
                        .init(color: Color("BGlayer").opacity(1.50), location: 0.80),
                        .init(color: Color("BGlayer").opacity(2.00), location: 1.00)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(width: geo.size.width, height: UI.bgLayerHeight)
                .offset(y: UI.bgLayerTopOffset)
                .clipped()
                .ignoresSafeArea()
            }
            .ignoresSafeArea()

            content
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 12) {
            Spacer()

            Text("Sign in")
                .font(.system(size: UI.titleSize, weight: .bold))
                .foregroundStyle(.white)

            Text("You'll find what you're looking for in the\nocean of movies")
                .font(.system(size: UI.subtitleSize))
                .foregroundStyle(.white.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)

            VStack(alignment: .leading, spacing: 12) {
                Text("Email")
                    .font(.system(size: UI.labelSize, weight: .medium))
                    .foregroundStyle(.white.opacity(0.7))

                AppTextField(
                    text: $vm.email,
                    placeholder: "Enter your email",
                    keyboard: .emailAddress,
                    isFocused: focusedField == .email
                )
                .focused($focusedField, equals: .email)

                Text("Password")
                    .font(.system(size: UI.labelSize, weight: .medium))
                    .foregroundStyle(.white.opacity(0.7))

                AppPasswordField(
                    text: $vm.password,
                    placeholder: "Enter your password",
                    isVisible: $vm.isPasswordVisible,
                    isFocused: focusedField == .password
                )
                .focused($focusedField, equals: .password)
            }
            .padding(.top, 10)

            Button {
                vm.signIn()
            } label: {
                Text("Sign in")
                    .font(.system(size: UI.buttonTextSize, weight: .semibold))
                    .foregroundStyle(.black)
                    .frame(width: UI.buttonWidth, height: UI.buttonHeightFigma)
                    .background(Color("GrayColor"))
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: UI.buttonCornerRadius,
                            style: .continuous
                        )
                    )
            }
            .padding(.top, 18)

            if let err = vm.errorMessage {
                Text(err)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.red.opacity(0.9))
                    .padding(.top, 6)
            }

            Spacer().frame(height: 26)
        }
        .padding(.horizontal, UI.sidePadding)
    }
}

// UI Constants
private enum UI {
    static let sidePadding: CGFloat = 20
    static let titleSize: CGFloat = 44
    static let subtitleSize: CGFloat = 18
    static let labelSize: CGFloat = 16

    static let fieldBg: Color = Color("FieldsColor")
    static let bgTopOffset: CGFloat = -150

    static let bgLayerHeight: CGFloat = 998
    static let bgLayerTopOffset: CGFloat = -154

    static let fieldWidth: CGFloat = 358
    static let fieldHeightFigma: CGFloat = 44
    static let fieldCornerRadius: CGFloat = 8

    static let buttonWidth: CGFloat = 358
    static let buttonHeightFigma: CGFloat = 44
    static let buttonCornerRadius: CGFloat = 8

    static let buttonTextSize: CGFloat = 20

    static let focusColor: Color = Color("PrimaryColor")
    static let focusBorderWidth: CGFloat = 1.5

    static let placeholderUIColor: UIColor = UIColor(Color("LabelColor"))
}

// Components
private struct AppTextField: View {
    @Binding var text: String
    let placeholder: String
    var keyboard: UIKeyboardType = .default

    let isFocused: Bool
    private var showPrimaryBorder: Bool { isFocused || !text.isEmpty }

    private var borderColor: Color {
        showPrimaryBorder ? UI.focusColor : .clear
    }

    private var borderWidth: CGFloat {
        showPrimaryBorder ? UI.focusBorderWidth : 0
    }

    var body: some View {
        TextField(
            "",
            text: $text,
            prompt: Text(isFocused ? "" : placeholder)
                .foregroundStyle(Color("LabelColor"))
        )
        .keyboardType(keyboard)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled(true)
        .foregroundStyle(.white)
        .accentColor(UI.focusColor)
        .padding(.horizontal, 16)
        .frame(width: UI.fieldWidth, height: UI.fieldHeightFigma)
        .background(UI.fieldBg)
        .clipShape(
            RoundedRectangle(
                cornerRadius: UI.fieldCornerRadius,
                style: .continuous
            )
        )
        .overlay {
            RoundedRectangle(
                cornerRadius: UI.fieldCornerRadius,
                style: .continuous
            )
            .stroke(borderColor, lineWidth: borderWidth)
        }
    }
}

private struct AppPasswordField: View {
    @Binding var text: String
    let placeholder: String
    @Binding var isVisible: Bool

    let isFocused: Bool
    private var showPrimaryBorder: Bool { isFocused || !text.isEmpty }

    private var borderColor: Color {
        showPrimaryBorder ? UI.focusColor : .clear
    }

    private var borderWidth: CGFloat {
        showPrimaryBorder ? UI.focusBorderWidth : 0
    }

    var body: some View {
        HStack(spacing: 10) {
            Group {
                if isVisible {
                    TextField(
                        "",
                        text: $text,
                        prompt: Text(isFocused ? "" : placeholder)
                            .foregroundStyle(Color("LabelColor"))
                    )
                } else {
                    AsteriskSecureField(
                        text: $text,
                        placeholder: isFocused ? "" : placeholder
                    )
                }
            }
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled(true)
            .foregroundStyle(.white)
            .accentColor(UI.focusColor)

            Spacer(minLength: 0)

            Button {
                isVisible.toggle()
            } label: {
                Image(systemName: isVisible ? "eye.slash" : "eye")
                    .foregroundStyle(.white.opacity(0.75))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .frame(width: UI.fieldWidth, height: UI.fieldHeightFigma)
        .background(UI.fieldBg)
        .clipShape(
            RoundedRectangle(
                cornerRadius: UI.fieldCornerRadius,
                style: .continuous
            )
        )
        .overlay {
            RoundedRectangle(
                cornerRadius: UI.fieldCornerRadius,
                style: .continuous
            )
            .stroke(borderColor, lineWidth: borderWidth)
        }
    }
}

/// UIKit TextField يكتب فعلياً في `text` لكن يعرض **** بدل الدوتز
private struct AsteriskSecureField: UIViewRepresentable {
    @Binding var text: String
    let placeholder: String

    func makeUIView(context: Context) -> UITextField {
        let tf = UITextField()
        tf.delegate = context.coordinator
        tf.textColor = .clear
        tf.tintColor = UIColor(Color("PrimaryColor"))
        tf.autocorrectionType = .no
        tf.autocapitalizationType = .none

        tf.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: UI.placeholderUIColor]
        )

        let label = UILabel()
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 17)
        label.tag = 999
        tf.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: tf.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: tf.trailingAnchor),
            label.topAnchor.constraint(equalTo: tf.topAnchor),
            label.bottomAnchor.constraint(equalTo: tf.bottomAnchor)
        ])

        updateMaskedText(in: tf)
        return tf
    }

    func updateUIView(_ uiView: UITextField, context: Context) {
        uiView.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: UI.placeholderUIColor]
        )

        updateMaskedText(in: uiView)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    private func updateMaskedText(in tf: UITextField) {
        if let label = tf.viewWithTag(999) as? UILabel {
            label.text = String(repeating: "*", count: text.count)
        }
        tf.text = ""
    }

    final class Coordinator: NSObject, UITextFieldDelegate {
        private let parent: AsteriskSecureField

        init(_ parent: AsteriskSecureField) {
            self.parent = parent
        }

        func textField(_ textField: UITextField,
                       shouldChangeCharactersIn range: NSRange,
                       replacementString string: String) -> Bool {

            if string.isEmpty {
                if !parent.text.isEmpty {
                    parent.text.removeLast()
                }
                parent.updateMaskedText(in: textField)
                return false
            }

            parent.text.append(string)
            parent.updateMaskedText(in: textField)
            return false
        }
    }
}

#Preview {
    SignInView()
}
