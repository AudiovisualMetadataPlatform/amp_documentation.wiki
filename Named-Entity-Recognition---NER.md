1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [For Collection Managers](For-Collection-Managers)
4.  [MGMs (Metadata Generation Mechanisms)](MGMs-Metadata-Generation-Mechanisms)

# Named Entity Recognition - NER <a id='title-text'></a> <a id='title-heading .pagetitle'></a>


-   [Inputs](#NamedEntityRecognitionNER-Inputs)
-   [Output Formats](#NamedEntityRecognitionNER-OutputFormats)
-   [MGMs in AMP](#NamedEntityRecognitionNER-MGMsinAMP)
-   [Notes on Use](#NamedEntityRecognitionNER-NotesonUse)
-   [Use Cases and Example
    Workflows](#NamedEntityRecognitionNER-UseCasesandExampleWorkflows)
-   [Evaluating NER MGMs](#NamedEntityRecognitionNER-EvaluatingNERMGMs)
-   [AMP JSON Output](#NamedEntityRecognitionNER-AMPJSONOutput)

Named entity recognition (NER), or entity extraction, is a type of
natural language processing (NLP) that attempts to identify and classify
entities or concepts, like people, places, organizations, products, and
topics, in unstructured text. The AMP tool implementations take in
outputs from speech-to-text, HMGM transcript editor, and video OCR. Data
outputs include entity text, entity type, character offsets, start time,
and relevance score (if offered by the tool).

## **Inputs** <a id='NamedEntityRecognitionNER-Inputs'></a>

*amp_transcript* file (or one of its variations:
*amp_transcript_adjusted, amp_transcript_aligned, *or*
amp_transcript_corrected*) from a Speech-to-text MGM or a text file
uploaded as an intermediary file

## **Output Formats** <a id='NamedEntityRecognitionNER-OutputFormats'></a>

-   [*amp_entities*: Entities detected from the NER MGM, types, and
    character offsets in AMP JSON format (see
    below)]
-   *[amp_entities_corrected:]*[ Entities
    in AMP JSON format corrected in the **HMGM NER Correction**
    step]
-   [*amp_csv_entities*: The *amp_entities* output formatted as a CSV
    file]
-   [*aws_entities*: Raw output from the AWS Comprehend NER
    MGM]
-   [*spacy_entities*: Raw output from the SpaCy NER
    MGM]

## **MGMs in AMP** <a id='NamedEntityRecognitionNER-MGMsinAMP'></a>

#### **SpaCy** <a id='NamedEntityRecognitionNER-SpaCy'></a>

SpaCy is an open-source Python library for a variety of types of natural
language processing, including named entity recognition. The AMP
implementation uses SpaCy's en_core_web_lg model to detect the following
entities from input: 

-   PERSON:      People, including fictional.
-   NORP:        Nationalities or religious or political groups.
-   FAC:         Buildings, airports, highways, bridges, etc.
-   ORG:         Companies, agencies, institutions, etc.
-   GPE:         Countries, cities, states.
-   LOC:         Non-GPE locations, mountain ranges, bodies of water.
-   PRODUCT:     Objects, vehicles, foods, etc. (Not services.)
-   EVENT:       Named hurricanes, battles, wars, sports events, etc.
-   WORK_OF_ART: Titles of books, songs, etc.
-   LAW:         Named documents made into laws.
-   LANGUAGE:    Any named language.
-   DATE:        Absolute or relative dates or periods.
-   TIME:        Times smaller than a day.
-   PERCENT:     Percentage, including "%".
-   MONEY:       Monetary values, including unit.
-   QUANTITY:    Measurements, as of weight or distance.
-   ORDINAL:     "first", "second", etc.
-   CARDINAL:    Numerals that do not fall under another type.

Parameters: 

-   Types to Ignore: Comma-separated list of entity types to exclude
    from the *amp_entities* output. Use types from the list above.

#### **AWS Comprehend** <a id='NamedEntityRecognitionNER-AWSComprehend'></a>

Amazon Comprehend is a commercial service for named entity recognition
and other natural language processing methods. Comprehend detects the
following entity types:

-   COMMERCIAL_ITEM:  A branded product
-   DATE:  A full date (for example, 11/25/2017), day (Tuesday), month
    (May), or time (8:30 a.m.)
-   EVENT:  An event, such as a festival, concert, election, etc.
-   LOCATION:  A specific location, such as a country, city, lake,
    building, etc.
-   ORGANIZATION:  Large organizations, such as a government, company,
    religion, sports team, etc.
-   OTHER:  Entities that don\'t fit into any of the other entity
    categories
-   PERSON:  Individuals, groups of people, nicknames, fictional
    characters
-   QUANTITY:  A quantified amount, such as currency, percentages,
    numbers, bytes, etc.
-   TITLE:  An official name given to any creation or creative work,
    such as movies, books, songs, etc.

Parameters:

-   Types to Ignore: Comma-separated list of entity types to exclude
    from the *amp_entities* output. Use types from the list above.

## **Notes on Use** <a id='NamedEntityRecognitionNER-NotesonUse'></a>

-   NER MGMs perform on textual documents. Add these MGMs to a workflow
    that includes speech-to-text or use with an intermediary file (not
    yet available in AMP).
-   Use the \"Types to Ignore\" parameter to exclude any entity types
    you are not interested in generating. For example, QUANTITY and DATE
    (available in both tools) is usually not useful for many use cases.
    It may be easier to filter through results without these extraneous
    results. Click on the MGM tool step to see the parameters in the
    right sidebar of the workflow editor. Add the entity types to ignore
    in all caps, separated by comma.
-   The **HMGM NER Correction** step can be added after an NER MGM to
    pipe output to the Timeliner HMGM tool for NER correction. 
-   The **AMP Named Entities to CSV** step can convert entities in AMP
    JSON format (*amp_entities* or *amp_entities_corrected*) to a CSV
    file which can be opened and manipulated in a spreadsheet.

## **Use Cases and Example Workflows** <a id='NamedEntityRecognitionNER-UseCasesandExampleWorkflows'></a>

**Use case 1: Indexing oral histories**

A metadata specialist is trying to create indexes of people,
organizations, and places mentioned in a collection of oral histories to
add to the media player navigation. They are interested in knowing the
time codes of each entity, so they can enable users to navigate to
points in the file that are relevant to their interests. They send the
collection of oral histories through a workflow that includes NER and
output the time codes, entity names, and types in a structured format
that can be ingested by their media platform.

![](attachments/731710126/731710127.png)

Notes:

-   This workflow outputs the entities generated by the SpaCy tool as
    AMP JSON format (see below).  It may still need further conversion
    to the appropriate ingest format for the metadata specialist\'s
    media platform.

**Use case 2:  Archival description**

An archivist is processing a collection and wants to add controlled
access points at the item level within the finding aid for key people
and organizations from the collection who are mentioned in media files.
It is not important where in the content the people and organizations
are mentioned, the archivist just wants to know if they are mentioned at
some point. They send the collection of oral histories through a
workflow that includes NER and output a unique list of entities and
their labels for each file. The archivist then skims each list and
merges misspelled entities or entity variations to finalize the lists of
access points to add to the finding aid.

![](attachments/731710126/731710128.png)

Notes:

-   The archivist is using both **AWS Transcribe** and **AWS
    Comprehend** for the MGM tools. They don\'t need the diarization
    output for the NER task, so they uncheck it.
-   The archivist only wants to find the PERSON and ORGANIZATION
    entities in the transcripts, so when they create the workflow, they
    click on the AWS Comprehend step to view the available parameters in
    the right sidebar and add the entity types they don\'t need
    (comma-separated) in the \"Types to Ignore\" box: \"LOCATION, EVENT,
    TITLE, DATE, OTHER, COMMERCIAL_ITEM\".
-   The end result of this workflow is a CSV file with the list of
    entities, their types, their start and end character offsets, and
    locations in the audio. 

## **Evaluating NER MGMs** <a id='NamedEntityRecognitionNER-EvaluatingNERMGMs'></a>

There are two types of tests for evaluating NER accuracy (4 tests total
in the evaluation module): Precision/Recall of All Entity Instances and
Precision/Recall of Unique Instances. Because each NER MGM has its own
set of entity types, for each type of test, you can test against a
ground truth dataset marked up with that MGM\'s entity set
(tool-specific) or map the MGM\'s and ground truth entities to a common
entity set. The latter is useful when you want to compare two different
MGMs against each other or if you do not want to create ground truth
data for each MGM\'s entity set. 

### Precision/Recall of All Entity Instances (tool-specific) <a id='NamedEntityRecognitionNER-Precision/RecallofAllEntityInstances(tool-specific)'></a>

This test inputs a structured ground truth CSV of character offsets,
entities, and types for outputs from one MGM (Amazon Comprehend or
SpaCy) and compares it to the NER output to find true positives, false
positives, and false negatives, and calculate precision, recall, and F1
scores, matching on character offsets, entities, and types.

#### Parameters <a id='NamedEntityRecognitionNER-Parameters'></a>

-   *Tool being tested:* The entity set of the MGM being tested, Amazon
    Comprehend or SpaCy.
-   *Match types*: Boolean to determine if an entity match should
    require that entity types also match. Defaults to True.
-   *Entity types:* (optional) Entity types to include in scoring, if
    you do not want to test all entity types found. If left blank, then
    all entities will be included.

#### Scores generated <a id='NamedEntityRecognitionNER-Scoresgenerated'></a>

-   Total GT text occurrences
-   Total MGM occurrences
-   Count of true positives
-   Count of false negatives
-   Count of false positives
-   Precision
-   Recall
-   F1
-   Accuracy

#### Output comparison <a id='NamedEntityRecognitionNER-Outputcomparison'></a>

This test outputs a table with the ground truth and MGM texts and types,
their offsets, the comparison (true positive, false positive, false
negative), and whether both text and entity type match. The example
below shows the output from SpaCy compared against ground truth with the
match type parameter set to False (i.e. entity types do not need to
match for a true positive). 

Example (SpaCy entity set, match type parameter set to False):

| comparison      | text_and_type | gt_text           | gt_type | mgm_text                | mgm_type | beginOffset |
|----------------|---------------|-------------------|---------|-------------------------|----------|-------------|
| false positive |               |                   |         | today                   | DATE     | 0           |
| false positive |               |                   |         | a day                   | DATE     | 9           |
| true positive  | TRUE          | americans         | NORP    | americans               | NORP     | 39          |
| false positive |               |                   |         | this unofficial holiday | DATE     | 74          |
| false negative |               | juneteenth        | EVENT   |                         |          | 111         |
| true positive  | TRUE          | african americans | NORP    | african americans       | NORP     | 162         |
| true positive  | FALSE         | juneteenth        | EVENT   | juneteenth              | ORG      | 194         |
| true positive  | TRUE          | texas             | GPE     | texas                   | GPE      | 233         |
| false positive |               |                   |         | a decade                | DATE     | 243         |


#### Creating ground truth <a id='NamedEntityRecognitionNER-Creatinggroundtruth'></a>

Create a CSV file with a minimum of three columns: text, type, and
beginOffset, using the entity types of the MGM you wish to test (see
lists above under MGMs in AMP). You may find it helpful to start with an
existing output in the Timeliner HMGM editor or by using an external
tool like TagTog. 

### **Precision/Recall of All Entity Instances (mapped)** <a id='NamedEntityRecognitionNER-Precision/RecallofAllEntityInstances(mapped)'></a>

This test inputs a structured ground truth CSV of character offsets,
entities, and types and compares it to the NER output to find true
positives, false positives, and false negatives, and calculates
precision, recall, and F1 scores, matching on character offsets,
entities, and types mapped to a common entity set. Because each NER tool
uses its own list of entity types, this test is useful for comparing
different tools.

#### Parameters <a id='NamedEntityRecognitionNER-Parameters.1'></a>

-   *Tool being tested:* The entity set of the MGM being tested, Amazon
    Comprehend or SpaCy.
-   *Match types*: Boolean to determine if an entity match should
    require that entity types also match. Defaults to True.
-   *Entity types:* (optional) Entity types to include in scoring, if
    you do not want to test all entity types found. If left blank, then
    all entities will be included.
-   *Ground truth entities:* The entity types used in the ground truth
    file, AWS Comprehend, SpaCy, or Common. AWS Comprehend and SpaCy
    entities will be automatically converted to the common entity types.

#### Scores generated <a id='NamedEntityRecognitionNER-Scoresgenerated.1'></a>

-   Total GT text occurrences
-   Total MGM occurrences
-   Count of true positives
-   Count of false negatives
-   Count of false positives
-   Precision
-   Recall
-   F1
-   Accuracy

#### Output comparison <a id='NamedEntityRecognitionNER-Outputcomparison.1'></a>

This test outputs a table with the ground truth and MGM texts and common
entity types, their offsets, the comparison (true positive, false
positive, false negative), and whether both text and entity type match.
The example below shows the output from SpaCy compared against ground
truth with the match type parameter set to True (i.e. entity types must
match for a true positive). 

Example (match type parameter set to True):

| comparison      | text_and_type | gt_text           | gt_type   | mgm_text                | mgm_type  | beginOffset |
|----------------|---------------|-------------------|-----------|-------------------------|-----------|-------------|
| false positive |               |                   |           | today                   | DATE      | 0           |
| false positive |               |                   |           | a day                   | DATE      | 9           |
| true positive  | TRUE          | americans         | CONCEPT   | americans               | CONCEPT   | 39          |
| false positive |               |                   |           | this unofficial holiday | DATE      | 74          |
| false negative |               | juneteenth        | EVENT     |                         |           | 111         |
| true positive  | TRUE          | african americans | CONCEPT   | african americans       | CONCEPT   | 162         |
| false negative |               | juneteenth        | EVENT     |                         |           | 194         |
| false positive |               |                   |           | juneteenth              | ORG       | 194         |
| true positive  | TRUE          | texas             | LOCATION  | texas                   | LOCATION  | 233         |


#### Creating Ground Truth <a id='NamedEntityRecognitionNER-CreatingGroundTruth'></a>

Create a CSV file with a minimum of three columns: text, type, and
beginOffset, using the entity types of the MGM you wish to test (see
lists above under MGMs in AMP) or the common entity set (CONCEPT, EVENT,
LOCATION, ORGANIZATION, PERSON, DATE). (If you use an entity set for an
MGM, it will be mapped to the common entity set in the test.) You may
find it helpful to start with an existing output in the Timeliner HMGM
editor or by using an external tool like TagTog. 

### **Precision/Recall of Unique Entities (tool-specific)** <a id='NamedEntityRecognitionNER-Precision/RecallofUniqueEntities(tool-specific)'></a>

This test inputs a structured ground truth CSV of unique entities and
their types for outputs from one tool (Amazon Comprehend or SpaCy) and
compares it to the NER output to find true positives, false positives,
and false negatives, and calculates precision, recall, and F1 scores,
matching on entities and types.

#### Parameters <a id='NamedEntityRecognitionNER-Parameters.2'></a>

-   *Tool being tested:* The entity set of the MGM being tested, Amazon
    Comprehend or SpaCy.
-   *Match types*: Boolean to determine if an entity match should
    require that entity types also match. Defaults to True.
-   *Entity types:* (optional) Entity types to include in scoring, if
    you do not want to test all entity types found. If left blank, then
    all entities will be included.

#### Scores Generated <a id='NamedEntityRecognitionNER-ScoresGenerated'></a>

-   Total GT text occurrences
-   Total MGM occurrences
-   Count of true positives
-   Count of false negatives
-   Count of false positives
-   Precision
-   Recall
-   F1
-   Accuracy

#### Output Comparison <a id='NamedEntityRecognitionNER-OutputComparison'></a>

This test outputs a table with the ground truth and MGM texts types,
counts for each, the comparison (true positive, false positive, false
negative), and whether both text and entity type match. The example
below shows the output from SpaCy compared against ground truth with the
match type parameter set to False (i.e. entity types do not need to
match for a true positive). 

Example:

| comparison      | text_and_type | gt_text                                  | gt_type | gt_count | mgm_text             | mgm_type | mgm_count |
|----------------|---------------|-------------------------------------------|---------|----------|----------------------|----------|-----------|
| true positive  | TRUE          | 18 65 june 19                             | DATE    | 1        | 18 65 june 19        | DATE     | 1         |
| true positive  | TRUE          | 1863                                      | DATE    | 1        | 1863                 | DATE     | 1         |
| true positive  | TRUE          | Gordon Granger                            | PERSON  | 2        | Gordon Granger       | PERSON   | 2         |
| true positive  | TRUE          | World War                                 | EVENT   | 1        | World War            | EVENT    | 1         |
| true positive  | TRUE          | indiana University                        | ORG     | 1        | indiana University   | ORG      | 1         |
| false negative |               | double V campaign                         | EVENT   | 1        |                      |          |           |
| false negative |               | johnny Mathis's                           | PERSON  | 1        |                      |          |           |
| false negative |               | martin Luther king Jr national holiday    | EVENT   | 1        |                      |          |           |
| false negative |               | om Bradley's                              | PERSON  | 1        |                      |          |           |
| false positive |               |                                           |         |          | 18 63                | DATE     | 1         |
| false positive |               |                                           |         |          | Dominion             | ORG      | 1         |


#### Creating Ground Truth <a id='NamedEntityRecognitionNER-CreatingGroundTruth.1'></a>

Create a CSV file with a minimum of three columns: text, type, and
beginOffset, with a unique list of texts, using the entity types of the
MGM you wish to test (see lists above under MGMs in AMP). You may find
it helpful to start with an existing output in the Timeliner HMGM editor
or by using an external tool like TagTog. 

### **Precision/Recall of Unique Entities (mapped)** <a id='NamedEntityRecognitionNER-Precision/RecallofUniqueEntities(mapped)'></a>

This test inputs a structured ground truth CSV of unique entities and
their types and compares it to the NER output to find true positives,
false positives, and false negatives, and calculates precision, recall,
and F1 scores, matching on entities and commonly mapped types. Because
each NER tool uses its own list of entity types, this test is useful for
comparing different tools.

#### Parameters <a id='NamedEntityRecognitionNER-Parameters.3'></a>

-   *Tool being tested:* The entity set of the MGM being tested, Amazon
    Comprehend or SpaCy.
-   *Match types*: Boolean to determine if an entity match should
    require that entity types also match. Defaults to True.
-   *Entity types:* (optional) Entity types to include in scoring, if
    you do not want to test all entity types found. If left blank, then
    all entities will be included.
-   *Ground truth entities:* The entity types used in the ground truth
    file, AWS Comprehend, SpaCy, or Common. AWS Comprehend and SpaCy
    entities will be automatically converted to the common entity types.

#### Scores Generated <a id='NamedEntityRecognitionNER-ScoresGenerated.1'></a>

-   Total GT text occurrences
-   Total MGM occurrences
-   Count of true positives
-   Count of false negatives
-   Count of false positives
-   Precision
-   Recall
-   F1
-   Accuracy

#### Output Comparison <a id='NamedEntityRecognitionNER-OutputComparison.1'></a>

This test outputs a table with the ground truth and MGM texts and common
entity types, counts for each, the comparison (true positive, false
positive, false negative), and whether both text and entity type match.
The example below shows the output from SpaCy compared against ground
truth with the match type parameter set to False (i.e. entity types do
not need to match for a true positive). 

Example (match type parameter set to False):

| comparison      | text_and_type | gt_text                                  | gt_type        | gt_count | mgm_text             | mgm_type       | mgm_count |
|----------------|---------------|-------------------------------------------|----------------|----------|----------------------|----------------|-----------|
| true positive  | TRUE          | 18 65 june 19                             | DATE           | 1        | 18 65 june 19        | DATE           | 1         |
| true positive  | TRUE          | 1863                                      | DATE           | 1        | 1863                 | DATE           | 1         |
| true positive  | TRUE          | Gordon Granger                            | PERSON         | 2        | Gordon Granger       | PERSON         | 2         |
| true positive  | TRUE          | World War                                 | EVENT          | 1        | World War            | EVENT          | 1         |
| true positive  | TRUE          | indiana University                        | ORGANIZATION   | 1        | indiana University   | ORGANIZATION   | 1         |
| false negative |               | double V campaign                         | EVENT          | 1        |                      |                |           |
| false negative |               | johnny Mathis's                           | PERSON         | 1        |                      |                |           |
| false negative |               | martin Luther king Jr national holiday    | EVENT          | 1        |                      |                |           |
| false negative |               | om Bradley's                              | PERSON         | 1        |                      |                |           |
| false positive |               |                                           |                |          | 18 63                | DATE           | 1         |
| false positive |               |                                           |                |          | Dominion             | ORGANIZATION   | 1         |
| false positive |               |                                           |                |          | Jr national          | PERSON         | 1         |


#### Creating Ground Truth <a id='NamedEntityRecognitionNER-CreatingGroundTruth.2'></a>

Create a CSV file with a minimum of three columns: text, type, and
beginOffset, with a unique list of texts, using the entity types of the
MGM you wish to test (see lists above under MGMs in AMP) or the common
entity set (CONCEPT, EVENT, LOCATION, ORGANIZATION, PERSON, DATE). (If
you use an entity set for an MGM, it will be mapped to the common entity
set in the test.) You may find it helpful to start with an existing
output in the Timeliner HMGM editor or by using an external tool like
TagTog. 

### Sample Evaluation Use Cases <a id='NamedEntityRecognitionNER-SampleEvaluationUseCases'></a>

#### **Use case 1 -- Indexing oral histories** <a id='NamedEntityRecognitionNER-Usecase1–Indexingoralhistories'></a>

A metadata specialist is trying to create indexes of people,
organizations, and places mentioned in a collection of oral histories to
add to the media player navigation. They are interested in knowing the
time codes of each entity, so they can enable users to navigate to
points in the file that are relevant to their interests. They send the
collection of oral histories through a workflow that includes NER and
output the time codes, entity names, and types in a structured format
that can be ingested by their media platform. 

##### **Success measures** <a id='NamedEntityRecognitionNER-Successmeasures'></a>

As many person, organization, and place entities are identified as
possible. False positives should be kept to a minimum, but their
presence will not negatively affect user experience unless there are way
too many too easily look past.

**Key metrics**

-   Recall for person, organization, and place entities

**Qualitative measures**

-   Review false negatives to see if lowercase entities are being
    missed. This may necessitate using another tool or adding a human
    editing step to the workflow.
-   Review false negatives to see if certain entities are not being
    detected in some contexts.
-   Review false positives to ensure that words are not offensive when
    served out of context as index terms.
-   Review false positives to see if there are certain words being
    flagged as entities that are common enough to be stripped out as a
    post-processing step.

#### **Use case 2 -- Archival description** <a id='NamedEntityRecognitionNER-Usecase2–Archivaldescription'></a>

An archivist is processing a collection and wants to add controlled
access points at the item level within the finding aid for key people
and organizations from the collection who are mentioned in media files.
It is not important where in the content the people and organizations
are mentioned, the archivist just wants to know if they are mentioned at
some point. They send the collection of oral histories through a
workflow that includes NER and output a unique list of entities and
their labels for each file. The archivist then skims each list and
merges misspelled entities or entity variations to finalize the lists of
access points to add to the finding aid.

##### **Success measures** <a id='NamedEntityRecognitionNER-Successmeasures.1'></a>

As many person and organization entities are identified as possible.
False positives should be kept to a minimum to keep the time spent on
manual review low.

**Key metrics**

-   High precision for person and organization entities. False positives
    are kept to a minimum
-   High recall for person and organization entities

**Qualitative measures**

-   Review false negatives to see if lowercase entities are being
    missed. This may necessitate using another tool or adding a human
    editing step to the workflow.
-   Review false negatives to see if certain entities are not being
    detected in some contexts.
-   Review false positives to see if there are certain words being
    flagged as entities that are common enough to be stripped out as a
    post-processing step.

## **AMP JSON Output** <a id='NamedEntityRecognitionNER-AMPJSONOutput'></a>

**Summary:** 

| **Element**                                           | **Datatype**                       | **Obligation** | **Definition**                                                                                                                                                                                                                                                                                                                                                      |
|-------------------------------------------------------|------------------------------------|----------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| media                                                 | object                             | required       | Wrapper for metadata about the source media file.                                                                                                                                                                                                                                                                                                                   |
| media.filename                                        | string                             | required       | Filename of the source file.                                                                                                                                                                                                                                                                                                                                        |
| media.characters                                      | integer                            | required       | Number of text characters from the file document evaluated by the NLP tool.                                                                                                                                                                                                                                                                                         |
| entities                                              | array of objects                   | required       | Wrapper for entities extracted from the document.                                                                                                                                                                                                                                                                                                                   |
| entities[*]                                           | object                             | required       | An entity extracted from the document.                                                                                                                                                                                                                                                                                                                              |
| entities[*].text                                      | string                             | required       | The entity text extracted from the document.                                                                                                                                                                                                                                                                                                                        |
| entities[*].type                                      | string                             | required       | The type of entity as classified by the tool or service.                                                                                                                                                                                                                                                                                                            |
| entities[*].beginOffset                               | integer                            | required       | The start character within the document of the extracted entity.                                                                                                                                                                                                                                                                                                    |
| entities[*].endOffset                                 | integer                            | required       | The end of the entity string within the document, i.e., the offset of the character immediately after the last character of the entity.                                                                                                                                                                                                                             |
| entities[*].start                                     | string (s.fff)                     | optional       | The start time of entity string within the media, referenced from the timecoded transcript or video OCR, in seconds.                                                                                                                                                                                                                                               |
| entities[*].end                                       | string (s.fff)                     | optional       | The end time of entity string within the media, referenced from the timecoded transcript or video OCR, in seconds.                                                                                                                                                                                                                                                 |
| entities[*].subtype                                   | array of strings                   | optional       | A list of subtypes of the entity type (string). (Provided by some NLP services, e.g., IBM Watson.)                                                                                                                                                                                                                                                                  |
| entities[*].nounType                                  | string (common \| proper)          | optional       | Whether the entity name is common or proper. (Used by Google NLP.)                                                                                                                                                                                                                                                                                                  |
| entities[*].score                                     | object                             | optional       | A confidence or relevance score for the entity.                                                                                                                                                                                                                                                                                                                     |
| entities[*].score.type                                | string (confidence \| relevance)   | required       | The type of score, confidence or relevance. Confidence indicates the NLP service's confidence of correctly detecting the type of entity while relevance indicates the importance of an entity to the document. (Of the candidates we tested, AWS Comprehend "score" maps to "confidence", IBM Watson's "relevance" and Google NLP's "salience" map to "relevance".) |
| entities[*].score.value                               | number                             | required       | The score value, typically a float in the range of 0–1.                                                                                                                                                                                                                                                                                                              |
| entities[*].normalizedForm                            | object                             | optional       | A normalized form of the entity. Some services group mentions of similar terms and label them with a normalized term that may or may not correspond to an entity from an external knowledge base or graph.                                                                                                                                                        |
| entities[*].normalizedForm.text                       | string                             | required       | The normalized text form of the entity.                                                                                                                                                                                                                                                                                                                             |
| entities.normalizedForm.externalEntities              | array                              | optional       | A list of corresponding entity IDs and/or URLs from external knowledge bases or graphs.                                                                                                                                                                                                                                                                             |
| entities.normalizedForm.externalEntities[*]           | object                             | required       | A corresponding entity ID and/or URL from an external knowledge base or graph.                                                                                                                                                                                                                                                                                      |
| entities.normalizedForm.externalEntities[*].source    | string                             | required       | The source of the external entity, e.g., "Wikipedia".                                                                                                                                                                                                                                                                                                               |
| entities.normalizedForm.externalEntities[*].id        | string                             | optional       | An ID for a corresponding external entity.                                                                                                                                                                                                                                                                                                                          |
| entities.normalizedForm.externalEntities[*].url       | string                             | optional       | A URL for a corresponding external entity.                                                                                                                                                                                                                                                                                                                          |

### Sample output -- minimum <a id='NamedEntityRecognitionNER-Sampleoutput–minimum'></a>

**Sample Output - minimum**

``` 
{
    "media": {
        "filename": "myfile.txt",
        "characters": 47582
    },
    "entities": [
        {
            "text": "John Dewey",
            "type": "Person",
            "beginOffset": 14,
            "endOffset": 24,
        },
        {
            "text": "student success",
            "type": "Concept",
            "beginOffset": 56,
            "endOffset": 81,
        },
        {
            "text": "Bloomington",
            "type": "Location",
            "beginOffset": 93,
            "endOffset": 104,
        },
        {
            "text": "New York",
            "type": "Location",
            "beginOffset": 155,
            "endOffset": 163,
        }
    ]
}
```


### Sample output - full <a id='NamedEntityRecognitionNER-Sampleoutput-full'></a>

**Sample Output - full**

``` 
{
    "media": {
        "filename": "myfile.txt",
        "characters": 47582
    },
    "entities": [
        {
            "text": "John Dewey",
            "type": "Person",
            "beginOffset": 14,
            "endOffset": 24,
            "start": "22.888",
            "end": "23.555",
            "nounType": "proper",
            "score": {
                "type": "relevance",
                "scoreValue": 0.0001677875
            },
            "normalizedForm": {
                "text": "John Dewey",
                "externalEntities": [
                    {
                        "source": "Google Knowledge Graph",
                        "id": "/m/04411"
                    },
                    {
                        "source": "Wikipedia",
                        "url": "https://en.wikipedia.org/wiki/John_Dewey"
                    }]
            }
        },
        {
            "text": "student success",
            "type": "Concept",
            "beginOffset": 56,
            "endOffset": 81,
            "start": "32.888",
            "end": "33.555",
            "nounType": "common",
            "score": {
                "type": "relevance",
                "scoreValue": 0.00011485724
            },
        },
        {
            "text": "Bloomington",
            "type": "Location",
            "beginOffset": 93,
            "endOffset": 104,
            "start": "402.788",
            "end": "403.955",
            "nounType": "proper",
            "subtype": ["City"],
            "score": {
                "type": "relevance",
                "scoreValue": 0.0001677875
            },
            "normalizedForm": {
                "text": "Bloomington",
                "externalEntities": [
                    {
                        "source": "Google Knowledge Graph",
                        "id": "/m/0snty"
                    },
                    {
                        "source": "Wikipedia",
                        "url": "https://en.wikipedia.org/wiki/Bloomington,_Indiana"
                    }]
            }
        },
        {
            "text": "New York",
            "type": "Location",
            "beginOffset": 155,
            "endOffset": 163,
            "start": "837.834",
            "end": "838.455",
            "nounType": "proper",
            "subtype": [
                "PoliticalDistrict",
                "GovernmentalJurisdiction",
                "PlaceWithNeighborhoods",
                "WineRegion",
                "FilmScreeningVenue",
                "City"],
            "score": {
                "type": "relevance",
                "scoreValue": 0.433819
            },
            "normalizedForm": {
                "text": "New York City",
                "externalEntities": [
                    {
                        "source": "Google Knowledge Graph",
                        "id": "/m/02_286"
                    },
                    {
                        "source": "Wikipedia",
                        "url": "https://en.wikipedia.org/wiki/New_York_City"
                    }]
            }
        }
    ]
}
```


## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif)
[NER1.png](attachments/731710126/731710127.png) (image/png)\
![](images/icons/bullet_blue.gif) [Screen Shot
2022-10-11 at 1.57.15 PM.png](attachments/731710126/731710128.png)
(image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

