// What 语音输入 says when the recognizer fails.

import '../../l10n/l10n.dart';
import '../../speech/deepseek_speech.dart';

/// Why speech failed, in a sentence. [listening] for 语音输入 (a refused
/// recording means it heard nothing).
String speechErrorText(L10n l10n, Object error, {bool listening = false}) => switch (error) {
  DeepSeekSpeechError(:final failure) => switch (failure) {
    DeepSeekSpeechFailure.noCredential => l10n.speechNoCredential,
    DeepSeekSpeechFailure.accountUnusable => l10n.speechAccountUnusable,
    DeepSeekSpeechFailure.signIn => l10n.speechSignIn,
    DeepSeekSpeechFailure.unauthorized => l10n.speechUnauthorized,
    DeepSeekSpeechFailure.insufficientBalance => l10n.speechBalance,
    DeepSeekSpeechFailure.rateLimited => l10n.speechRateLimited,
    DeepSeekSpeechFailure.rejected => listening ? l10n.speechNotHeard : l10n.speechNothingToRead,
    DeepSeekSpeechFailure.tooLarge => l10n.speechTooLong,
    DeepSeekSpeechFailure.busy => l10n.speechBusy,
    DeepSeekSpeechFailure.network => l10n.speechNetwork,
    DeepSeekSpeechFailure.protocol => listening ? l10n.speechListenFailed : l10n.speechReadFailed,
    DeepSeekSpeechFailure.insecure => l10n.speechInsecure,
  },
  _ => listening ? l10n.speechListenFailed : l10n.speechReadFailed,
};
