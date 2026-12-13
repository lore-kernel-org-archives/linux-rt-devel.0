Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184797;
	b=M39vYgXiMKS1hfysXgPSdw/oUHqF0q1mufSbgM2OVieEJKYVlRpToUzEkZ1oCzL8NFDe
	 ZbWufrGUT3zoD0gs67Gr53uXPHSeZdZXtskB5XuSeOPNXWMTfnmAaqC7iMQMtvOChPMU/
	 nkqhU/jFuGaExxK/l01JKL8X7rDje0koTZZYoww5C6h3hz+nKL0GiSBBesNcR0UOW5CKz
	 OrosaLQbomEqrZLWT5Wb3Q0QhL3x6nANDXKnrarM950YX5LjDBRwBQlVMlS9vBcc2liaO
	 olYKOnmcIAK1xsuPTzBEfggBVai0bL5aPv2Zi0hmi8BHIGxtzBh232/329E7hsQwdKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184797;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MBO-RS-META:X-MBO-RS-ID;
	bh=MDJhu0KnvLRapDnFxNLSeS3ejuIrvDN787Ot4E6AUbg=;
	b=wayAoqWZpu2UEeWI2jKFzGVjiLI2mfMeM5IUXzZI+O/jpI3fiJs6Nij+Jy7lXyJlWlQo
	 OUWZgHqlGrLhbx1ePIOPZwirjW80L+2RuE8p5bCUAQ1inePVSs5tPPO9QlLyLlNQuZuQb
	 XxKGXsfjsnB0xWe430rKyDyHdwhn9LKBKrn3BgGW7FBJfeFTek5mJSSrvuuEquJb3Ia3C
	 y3zX/gx3+04BwL2tenywhfwuS3YR+DfWcuQgAphSECCzw8CEf0d8ygu1Pbz/SyjfJxZD4
	 N89HGZGfUgMTCrXhhbQa1wDYy6KK3bktNbvjAMXMm4UPdXQd24A+bVSpDsvGzAFI4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=R0HsYmZE;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD351606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 17:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD351606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=R0HsYmZE
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jnWL11cmWzMlnb;
	Sun, 13 Dec 2026 18:59:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797184793;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MDJhu0KnvLRapDnFxNLSeS3ejuIrvDN787Ot4E6AUbg=;
	b=R0HsYmZEns1sNJRQoSif+8wqFyyYgwPirfCbC6H+ptHojOFf0KzNx8GJjoYPLYCY2cycNQ
	ZlxAuJbXN244INgRVmj8F9lgqIm1LIMTAsAtRMe0vT/7gDAozVW24lr645pXh2zY8H+Nkt
	L3cWQFXf3sNWsz9tlIcGtSe+MMC2fMKWCZhBVS4yJuWrZn32Hw3PB+IIiOHMb/tX8nu/wE
	pA9Sp925Z6Oa0e7/XXqc7OepfvKZGX8tIXp3os3weHlm3iRDGfvm0D3kPGCKf+jeBkbqhy
	LSfUv7yJE38g5cHLxG1G/P9PrLjLMNLrgipBUzUaHH7ZHIUtvOaKq0toCZdaZw==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Date: Sun, 13 Dec 2026 18:59:23 +0100
Subject: [PATCH 2/2] lib/crypto: x86/sha512: Limit FPU sections to 4 KiB
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b4-x86-sha-fpu-chunking-v1-2-2e5de73b7e92@mailbox.org>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
In-Reply-To: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-META: aarpw1r34qm8kk1rp57bcqkzzmcieepz
X-MBO-RS-ID: 8f8e1530182d4fa6506

On x86 the sha512 functions run in a single FPU critical section
regardless of the input size. Since FPU critical sections disable
preemption, large inputs can lead to scheduling latency in the
millisecond range.

Process the data in chunks of at most 4KiB and enable preemption in
between chunks as it is already done for other x86 functions using FPU.

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
 lib/crypto/x86/sha512.h | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/crypto/x86/sha512.h b/lib/crypto/x86/sha512.h
index d4d15ac0ee7c..4ef481f6c35d 100644
--- a/lib/crypto/x86/sha512.h
+++ b/lib/crypto/x86/sha512.h
@@ -15,13 +15,21 @@ DEFINE_STATIC_CALL(sha512_blocks_x86, sha512_blocks_generic);
 	static void c_fn(struct sha512_block_state *state, const u8 *data, \
 			 size_t nblocks)                                   \
 	{                                                                  \
-		if (likely(irq_fpu_usable())) {                            \
-			kernel_fpu_begin_mask(0);                          \
-			asm_fn(state, data, nblocks);                      \
-			kernel_fpu_end();                                  \
-		} else {                                                   \
+		if (unlikely(!irq_fpu_usable())) {                         \
 			sha512_blocks_generic(state, data, nblocks);       \
+			return;                                            \
 		}                                                          \
+		do {                                                       \
+			/* Allow rescheduling every 4 KiB. */              \
+			size_t n = min_t(size_t, nblocks,                  \
+					 4096 / SHA512_BLOCK_SIZE);        \
+									   \
+			kernel_fpu_begin_mask(0);                          \
+			asm_fn(state, data, n);                            \
+			kernel_fpu_end();                                  \
+			data += n * SHA512_BLOCK_SIZE;                     \
+			nblocks -= n;                                      \
+		} while (nblocks);                                         \
 	}
 
 DEFINE_X86_SHA512_FN(sha512_blocks_ssse3, sha512_transform_ssse3);

-- 
2.56.1

