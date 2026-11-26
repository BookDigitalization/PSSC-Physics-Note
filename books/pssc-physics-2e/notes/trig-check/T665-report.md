# T665 report (p.665, tan 0-44) - redo
Method: no PDF text layer, no OCR, no source. 9 bands at 400 dpi (5 rows each), each viewed with Read and compared cell by cell against the transcription (T665.txt, 45 rows x 11 values + D2).
Bands: build/recheck/trig/T665/band01.png (0-4), band02 (5-9), band03 (10-14), band04 (15-19), band05 (20-24), band06 (25-29), band07 (30-34), band08 (35-39), band09 (40-44).
diff.py: 45 rows, 0 differences. No cell re-zoom needed. No doubtful cells.
Honest note: the first pass was from the 200 dpi page image (not text layer); the redo confirmed every band identical.

Sample rows as read on the bands:
- 0 : .0000 .0017 .0035 .0052 .0070 .0087 .0105 .0122 .0140 .0157 .0175 | 89
- 22: .4040 .4061 .4081 .4101 .4122 .4142 .4163 .4183 .4204 .4224 .4245 | 67
- 44: .9657 .9691 .9725 .9759 .9793 .9827 .9861 .9896 .9930 .9965 1.000 | 45

69/68 oddity: zoomed at 700 dpi (build/recheck/trig/T665/zoom69.png): right-hand "69" and "68" carry a damaged degree sign (open arc like a superscript "c") instead of a closed small circle; 67 shows a normal circle. Printing defect; values are 69 and 68 degrees.
Header .0-.9, footer .9-.0, "tan (read down)", "cot (read up)", "APPENDIX 665": match source (`// p.665`, captions present).
