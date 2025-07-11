1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [Archived Pages](Archived-Pages)
4.  [Phase 2 MGM Evaluations](Phase-2-MGM-Evaluations)

# MGM - Speech-to-text <a id='title-text'></a> <a id='title-heading .pagetitle'></a>


-   [Category description and use
    cases](#MGMSpeechtotext-Categorydescriptionandusecases)
    -   [Output standard](#MGMSpeechtotext-Outputstandard)
-   [Recommended tool(s)](#MGMSpeechtotext-Recommendedtool(s))
    -   [AWS Transcribe](#MGMSpeechtotext-AWSTranscribe)
    -   [Kaldi](#MGMSpeechtotext-Kaldi)
-   [Other evaluated tools](#MGMSpeechtotext-Otherevaluatedtools)
    -   [Google Cloud STT](#MGMSpeechtotext-GoogleCloudSTT)
    -   [Mozilla DeepSpeech](#MGMSpeechtotext-MozillaDeepSpeech)
    -   [PocketSphinx/CMUSphinx](#MGMSpeechtotext-PocketSphinx/CMUSphinx)

# [Category description and use cases] <a id='MGMSpeechtotext-Categorydescriptionandusecases'></a>

Speech-to-text (STT) MGMs produce a transcription of speech in an audio
file. None of these tools generate 100% accurate transcripts, but
machine-generated are useful as substitutes for labor-intensive
human-generated transcripts when \"close\" is good enough, or for for
expediting the creation of a human-generated transcript. STT transcripts
are also useful as a starting point for any workflow which cares about
the spoken content of the media, such as named-entity recognition (NER),
topic clustering, or sentiment analysis.

Workflow example:

[Audio is passed through a segmenter MGM to label speech, silence and
music. If necessary, the audio file is split into segments of speech. A
new file composed of only the speech segments is sent through a
speech-to-text MGM to generate transcripts. If necessary, timestamps are
adjusted to restore original segments of silence and
music.]

[[![](attachments/683706415/683707187.png)]]

## Output standard <a id='MGMSpeechtotext-Outputstandard'></a>

**Summary:** 

  ------------------------------------- --------------------------------------- ------------------------------------------------- -----------------------------------------------------------------
  **Element**                           **Datatype**                            **Obligation**                                    **Definition**
  **media**                             object                                  required                                          Wrapper for metadata about the source media file.
  **media.filename**                    string                                  required                                          Filename of the source file.
  **media.duration**                    string                                  required                                          The duration of the source file audio.
  **results**                           object                                  required                                          Wrapper for transcription results.
  **results.transcript**                string                                  required                                          The full text string of the transcription.
  **results.words**                     array                                   required                                          Wrapper for timecoded words in the transcript.
  **results.words\[\*\].type**          string (pronunciation \| punctuation)   required                                          Type of text, pronunciation or punctuation.
  **results.words\[\*\].text**          string                                  required                                          The text of the word.
  **results.words\[\*\].offset**        integer                                 required                                          The offset of the first character of the word in the transcript
  **results.words\[\*\].start**         string (s.fff)                          required if words\[\*\].type is "pronunciation"   Start time of the word, in seconds.
  **results.words\[\*\].end**           string(s.fff)                           required if words\[\*\].type is "pronunciation"   End time of the word, in seconds.
  **results.words\[\*\].score**         object                                  optional                                          A confidence or relevance score for the entity.
  **results.words\[\*\].score.type**    string (confidence \| relevance)        required                                          The type of score, confidence or relevance. 
  **results.words\[\*\].score.value**   number                                  required                                          The score value, typically a float in the range of 0-1.
  ------------------------------------- --------------------------------------- ------------------------------------------------- -----------------------------------------------------------------

### JSON Schema <a id='MGMSpeechtotext-JSONSchema'></a>

**Schema**[[ ][Expand
source]][]

``` 
{
    "$schema": "http://json-schema.org/schema#",
    "type": "object",
    "title": "Speech-to-text Transcription Schema",
    "required": [
        "media",
        "results"
    ], 
    "properties": {
        "media": {
            "type": "object",
            "title": "Media",
            "description": "Wrapper for metadata about the source media file.",
            "required": [
                "filename",
                "duration"
            ],
            "properties": {
                "filename": {
                    "type": "string",
                    "title": "Filename",
                    "description": "Filename of the source file.",
                    "default": "",
                    "examples": ["myfile.wav"]
                },
                "duration": {
                    "type": "string",
                    "title": "Duration",
                    "description": "Duration of the source file.",
                    "default": "",
                    "examples": ["25.888"]
                }
            }
        },
        "results": {
            "type": "object",
            "title": "Results", 
            "description": "Results from the transcription job.",
            "required": [
                "transcript",
                "words"],
            "properties": {
                "transcript": {
                    "type": "string",
                    "title": "Transcript",
                    "description": "A plain text transcript of the transcription output.",
                    "default": "",
                    "examples": ["Professional answer."]
                },
                "words": {
                    "type": "array",
                    "title": "Words",
                    "description": "The list of words spoken by speakers in the audio.",
                    "items": {
                        "type": "object",
                        "required": [
                            "type",
                            "text"
                        ],
                        "properties": {
                            "type": {
                                "type": "string",
                                "title": "Type",
                                "description": "The type of word, pronunciation or punctuation.",
                                "enum": ["pronunciation", "punctuation"]
                            },
                            "text": {
                                "type": "string",
                                "title": "Text",
                                "description": "The text of the word.",
                                "default": "",
                                "examples": ["professional"]
                            },                              
                            "offset": {
                                "type": "integer",
                                "title": "Offset",
                                "description": "Offset of the first character of the word in the transcript.",
                                "default": 0,
                                "examples": [10]
                            },        
                            "start": {
                                "type": "string",
                                "title": "Start",
                                "description": "Start time of the word, in seconds.",
                                "default": "0.0",
                                "examples": ["0.690"]
                            },
                            "end": {
                                "type": "string",
                                "title": "End",
                                "description": "End time of the word, in seconds.",
                                "default": "0.0",
                                "examples": ["1.210"]
                            },
                            "score": {
                                "type": "object",
                                "title": "score",
                                "description": "A confidence or relevance score for the word.",
                                "required": [
                                    "type",
                                    "value"
                                ],
                                "properties": {
                                    "type": {
                                        "type": "string",
                                        "title": "Type",
                                        "description": "The type of score, confidence or relevance.",
                                        "enum": [
                                            "confidence",
                                            "relevance"
                                        ]
                                    },
                                    "value": {
                                        "type": "number",
                                        "title": "Score value",
                                        "description": "The score value, typically a float in the range of 0-1.",
                                        "default": 0,
                                        "examples": [0.437197]
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
```

### Sample output <a id='MGMSpeechtotext-Sampleoutput'></a>

**Sample output**[[ ][Expand
source]][]

``` 
{      
    "media": {
            "filename": "myfile.wav",
            "duration": "1.500"
        },
    "results": {
        "transcript": "Professional answer.",
        "words": [{             
            "type": "pronunciation"
            "text": "Professional",
            "offset": 0
            "start": "0.100",
            "end": "0.690",
        }, {            
            "type": "pronunciation"
            "text": "answer",
            "offset": 13
               "start": "0.690",
            "end": "1.210",
        }, {    
            "type": "punctuation"
            "text": ".",    
            "offset": 14 
        }]
    }
}
```

# [Recommended tool(s)] <a id='MGMSpeechtotext-Recommendedtool(s)'></a>

##  AWS Transcribe <a id='MGMSpeechtotext-AWSTranscribe'></a>

**URL: **[[https://aws.amazon.com/transcribe/](https://aws.amazon.com/transcribe/)]**\
Official documentation:** [AWS Transcribe Developer
Guide](https://cloud.google.com/speech-to-text/docs/basics#phrase-hints)

### **Basic information** <a id='MGMSpeechtotext-Basicinformation'></a>

------------------------------------------------------------------------
| **Open  | Proprietary                                                |
| source  |                                                            |
| or      |                                                            |
| propri  |                                                            |
| etary** |                                                            |
------------------------------------------------------------------------
| *       | \$0.0004/second of audio                                   |
| *Cost** |                                                            |
------------------------------------------------------------------------
| **      | ["supports both 16 kHz and 8kHz audio streams, and         |
| Input** | multiple audio encodings, including WAV, MP3, MP4 and      |
|         | FLAC." (from FAQ)]             |
------------------------------------------------------------------------
| **O     | \- JSON file (ex.                                          |
| utput** | [https://docs.aws.amazon.com/transcribe/latest/dg          |
|         | /getting-started-cli.html](https://docs.aws.amazon.com/tra |
|         | nscribe/latest/dg/getting-started-cli.html))\                                          |
|         | - Word-level objects w/ timestamp, confidence\             |
|         | - There are third-party libraries for converting AWS       |
|         | Transcribe JSON to VTT and TTML                            |
------------------------------------------------------------------------
| **      | [- Yes\                                                    |
| Speaker | ][- "You can specify that      |
| diariza | Amazon Transcribe identify between 2 and 10 speakers in    |
| tion/id | the audio clip. You get the best performance when the      |
| entific | number of speakers that you ask to identify matches the    |
| ation** | number of speakers in the input audio." (from How it works |
|         | page)\                                                     |
|         | - Supports channel                                         |
|         | identif                                                    |
|         | ication] |
------------------------------------------------------------------------
| **La    | [English, French, German, Italian, Korean, Portuguese,     |
| nguages | Spanish](https://docs.aws.amazon.                          |
| Supp    | com/transcribe/latest/dg/how-it-works.html)                                            |
------------------------------------------------------------------------
| **Other | \                                                          |
| fea     |                                                            |
| tures** |                                                            |
------------------------------------------------------------------------
| *       | [[Yes, supports files 50kb or                              |
| *Custom | less](https://docs.aws.amazon.com/transcribe/              |
| vocab   | latest/dg/how-it-works.html#how-vocabulary)]             |
------------------------------------------------------------------------
| **Prog  | [.NET, Go, Java, Javascript, PHP, Python and               |
| ramming | Ruby]                          |
| lang    |                                                            |
| uages** |                                                            |
------------------------------------------------------------------------
| **T     | Unknown/black box                                          |
| raining |                                                            |
| data**  |                                                            |
------------------------------------------------------------------------
| **Pr    | ["Amazon Transcribe may store and use voice inputs         |
| ivacy/A | processed by the service solely to provide and maintain    |
| ccess** | the service and to improve and develop the quality of      |
|         | Amazon Transcribe and other Amazon                         |
|         | machine-learning/artificial-intelligence technologies."    |
|         | "Only authorized employees will have access to your        |
|         | content that is processed by Amazon                        |
|         | Transcribe."]                  |
------------------------------------------------------------------------

### Evaluation <a id='MGMSpeechtotext-Evaluation'></a>

------------------------------------------------------------------------
| **Input | [16 kHz and 8kHz WAV, MP3, MP4 and                         |
| fo      | FLAC]                          |
| rmats** |                                                            |
------------------------------------------------------------------------
| *       | [JSON output needs to be reshaped by script into text or   |
| *Output | VTT formats for use in                                     |
| fo      | production.]                   |
| rmats** |                                                            |
------------------------------------------------------------------------
| **Acc   | [58% average accuracy (or 42% WER) across our              |
| uracy** | samples]                       |
------------------------------------------------------------------------
| **Pro   | [.22x-real-time]               |
| cessing |                                                            |
| time**  |                                                            |
------------------------------------------------------------------------
| **Co    | N/A (cloud-based)                                          |
| mputing |                                                            |
| re      |                                                            |
| sources |                                                            |
| req     |                                                            |
| uired** |                                                            |
------------------------------------------------------------------------
| *       | N/A                                                        |
| *Growth |                                                            |
| rate**  |                                                            |
------------------------------------------------------------------------
| *       | AWS Transcribe\'s algorithm is proprietary, It is unknown  |
| *Social | what pre-processing steps or models are used to generate   |
| i       | transcripts or how results will change over time as the    |
| mpact** | algorithm and models are changed. Custom vocabularies can  |
|         | be used to train the model for certain words, but this     |
|         | training may not be useful for heterogeneous groups of     |
|         | materials. AWS offers a very vague explanation of how it   |
|         | will use your data to \"improve\" their services, which    |
|         | may make it an undesirable choice for processing materials |
|         | that will not be made public.                              |
------------------------------------------------------------------------
| *       | \$0.0004/second of audio                                   |
| *Cost** |                                                            |
------------------------------------------------------------------------
| **Su    | [AWS offers detailed API documentation for Transcribe.     |
| pport** | Logs can be generated for jobs to assess success or        |
|         | completion of jobs.]           |
------------------------------------------------------------------------
| **Inte  | [AWS makes it easy to integrate Transcribe into a pipeline |
| gration | of other AWS services, such as S3 for storage and          |
| capabil | Comprehend for NLP. If not using S3 for primary storage,   |
| ities** | assets must still be transferred to S3 in order to run     |
|         | them through Transcribe.]      |
------------------------------------------------------------------------
| **Tra   | [Accuracy would likely benefit from using custom           |
| ining** | vocabularies, but they would need to be created custom for |
|         | each group of like materials.                              |
|         | ]                              |
------------------------------------------------------------------------

**Notes:**[ AWS returns diarization data in addition to speech-to-text.
The AWS adapter should output both STT JSON (see schema above) and
][diarization/segmentation
JSON](https://wiki.dlib.indiana.edu/display/AMP/MGM---Segmentation#MGM-Segmentation-Outputstandard)[. See below for
details. ][Accuracy would likely benefit
from using [custom
vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/how-vocabulary.html), but they would need to be created custom for each group
of like materials.]

### [See ][Adapters](MGM-Adapters) <a id='MGMSpeechtotext-SeeAdapters'></a>

### [Example Usage] <a id='MGMSpeechtotext-ExampleUsage'></a>

**AWS Transcribe Example**

``` 
[Tested through the AWS Console]
```

### Example Output <a id='MGMSpeechtotext-ExampleOutput'></a>

**AWS Transcribe Output**

``` 
{
    "jobName": "Student-admin_forum",
    "accountId": "751719168081",
    "results": {
        "transcripts": [
            {
                "transcript": "So the 17th this morning, demonstrators blocked of access to the Brian administration building, and after that, picket lines were established around Ballantine and Rolls halls.            }
            }
        ],
        "speaker_labels": {
            "speakers": 10,
            "segments": [
                {
                    "start_time": "3.94",
                    "speaker_label": "spk_0",
                    "end_time": "4.95",
                    "items": [
                        {
                            "start_time": "3.94",
                            "speaker_label": "spk_0",
                            "end_time": "4.17"
                        },
                        {
                            "start_time": "4.18",
                            "speaker_label": "spk_0",
                            "end_time": "4.31"
                        },
                        {
                            "start_time": "4.31",
                            "speaker_label": "spk_0",
                            "end_time": "4.95"
                        }
                    ]
                },
                {
                    "start_time": "6.03",
                    "speaker_label": "spk_0",
                    "end_time": "14.91",
                    "items": [
                        {
                            "start_time": "6.03",
                            "speaker_label": "spk_0",
                            "end_time": "6.18"
                        },
                        {
                            "start_time": "6.18",
                            "speaker_label": "spk_0",
                            "end_time": "6.47"
                        },
                        {
                            "start_time": "6.47",
                            "speaker_label": "spk_0",
                            "end_time": "7.18"
                        },
                        {
                            "start_time": "7.19",
                            "speaker_label": "spk_0",
                            "end_time": "7.85"
                        },
                        {
                            "start_time": "8.34",
                            "speaker_label": "spk_0",
                            "end_time": "8.5"
                        },
                        {
                            "start_time": "8.51",
                            "speaker_label": "spk_0",
                            "end_time": "8.98"
                        },
                        {
                            "start_time": "8.98",
                            "speaker_label": "spk_0",
                            "end_time": "9.13"
                        },
                        {
                            "start_time": "9.13",
                            "speaker_label": "spk_0",
                            "end_time": "9.25"
                        },
                        {
                            "start_time": "9.25",
                            "speaker_label": "spk_0",
                            "end_time": "9.59"
                        },
                        {
                            "start_time": "9.59",
                            "speaker_label": "spk_0",
                            "end_time": "10.29"
                        },
                        {
                            "start_time": "10.29",
                            "speaker_label": "spk_0",
                            "end_time": "10.69"
                        },
                        {
                            "start_time": "11.06",
                            "speaker_label": "spk_0",
                            "end_time": "11.24"
                        },
                        {
                            "start_time": "11.25",
                            "speaker_label": "spk_0",
                            "end_time": "11.55"
                        },
                        {
                            "start_time": "11.55",
                            "speaker_label": "spk_0",
                            "end_time": "11.76"
                        },
                        {
                            "start_time": "11.77",
                            "speaker_label": "spk_0",
                            "end_time": "12.11"
                        },
                        {
                            "start_time": "12.11",
                            "speaker_label": "spk_0",
                            "end_time": "12.42"
                        },
                        {
                            "start_time": "12.42",
                            "speaker_label": "spk_0",
                            "end_time": "12.56"
                        },
                        {
                            "start_time": "12.56",
                            "speaker_label": "spk_0",
                            "end_time": "13.08"
                        },
                        {
                            "start_time": "13.08",
                            "speaker_label": "spk_0",
                            "end_time": "13.34"
                        },
                        {
                            "start_time": "13.34",
                            "speaker_label": "spk_0",
                            "end_time": "13.91"
                        },
                        {
                            "start_time": "13.91",
                            "speaker_label": "spk_0",
                            "end_time": "14.05"
                        },
                        {
                            "start_time": "14.05",
                            "speaker_label": "spk_0",
                            "end_time": "14.38"
                        },
                        {
                            "start_time": "14.38",
                            "speaker_label": "spk_0",
                            "end_time": "14.91"
                        }
                    ]
                }
            ]
        },
        "items": [
            {
                "start_time": "3.94",
                "end_time": "4.17",
                "alternatives": [
                    {
                        "confidence": "0.3686",
                        "content": "So"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "4.18",
                "end_time": "4.31",
                "alternatives": [
                    {
                        "confidence": "0.9998",
                        "content": "the"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "4.31",
                "end_time": "4.95",
                "alternatives": [
                    {
                        "confidence": "0.8866",
                        "content": "17th"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "6.03",
                "end_time": "6.18",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "this"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "6.18",
                "end_time": "6.47",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "morning"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "alternatives": [
                    {
                        "confidence": "0.0000",
                        "content": ","
                    }
                ],
                "type": "punctuation"
            },
            {
                "start_time": "6.47",
                "end_time": "7.18",
                "alternatives": [
                    {
                        "confidence": "0.9997",
                        "content": "demonstrators"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "7.19",
                "end_time": "7.85",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "blocked"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "8.34",
                "end_time": "8.5",
                "alternatives": [
                    {
                        "confidence": "0.7914",
                        "content": "of"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "8.51",
                "end_time": "8.98",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "access"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "8.98",
                "end_time": "9.13",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "to"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "9.13",
                "end_time": "9.25",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "the"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "9.25",
                "end_time": "9.59",
                "alternatives": [
                    {
                        "confidence": "0.6497",
                        "content": "Brian"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "9.59",
                "end_time": "10.29",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "administration"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "10.29",
                "end_time": "10.69",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "building"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "alternatives": [
                    {
                        "confidence": "0.0000",
                        "content": ","
                    }
                ],
                "type": "punctuation"
            },
            {
                "start_time": "11.06",
                "end_time": "11.24",
                "alternatives": [
                    {
                        "confidence": "0.9809",
                        "content": "and"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "11.25",
                "end_time": "11.55",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "after"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "11.55",
                "end_time": "11.76",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "that"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "alternatives": [
                    {
                        "confidence": "0.0000",
                        "content": ","
                    }
                ],
                "type": "punctuation"
            },
            {
                "start_time": "11.77",
                "end_time": "12.11",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "picket"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "12.11",
                "end_time": "12.42",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "lines"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "12.42",
                "end_time": "12.56",
                "alternatives": [
                    {
                        "confidence": "0.9788",
                        "content": "were"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "12.56",
                "end_time": "13.08",
                "alternatives": [
                    {
                        "confidence": "1.0000",
                        "content": "established"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "13.08",
                "end_time": "13.34",
                "alternatives": [
                    {
                        "confidence": "0.9956",
                        "content": "around"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "13.34",
                "end_time": "13.91",
                "alternatives": [
                    {
                        "confidence": "0.9549",
                        "content": "Ballantine"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "13.91",
                "end_time": "14.05",
                "alternatives": [
                    {
                        "confidence": "0.9985",
                        "content": "and"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "14.05",
                "end_time": "14.38",
                "alternatives": [
                    {
                        "confidence": "0.2558",
                        "content": "Rolls"
                    }
                ],
                "type": "pronunciation"
            },
            {
                "start_time": "14.38",
                "end_time": "14.91",
                "alternatives": [
                    {
                        "confidence": "0.7122",
                        "content": "halls"
                    }
                ],
                "type": "pronunciation"
            },
        ]
    },
    "status": "COMPLETED"
}
```

## Kaldi <a id='MGMSpeechtotext-Kaldi'></a>

**URL: **[[https://github.com/kaldi-asr/kaldi](https://github.com/kaldi-asr/kaldi)]

Official documentation:  Kaldi Documentation \| [HIPSTAS Kaldi
instance]{rel="nofollow"}

### **Basic information** <a id='MGMSpeechtotext-Basicinformation.1'></a>

-----------------------------------------------------------------------
| **Open source or proprietary**   | Open source                      |
-----------------------------------------------------------------------
| **Cost**                         | Free                             |
-----------------------------------------------------------------------
| **Input**                        | 16kHz wav; but this              |
|                                  | containerized version contains a |
|                                  | bash script that converts MP3,   |
|                                  | MP4, WAV, and MOV files to the   |
|                                  | appropriate spec before sending  |
|                                  | to Kaldi scripts.                |
-----------------------------------------------------------------------
| **Output**                       | - JSON and txt file\             |
|                                  | - word-timestamped JSON (see     |
|                                  | [[https://americanarchivepb.word |
|                                  | press.com/2018/06/13/aapb-transc |
|                                  | ription-workflow-part-1/](https: |
|                                  | //americanarchivepb.wordpress.co |
|                                  | m/2018/06/13/aapb-transcription- |
|                                  | workflow-part-1/)] |
|                                  | for an example)                  |
-----------------------------------------------------------------------
| **Speaker                        | [No] |
| diarization/identification**     |                                  |
-----------------------------------------------------------------------
| **Languages Supported**          | English                          |
-----------------------------------------------------------------------
| **Other features**               | \                                |
-----------------------------------------------------------------------
| **Custom vocabulary**            | No                               |
-----------------------------------------------------------------------
| **Programming languages**        | Written in C--, bindings for     |
|                                  | Python and BASH                  |
-----------------------------------------------------------------------
| **Other tech notes**             | This version is containerized.   |
-----------------------------------------------------------------------
| **Privacy/Access**               | [Will inherit whatever security  |
|                                  | protocols IU requires in IT      |
|                                  | syste                            |
|                                  | ms.] |
-----------------------------------------------------------------------

### Evaluation <a id='MGMSpeechtotext-Evaluation.1'></a>

------------------------------------------------------------------------
| **Input  | 16kHz WAV audio file                                      |
| f        |                                                           |
| ormats** |                                                           |
------------------------------------------------------------------------
| **Output | The WGBH fork outputs JSON with word-level timestamps and |
| f        | confidence as well as plain text                          |
| ormats** |                                                           |
------------------------------------------------------------------------
| **Ac     | 46% average accuracy (or 64% WER) across our samples      |
| curacy** |                                                           |
------------------------------------------------------------------------
| **Pr     | 4x-real-time                                              |
| ocessing |                                                           |
| time**   |                                                           |
------------------------------------------------------------------------
| **C      | Each container requires at least 1 CPU an 6GB of memory.  |
| omputing |                                                           |
| r        |                                                           |
| esources |                                                           |
| re       |                                                           |
| quired** |                                                           |
------------------------------------------------------------------------
| **Growth | N/A                                                       |
| rate**   |                                                           |
------------------------------------------------------------------------
| **Social | Uses open source tool. If AMP contributes to code this    |
| impact** | will contribute to the community. Kaldi can be trained,   |
|          | so there is more control over the output, but training a  |
|          | model is difficult and time consuming. The same level of  |
|          | care would need to be taken for Kaldi as for commercial   |
|          | services to ensure that the risks of unintended           |
|          | consequences are mitigated.                               |
------------------------------------------------------------------------
| **Cost** | Cost is related to cost of IU servers and the average     |
|          | throughput by users.                                      |
------------------------------------------------------------------------
| **S      | Open source community. Support is only via goodwill from  |
| upport** | the community. Kaldi has an active community forum.       |
------------------------------------------------------------------------
| **Int    | [N/A]                         |
| egration |                                                           |
| capabi   |                                                           |
| lities** |                                                           |
------------------------------------------------------------------------
| **Tr     | A requirement for successful training of Kaldi would be   |
| aining** | one or more expert speech recognition researchers to      |
|          | manage model development and training for all unique      |
|          | recording scenarios (e.g, clear english with one speaker  |
|          | and no background noise and one specific type of accent;  |
|          | clear english with two speakers and no background noise   |
|          | and noticeable southern accent, etc.) --- additionally    |
|          | the type of content will require different models (e.g.,  |
|          | english read out of the WSJ, poetry, weather news; sports |
|          | news, theater, etc.).                                     |
------------------------------------------------------------------------

### [Installation & requirements] <a id='MGMSpeechtotext-Installation&requirements'></a>

Our version of Kaldi runs using Docker

`docker pull hipstas/kaldi-pop-up-archive `

### [Example Usage] <a id='MGMSpeechtotext-ExampleUsage.1'></a>

See also this [full
walkthrough](https://drive.google.com/drive/folders/1o-iO1ciBbUprTA9o5MWlKtdNuUyGyuDJ) on Google Drive

**\<tool name\> Example**

``` 
```

Example Output

**\<tool name\> Output**

``` 
```

# Other evaluated tools <a id='MGMSpeechtotext-Otherevaluatedtools'></a>

## Google Cloud STT <a id='MGMSpeechtotext-GoogleCloudSTT'></a>

**URL:** [[https://cloud.google.com/speech-to-text/](https://cloud.google.com/speech-to-text/)]

### **Basic information** <a id='MGMSpeechtotext-Basicinformation.2'></a>

  ---------------------------------------- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Open source or proprietary**           Proprietary
  **Cost**                                 \$0.006 / 15 seconds (\$0.009 / 15 seconds for video)
  **Input**                                Supported encodings: FLAC, LINEAR16, MULAW, AMR, AMR_WB, OGG_OPUS, SPEEX_WITH_HEADER_BYTE
  **Output**                               JSON
  **Speaker diarization/identification**   Yes (Beta)
  **Languages Supported**                  [120 languages and dialects](https://cloud.google.com/speech-to-text/docs/languages)
  **Custom vocabulary**                    [Yes, up to 500 phrases per request, 10,000 total characters per request, 100 characters per phrase](https://cloud.google.com/speech-to-text/docs/basics#phrase-hints)
  **Programming languages**                REST API (easy from many languages). Libraries for C#, Go, Java, Node.js, PHP, Python, Ruby
  **Privacy/Access**                       Google offers a lower rate for opting in to data logging, but they are not specific about uses of the data
  ---------------------------------------- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Evaluation**

------------------------------------------------------------------------
| **Input  | Encodings: MP3 (beta), FLAC, LINEAR16, MULAW, AMR,        |
| f        | OGG_OPUS. See documentation for required sample rate for  |
| ormats** | each:                                                     |
|          | [https://cl                                               |
|          | oud.google.com/speech-to-text/docs/encoding](https://clou |
|          | d.google.com/speech-to-text/docs/encoding)                                           |
------------------------------------------------------------------------
| **Output | JSON with word-level timestamps, and \"sentence\"-level   |
| f        | confidence (ability to enable word confidence). JSON      |
| ormats** | output needs to be reshaped by script into text or VTT    |
|          | formats for use in production.                            |
------------------------------------------------------------------------
| **Ac     | 55% average accuracy (or 45% WER) across our samples      |
| curacy** |                                                           |
------------------------------------------------------------------------
| **Pr     | .16x-real-time                                            |
| ocessing |                                                           |
| time**   |                                                           |
------------------------------------------------------------------------
| **C      | N/A (cloud-based)                                         |
| omputing |                                                           |
| r        |                                                           |
| esources |                                                           |
| re       |                                                           |
| quired** |                                                           |
------------------------------------------------------------------------
| **Growth | N/A                                                       |
| rate**   |                                                           |
------------------------------------------------------------------------
| **Social | Google\'s algorithm is proprietary, It is unknown what    |
| impact** | pre-processing steps or models are used to generate       |
|          | transcripts or how results will change over time as the   |
|          | algorithm and models are changed. Custom vocabularies can |
|          | be used to train the model for certain words, but this    |
|          | training may not be useful for heterogeneous groups of    |
|          | materials. Google offers a lower rate for opting in to    |
|          | data logging, but they are not specific about uses of the |
|          | data, which may make it an undesirable choice for         |
|          | processing materials that will not be made public.        |
------------------------------------------------------------------------
| **Cost** | \$0.006 / 15 seconds (\$0.0004/second) for audio; \$0.009 |
|          | / 15 seconds for video (\$0.0006/second)                  |
------------------------------------------------------------------------
| **S      | Well documented. Professional support team and many       |
| upport** | community support forums                                  |
------------------------------------------------------------------------
| **Int    | Google makes it easy to integrate Google Cloud STT into a |
| egration | pipeline of other Google services, such as Google Cloud   |
| capabi   | for storage and Natural Language for NLP. If not using    |
| lities** | Google Cloud for primary storage, assets must still be    |
|          | transferred to Google Cloud in order to run them through  |
|          | STT.                                                      |
------------------------------------------------------------------------
| **Tr     | Google offers four models to choose from:                 |
| aining** | command_and_search, phone_call, video (premium model that |
|          | costs more), and default. (Currently only phone_call      |
|          | allows speaker diarization) It does not yet offer custom  |
|          | vocabularies, but does offer \"phrase hints\"             |
------------------------------------------------------------------------

## [Mozilla DeepSpeech] <a id='MGMSpeechtotext-MozillaDeepSpeech'></a>

**URL: **[https://github.com/mozilla/DeepSpeech](https://github.com/mozilla/DeepSpeech) & [https://research.mozilla.org/machine-learning/](https://research.mozilla.org/machine-learning/)\
**Official
documentation: **[https://github.com/mozilla/DeepSpeech](https://github.com/mozilla/DeepSpeech)

### **Basic information** <a id='MGMSpeechtotext-Basicinformation.3'></a>

  ---------------------------------------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Open source or proprietary**           Open source
  **Cost**                                 Compute cost (if running on cloud services)
  **Input**                                Currently only WAVE files with 16-bit, 16 kHz, mono are supported
  **Output**                               Plain text
  **Speaker diarization/identification**   No
  **Languages Supported**                  English
  **Custom vocabulary**                    Yes
  **Training data**                        Global Speech dataset (from Common Voices project\--diverse range of voices)
  **Programming languages**                Python, but there are a few other bindings. Early java JNI [https://github.com/mozilla/DeepSpeech/tree/master/native_client/java](https://github.com/mozilla/DeepSpeech/tree/master/native_client/java)
  **Privacy/Access**                       Will inherit whatever security protocols IU requires in IT systems.
  ---------------------------------------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

### **Evaluation** <a id='MGMSpeechtotext-Evaluation.2'></a>

------------------------------------------------------------------------
| **Input  | 16bit mono WAV audio file                                 |
| f        |                                                           |
| ormats** |                                                           |
------------------------------------------------------------------------
| **Output | Plain text only                                           |
| f        |                                                           |
| ormats** |                                                           |
------------------------------------------------------------------------
| **Ac     | 25% average accuracy (or 75% WER) across our samples      |
| curacy** |                                                           |
------------------------------------------------------------------------
| **Pr     | .25x-real-time                                            |
| ocessing |                                                           |
| time**   |                                                           |
------------------------------------------------------------------------
| **Social | Deep Speech can be trained, so there is more control over |
| impact** | the output, but training a model is difficult and time    |
|          | consuming. The same level of care would need to be taken  |
|          | for Deep Speech as for commercial services to ensure that |
|          | the risks of unintended consequences are mitigated.       |
|          | Mozilla claims a more diverse body of training data       |
|          | (Project Common Voice) to represent a wider variety of    |
|          | dialects, so while current outputs are still very         |
|          | inaccurate, future versions may prove to offer more       |
|          | accurate transcripts.                                     |
------------------------------------------------------------------------
| **Cost** | Cost is related to cost of IU servers and the average     |
|          | throughput by users.                                      |
------------------------------------------------------------------------
| **S      | Open source community. Support is only via goodwill from  |
| upport** | the community. Deep Speech has an active user community:  |
|          | [https://discourse.mozilla.org/c/deep-speech](ht          |
|          | tps://discourse.mozilla.org/c/deep-speech)                                           |
------------------------------------------------------------------------
| **Int    | Deep Speech does not offer timestamps, so its use may be  |
| egration | limited for other purposes beyond keyword searchable      |
| capabi   | transcripts.                                              |
| lities** |                                                           |
------------------------------------------------------------------------
| **Tr     | Deep Speech allows training and looks easier to train     |
| aining** | than Kaldi, but this will still take time and expertise   |
|          | to get desired results. Different types of content will   |
|          | require different models.                                 |
------------------------------------------------------------------------

[Example
Usage]

**\<tool name\> Example**

``` 
```

### Example Output <a id='MGMSpeechtotext-ExampleOutput.1'></a>

**\<tool name\> Output**

``` 
```

## [PocketSphinx/CMUSphinx] <a id='MGMSpeechtotext-PocketSphinx/CMUSphinx .auto-cursor-target'></a>

**URL & official
documentation:** [[https://cmusphinx.github.io/](https://cmusphinx.github.io/)]

### **Basic information** <a id='MGMSpeechtotext-Basicinformation.4'></a>

  ---------------------------------------- ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Open source or proprietary**           Open source
  **Cost**                                 Free
  **Input**                                WAVE (16 bit, mono 8 kHz or 16kHz) only
  **Output**                               Plain text
  **Speaker diarization/identification**   [[Integration with LIUM tools](https://cmusphinx.github.io/wiki/speakerdiarization/)]
  **Languages Supported**                  Prebuilt models for: Mandarin, Indian English, Catalan, German, Greek, French, Dutch, US English, Spanish, Italian, Hindi, Russian, Kazakh
  **Custom vocabulary**                    [[Yes](https://cmusphinx.github.io/wiki/tutorialdict/)]
  **Training data**                        Unsure what the prebuilt models are trained on; ability to train your own
  **Programming languages**                Java, C
  **Privacy/Access**                       Everything is handled locally, so it is what we make it
  ---------------------------------------- ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

### **Evaluation** <a id='MGMSpeechtotext-Evaluation.3'></a>

------------------------------------------------------------------------
| **Input  | 16bit mono WAV audio file                                 |
| f        |                                                           |
| ormats** |                                                           |
------------------------------------------------------------------------
| **Output | Sphinx4 outputs plain text, but timestamps could also be  |
| f        | generated with some effort learning the tool. (Learning   |
| ormats** | curve is steep.)                                          |
------------------------------------------------------------------------
| **Ac     | 24% average accuracy (or 76% WER) across our samples      |
| curacy** |                                                           |
------------------------------------------------------------------------
| **Pr     | .65x-real-time                                            |
| ocessing |                                                           |
| time**   |                                                           |
------------------------------------------------------------------------
| **Social | Sphinx can be trained, so there is more control over the  |
| impact** | output, but training a model is difficult and time        |
|          | consuming. The same level of care would need to be taken  |
|          | for Sphinx as for commercial services to ensure that the  |
|          | risks of unintended consequences are mitigated.           |
------------------------------------------------------------------------
| **Cost** | Cost is related to cost of IU servers and the average     |
|          | throughput by users.                                      |
------------------------------------------------------------------------
| **S      | Open source community. Support is only via goodwill from  |
| upport** | the community.                                            |
------------------------------------------------------------------------
| **Tr     | Sphinx 4 allows training, but this will still take time   |
| aining** | and expertise to get desired results.                     |
------------------------------------------------------------------------

### [Example Usage] <a id='MGMSpeechtotext-ExampleUsage.2'></a>

**\<tool name\> Example**

``` 
```

### Example Output <a id='MGMSpeechtotext-ExampleOutput.2'></a>

**\<tool name\> Output**

``` 
```


## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif)
[segmentation-workflow.png](attachments/683706415/683707241.png)
(image/png)\
![](images/icons/bullet_blue.gif)
[STT.png](attachments/683706415/683707187.png) (image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

