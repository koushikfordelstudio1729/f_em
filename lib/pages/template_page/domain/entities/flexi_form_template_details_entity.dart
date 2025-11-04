// {
//             "DocumentName": "Sample.pdf",
//             "DocumentID": 106549,
//             "Base64FileData": "JVBERi..2UTeJ/sgxjpDzlOnWQML9Jog0pi0JG1IJ3IvxEKjYAfxGHmaLCLLyBtkM9lB9pOj5EdygfrQ7qktClLlo4gnEc9yVAiigmggBqSmZBcqLsQ+iCWICxF3cLSKiDoi5rfWRwxBjECMSk0pSLd2QuyG2AuxH+...wIDY1NTM1IGYNCjAwMDAxOTMyMDEgMDAwMDAgbg0KMDAwMDE5MzEyMSAwMDAwMCBuDQowMDAwMTg4NDQ1IDAwMDAwIG4NCjAwMDAwMDAwMDkgMDAwMDAgbg0KMDAwMDAwMDAzNSAwMDAwMCBuDQowMDAwMTkzMDY1IDAwMDAwIG4NCjAwMDAxOTMxMDIgMDAwMDAgbg0KMDAwMDAwMDA1OCAwMDAwMCBuDQowMDAwMTkyODcwIDAwMDAwIG4NCjAwMDAxOTIyODMgMDAwMDAgbg0KMDAwMDE4NjkyMCAwMDAwMCBuDQowMDAwMTg3MzkyIDAwMDAwIG4NCjAwMDAxODg0MDAgMDAwMDAgbg0KMDAwMDE4OTY1MyAwMDAwMCBuDQowMDAwMTg4NjA4IDAwMDAwIG4NCjAwMDAxODk2MDggMDAwMDAgbg0KMDAwMDE5MDkwNiAwMDAwMCBuDQowMDAwMTg5ODE3IDAwMDAwIG4NCjAwMDAxOTA4NjEgMDAwMDAgbg0KMDAwMDE5MjExOSAwMDAwMCBuDQowMDAwMTkxMDcwIDAwMDAwIG4NCjAwMDAxOTIwNzQgMDAwMDAgbg0KMDAwMDE5MzI1MCAwMDAwMCBuDQp0cmFpbGVyCjw8Ci9JbmZvIDIzIDAgUgovUm9vdCAxIDAgUgovU2l6ZSAyNAo+PgpzdGFydHhyZWYKMTkzNDQzCiUlRU9GCg==",
//             "PageSize": 4
//         }




class FlexiFormTemplateDetailsEntity {
  final String? documentName;
  final int? documentId;
  final String? base64FileData;
  final int? pageSize;

  FlexiFormTemplateDetailsEntity({
    this.documentName,
    this.documentId,
    this.base64FileData,
    this.pageSize,
  });

  FlexiFormTemplateDetailsEntity copyWith({
    String? documentName,
    int? documentId,
    String? base64FileData,
    int? pageSize,
  }) {
    return FlexiFormTemplateDetailsEntity(
      documentName: documentName ?? this.documentName,
      documentId: documentId ?? this.documentId,
      base64FileData: base64FileData ?? this.base64FileData,
      pageSize: pageSize ?? this.pageSize,
    );
  }

  @override
  String toString() {
    return 'FlexiFormTemplateDetailsEntity(documentName: $documentName, documentId: $documentId, base64FileData: $base64FileData, pageSize: $pageSize)';
  }
}