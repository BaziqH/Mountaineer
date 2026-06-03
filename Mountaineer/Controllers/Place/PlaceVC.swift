//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class PlaceVC: UIViewController {
//MARK: - OUTLETS
    @IBOutlet weak var placeTableView: UITableView!
    @IBOutlet weak var headerViewHeight: NSLayoutConstraint!
    
    //MARK: - VARIABLES
    //Variables for scroll controll on image
    var maxHeight: CGFloat = 460
    var minHeight: CGFloat = 220
    //MARK: - VIEW CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        registerCells()
    }
    //MARK: - LAYOUT SUBVIEWS
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        placeTableView.contentInset.top = maxHeight
    }
    //MARK: - ACTION
    @IBAction func backTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
