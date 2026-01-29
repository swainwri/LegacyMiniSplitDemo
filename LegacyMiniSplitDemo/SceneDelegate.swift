//
//  SceneDelegate.swift
//  LegacyMiniSplitDemo
//
//  Created by Steve Wainwright on 29/01/2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)

        if UIDevice.current.userInterfaceIdiom == .pad {
            window.rootViewController = makePadRoot()
        }
        else {
            window.rootViewController = makePhoneRoot()
        }
        
        self.window = window
        window.makeKeyAndVisible()
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

extension SceneDelegate {
    
    func makePhoneRoot() -> UIViewController {
        let storyboard = UIStoryboard(name: "Main_iPhone", bundle: nil)
        if let nav = storyboard.instantiateViewController(identifier: "MasterNavController") as? UINavigationController {
            return nav
        }
        else {
            return WiringErrorViewController(message: "Expected initial UINavigationController in Main_iPhone storyboard")
        }
    }
    
    func makePadRoot() -> UIViewController {
        let storyboard = UIStoryboard(name: "Main_iPad", bundle: nil)
        if let split = storyboard.instantiateViewController(identifier: "LegacySplitViewController") as? LegacySplitViewController,
           let master = storyboard.instantiateViewController(identifier: "MasterViewController") as? MasterViewController,
           let detail = storyboard.instantiateViewController(identifier: "DetailViewController") as? DetailPlaceholderViewController {
            let masterNav = UINavigationController(rootViewController: master)
            let detailNav = UINavigationController(rootViewController: detail)
            
            split.masterNav = masterNav
            split.detailNav = detailNav
            return split
        }
        else {
            return WiringErrorViewController(message: "LegacySplitViewController not found")
        }
    }
}
