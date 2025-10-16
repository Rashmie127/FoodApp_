//
//  WebViewPage.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-22.
//

import SwiftUI
import WebKit

struct WebViewPage: UIViewRepresentable {
    let urlString: String

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.allowsBackForwardNavigationGestures = true
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        guard let url = URL(string: urlString) else { return }
        let request = URLRequest(url: url)
        webView.load(request)
    }
}
