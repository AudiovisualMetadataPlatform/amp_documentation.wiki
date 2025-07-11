1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [AMP User Guide & Glossary](AMP-User-Guide-and-Glossary)
4.  [AMP User Guide](AMP-User-Guide)

# Uploading Files via Batch Ingest <a id='title-text'></a> <a id='title-heading .pagetitle'></a>



![](attachments/683706308/683706988.png)

The Batch Ingest feature is how files are uploaded to AMP. To use the
Batch Ingest, you will need to create a batch manifest in CSV format,
and then upload it to AMP on the Batch Ingest page. All the files in the
batch manifest first need to be uploaded to their respective
collection\'s subfolder in the dropbox via an SFTP client; the Batch
Ingest will fail if a file is not found in the expected dropbox
subfolder. Detailed instructions for how to upload files to a dropbox
using a tool like Cyberduck or WinSCP can be
found [here](Transferring-files-to-the-AMP-Dropbox){rel="nofollow"}.
It is highly recommended that users use Cyberduck, as it has built-in
integration with Google Drive.

Batch manifests must conform to a specific format for the batch to be
properly ingested. The following are the column names required for a
batch manifest. All columns up to *Content File Description* need to
exist in the spreadsheet even though a value for the column may be
optional:

## Format <a id='UploadingFilesviaBatchIngest-Format'></a>

### Collection name (required) <a id='UploadingFilesviaBatchIngest-Collectionname(required)'></a>

The collection must already exist in AMP, and collection names must
match exactly. The name of the collection is used to determine:

-   which collection dropbox holds the media files to be uploaded
-   to which collection in AMP the information in that line refers.

Collection names cannot be changed by end users; however, they are able
to be changed by AMPPD staff.

### External Source (may be left blank but is strongly recommended if using External Item ID) <a id='UploadingFilesviaBatchIngest-ExternalSource(maybeleftblankbutisstronglyrecommendedifusingExternalItemID)'></a>

This value may be left blank. It is used to tell AMP the source system
of the item. This information is added by AMP in the bag it provides
with AMP-generated metadata for target systems to consume. If External
Item ID is being used, it is strongly recommended to provide an item\'s
External Source, as it allows items in the same collection from multiple
sources to have the same External Item ID. 

### External Item ID (may be left blank but is recommended) <a id='UploadingFilesviaBatchIngest-ExternalItemID(maybeleftblankbutisrecommended)'></a>

This value may be left blank, although it is recommended. When provided,
it is used as the unique identifier of the item during the batch ingest
process (if not, Item Title is the unique identifier). This allows items
within the same collection to have the same Title (this is a relatively
common occurrence, at least in some of the pilot collections).

### Item Title (required) <a id='UploadingFilesviaBatchIngest-ItemTitle(required)'></a>

The bibliographic title of the item. If the External Item ID is not
provided, the value provided serves as the unique identifier for an item
in a collection; in this case, one cannot have multiple items with the
same title within a collection. If there are multiple rows in the batch
manifest CSV with the same title, they will be merged into a single item
with multiple primary files.

### Item Description (may be left blank) <a id='UploadingFilesviaBatchIngest-ItemDescription(maybeleftblank)'></a>

When provided, this value will be displayed as the item description in
AMP.

### Primary File (required) <a id='UploadingFilesviaBatchIngest-PrimaryFile(required)'></a>

This is the file name of the media file that has been placed in the
Dropbox for ingestion. The uniqueness of a content file is the
combination of Collection, Item/External ID, and Content File Label.
File names are unique within an item, but not necessarily across items
(that is, two distinct items can have the same content filename).

[*Warning*]: if a batch manifest includes two lines with the
same value in the Content File column for different items in the same
collection, the validation step will let it pass, but the ingestion
process will have a runtime error because in the dropbox there can only
be one copy of a file with that name. To resolve this conflict, ingest
the content files with conflicting names using separate batches.

### Primary File Label (required) <a id='UploadingFilesviaBatchIngest-PrimaryFileLabel(required)'></a>

Users must provide a label (or title) for the file. That label will be
used to uniquely identify the file within this item. In other words, one
cannot have multiple content files with the same label if they are
associated with the same item within the same collection. 

### Primary File Description (required; may be left blank) <a id='UploadingFilesviaBatchIngest-PrimaryFileDescription(required;maybeleftblank)'></a>

This field may be left blank. When provided, it will be displayed as the
file description in AMP.

## [Note: supplemental files currently cannot be uploaded via Batch Ingest because now the Suppl File Category is required and the batch ingest process cannot handle it.] <a id='UploadingFilesviaBatchIngest-Note:supplementalfilescurrentlycannotbeuploadedviaBatchIngestbecausenowtheSupplFileCategoryisrequiredandthebatchingestprocesscannothandleit.'></a>

## [Use the User Interface to upload your supplemental files.] <a id='UploadingFilesviaBatchIngest-UsetheUserInterfacetouploadyoursupplementalfiles.'></a>

### Supplemental File fields <a id='UploadingFilesviaBatchIngest-SupplementalFilefields'></a>

*Multiple supplemental files can be specified per line*. For each
supplemental file, you need four fields:

-   **Supplemental File Type** - The user must specify if they want to
    place the file at the Collection, Item, or Content File level
-   **Supplemental File** - the filename of the binary file (which needs
    to be found in the same Dropbox as the media files)
-   **Supplemental File Label**- the user must provide a label (or
    title) for the supplemental file. That label will be used to
    uniquely identify the file in association with the item. One cannot
    have multiple supplementary files with the same name associated with
    the same item within the same collection.

If adding a supplemental file at the Content File level and the content
file itself has already been ingested, omit the content file name as the
content file label will be used to identify the correct content file.

## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif) [batch
ingest.png](attachments/683706308/683706988.png) (image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

