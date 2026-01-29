//
//  LegacySplitViewController.swift
//  AdvanceMPCAndSwift6
//
//  Created by Steve Wainwright on 28/01/2026.
//
import UIKit

@MainActor
final class LegacySplitViewController: UIViewController {
    
    @IBOutlet weak var masterContainer: UIView?
    @IBOutlet weak var detailContainer: UIView?

    var masterNav: UINavigationController?
    var detailNav: UINavigationController?
    
    weak static var current: LegacySplitViewController?

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Capture embedded navigation controllers
        for child in children {
            guard let nav = child as? UINavigationController else { continue }

            if let masterContainer, nav.view.isDescendant(of: masterContainer) {
                masterNav = nav
            }
            else if let detailContainer, nav.view.isDescendant(of: detailContainer) {
                detailNav = nav
            }
        }
        Self.current = self
    }
    
}
