1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [Archived Pages](Archived-Pages)
4.  [Phase 2 MGM Evaluations](Phase-2-MGM-Evaluations)

# MGM - Shot Detection <a id='title-text'></a> <a id='title-heading .pagetitle'></a>


-   [Category description and use
    cases](#MGMShotDetection-Categorydescriptionandusecases)
-   [Output standard](#MGMShotDetection-Outputstandard)
-   [Recommended tool(s)](#MGMShotDetection-Recommendedtool(s))
    -   [Azure Video Indexer](#MGMShotDetection-AzureVideoIndexer)
    -   [PySceneDetect](#MGMShotDetection-PySceneDetect)
-   [Other evaluated tools](#MGMShotDetection-Otherevaluatedtools)
    -   [Google Cloud Video
        Intelligence](#MGMShotDetection-GoogleCloudVideoIntelligence)
-   [Evaluation summary](#MGMShotDetection-Evaluationsummary)

# Category description and use cases <a id='MGMShotDetection-Categorydescriptionandusecases'></a>

### Workflow example: <a id='MGMShotDetection-Workflowexample:'></a>

![](attachments/683706233/683707223.png)

# Output standard <a id='MGMShotDetection-Outputstandard'></a>

**Summary:** 


  ------------------- -------------- ---------------- ---------------------------------------------------
  **Element**         **Datatype**   **Obligation**   **Definition**
  media               object         required         Wrapper for metadata about the source media file.
  media.filename      string         required         Filename of the source file.
  media.duration      string         required         The duration of the source file..
  shots               array          required         The list of shots in the video. 
  shots\[\*\]         object         optional         A shot in a video. 
  shots\[\*\].type    string         required         The type of shot, "scene" or "shot".
  shots\[\*\].start   string         required         The start time in seconds (s.fff).
  shots\[\*\].end     string         required         The end time in seconds (s.fff).
  ------------------- -------------- ---------------- ---------------------------------------------------

### JSON Schema <a id='MGMShotDetection-JSONSchema'></a>

**Schema**[[ ][Expand
source]][]

``` 
{
    "$schema": "http://json-schema.org/schema#",
    "type": "object",
    "title": "Shot Detection Schema",
    "required": [
        "media",
        "shots"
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
                    "examples": [
                        "myfile.wav"
                    ]
                },
                "duration": {
                    "type": "string",
                    "title": "Duration",
                    "description": "Duration of the source file.",
                    "default": "",
                    "examples": [
                        "25.888"
                    ]
                }
            }
        },
        "shots": {
            "type": "array",
            "title": "Shots",
            "description": "The shots and/or scenes in a video.",
            "items": {
                "type": "object",
                "required": [
                    "type",
                    "start",
                    "end"
                ],
                "additionalProperties": false,
                "properties": {
                    "type": {
                        "type": "string",
                        "title": "Type",
                        "description": "The type of shot, 'scene' or 'shot'.",
                        "enum": [
                            "scene",
                            "shot"
                        ]
                    },
                    "start": {
                        "type": "string",
                        "title": "Start.",
                        "description": "Start time in seconds",
                        "default": 0.0,
                        "examples": [
                            "123.45"
                        ]
                    },
                    "end": {
                        "type": "string",
                        "title": "End",
                        "description": "End time in seconds",
                        "default": 0.0,
                        "examples": [
                            "123.45"
                        ]
                    }
                }
            }
        }
    }
}
```

### Sample output <a id='MGMShotDetection-Sampleoutput'></a>

**Sample Output**[[ ][Expand
source]][]

``` 
{
    "media": {
        "filename": "myvideo.mp4",
        "duration": "45.35"
     },
    "shots": [
        {
            "type": "scene",
            "start": "0.0",
            "end": "45.35"
        },
        {
            "type": "shot",
            "start": "0.0",
            "end": "10.89"
        },
        {
            "type": "shot",
            "start": "10.89",
            "end": "19.4"
        },
        {
            "type": "shot",
            "start": "19.4",
            "end": "45.35"
        }
    ]
}
```


# Recommended tool(s) <a id='MGMShotDetection-Recommendedtool(s)'></a>

## Azure Video Indexer <a id='MGMShotDetection-AzureVideoIndexer'></a>

**Official documentation:** \<link\>

**Language:** 

**Description: **

**Cost:** \<\$ OR Free (open source)\>

**Social impact:** 

**Notes:** 

### Installation & requirements <a id='MGMShotDetection-Installation&requirements'></a>


### Parameters <a id='MGMShotDetection-Parameters'></a>

[Input
formats]


### Example Usage <a id='MGMShotDetection-ExampleUsage'></a>

**\<tool name\> Example**

``` 
```

### Example Output <a id='MGMShotDetection-ExampleOutput'></a>

**\<tool name\> Output**

``` 
```

## PySceneDetect <a id='MGMShotDetection-PySceneDetect'></a>

**Official
documentation:** [https://pyscenedetect.readthedocs.io/](https://pyscenedetect.readthedocs.io/)

**Language:** Python

**Description:** PySceneDetect [is an open-source command-line
application and Python library
for ]detecting scene changes in videos. 

**Cost:** Free (open source)

**Social impact:** 

**Notes:** See also [this Colab
notebook](https://colab.research.google.com/drive/1MYBsypoEL2tCLvazMSZKEEJqn9oAq90t#scrollTo=Zi7VM4P656S5).

### Installation & requirements <a id='MGMShotDetection-Installation&requirements.1'></a>

Can be installed via pip: \`pip install scenedetect\`

### Parameters <a id='MGMShotDetection-Parameters.1'></a>

Input formats: mp4, likely others?

### Example Usage <a id='MGMShotDetection-ExampleUsage.1'></a>

Can be used as a python library (which we don\'t have an example of) or
run from the command line and the output reshaped to our JSON format:

**pyscenedetect Command Line Example**

``` 
scenedetect --input "video.mp4" --output output/path detect-content 
```

[Example
Output]

Default output is a CSV, where the first row is a list of scene ending
timecodes, and the second row begins a table with timecode information
(see below). There is code in the [pyscenedetect Colab
notebook](https://colab.research.google.com/drive/1MYBsypoEL2tCLvazMSZKEEJqn9oAq90t#scrollTo=Zi7VM4P656S5) for reshaping this output to our standard JSON.

<table class="wrapped confluenceTable">
<tbody>
<tr>
<td class="confluenceTd">Timecode List:</td>
<td class="confluenceTd" style="text-align: right;">0:00:11</td>
<td class="confluenceTd" style="text-align: right;">0:00:19</td>
<td class="confluenceTd" style="text-align: right;">0:00:26</td>
<td class="confluenceTd" style="text-align: right;">0:00:28</td>
<td class="confluenceTd" style="text-align: right;">0:00:30</td>
<td class="confluenceTd" style="text-align: right;">0:00:35</td>
<td class="confluenceTd" style="text-align: right;">0:00:36</td>
<td class="confluenceTd" style="text-align: right;">0:00:37</td>
<td class="confluenceTd" style="text-align: right;"><br />
</td>
</tr>
<tr>
<td class="confluenceTd">Scene Number</td>
<td class="confluenceTd" style="text-align: right;">Start Frame</td>
<td class="confluenceTd" style="text-align: right;">Start Timecode</td>
<td class="confluenceTd" style="text-align: right;">Start Time
(seconds)</td>
<td class="confluenceTd" style="text-align: right;">End Frame</td>
<td class="confluenceTd" style="text-align: right;">End Timecode</td>
<td class="confluenceTd" style="text-align: right;">End Time
(seconds)</td>
<td class="confluenceTd" style="text-align: right;">Length (frames)</td>
<td class="confluenceTd" style="text-align: right;">Length
(timecode)</td>
<td class="confluenceTd" style="text-align: right;"><p>Length
(seconds)</p></td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">1</td>
<td class="confluenceTd" style="text-align: right;">0</td>
<td class="confluenceTd" style="text-align: right;">0:00:00</td>
<td class="confluenceTd" style="text-align: right;">0</td>
<td class="confluenceTd" style="text-align: right;">332</td>
<td class="confluenceTd" style="text-align: right;">0:00:11</td>
<td class="confluenceTd" style="text-align: right;">11.067</td>
<td class="confluenceTd" style="text-align: right;">332</td>
<td class="confluenceTd" style="text-align: right;">0:00:11</td>
<td class="confluenceTd" style="text-align: right;">11.067</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">2</td>
<td class="confluenceTd" style="text-align: right;">332</td>
<td class="confluenceTd" style="text-align: right;">0:00:11</td>
<td class="confluenceTd" style="text-align: right;">11.067</td>
<td class="confluenceTd" style="text-align: right;">577</td>
<td class="confluenceTd" style="text-align: right;">0:00:19</td>
<td class="confluenceTd" style="text-align: right;">19.233</td>
<td class="confluenceTd" style="text-align: right;">245</td>
<td class="confluenceTd" style="text-align: right;">0:00:08</td>
<td class="confluenceTd" style="text-align: right;">8.167</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">3</td>
<td class="confluenceTd" style="text-align: right;">577</td>
<td class="confluenceTd" style="text-align: right;">0:00:19</td>
<td class="confluenceTd" style="text-align: right;">19.233</td>
<td class="confluenceTd" style="text-align: right;">770</td>
<td class="confluenceTd" style="text-align: right;">0:00:26</td>
<td class="confluenceTd" style="text-align: right;">25.667</td>
<td class="confluenceTd" style="text-align: right;">193</td>
<td class="confluenceTd" style="text-align: right;">0:00:06</td>
<td class="confluenceTd" style="text-align: right;">6.433</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">4</td>
<td class="confluenceTd" style="text-align: right;">770</td>
<td class="confluenceTd" style="text-align: right;">0:00:26</td>
<td class="confluenceTd" style="text-align: right;">25.667</td>
<td class="confluenceTd" style="text-align: right;">844</td>
<td class="confluenceTd" style="text-align: right;">0:00:28</td>
<td class="confluenceTd" style="text-align: right;">28.133</td>
<td class="confluenceTd" style="text-align: right;">74</td>
<td class="confluenceTd" style="text-align: right;">0:00:02</td>
<td class="confluenceTd" style="text-align: right;">2.467</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">5</td>
<td class="confluenceTd" style="text-align: right;">844</td>
<td class="confluenceTd" style="text-align: right;">0:00:28</td>
<td class="confluenceTd" style="text-align: right;">28.133</td>
<td class="confluenceTd" style="text-align: right;">914</td>
<td class="confluenceTd" style="text-align: right;">0:00:30</td>
<td class="confluenceTd" style="text-align: right;">30.467</td>
<td class="confluenceTd" style="text-align: right;">70</td>
<td class="confluenceTd" style="text-align: right;">0:00:02</td>
<td class="confluenceTd" style="text-align: right;">2.333</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">6</td>
<td class="confluenceTd" style="text-align: right;">914</td>
<td class="confluenceTd" style="text-align: right;">0:00:30</td>
<td class="confluenceTd" style="text-align: right;">30.467</td>
<td class="confluenceTd" style="text-align: right;">1045</td>
<td class="confluenceTd" style="text-align: right;">0:00:35</td>
<td class="confluenceTd" style="text-align: right;">34.833</td>
<td class="confluenceTd" style="text-align: right;">131</td>
<td class="confluenceTd" style="text-align: right;">0:00:04</td>
<td class="confluenceTd" style="text-align: right;">4.367</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">7</td>
<td class="confluenceTd" style="text-align: right;">1045</td>
<td class="confluenceTd" style="text-align: right;">0:00:35</td>
<td class="confluenceTd" style="text-align: right;">34.833</td>
<td class="confluenceTd" style="text-align: right;">1084</td>
<td class="confluenceTd" style="text-align: right;">0:00:36</td>
<td class="confluenceTd" style="text-align: right;">36.133</td>
<td class="confluenceTd" style="text-align: right;">39</td>
<td class="confluenceTd" style="text-align: right;">0:00:01</td>
<td class="confluenceTd" style="text-align: right;">1.3</td>
</tr>
<tr>
<td class="confluenceTd" style="text-align: right;">8</td>
<td class="confluenceTd" style="text-align: right;">1084</td>
<td class="confluenceTd" style="text-align: right;">0:00:36</td>
<td class="confluenceTd" style="text-align: right;">36.133</td>
<td class="confluenceTd" style="text-align: right;">1114</td>
<td class="confluenceTd" style="text-align: right;">0:00:37</td>
<td class="confluenceTd" style="text-align: right;">37.133</td>
<td class="confluenceTd" style="text-align: right;">30</td>
<td class="confluenceTd" style="text-align: right;">0:00:01</td>
<td class="confluenceTd" style="text-align: right;">1</td>
</tr>
</tbody>
</table>

# Other evaluated tools <a id='MGMShotDetection-Otherevaluatedtools'></a>

## Google Cloud Video Intelligence <a id='MGMShotDetection-GoogleCloudVideoIntelligence'></a>

**Official documentation:** [Google Cloud Video Intelligence
Documentation](https://cloud.google.com/video-intelligence/docs/analyze-shots)

**Language:** 

**Description: **

**Cost:** \<\$ OR Free (open source)\>

**Social impact:** 

**Notes:** 

### Installation & requirements <a id='MGMShotDetection-Installation&requirements.2'></a>


### Parameters <a id='MGMShotDetection-Parameters.2'></a>


### Input formats <a id='MGMShotDetection-Inputformats'></a>


### Example Usage <a id='MGMShotDetection-ExampleUsage.2'></a>

**\<tool name\> Example**

``` 
```

### Example Output <a id='MGMShotDetection-ExampleOutput.1'></a>

**\<tool name\> Output**

``` 
```

# Evaluation summary <a id='MGMShotDetection-Evaluationsummary'></a>

See [Shot detection
analysis](https://docs.google.com/document/d/1l8OXhLTjjPBuWtg9ONgIIRtXWoGqIr3W6ZRWioekYIs/edit)

## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif)
[segmentation-workflow.png](attachments/683706233/683707152.png)
(image/png)\
![](images/icons/bullet_blue.gif) [shot detection
wf diagram.png](attachments/683706233/683707223.png) (image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

