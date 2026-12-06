import { HttpsError, type CallableRequest } from "firebase-functions/https";
import { setGlobalOptions } from "firebase-functions/options";
import { defineBoolean, type SecretParam } from "firebase-functions/params";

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

/**
 * Returns the authentication data of request, or throws an "unauthenticated"
 * HttpsError if the caller isn't signed in.
 */
export function requireAuth(
  request: CallableRequest<unknown>,
): NonNullable<CallableRequest["auth"]> {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "Authentication is required.");
  }
  return request.auth;
}

/**
 * Returns the trimmed value of secret, or throws a "failed-precondition"
 * HttpsError if it's empty.
 */
export function requireSecret(secret: SecretParam): string {
  const value = secret.value().trim();
  if (!value) {
    throw new HttpsError(
      "failed-precondition",
      `The ${secret.name} secret must be configured.`,
    );
  }
  return value;
}
