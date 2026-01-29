import UIKit


final class MasterViewController: UIViewController {
    
    enum Destination {
        case detailA
        case detailB
    }
    
    @IBOutlet weak var tableView: UITableView?

    var detailNav: UINavigationController? {
        return LegacySplitViewController.current?.detailNav
    }
    
    private let items = ["Show Detail A", "Show Detail B"]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Master"
    }

    
}

// MARK: - Navigation

extension MasterViewController {
    
    
    func navigate(to destination: Destination) {
        let vc = makeViewController(for: destination)
        showDestination(vc)
    }
    
    private func makeViewController(for destination: Destination) -> UIViewController {
        let vc: UIViewController
        switch destination {
            case .detailA:
                vc = DetailAViewController()

            case .detailB:
                vc = DetailBViewController()
        }
        return vc
    }
    
    private func showDestination(_ vc: UIViewController) {
        tableView?.deselectRow(at: tableView?.indexPathForSelectedRow ?? IndexPath(row: 0, section: 0), animated: false)
        if UIDevice.current.userInterfaceIdiom == .pad {
            if let detailNav {
                detailNav.setViewControllers([vc], animated: false)
            }
            else {
                let errorVC = WiringErrorViewController(message: "iPad expected detailNav, but it is nil")
                navigationController?.pushViewController(errorVC, animated: true)
            }
        }
        else {
            if let nav = self.navigationController {
                nav.pushViewController(vc, animated: true)
            }
            else {
                let errorVC = WiringErrorViewController(message: "iPhone expected navigationController, but it is nil")
                present(errorVC, animated: true)
            }
        }
    }
    
    
}

extension MasterViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "ReuseCell")
        cell.textLabel?.text = items[indexPath.row]
        return cell
    }
    
}

extension MasterViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        navigate(to: indexPath.row == 0 ? .detailA : .detailB)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let cellBackgroundColor = UIColor(red: 0.69, green: 0.769, blue: 0.871, alpha: 1.0)
        cell.backgroundColor = cellBackgroundColor
        cell.accessoryView?.backgroundColor = cellBackgroundColor
    }
}
