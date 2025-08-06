import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
class LockScreen extends StatefulWidget{
  final VoidCallback onUnlocked;
  const LockScreen({required this.onUnlocked}) ;

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 50,
               child: ElevatedButton(
                  
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 33, 82, 243),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )
                  ),
                  onPressed: (){
                    widget.onUnlocked();
                  },
                  child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.perm_identity_outlined,size: 26,),
                      SizedBox(width: 4,),
                      Text("Student",style: TextStyle(fontSize: 22),),
                    ],
                  ),)
                ),),
                SizedBox(height: 16,),
                SizedBox(
                  height: 50,
                child:ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 33, 82, 243),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )
                  ),
                  onPressed: (){
                    widget.onUnlocked();
                  },
                  child: Center(
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.work_outline_outlined,size: 26,),
                      SizedBox(width: 4,),
                      Text("Recruiter",style: TextStyle(fontSize: 22),),
                    ],
                  ),)
                ),),
                SizedBox(height: 16,),
                SizedBox(
                  height: 50,
                child:ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 33, 82, 243),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )
                  ),
                  onPressed: (){
                    widget.onUnlocked();
                  },
                  child: Center(
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inventory_outlined,size: 26,),
                      SizedBox(width: 4,),
                      Text("Coordinator",style: TextStyle(fontSize: 22),),
                    ],
                  ),)
                ),),
                SizedBox(height: 16,),
                SizedBox(
                  height: 50,
                child:ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 33, 82, 243),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )
                  ),
                  onPressed: (){
                    widget.onUnlocked();
                  },
                  child: Center(
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified_outlined,size: 26,),
                      SizedBox(width: 4,),
                      Text("Verifier",style: TextStyle(fontSize: 22),),
                    ],
                  ),)
                ))
              ],
            ),
          ),
        )),
    );
  }
}

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize notifications
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  
  const InitializationSettings initializationSettings =
      InitializationSettings(android: initializationSettingsAndroid);
  
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool unlocked = false;
    void _onUnlocked() {
    setState(() {
      unlocked = true; // This will update the UI
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Placement App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: unlocked ? 
      const MainScreen() : LockScreen(onUnlocked: _onUnlocked
        
    ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; // Default Home
  
  // Track uploaded resumes
  Map<int, String> uploadedResumes = {};
  Map<int, File> resumeFiles = {};
  
  // Track signed jobs
  Map<String, bool> signedJobsMap = {};
  List<Map<String, dynamic>> signedJobs = [];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  // Track expanded companies
  Map<String, bool> expandedCompanies = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //     appBar:AppBar(
        //       title: Row(
        //         mainAxisAlignment: MainAxisAlignment.end,
        //         children: [
        //           PopupMenuButton<String>(
        // icon: const Icon(Icons.account_circle, color: Colors.white),
        // onSelected: (value) {
        //   if (value == 'logout') {
        //     // Navigate back to LockScreen
        //     Navigator.of(context).pushAndRemoveUntil(
        //       MaterialPageRoute(
        //         builder: (context) => LockScreen(
        //           onUnlocked: () {
        //             // This will be called when user logs in again
        //             setState(() {
        //               // Reset to main screen
        //             });
        //           },
        //         ),
        //       ),
        //       (route) => false, // Remove all previous routes
        //     );
        //   }
        // },
      //   itemBuilder: (BuildContext context) => [
      //     const PopupMenuItem<String>(
      //       value: 'logout',
      //       child: Row(
      //         children: [
      //           Icon(Icons.logout, color: Colors.red),
      //           SizedBox(width: 8),
      //           Text('Logout'),
      //         ],
      //       ),
      //     ),
      //   ],
      // ),
            //     ],
            //   ),
            // ),
            body: _buildBody(),
            bottomNavigationBar: Container(
        height: 60, // INCREASE HEIGHT HERE
        decoration: const BoxDecoration(
          color: Color(0xFF2C2C2C),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child:Stack(
       children:[BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF2C2C2C),
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey[400],
        elevation: 0,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home,size: 28,),label: 'Home',),
          BottomNavigationBarItem(icon: Icon(Icons.description,size: 28,),label: 'Resumes',),
          BottomNavigationBarItem(icon: Icon(Icons.work,size: 28,),label: 'Jobs',),
          BottomNavigationBarItem(icon: Icon(Icons.login,size: 28,),label: 'Walk-In',),
          BottomNavigationBarItem(icon: Icon(Icons.send,size: 28,),label: 'Applied Jobs',),
          BottomNavigationBarItem(icon: Icon(Icons.notifications,size: 28,),label: 'Blog', ),],),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 3,
            child: Row(
              children: List.generate(6, (index) {
                return Expanded(
                  child: Container(
                    height: 3,
                    color: _selectedIndex == index 
                        ? Colors.lightBlueAccent 
                        : Colors.transparent,
                  ),
                );
              }),
            ),
          ),
      ),]
    )));
  }

  Widget _buildBody() {

    // Placeholder content for other screens
    final List<String> screenTitles = [
      'Home',
      'Your Resumes',
      'Jobs',
      'Walk-In',
      'Applied Jobs',
      'Blog'
    ];
  Widget content;
    if(_selectedIndex == 1){
      content = _buildResumeScreen();
    }
    else if(_selectedIndex == 2){
      content = _buildJobsScreen();
    }
    else if(_selectedIndex == 4){
      content = _buildAppliedJobsScreen();
    }
    else if(_selectedIndex == 5){
      content = _buildBlog();
    }
    else{
    content=  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _getIconForIndex(_selectedIndex),
            size: 64,
            color: Colors.blue,
          ),
          const SizedBox(height: 16),
          Text(
            screenTitles[_selectedIndex],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  return Column(
    children: [
      Container(
        width: double.infinity,
        color: Colors.blue,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                screenTitles[_selectedIndex],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.account_circle, color: Colors.white,size: 32,),
              onSelected: (value) {
                if (value == 'logout') {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => MyApp()
                    ),
                    (route) => false,
                  );
                }
              },
               itemBuilder: (BuildContext context) => [
                const PopupMenuItem<String>(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Logout'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      Expanded(child: content),
    ],
  );
  }

  Widget _buildResumeScreen() {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Verification Notice Card
                    _buildVerificationCard(),
                    const SizedBox(height: 24),
                    
                    // Resumes Section
                    Text(
                      'Resumes (${uploadedResumes.length}/5)',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Resume Slots
                    _buildResumeSlot('Resume 1 (Short header)', uploadedResumes.containsKey(1), 1),
                    const SizedBox(height: 12),
                    _buildResumeSlot('Resume 2 (Short header)', uploadedResumes.containsKey(2), 2),
                    const SizedBox(height: 12),
                    _buildResumeSlot('Resume 3 (Short header)', uploadedResumes.containsKey(3), 3),
                    const SizedBox(height: 12),
                    _buildResumeSlot('Resume 4 (Long header)', uploadedResumes.containsKey(4), 4),
                    const SizedBox(height: 12),
                    _buildResumeSlot('Resume 5 (Long header)', uploadedResumes.containsKey(5), 5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.blue, width: 2, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resume won\'t be verified till these pointers are verified',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Include proofs/pointers for all the details included in the resume.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'It is mandatory to get each and every points, subpoints verified.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('View Pointers functionality coming soon!')),
                );
              },
              icon: const Icon(Icons.visibility, color: Colors.blue),
              label: const Text(
                'View Pointers',
                style: TextStyle(color: Colors.blue),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: Colors.blue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResumeSlot(String title, bool isFilled, int slotNumber) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isFilled ? Colors.transparent : Colors.blue,
          width: 2,
          style: isFilled ? BorderStyle.none : BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                if (!isFilled) ...[
                  const SizedBox(height: 4),
                  const Text(
                    'This slot is empty',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 4),
                  Text(
                    uploadedResumes[slotNumber] ?? 'Resume uploaded',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (isFilled) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Uploaded',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () => _showPdfViewer('Resume $slotNumber', slotNumber),
              icon: const Icon(Icons.visibility, color: Colors.blue),
            ),
            IconButton(
              onPressed: () => _downloadResume(slotNumber),
              icon: const Icon(Icons.download, color: Colors.black87),
            ),
          ] else ...[
            IconButton(
              onPressed: () => _showPdfUploader(slotNumber),
              icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
            ),
          ],
        ],
      ),
    );
  }

  void _showPdfViewer(String resumeName, int slotNumber) {
    if (!resumeFiles.containsKey(slotNumber)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No PDF file found!')),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.8,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Header with close button
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '$resumeName PDF',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                // PDF Viewer
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    child: PDFView(
                      filePath: resumeFiles[slotNumber]!.path,
                      enableSwipe: true,
                      swipeHorizontal: false,
                      autoSpacing: true,
                      pageFling: true,
                      pageSnap: true,
                      defaultPage: 0,
                      fitPolicy: FitPolicy.BOTH,
                      preventLinkNavigation: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPdfUploader(int slotNumber) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null) {
        File file = File(result.files.single.path!);
        setState(() {
          uploadedResumes[slotNumber] = result.files.single.name;
          resumeFiles[slotNumber] = file;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Resume $slotNumber uploaded successfully!')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error uploading file: $e')),
      );
    }
  }

  void _downloadResume(int slotNumber) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Downloading Resume $slotNumber...')),
    );
    // NEEDTO: Implement actual download functionality
  }

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
        return Icons.description;
      case 2:
        return Icons.work;
      case 3:
        return Icons.login;
      case 4:
        return Icons.send;
      case 5:
        return Icons.notifications;
      default:
        return Icons.home;
    }
  }

  Widget _buildJobsScreen() {
    return Container(
      color: Colors.grey[100],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Job Statistics
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '3',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[600],
                          ),
                        ),
                        const Text('Active Jobs', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '3',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[600],
                          ),
                        ),
                        const Text('Active Companies', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: '→ Search by company',
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Company Cards
            _buildCompanyCard(
              'Company 1',
              '1',
              'Project Intern',
              'IT/Software',
              '1LPM',
              'Aug 5, 2025 | 6:00 PM',
              signedJobsMap['Company 1-1']??false,
              expandedCompanies['Company 1'] ?? false,
            ),
            const SizedBox(height: 16),
            _buildCompanyCard(
              'Blah Coorp',
              '4',
              'Engineering Intern',
              'IT/Software',
              '80KPM',
              'Aug 5, 2025 | 5:00 PM',
              signedJobsMap['Blah Coorp-4'] ??  false,
              expandedCompanies['Blah Coorp'] ?? false,
            ),
            const SizedBox(height: 16),
            _buildCompanyCard(
              'Express Sentiary',
              '7',
              'Quantitative Researchers',
              'Finance',
              '1.4LPM',
              'Aug 5, 2025 | 4:00 PM',
              signedJobsMap['Express Sentiary-7'] ?? false,
              expandedCompanies['Express Sentiary'] ?? false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyCard(String company, String jobCode, String title, String location, String salary, String deadline, bool isSigned, bool isExpanded) {
  bool isEligible = true;
  String eligibilityText = 'Eligible';
  Color eligibilityColor = Colors.green;
  String ineligibilityReason = '';

  // Check eligibility based on company
  if (company == 'Blah Coorp') {
    isEligible = false;
    eligibilityText = 'Ineligible';
    eligibilityColor = Colors.orange;
    ineligibilityReason = '(CPI Criteria > 8.5)';
  } else if (company == 'Express Sentiary') {
    isEligible = false;
    eligibilityText = 'Ineligible';
    eligibilityColor = Colors.orange;
    ineligibilityReason = '(NA for your Department)';
  }

  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey[300]!),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          spreadRadius: 1,
          blurRadius: 3,
          offset: const Offset(0, 1),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        company,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: eligibilityColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    eligibilityText,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (ineligibilityReason.isNotEmpty)
                  Expanded(
                    child: Text(
                      ineligibilityReason,
                      style: const TextStyle(color: Colors.orange, fontSize: 12),
                    ),
                  ),
                const Spacer(),
                ElevatedButton(
                  onPressed: isEligible ? () {
                    _toggleJobSign(company, jobCode, title);
                  } : null, // Disable button if not eligible
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSigned ? Colors.red : Colors.blue,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.withOpacity(0.3),
                    disabledForegroundColor: Colors.grey,
                  ),
                  child: Text(isSigned ? 'Unsign' : 'Sign In'),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    setState(() {
                      expandedCompanies[company] = !(expandedCompanies[company] ?? false);
                    });
                  },
                  icon: Icon(
                    expandedCompanies[company] ?? false
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ),
              ],
            ),
          ],
        ),
        if (expandedCompanies[company] ?? false) ...[
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Sector:', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(location),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Salary:', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(salary),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Deadline:', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(deadline),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ],
    ),
  );
}

  Widget _buildAppliedJobsScreen() {
    return Container(
      color: Colors.grey[100],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text('Total number of jobs signed'),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${signedJobs.length}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const Text('Eligible jobs signed'),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${signedJobs.length}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const Text('Bonus jobs signed'),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            '0',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Eligible jobs section
            const Text(
              'Eligible jobs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            
            // Search bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Jobs table
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: signedJobs.map((job) => _buildJobTableRow(job)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobTableRow(Map<String, dynamic> job) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
      child:Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(job['company']),
          ),
          SizedBox(
            width: 60,
            child: Text(job['jobCode']),
          ),
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    job['title'],
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),
                const Icon(Icons.open_in_new, size: 16, color: Colors.blue),
              ],
            ),
          ),
          SizedBox(
            width: 120,
            child: Text(job['signingDate']),
          ),
          SizedBox(
            width: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Applied'),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        color: Colors.grey[300],
                      ),
                    ),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        color: Colors.grey[300],
                      ),
                    ),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            width: 80,
            child: Row(
              children: [
                Text(job['resumeCount']),
                const SizedBox(width: 8),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: job['hasActions'] ? Colors.pink : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.square,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }

  void _toggleJobSign(String company, String jobCode, String title) {
    setState(() {
      String jobKey = '$company-$jobCode';
      
      if (signedJobsMap[jobKey] == true) {
        // Unsign the job
        signedJobsMap[jobKey] = false;
        signedJobs.removeWhere((job) => job['company'] == company && job['jobCode'] == jobCode);
      } else {
        // Sign the job
        signedJobsMap[jobKey] = true;
        signedJobs.add({
          'company': company,
          'title': title,
          'jobCode': jobCode,
          'signingDate': '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}, ${DateTime.now().year} | ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')} ${DateTime.now().hour >= 12 ? 'PM' : 'AM'}',
          'resumeCount': '1',
          'hasActions': true,
        });
      }
    });
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
  Widget _buildBlog(){
    return Stack(
      children: [
        
        Positioned.fill(child:
        Opacity(opacity: 0.4,child:  
        Image.asset('assets/main-modified.jpg',fit: BoxFit.cover),),),

    SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildBlogCard(title: 'Internship Blog', color: Colors.amber.withOpacity(0.6), buttonColor: const Color.fromARGB(255, 33, 82, 243), onLogin: (){}),
          buildBlogCard(title: 'Placement Blog', color: Colors.green.withOpacity(0.6), buttonColor:Colors.red, onLogin: (){}),        
          buildBlogCard(title: 'Phd Placement Blog', color: Colors.pinkAccent.withOpacity(0.6), buttonColor:Colors.yellow, onLogin: (){}),            
        ],
      ),
    )]);
  }
// Widget onLogin(){
//   return SnackBar(content: Text("Coming soon beach"),elevation: 0,);
// }

  Widget buildBlogCard({
  required String title,
  required Color color,
  required Color buttonColor,
  required VoidCallback onLogin,
}) {
  return Container(
    width: double.infinity,
    height: 220,
    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16),
    ),
    alignment: Alignment.center,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 24),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: Colors.white,
            shape: StadiumBorder(),
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => BlogDetailScreen(blogType: title.replaceAll('Blog', ''))));
          },
          child: Text('Login', style: TextStyle(fontSize: 18)),
        ),
      ],
    ),
  );
}
}

Future<void> showNotification(String title, String body) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    'blog_following',
    'Blog Following',
    channelDescription: 'Notifications for blog following',
    importance: Importance.max,
    priority: Priority.high,
    showWhen: false,
  );
  
  const NotificationDetails platformChannelSpecifics =
      NotificationDetails(android: androidPlatformChannelSpecifics);
  
  await flutterLocalNotificationsPlugin.show(
    0, // notification id
    title,
    body,
    platformChannelSpecifics,
  );
}

class BlogDetailScreen extends StatefulWidget {
  final String blogType; // "Internship", "Placement", or "PhD Placement"
  
  const BlogDetailScreen({required this.blogType});
  
  @override
  State<BlogDetailScreen> createState() => _BlogDetailScreenState();
}

class _BlogDetailScreenState extends State<BlogDetailScreen> {
  bool isFollowing = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('${widget.blogType} Blog'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Search functionality
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildBlogCard(
              'Company 1 [Test]',
              'Wed, Aug 6, 22:16:37',
              'Updated Shortlist: Shortlist',
            ),
            SizedBox(height: 16),
            _buildBlogCard(
              'Blah Construct [GD]',
              'Wed, Aug 6, 14:25:59',
              'GD Shortlist: Shortlist\nTest Instructions: Instructions\n\nDate: **6th August, 2025**\nGD Timing: **9:00 PM to 10:00 PM**\nReporting time: **8:45 PM**\nMode: **Offline**\n\n**Note:** Please go through the GD Instructions very carefully. Bring your ID cards along for attendance.',
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.blue,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                // Menu functionality
              },
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isFollowing ? Colors.grey : Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                setState(() {
                  isFollowing = !isFollowing;
                });
                showNotification("Blog Following", isFollowing ? 'You are following ${widget.blogType} Blog' : 'You have unfollowed ${widget.blogType} Blog');
                // Show notification
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isFollowing 
                        ? 'Following ${widget.blogType} Blog' 
                        : 'Unfollowed ${widget.blogType} Blog'
                    ),
                    backgroundColor: isFollowing ? Colors.green : Colors.orange,
                  ),
                );
              },
              child: Text(
                isFollowing ? 'Following' : 'Follow',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildBlogCard(String title, String timestamp, String content) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Icon(Icons.open_in_new, size: 16, color: Colors.grey),
            ],
          ),
          SizedBox(height: 8),
          Text(
            timestamp,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}