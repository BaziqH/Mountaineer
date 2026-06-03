//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class PlaceInfoTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    
    //MARK: - VARIABLES
    var backTap: (()->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
//    @IBAction func backTapped(_ sender: Any) {
//        backTap?()
//    }
}
