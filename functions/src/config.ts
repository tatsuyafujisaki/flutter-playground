import { setGlobalOptions } from "firebase-functions/options";
import { defineBoolean } from "firebase-functions/params";

// Configured in a shared module imported by every function module so that,
// under ESM module evaluation order, setGlobalOptions runs before any
// onCall() call reads global options.
setGlobalOptions({ region: "asia-northeast1" });

// Rejects calls without a valid App Check token when the ENFORCE_APP_CHECK
// environment variable is "true". Enable it only after the attestation
// providers (and debug tokens for debug builds) are registered in the Firebase
// console; otherwise every call is rejected.
export const enforceAppCheck = defineBoolean("ENFORCE_APP_CHECK", {
  default: false,
});
