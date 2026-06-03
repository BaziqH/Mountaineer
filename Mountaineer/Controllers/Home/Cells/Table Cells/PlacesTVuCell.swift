//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class PlacesTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var PlaceCollectionView: UICollectionView!
    var selectPlace: (()->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        registerNibs()
        // Initialization code
        if let layout = PlaceCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        }
    }
    
}
//MARK: - COLLECTION VIEW
extension PlacesTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        3
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadPlaceCVuCell(indexPath)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectPlace?()
    }
    
}
//MARK: - COLLECTION VIEW FLOWLAYOUT
extension PlacesTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        20
    }
}
//MARK: - LOAD CELLS
extension PlacesTVuCell{
    func loadPlaceCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = PlaceCollectionView.dequeueReusableCell(withReuseIdentifier: "PlaceCVuCell", for: indexPath) as? PlaceCVuCell else { return PlaceCVuCell() }
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension PlacesTVuCell{
    func setupCollectionView(){
        PlaceCollectionView.delegate = self
        PlaceCollectionView.dataSource = self
    }
    
    func registerNibs(){
        let placeNib = UINib(nibName: "PlaceCVuCell", bundle: nil)
        PlaceCollectionView.register(placeNib, forCellWithReuseIdentifier: "PlaceCVuCell")
    }
}
