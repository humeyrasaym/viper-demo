//
//  ViewController.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/15/24.
//

import UIKit
import Alamofire

class PostListViewController: UIViewController {
    
    @IBOutlet weak var mainTableView: UITableView!
    
    var presentor: ViewToPresenterProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        mainTableView.register(UITableViewCell.self, forCellReuseIdentifier: UITableViewCell.cellReuseIdentifier)
        mainTableView.delegate = self
        mainTableView.dataSource = self
        presentor?.startFetchData()
        mainTableView.reloadData()
    }
}


extension PostListViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presentor?.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell: UITableViewCell = mainTableView.dequeueReusableCell(withIdentifier: UITableViewCell.cellReuseIdentifier) as UITableViewCell? else {
            return UITableViewCell()
        }
        
        if let data = presentor?.data, data.count >= indexPath.row {
            let items = data[indexPath.row]
            cell.textLabel?.text = items.title
        }
        
        return cell
    }
}

extension PostListViewController: PresenterToViewProtocol {
    func showData() {
        mainTableView.reloadData()
    }
    
    func showError() {
        print("acim")
    }
    
    
}







