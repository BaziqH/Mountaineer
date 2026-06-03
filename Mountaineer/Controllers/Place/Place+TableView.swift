//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//
//MARK: - TABLE VIEW
extension PlaceVC: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        loadPlaceInfoTVuCell(indexPath)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y + maxHeight
        let newHeight = max(minHeight, maxHeight - offset)
        headerViewHeight.constant = newHeight
    }
}
//MARK: - LOAD CELLS
extension PlaceVC{
    func loadPlaceInfoTVuCell(_ indexPath: IndexPath)->UITableViewCell{
        guard let cell = placeTableView.dequeueReusableCell(withIdentifier: "PlaceInfoTVuCell") as? PlaceInfoTVuCell else { return PlaceInfoTVuCell() }
            return cell
    }
}
//MARK: - SETUP TABLE VIEW
extension PlaceVC{
    func setupTableView(){
        placeTableView.delegate = self
        placeTableView.dataSource = self
        
        placeTableView.rowHeight = UITableView.automaticDimension
        placeTableView.estimatedRowHeight = 150
        
        placeTableView.contentInsetAdjustmentBehavior = .never
        placeTableView.contentInset.top = maxHeight
        placeTableView.contentOffset = CGPoint(x: 0, y: -maxHeight)
    }
    func registerCells(){
        let placeInfoNIb = UINib(nibName: "PlaceInfoTVuCell", bundle: nil)
        placeTableView.register(placeInfoNIb, forCellReuseIdentifier: "PlaceInfoTVuCell")
    }
}
