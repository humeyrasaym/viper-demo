//
//  PostListPresenter.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/27/24.
//

import Foundation
import UIKit

class PostListPresenter: ViewToPresenterProtocol {
    
    var data: Array<JSONDatas>?
    
    var view: (any PresenterToViewProtocol)?
    
    var interactor: (any PresenterToInteractorProtocol)?
    
    var router: (any PresenterToRouterProtocol)?
    
    func startFetchData() {
        interactor?.fetchData()
    }
    
    
}

extension PostListPresenter: InteractorToPresenterProtocol {
    
    func fetchSuccess(data: Array<JSONDatas>) {
        self.data = data
        self.view?.showData()
    }
    
    func fetchFailed() {
        self.view?.showError()
    }
    
    
}
