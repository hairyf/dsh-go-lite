package io.github.ccch1mneyyy.dsh_app.phone.a11y

/** Only this frame's enabled OCR can qualify its pixels; tree text stays independent. */
internal fun qualifiedScreenImage(bytes: ByteArray?, packageName: String, localText: LocalOcrResult,
                                  capturedEpoch: Long?, currentEpoch: Long?): ByteArray? {
    if (bytes == null || capturedEpoch == null || currentEpoch != capturedEpoch) return null
    val lines = (localText as? LocalOcrResult.Recognized)?.lines?.map { it.text } ?: return null
    if (lines.none { it.isNotBlank() } ||
        lines.any { SafetyRules.isSecret(it) || ScreenMask.mask(it) != it } ||
        ProtectedPages.isProtected(packageName, lines.take(8))) return null
    // Keep line checks above: joining can introduce an order-number context.
    val joined = lines.map { line -> line.trim { it.isWhitespace() || it == '-' } }
        .filter { it.isNotEmpty() }.joinToString(" ")
    if (ScreenMask.mask(joined) != joined) return null
    return bytes
}
