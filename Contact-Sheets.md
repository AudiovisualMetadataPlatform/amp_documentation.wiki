1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [For Collection Managers](For-Collection-Managers)
4.  [MGMs (Metadata Generation Mechanisms)](MGMs-Metadata-Generation-Mechanisms)

# Contact Sheets <a id='title-text'></a> <a id='title-heading .pagetitle'></a>


-   [Inputs](#ContactSheets-Inputs)
-   [Output Formats](#ContactSheets-OutputFormats)
-   [Use Cases and Example
    Workflows](#ContactSheets-UseCasesandExampleWorkflows)

The Contact Sheet MGMs are python based tools that take in a video and
create a PNG image of contact sheet containing thumbnails of the frames
from the video. There are the following types of Contact Sheets
depending on how frames are extracted:

-   Contact Sheet by Frame
-   Contact Sheet by Face
-   Contact Sheet by Shot
-   Contact Sheet by VOCR

## **Inputs** <a id='ContactSheets-Inputs'></a>

-   **input_video**: Video input file, **required for all Contact
    Sheets**
-   **amp_shots**: AMP Shot JSON to create frames from, **required for
    Contact Sheet by Shot**
-   **amp_faces**: AMP Facial Recognition JSON to create frames
    from, **required for Contact Sheet by Face**

## **Output Formats** <a id='ContactSheets-OutputFormats'></a>

-   **contact_sheet**: Image file (PNG) containing the thumbnails of
    extracted frames from the video

## **MGMs in AMP** ##

The MGMs can be invoked from Galaxy UI as other tools. Users needs to
supply the input video file plus some AMP JSON result files or frame
interval/quantity information  (depending on the contact sheet type).

#### Contact Sheet by Frame <a id='ContactSheets-ContactSheetbyFrame'></a>

-   based on frame interval or quantity, depending on which parameter is
    supplied;
-   if both parameters are specified, then the total number of frames
    will be the lesser of video_length divided by frame_interval and
    frame_quantity

Parameters: 

-   **frame_interval**: Interval in seconds between frames. **either the
    frame interval or quantity must be supplied** **for Contact Sheet by
    Frame, default 0 means not supplied**
-   **frame_quantity**: Total number of frames to extract, **either the
    frame interval or quantity must be supplied for Contact Sheet by
    Frame, default 0 means not supplied**
-   **columns**:  Number of thumbnail columns of per row, **optional,
    default is 4**
-   **width**: Width of thumbnail image, optional, **optional, default
    is 300**
-   **margin**: Margin around each thumbnail, optional, **optional,
    default is 10**
-   **padding**:  Padding around each thumbnail, optional, **optional,
    default is 3**

#### Contct Sheet by Face <a id='ContactSheets-ContctSheetbyFace'></a>

-   based on Face Recognition
-   See [Facial
    Recognition](Facial-Recognition) 

#### Contact Sheet by Shot <a id='ContactSheets-ContactSheetbyShot'></a>

-   based on shot detection

<!-- -->

-   See [Shot
    Detection](Shot-Detection) 

#### Contact Sheet by VOCR <a id='ContactSheets-ContactSheetbyVOCR'></a>

-    based on [video
    OCR](Video-Optical-Character-Recognition---VOCR)

## **Use Cases and Example Workflows** <a id='ContactSheets-UseCasesandExampleWorkflows'></a>

**Use case 1: Copyright review**

A rights specialist is reviewing a collection of videos that the archive
would like to put online. The archive has the rights to the videos, but
the specialist needs to check for any rights-protected content within
the video, such as art on walls or performers who might have performance
rights. The specialist could review the videos more efficiently if they
could skim through a contact sheet of thumbnails showing all of the
content within view of each shot instead of scrubbing through the entire
video. They send each video through a shot detection MGM, which detects
the shots and outputs a contact sheet for each video showing a thumbnail
for each shot along with timecodes, in case the specialist needs to
reference the video.

![](attachments/731710135/735117782.png)


-   In this example, the rights specialist is using Azure for shot
    detection. Because Azure rolls all of its video tools into one
    service, the rights specialist must add the **Azure Video
    Indexer** step first and then add **Azure Shot Detection** to
    convert the shot transition data from **Azure Video Indexer** into
    AMP JSON for further conversion. The Azure Artifact OCR JSON box is
    unchecked because we do not need the additional VOCR file produced
    by Azure for this workflow.
-   The **Contact Sheet by Shot** step converts the shots in the AMP
    JSON format into contact sheet images.


**Use Case #2: Contact Sheet by Frame**

A collection manager is processing a new collection which includes 3
boxes of unreviewed U-matic tapes. The tapes have been digitized and the
CM needs to review and process the digital files. Based on their
knowledge of the collection, they suspect that the tapes contain a lot
of gaps and unused portions. They would like to be able to efficiently
review the tapes' content without having to scrub empty tape, so they
would like to review contact sheets that show individual shots. They
send the files through shot detection, which detects these empty
segments of video as their own thumbnails and includes the timecodes, so
that the CM can easily skip over these segments and even cut them out
for access copies.

![](attachments/731710135/735118542.png)
 




## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif) [Contact
Sheet.png](attachments/731710135/734004517.png) (image/png)\
![](images/icons/bullet_blue.gif) [Contact
sheet_Workflow.png](attachments/731710135/735117782.png) (image/png)\
![](images/icons/bullet_blue.gif)
[ContactSheet_case.png](attachments/731710135/735118542.png)
(image/png)\
![](images/icons/bullet_blue.gif)
[ContactSheetCase2.png](attachments/731710135/735118543.png)
(image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

