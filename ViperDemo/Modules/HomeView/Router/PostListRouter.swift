//
//  PostListRouter.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/27/24.
//

import Foundation
import UIKit

class PostListRouter: PresenterToRouterProtocol {
    static func createModule() -> PostListViewController {
        let view = mainstoryboard.instantiateViewController(withIdentifier: "PostListViewController") as! PostListViewController
        
        let presenter: ViewToPresenterProtocol & InteractorToPresenterProtocol = PostListPresenter()
        let interactor: PresenterToInteractorProtocol = PostListInteractor()
        let router:PresenterToRouterProtocol = PostListRouter()
        
        view.presentor = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view
    }
    
    static var mainstoryboard: UIStoryboard{
            return UIStoryboard(name:"PostListViewController",bundle: Bundle.main)
        }
    
    
}
