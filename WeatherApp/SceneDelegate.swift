//
//  SceneDelegate.swift
//  WeatherApp
//
//  Created by Jahnavi K on 26/04/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = scene as? UIWindowScene else { return }
        
        let window = UIWindow(windowScene: windowScene)
        let nav = UINavigationController(rootViewController: CityListViewController())
        
        window.rootViewController = nav
        self.window = window
        window.makeKeyAndVisible()
    }
}
