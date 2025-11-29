//
//  Alert.swift
//  GraphQLDemo
//
//  Created by Ravi Seta on 29/11/25.
//

import SwiftUI

struct AlertData: Identifiable {
    let id = UUID()
    let error: Error
    
    var title: String {
        return "Error"
    }
    
    var message: String {
        return error.localizedDescription
    }
}

extension View {
    func alert(for alertData: Binding<AlertData?>) -> some View {
        self.alert(item: alertData) { alert in
            Alert(
                title: Text(alert.title),
                message: Text(alert.message),
                dismissButton: .default(Text("OK"))
            )
        }
    }
}

