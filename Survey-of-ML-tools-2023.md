1.  [AMP: Audiovisual Metadata Platform](Home)
2.  [Documentation](Documentation)
3.  [For Developers](For-Developers)

# Survey of ML tools 2023 <a id='title-text'></a> <a id='title-heading .pagetitle'></a>


Tool evaluation categories:

-   Video
    -   VCLS - Video classification (black/colorbars/noise)
    -   OBJ - Object detection
    -   OCR - Optical character recognition
    -   SCE - Scene/Shot detection
    -   FACE - Face detection
-   Audio
    -   ACLS - Audio classification (speech/noise/music/silence)
    -   STT - Speech to Text
    -   SPK - Speaker detection (diarization)
-   Other
    -   NER = Named entity recognition (People, Places, Brands, etc)
    -   TOP = Topical determination
    -   SEN = Sentiment detection
    -   EMO = Emotion

  ------------ -------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- -------------------------------------------------------
  \                                                                                                                             Video                                                                                                                                                                                                                                                                                   Audio                                                                                                                                                                   Other                                                                                                                                                                   

  Tool         Local                                                    GPU                                                     VCLS                                                    OBJ                                                     OCR                                                     SCE                                                     FACE                                                    ACLS                                                    STT                                                     SPK                                                     NER                                                     TOP                                                     SEN                                                     EMO

  ​Azure Video  ![(error)](images/icons/emoticons/error.svg)​                                                                                      emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}

  Whisper      ![(tick)](images/icons/emoticons/check.svg)                               emoji-short-name=":tick:"}                                                                                                                                                                                                                                                                                                                                                                              emoji-short-name=":tick:"}                                                                                                                                                                                                                                                              

  INA Speech   ![(tick)](images/icons/emoticons/check.svg)                               emoji-short-name=":tick:"}                                                                                                                                                                                                                                                                                                                      emoji-short-name=":tick:"}                                                                                                                                                                                                                                                                                                                      

  AWS          ![(error)](images/icons/emoticons/error.svg)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              

  AWS          ![(error)](images/icons/emoticons/error.svg)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              

  MediaPipe    ![(tick)](images/icons/emoticons/check.svg)                               emoji-short-name=":tick:"}                                                                                      emoji-short-name=":tick:"}                                                                                                                                              emoji-short-name=":tick:"}                              emoji-short-name=":tick:"}                                                                                                                                                                                                                                                              emoji-short-name=":tick:"}                              

  \            \                                                        \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \

  \            \                                                        \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \                                                       \
  ------------ -------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- ------------------------------------------------------- -------------------------------------------------------

## Azure Video Indexer <a id='SurveyofMLtools2023-AzureVideoIndexer .auto-cursor-target'></a>

The quality depends greatly on whether or not the advanced levels are
chosen.  For example for ACLS it will only identify silence.

There\'s no word-level STT.  Object/Face detection doesn\'t include the
bounding box.


## Whisper <a id='SurveyofMLtools2023-Whisper'></a>


## INA Speech Segmenter <a id='SurveyofMLtools2023-INASpeechSegmenter'></a>

It will support a GPU and actively looks for one, but fails due to a
library dependency. 

Document generated by Confluence on Feb 25, 2025 10:39

