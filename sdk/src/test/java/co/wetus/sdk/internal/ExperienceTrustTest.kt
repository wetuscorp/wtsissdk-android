package co.wetus.sdk.internal

import java.security.MessageDigest
import java.util.Base64
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Test

class ExperienceTrustTest {
    @Test
    fun committedProductionRootIsCanonicalEd25519SpkiWithExpectedFingerprint() {
        val encoded = ExperienceTrust.ROOT_PUBLIC_KEY
        val der = Base64.getDecoder().decode(encoded)

        assertEquals(encoded, Base64.getEncoder().encodeToString(der))
        assertEquals(44, der.size)
        assertArrayEquals(
            byteArrayOf(
                0x30, 0x2a, 0x30, 0x05, 0x06, 0x03, 0x2b, 0x65,
                0x70, 0x03, 0x21, 0x00,
            ),
            der.copyOfRange(0, 12),
        )
        val fingerprint = Base64.getUrlEncoder()
            .withoutPadding()
            .encodeToString(MessageDigest.getInstance("SHA-256").digest(der))
        assertEquals("c_dZ_7kxZ_zrwwzdif7yziZCREvj6PTilcqkacX-ac4", fingerprint)
    }
}
