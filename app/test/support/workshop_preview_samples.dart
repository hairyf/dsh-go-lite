part of 'workshop_page_samples.dart';

// A tiny, original 2 x 3 RGBA PNG, with no ancillary metadata. The descriptor
// below identifies these exact bytes. This is a page image substitute, not an
// image fetched from the synthetic workshop.example URL.
const _samplePreviewPng = <int>[
  137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82,
  0, 0, 0, 2, 0, 0, 0, 3, 8, 6, 0, 0, 0, 185, 234, 222, 129,
  0, 0, 0, 38, 73, 68, 65, 84, 120, 1, 1, 27, 0, 228, 255, 0,
  224, 96, 64, 255, 64, 128, 224, 255, 0, 64, 192, 128, 255, 240,
  208, 64, 255, 0, 160, 96, 208, 255, 240, 240, 240, 255, 212,
  211, 17, 59, 119, 24, 112, 28, 0, 0, 0, 0, 73, 69, 78, 68,
  174, 66, 96, 130,
];
const _samplePreviewHash = '9a1a82301ed3c19b338ec7feac4b8bff9af71499fbc01682c7fcbc512b4abf35';

/// A fresh image substitute for widget/golden image loaders. The sample URI
/// is only an identity example; these factories never serve or fetch images.
Uint8List workshopSamplePreviewPng() => Uint8List.fromList(_samplePreviewPng);

// Archive identity is opaque scripted transport data, as in PublishDrafts.
// No sample claims a real ZIP hash.
final _previewArchive = ('a' * 64, 4096);

Map<String, Object?> _previewDescriptor(WorkshopMetadata metadata) => {
  'path': '/market/workshop/${metadata.release}/${metadata.sha256}/preview/$_samplePreviewHash.png',
  'sha256': _samplePreviewHash, 'size': _samplePreviewPng.length,
  'width': 2, 'height': 3,
};

/// Opt-in fixtures are separate from workshopSampleEntry's legacy no-image
/// default. Metadata, archive URL and image URL share one release identity.
WorkshopEntry workshopSamplePreviewEntry({String kind = 'theme'}) {
  final (hash, size) = _previewArchive;
  final metadata = workshopSampleInput().publication(kind,
    previewSource: workshopPreviewSources[kind]).withArchive(hash, size);
  return WorkshopEntry.fromJson({...metadata.toJson(submission: false),
    'url': metadata.archivePath, 'blockedVersions': <String>[],
    'preview': _previewDescriptor(metadata)});
}

Future<WorkshopDetailSample> detailWithPublicPreview({String kind = 'theme'}) =>
  _detail(entry: workshopSamplePreviewEntry(kind: kind));
