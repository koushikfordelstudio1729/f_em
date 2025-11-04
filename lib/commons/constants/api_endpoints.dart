import '../data/models/api_endpoint.dart';
import 'app_constants.dart';

class ApiEndpoints {
  static final List<ApiEndpoint> endpoints = [
    login,
    loginWithOtp,
    signUp,
    resetPassword,
    changePassword,
    userProfile,
    regionUrl,
    loginModes,
    getDashboardSummayUrl,
    getDocumentsByStatusUrl,
    getPasswordSettingUrl,
    getSubscriptionPlanUrl,
    updateProfileDetails,
    checkReferenceNoExists,
    getAllSignersForSign,
    addExternalParticipant,
    createEnvelopeUrl,
    getEnvelopeById,
    getControlsForEnvelopebyId,
    downloadWorkflowDocuments,
    delegateWorkflow,
    getUsersForDelegate,
    shareWorkflow,
    attachDocument,
    declineWorkflow,
    getDocLogs,
    finishReview,
    initiateEnvelope,
    uploadDocument,
    initiateOnlineFlexiEsign,
    getOtpForResign,
    validateOtpForESignature,
    listTemplates,
    flexiformTemplateDetailsById,
    flexiformControlDetailsForTemplateById,
    initiateEsignMySignature,
    eSignature,
    courntryListApi,
    mobInitiatePFWorkflow,
    mobInitiateWorkflow,
    getDocumentsByStatusUrl,
    getAllDocumentsUrl,
    recallDocumentUrl,
    inactiveEnvelope,
    sendReminderUrl,
    shareEnvelopeUrl,
    mobDownloadWorkflowDocuments,
    recalledRemarks,
    declinedRemarks,
    validationReport,
    mobDownloadWorkflowDocuments,
    getDocumentIds,
    certificateDetails,
    getWorkflowComments,
    addWorkflowComments,
    deleteWorkflowComments,
    updateWorkflowComments,
    getWorkFlowInfo,
    listCustomStatuses,
    certificateDetails,
    workflowAttachments,
    addAttachments,
    deleteAttachment,
    documentDetails,
    getFileData,
    declineEnvelopeUrl,
    updateStatus,
    envelopeDetails,
    deleteDocument,
    geteStampStates,
    getArticleCodes,

    // saveToDrafts,
    getDraftsData,
    deleteDocument,
    departmentListApi,
    listTemplatesForLinkEnvelope, getFileDataByDocumentId,
    bulkSign,
    bulkInitiateeSignMySignature,
    getImage,
    getHsmCertificates,
    setHsmCertificatePin,
    validateHsmCertificatePin,
    getUserNotifications,
    mobPerformEsignV3,
    getESignStatusForV2,
    mergeDocuments,
    paymentInitiateUrl,
    paymentresponseUrl,
    setESignaturePin,
    mobGetLatestSignature,
    forgotESignaturePin,
    mobGetYouTubeVideoLinks,
    loginWithMobileOtp,
    // =====
    verifyESign
    
  ];

 static ApiEndpoint verifyESign = ApiEndpoint(
    path: '/verifyESign',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );
 
  static ApiEndpoint login = ApiEndpoint(
    path: '/Mobvalidatelogin',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint loginWithOtp = ApiEndpoint(
    path: '/MobValidateOTPLogin',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint signUp = ApiEndpoint(
    path: '/MobFreeTrial',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint listCustomStatuses = ApiEndpoint(
      path: '/MobGetCustomStatus', requiresAuth: true, useRegionBaseUrl: true);
  static ApiEndpoint deleteDocument = ApiEndpoint(
      path: '/MobDeleteDocument', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint updateStatus = ApiEndpoint(
      path: '/MobsaveCustomStatus', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint resetPassword = ApiEndpoint(
    path: '/MobForgotPassword',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );
  static ApiEndpoint recalledRemarks = ApiEndpoint(
      path: '/MobGetRecalledRemarks',
      requiresAuth: true,
      useRegionBaseUrl: true);
  static ApiEndpoint declinedRemarks = ApiEndpoint(
      path: '/MobGetDeclinedRemarks',
      requiresAuth: true,
      useRegionBaseUrl: true);

  static ApiEndpoint addAttachments = ApiEndpoint(
      path: '/MobAddAttachments', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint changePassword = ApiEndpoint(
    path: '/MobChangePassword',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint forgotPassword = ApiEndpoint(
    path: '/MobForgotPassword',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint userProfile = ApiEndpoint(
    path: '/mobaccountprofile',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint loginWithMobileOtp = ApiEndpoint(
    path: '/MobGenerateOtp',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );
  static ApiEndpoint envelopeDetails = ApiEndpoint(
      path: '/MobGetEnvelopDetails',
      requiresAuth: true,
      useRegionBaseUrl: true);

  static ApiEndpoint getFileData = ApiEndpoint(
      path: '/mobGetFileData', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint documentDetails = ApiEndpoint(
    path: '/mobGetDocumentDetailsById',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint getDocumentIds = ApiEndpoint(
      path: '/MobGetDocumentId', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint regionUrl = ApiEndpoint(
    path: '/MobGetRegionURL',
    requiresAuth: false,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint validationReport = ApiEndpoint(
      path: '/MobValidateSignedFile',
      requiresAuth: true,
      useRegionBaseUrl: true);

  static ApiEndpoint loginModes = ApiEndpoint(
    path: '/MobGetUserLoginModes',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint certificateDetails = ApiEndpoint(
      path: '/MobDownloadCertificate',
      requiresAuth: true,
      useRegionBaseUrl: true);

  static ApiEndpoint deleteAttachment = ApiEndpoint(
      path: '/MobDeleteAttachment', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint workflowAttachments = ApiEndpoint(
      path: '/MobGetWorkflowAttachments',
      requiresAuth: true,
      useRegionBaseUrl: true);
  static ApiEndpoint declineEnvelopeUrl = ApiEndpoint(
      path: '/MobDeclineEnvelope', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint getDocumentsByStatusUrl = ApiEndpoint(
    path: '/mobGetDocumentsByStatusv2',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint shareEnvelopeUrl = ApiEndpoint(
      path: '/mobShareDocuments', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint inactiveEnvelope = ApiEndpoint(
      path: '/MobmarkasInactive', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint sendReminderUrl = ApiEndpoint(
      path: '/MobSendReminder', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint getDashboardSummayUrl = ApiEndpoint(
      path: '/mobGetDashboardSummary',
      requiresAuth: true,
      useRegionBaseUrl: true);
  static ApiEndpoint getAllDocumentsUrl = ApiEndpoint(
      path: '/MobGetAllDocumentsV2',
      requiresAuth: true,
      useRegionBaseUrl: true);
  static ApiEndpoint recallDocumentUrl = ApiEndpoint(
      path: '/mobRecallWorkflow', requiresAuth: true, useRegionBaseUrl: true);
  static ApiEndpoint checkReferenceNoExists = ApiEndpoint(
      path: '/MobCheckReferenceNoExists',
      requiresAuth: true,
      useRegionBaseUrl: false);

  static ApiEndpoint getAllSignersForSign = ApiEndpoint(
      path: '/MobGetAllSignersForSign',
      requiresAuth: true,
      useRegionBaseUrl: false);

  static ApiEndpoint addExternalParticipant = ApiEndpoint(
    path: '/MobCreateAdhocUser',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint createEnvelopeUrl = ApiEndpoint(
    path: '/MobInitiateOnlineFlexiEsign',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getEnvelopeById = ApiEndpoint(
    path: '/MobGetDocumentDetailsById',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getControlsForEnvelopebyId = ApiEndpoint(
    path: '/MobGetControlDetailsForMySignature',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint downloadWorkflowDocuments = ApiEndpoint(
    path: '/mobDownloadWorkflowDocuments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint delegateWorkflow = ApiEndpoint(
    path: '/mobDelegateWorkflow',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getUsersForDelegate = ApiEndpoint(
    path: '/mobGetUserForDelegate',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint shareWorkflow = ApiEndpoint(
    path: '/mobShareDocuments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint attachDocument = ApiEndpoint(
    path: '/MobAddAttachments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint declineWorkflow = ApiEndpoint(
    path: '/mobDeclineWorkflow',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getDocLogs = ApiEndpoint(
    path: '/mobGetDocumentLog',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint finishReview = ApiEndpoint(
    path: '/MobOnlineFlexiform',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint initiateEnvelope = ApiEndpoint(
    path: '/MobOnlineFlexiform',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint initiateOnlineFlexiEsign = ApiEndpoint(
    path: '/MobInitiateOnlineFlexiEsign',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint uploadDocument = ApiEndpoint(
    path: '/MobDocumentupload',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getFileDataByDocumentId = ApiEndpoint(
    path: '/MobGetFileData',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getOtpForResign = ApiEndpoint(
    path: '/Mobgetotpforesign',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint validateOtpForESignature = ApiEndpoint(
    path: '/MobValidateOTPforeSignature',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint listTemplates = ApiEndpoint(
    path: '/MoblistTemplates',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );
  static ApiEndpoint listTemplatesForLinkEnvelope = ApiEndpoint(
      path: '/MobGetTemplatesForLinkWorkflow',
      requiresAuth: true,
      useRegionBaseUrl: true);

  static ApiEndpoint flexiformTemplateDetailsById = ApiEndpoint(
    path: '/MobGetFlexiFormTemplateDetails',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint flexiformControlDetailsForTemplateById = ApiEndpoint(
    path: '/MobGetFlexiformControldetails',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint mobInitiatePFWorkflow = ApiEndpoint(
    path: '/MobInitiatePFWorkflow',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint mobInitiateWorkflow = ApiEndpoint(
    path: '/MobInitiateWorkflow',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint initiateEsignMySignature = ApiEndpoint(
    path: '/MobInitiateEsignMySignature',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint eSignature = ApiEndpoint(
    path: '/MobeSignature',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );
  //download PDF  API Added by Noor
  static ApiEndpoint mobDownloadWorkflowDocuments = ApiEndpoint(
    path: '/mobDownloadWorkflowDocuments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint getWorkflowComments = ApiEndpoint(
    path: '/MobGetWorkflowComments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint addWorkflowComments = ApiEndpoint(
    path: '/MobAddComments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint deleteWorkflowComments = ApiEndpoint(
    path: '/mobDeleteComment',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint updateWorkflowComments = ApiEndpoint(
    path: '/mobUpdateComment',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  // This endpoint is to fetch signingOrder
  static ApiEndpoint getWorkFlowInfo = ApiEndpoint(
    path: '/mobGetWorkflowInfo',
    requiresAuth: true,
    useRegionBaseUrl: false,
  ); // Add more endpoints as needed...

  static ApiEndpoint getPasswordSettingUrl = ApiEndpoint(
    path: '/MobGetPwdSettingsInfo',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint getSubscriptionPlanUrl = ApiEndpoint(
    path: '/MobGetPricing',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );
  static ApiEndpoint paymentInitiateUrl = ApiEndpoint(
    path: '/MobPaymentInitiate',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint paymentresponseUrl = ApiEndpoint(
      path: '/MobPaymentResponse', requiresAuth: true, useRegionBaseUrl: true);
  static ApiEndpoint updateProfileDetails = ApiEndpoint(
    path: '/MobUpdateProfile',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint courntryListApi = ApiEndpoint(
    path: '/ListCountries',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  // static ApiEndpoint saveToDrafts = ApiEndpoint(
  //   path: '/mobonlineflexiform',
  //   requiresAuth: true,
  //   useRegionBaseUrl: true,
  // );

  static ApiEndpoint getDraftsData = ApiEndpoint(
    path: '/MobGetFlexiformDraftData',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint departmentListApi = ApiEndpoint(
      path: '/ListDepartments', requiresAuth: true, useRegionBaseUrl: true);

  static ApiEndpoint bulkSign = ApiEndpoint(
    path: '/MobBulkSign',
    requiresAuth: true,
    useRegionBaseUrl: true,
  );

  static ApiEndpoint bulkInitiateeSignMySignature = ApiEndpoint(
      path: '/MobBulkInitiateEsignMySignature',
      requiresAuth: true,
      useRegionBaseUrl: true);

  static ApiEndpoint getImage = ApiEndpoint(
    path: '/MobGetImage',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getHsmCertificates = ApiEndpoint(
    path: '/MobGetHSMCertificateList',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint setHsmCertificatePin = ApiEndpoint(
    path: '/MobSetHSMPassword',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint validateHsmCertificatePin = ApiEndpoint(
      path: '/MobValidateHSMPIN', requiresAuth: true, useRegionBaseUrl: false);

  static ApiEndpoint getUserNotifications = ApiEndpoint(
    path: '/MobGetUserNotifications',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint geteStampStates = ApiEndpoint(
    path: '/GeteStampStates',
    requiresAuth: false,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getArticleCodes = ApiEndpoint(
    path: '/GetArticleCodes',
    requiresAuth: false,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint getESignStatusForV2 = ApiEndpoint(
    path: '/MobGetEsignStatus',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint mobPerformEsignV3 = ApiEndpoint(
    path: '/MobPerformEsignV3',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );

  static ApiEndpoint forgotESignaturePin = ApiEndpoint(
    path: '/MobForgoteSignaturePIN', 
    requiresAuth: true, 
    useRegionBaseUrl: false
  );

  static ApiEndpoint mergeDocuments = ApiEndpoint(
    path: '/MobMergeDocuments',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint setESignaturePin = ApiEndpoint(
    path: '/MobSeteSignaturePin',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
  static ApiEndpoint mobGetLatestSignature = ApiEndpoint(
    path: '/MobGetLatestSignature',
    requiresAuth: true,
    useRegionBaseUrl: false,
  );
    static ApiEndpoint mobGetYouTubeVideoLinks = ApiEndpoint(
    path: '/mobGetYouTubeVideoLinks',
    requiresAuth: false,
    useRegionBaseUrl: true,
  );

  // HTTP Headers
  static const String contentType = AppConstants.contentType;
  static const String accept = AppConstants.accept;
  static const String appName = AppConstants.appNameHeader;
  static const String secretKey = AppConstants.secretKeyHeader;
}
