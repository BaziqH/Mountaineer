/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

//MARK: - TABLE VIEW
extension HomeVC: UITableViewDelegate, UITableViewDataSource{
    func numberOfSections(in tableView: UITableView) -> Int {
        2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            return loadSearchBarTVuCell(indexPath)
        } else {
            return loadPlacesTVuCell(indexPath)
        }
    }
}
//MARK: - LOAD CELLS
extension HomeVC{
    func loadSearchBarTVuCell(_ indexPath: IndexPath)->UITableViewCell{
        guard let cell = homeTableView.dequeueReusableCell(withIdentifier: "SearchBarTVuCell", for: indexPath) as? SearchBarTVuCell else {
            return SearchBarTVuCell()
        }
        return cell
    }
    func loadPlacesTVuCell(_ indexPath: IndexPath)->UITableViewCell{
        guard let cell = homeTableView.dequeueReusableCell(withIdentifier: "PlacesTVuCell", for: indexPath) as? PlacesTVuCell else {
            return PlacesTVuCell()
        }
        cell.selectPlace = { [weak self] in
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let vc = storyboard.instantiateViewController(withIdentifier: "PlaceVC") as? PlaceVC {
                self?.navigationController?.pushViewController(vc, animated: true)
            }
        }
        return cell
    }
}
//MARK: - SETUP TABLE VIEW
extension HomeVC{
    
    func setupTableView(){
        homeTableView.delegate = self
        homeTableView.dataSource = self
        
        homeTableView.rowHeight = UITableView.automaticDimension
        homeTableView.estimatedRowHeight = 150
    }
    //MARK: - REGISTER NIBS
    func registerNibs(){
        let searchNib = UINib(nibName: "SearchBarTVuCell", bundle: nil)
        homeTableView.register(searchNib, forCellReuseIdentifier: "SearchBarTVuCell")
        
        let placesNib = UINib(nibName: "PlacesTVuCell", bundle: nil)
        homeTableView.register(placesNib, forCellReuseIdentifier: "PlacesTVuCell")
    }
}
