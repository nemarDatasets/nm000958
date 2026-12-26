# HHH: Functional near-infrared spectroscopy (fNIRS) dataset (Ren et al., 2026)

This derivative dataset contains 123 fNIRS recordings from 30 adults in a study of long-lag repetition learning. It includes haemoglobin concentration changes and trigger events. It excludes the simultaneous EEG, behavioural data and original archives.

## Source

[HHH](https://osf.io/gkr7h) is the registered OSF project title. To access the files, follow the OSF link in [Code and Data Availability, Ren et al. (2026)](https://pmc.ncbi.nlm.nih.gov/articles/PMC13673251/#sec35). The project is private when accessed directly. The paper is “Multiscale neural signatures of long-lag repetition learning: a simultaneous fNIRS–EEG study” (https://doi.org/10.1117/1.NPh.13.4.045001). The Authors field credits the study team from that publication.

The article link grants view-only access. On OSF, open Files and select `Repeat_fnirs.zip`. The conversion used `Repeat_fnirs.zip` version 1, dated 2026-04-06 (910,429,676 bytes). To verify the download before conversion, compare its SHA-256 checksum with the value below and in `code/conversion/inputs/archive_summary.json`.

`45d9a2971505e5e87b0bb9e456b80cf34956316064a461ac9a849e64b3fd817c`

The OSF project was last modified on 2026-04-23. The DOI above identifies the paper. OSF lists no project DOI.

## Licence and permission

- Licence of this dataset: CC-BY-4.0 (see `LICENSE`).
- The OSF project itself has no licence attached. The licence here rests on written permission from Jinglei Ren, first and corresponding author, sent by email on 2026-11-26: "I am happy to grant permission to publish the dataset on NEMAR under the CC BY 4.0 licence, with appropriate attribution to our original publication and OSF repository."
- The written permission was forwarded to NEMAR support on 2026-11-28.
- When reusing the data, cite the paper and the OSF project above.

## Ethics

The paper states: "This study was approved by the Institutional Review Board of Yale University. Written informed consent was obtained from all participants prior to participation."

## What is included

- 30 participants, 123 SNIRF recordings, 7.0045 hours in total.
- `task-repeat`: 120 recordings, four runs per participant.
- `task-repeatextra`: 3 additional exports from three of the same participants. Each has one start marker and 120 markers with code 1088. The paper does not specify their experimental condition.
- `derivatives/fnirs-montage/`: optode placement statements quoted from the paper.
- `derivatives/neuralreport/`: an automated signal quality report.
- `code/` contains conversion and quality-check scripts. See `code/README` for instructions. The converter rebuilds its input list from the archive and identifies extra runs by their trigger counts.

The conversion used all 123 LABNIRS time series CSV files in the fNIRS archive. It excluded 66 position CSV files and 283 MATLAB files, including vendor headers and filtered and SPM derivatives. The other two OSF files, `Repeat_eeg.zip` and `RTdata.mat`, were excluded because this conversion covers fNIRS only.

### Privacy of the converted files

This revision contains no source archives, original exports or participant crosswalk. In all 123 SNIRF files, `SubjectID` matches the numeric part of the BIDS label. Both `MeasurementDate` and `MeasurementTime` are `unknown`. The time vectors and event onsets give elapsed seconds.

The release contains no demographic data, so `participants.tsv` lists only `participant_id`. The paper analysed reaction times for 26 of the 30 participants because of missing triggers; the fNIRS recordings of all 30 are included.

## File organization and BIDS directory layout

Each `sub-*/nirs/` directory contains the SNIRF recordings, JSON sidecars, channel tables and event tables for one participant. The root contains `participants.tsv`, its data dictionary and the two task event dictionaries. The 268 NIRS channels per recording are the HbO and HbR channels. NeuralReport counts these channels and excludes the 134 miscellaneous HbT channels.

## Task and events

Participants judged whether visually presented English words were living or nonliving. Each standard `task-repeat` run has five blocks of six words: four repeated blocks that return in all four runs, and one novel block unique to the run. Each trial has a 500 ms fixation, a 2 s word and a jittered interval of 0.5 to 1 s.

The 4078 events have these `trial_type` values:

| trial_type | Source trigger code | Count | Meaning |
|---|---|---|---|
| repeated_word | 1088 | 3235 | inferred repeated trial in standard runs, condition uncertain in extra runs |
| novel_word | 4160 | 720 | trial from a novel block |
| recording_start | 2 | 123 | first sample of the recording |

The source does not define its trigger codes. The labels for standard runs were inferred from the counts per run (24 and 6) and the design in the paper. The source also does not say whether a trigger marks the fixation or the word. Durations are `n/a` because the source marks onsets only. The 3235 markers with code 1088 include 2875 in standard runs and 360 in extra exports. Five `task-repeat` runs have 23 repeated-word events instead of 24.

## Recording

- Device: Shimadzu LABNIRS, continuous wave, 40 emitter-detector pairs, 134 measurement channels, wavelengths 780, 805 and 830 nm (from the paper).
- Sampling rate: 8.13008 Hz (8.13 Hz rounded, 0.123 s per sample), the same in the source files and here.
- Each recording has 402 channels: 134 of oxygenated haemoglobin (HbO), 134 of deoxygenated haemoglobin (HbR) and 134 of total haemoglobin (HbT). HbT has the BIDS type `MISC`.
- Units are given as `mM.cm`. The exports do not state a unit. The manufacturer's convention represents concentration change multiplied by optical path length (see `code/facts.json`). The amplitude check in `code/qc/README` flags the scale. These values should not be interpreted as absolute concentrations.

## Conversion

The LABNIRS text exports were written to SNIRF 1.1. Signal values were not filtered, resampled, cropped or rescaled. The paper says "Raw optical density signals were converted to relative oxyhemoglobin (OxyHb) and deoxyhemoglobin (deOxyHb) concentration changes using the modified Beer–Lambert law." The source does not say whether any further processing was applied to the exports.

## Known limitations

- The recordings carry no optode positions: coordinates are `n/a` in the optodes files and NaN in the SNIRF files.
- The exports do not list source-detector pairs. Source and detector numbers here are the channel number (channel k is `S<k>_D<k>`), not real optode identities.
- Many channels have constant or repeated values, or values up to about 17, which suggests saturated or poorly coupled channels. They are kept as exported, and `status` in the channels files does not flag them.
- HbT is stored in a second SNIRF data block. MNE-Python reads only HbO and HbR.

## Channel Quality Note

Following a full scan of all 123 SNIRF recordings, 18 channels exhibiting flat/constant signal (ptp=0) or saturation at the recording ceiling/floor (>=50% of samples) across 9 runs (`sub-04`, `sub-06`, `sub-28`) are marked `status="bad"` with `status_description` in their respective `*_channels.tsv` files.

## Channel QC

Marked 2 flat, partial-flat (>20% 1s windows), or ceiling-saturated (>=50% samples at min/max) channels as `status=bad` in `*_channels.tsv` with `status_description`.
