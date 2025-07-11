1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [For Collection Managers](For-Collection-Managers)

# Transferring files to the AMP Dropbox (IU only) <a id='title-text'></a> <a id='title-heading .pagetitle'></a>


Before a batch ingest can transfer the files to the database that the
workflows pulls data from, all media files need to be uploaded to the
AMP Dropbox. To do this one must have an SFTP client such as
[Cyberduck](https://cyberduck.io/) (Mac
or Windows), [Cyberduck
Portable](https://www.thumbapps.org/2016/05/Cyberduck-FTP-client-portable.html) (Mac or Windows), or
[WinSCP](https://winscp.net/eng/index.php) (Windows).

The steps illustrated below will be similar between all programs but may
appear differently depending on the client being used. For this example,
Cyberduck Portable is being used and certain keyboard shortcuts may be
slightly different depending on your chosen SFTP Client.

## Step 1: Connect to Google Drive <a id='TransferringfilestotheAMPDropbox(IUonly)-Step1:ConnecttoGoogleDrive style="text-align: center;"'></a>

After the program is installed, the first step is to connect to Google
Drive. Click the Open Connection button in the top left corner of the
program, or use the keyboard shortcut Ctrl - O. One this is clicked a
new window with a drop-down menu will appear. Select Google Drive.

![](attachments/683706283/683707211.png?effects=drop-shadow)

Connect using the your Google account information and navigate to where
the media files that will be added to the AMP Dropbox are contained.
When it asks if you will allow this key, click the Allow button.

## Step 2: Connect to liger <a id='TransferringfilestotheAMPDropbox(IUonly)-Step2:Connecttoliger style="text-align: center;"'></a>

After connecting to Google Drive, go to File → New Browser at the top
left corner of the program window or use the shortcut Ctrl - N to open a
new window for your SFTP client. From there, you will need to be sure
that your connection selection is using SFTP (SSH File Transfer
Protocol), which is selected from the drop-down menu. 

![](attachments/683706283/754517306.png)

To batch ingest files to the test server, the server connection must be
filled in as: **liger.dlib.indiana.edu**. For the production server,
this value would be **numbat.dlib.indiana.edu**. Do not worry about the
port number. After this is completed, you will need to use your Indiana
University login information in the Username and Password fields. Click
Connect and Duo Authenticate. Click the Allow button when the program
prompts you on the permissions for this key. 

## Step 3: Navigate to the Dropbox <a id='TransferringfilestotheAMPDropbox(IUonly)-Step3:NavigatetotheDropbox style="text-align: center;"'></a>

When you initially log into liger, you will be taken to your own
personal folder. In the top middle of the program window there is a
navigation bar that opens as a drop-down menu. Open this and click the
root folder which is labelled as \"/\".

![](attachments/683706283/683707220.png)

Once you have navigated to / there should be several folder options
presented. You will open the \"srv\" folder, followed by the
\"services\" folder, then the folder for the AMP installation
(\"amp_rest-test-8016\" for the test instance), then the \"data\"
folder, and finally the \"dropbox\" folder. Within the dropbox folder,
there will be files for each unit, and within each unit folder, files
for each collection. The final file path should appear as
**/srv/services/amp_rest-test-8106/data/dropbox/AMP Pilot
Unit/*CollectionFolderName***. If you accidentally open the wrong
folder, use the navigation bar to either reset your path or go up one
folder.

![](attachments/683706283/754517308.png)

From here, simply open the collection folder that you are going to be
adding files to and move on to the final step.

## Step 4: Drag and Drop <a id='TransferringfilestotheAMPDropbox(IUonly)-Step4:DragandDrop style="text-align: center;"'></a>

From here, it\'s as simple as dragging the files from the second window
that has the Google Drive folders open and moving the file over to the
window that has the collection folder in the dropbox open. Some files
may take a moment to transfer, and you may need to physically click on
the window for it to refresh and show you that the file has been placed
there. 


After transferring your files over to the Dropbox, you will be ready to
move on to [making a batch
manifest](https://wiki.dlib.indiana.edu/display/AMP/Batch-Manifest---this-is-a-work-in-progress-page) to prepare the files to be put into Galaxy.


## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif)
[SelectGoogleDrive.PNG](attachments/683706283/683707212.png)
(image/png)\
![](images/icons/bullet_blue.gif)
[SelectGoogleDriveCrop.png](attachments/683706283/683707211.png)
(image/png)\
![](images/icons/bullet_blue.gif)
[SFTPLogIn.PNG](attachments/683706283/683707221.png) (image/png)\
![](images/icons/bullet_blue.gif) [initital file
folder.PNG](attachments/683706283/683707220.png) (image/png)\
![](images/icons/bullet_blue.gif) [final file
location.PNG](attachments/683706283/683707209.png) (image/png)\
![](images/icons/bullet_blue.gif) [final file
location.PNG](attachments/683706283/683707210.png) (image/png)\
![](images/icons/bullet_blue.gif)
[image2023-6-23_12-0-44.png](attachments/683706283/754517306.png)
(image/png)\
![](images/icons/bullet_blue.gif)
[image2023-6-23_12-6-3.png](attachments/683706283/754517308.png)
(image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

