class AppStrings {
  AppStrings._();

  static const String appName = 'WasteClass';
  static const String tagline = 'Smart Waste Classification';

  static const String takePhoto = 'Take Photo';
  static const String selectFromGallery = 'Select from Gallery';
  static const String recentAnalysis = 'Recent Analysis';
  static const String viewAll = 'View All';
  static const String noHistory = 'No analysis history yet';
  static const String startAnalyzing = 'Start by taking or selecting a photo';

  static const String analyzing = 'Analyzing waste...';
  static const String processingImage = 'Processing your image with AI';

  static const String result = 'Result';
  static const String confidence = 'Confidence';
  static const String recyclingInfo = 'Recycling Info';
  static const String analyzeAnother = 'Analyze Another';
  static const String saveResult = 'Save Result';

  static const String history = 'History';
  static const String clearHistory = 'Clear History';
  static const String noHistoryTitle = 'No History Yet';
  static const String noHistorySubtitle = 'Your analyzed waste items will appear here';

  static const String errorTitle = 'Analysis Failed';
  static const String errorNetwork = 'Network error. Please check your connection.';
  static const String errorServer = 'Server error. Please try again later.';
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNoImage = 'No image selected.';

  static const String glass = 'Glass';
  static const String plastic = 'Plastic';
  static const String organic = 'Organic';
  static const String metal = 'Metal';
  static const String paper = 'Paper';
  static const String trash = 'Trash';

  static const String permissionCamera = 'Camera permission is required to take photos.';
  static const String permissionGallery = 'Gallery permission is required to select photos.';

  static const String baseUrl = 'http://10.0.2.2:8000';
  static const String analyzeEndpoint = '/analyze';
}
