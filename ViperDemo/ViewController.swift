//
//  ViewController.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/15/24.
//

import UIKit
import Alamofire

class ViewController: UIViewController {
    
    @IBOutlet weak var mainTableView: UITableView!
    
    var vm = ViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        mainTableView.register(UITableViewCell.self, forCellReuseIdentifier: UITableViewCell.cellReuseIdentifier)
        mainTableView.delegate = self
        mainTableView.dataSource = self
        vm.delegate = self
        vm.fetchData { [weak self] in
            self?.mainTableView.reloadData()
        }
    }
}

extension ViewController: ViewModelDelegate {
    func isLoaded() {
        
    }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.present(PostListRouter.createModule(), animated: true)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return vm.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell: UITableViewCell = mainTableView.dequeueReusableCell(withIdentifier: UITableViewCell.cellReuseIdentifier) as UITableViewCell? else {
            return UITableViewCell()
        }
        
        if let data = vm.data, data.count >= indexPath.row {
            let items = data[indexPath.row]
            cell.textLabel?.text = items.title
        }
        
        return cell
    }
}







