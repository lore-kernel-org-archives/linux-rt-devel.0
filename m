Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302476;
	b=3pfe6iVfcfhqU8DiFZiMvMrXNmrIJlx1OrrtdNqlRiCtnf/XT0MKZcflC6wK35Bu0z1p
	 JsGTWBOROMPkqpu3IN1j/VtaBGV+7Gr1fGnr/1KAYsBJQxAWBOAkh/oDGxDCiKdw44p3f
	 HArfo99FU4sEwhWLnMEOs3zgMZvaeNBaJYS2xUW4zRMVuubS7i3ynjJU/ymhJvg3ex1As
	 CiYEwHoG+4MiC8/YY4BSApPvZWUME1bztxZA5u6N3ycAoANE4Q/E2HbR4WyQKzmS4PcoJ
	 LrJIrv+yckJ+mNTlbTitibw/BTDo2fOlbVLKaC6phFGifd4DfLqNjgyuDDlDAPzpYdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
	b=GMhCmR8B+wv3oW0kxHqI/Wzh9GEQdf3JgIa2wN8zDh6rJfvlWyrxaf98XmBQ6R7u4x7q
	 gJW5qvtFXxCMy1/AqbcAEXFaIz6r6wzGlSsYvdudJwIwJxtGXjihd3C8iebA4bJU0X4hF
	 HGqxPvHgjmr3IZV8LvltiMfXVP++VXfyKZOptU1vu3+iJ0SAcM5MmxunMcjBiI83O0Ce0
	 mEz0cOsM9pFLw7TE8zufRrEOmt8RxITwL+wA/92v4IGvXkYpcz+jTMzMww2ShyJJV7i9J
	 V6JCpgkxXO+MkUJAv/2ImUJSVk79jmDmQlrNlS0XMkYbl56AOfsDDgjLrJm4GA8oIRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLnSUGtN;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7797606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 26 Dec 2026 16:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7797606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLnSUGtN
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7929180eec.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 26 Dec 2026 08:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302475; x=1798907275; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
        b=jLnSUGtNb5c+lpmVzFlISoRff6sLWqLsngMEoJYk8iLZe00srkm+JJjd6ZGLS6lLnU
         JTnki1jBSHLnKnvVo7leo9vBdjVcRxCYv2EVaLAu9j3s+eClL7eZoGmHCqHmIviL6HRH
         PZr2UpMW2frjw3p0o6BuCcQ4t2loU7srC0S9CfcgNA2zN5eJSA2Yy/8/fnXGs+ebujCH
         SVP6179OH//9xnBpR02YCsIFXTGWU+9faI/DxJiRj30MT7PlYbij9iej7ujwaUf3J/Tu
         PUHbrW9yH1Gaa7RlGKuT6Q7IwGsSMqWn6pgoV3w4S3gktBfJ3581qMaKxIyvnrSAKOqM
         gjvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302475; x=1798907275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
        b=a9u2/oMcH9zp5ZxVSAfQfZKCODOWK96GE267vCoAFdQpIr/HeX3bBA06FwM9yqB1Uu
         sh0XYRTfnWvDtfz2BbK7ot7uVGiwt29BTdOjFt816UIXfsjiuug2FtnS99h2rKh5d13l
         AWlvWdwF1XXm6Z5MpXp3d5SZ9xB2k5RPeGIKQ/yv8q4LbI3Ha3yyeVUcSqp1Z0IexNF7
         DIL1JEl0QY9WQHibP9pvB7bgaVwejIdFC11tUe8eI4rVpdjByL8j7x2md4rIzFU+3Krs
         1/IU3zbaEhIxuYTdmPEWh3HgFptwILF7FC4QM3eIhCqLOQXMilXKD9+gZ8SkzvB5Mid2
         5duw==
X-Forwarded-Encrypted: i=1; AL+hErFJgiqlDfRPgDmFaPVMRLLgXLkfNmAuzfGeCPJR5H30JRsaPetR6lhzPCKUtcJovYqt0JLSuce88LcA7T3UAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFO7iydYs9SzdDrCxYobFvuy/2YJrQfXAohysEiKLGhpULnYK4n
	heQaV6KH9XrFJvKEbLCspA9ZMa3QVV7pQwY9pRSnU5o7myVn0ByN1YxQ
X-Gm-Gg: AZFdTZf6O0Um+1cJy5E1SmRgXBVGPmJRclOPB/KCRwlt183T3D3PELgSgqxga88T+Bb
	IIuk9wTMjIjJX3DTfrgejsiHCLm5LGPWRV1B+XjEbkNBVfbVW1cd47rw41qfAjmTvHlmbvag/Su
	/Tu1aYp5HroN9Wgw5s6hkI63PzLmmG9yVa+d/flpcYez5SoErgDji2N5myhT+o7K1Jz8T2NrZeI
	VfaQ5pru/U0uyW2NGusYB1HltsW4iAwsJ1duUvWSaesAEbr2mFWR1mGWejinpnFZvRgAC2hpwJd
	3wIH6cdWNwsEioK3DhyYpSG4zpGy4D6Xmp96lPGnX2an2B6t8S/5fOUqePeTEOninRXYHP73xU+
	b2dwgeRIgccwDckMTZzk1DXPug/SHuE420/jni6/tDCaDsy1ujMedZcSJC8EoB4KKnzlikADluy
	EcbXtQaWvqeal9FIjTlz54+TSnx9kD4CIH68yOnMmg21H4nOxDJa2IF4ud6iMPZ19JLS4XAciRM
	rpo5fp9ABvcZGaQcnKa7UC8b1trXyI18ANY7yDqiG7PhC6+wckiUsth/kDHNKJwXmS3rj0O8vse
	EzMuFLtcVd1LVMvb++ufa6U0/OKmJ1+UhSYaApCwfnuRLgsxrDg=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr19537738eec.19.1798302474781;
        Sat, 26 Dec 2026 08:27:54 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm69603082eec.4.2026.12.26.08.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:27:53 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	theo.lebrun@bootlin.com,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	linux-rt-devel@lists.linux.dev (open list:Real-time Linux (PREEMPT_RT):Keyword:PREEMPT_RT)
Subject: [PATCH] MIPS: Cobalt: Use level IRQ handling for directly connected devices
Date: Sat, 26 Dec 2026 08:27:45 -0800
Message-ID: <20261226162747.2673267-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CPU interrupt controller installs handle_percpu_irq() for all
its inputs. On Cobalt, IP3 through IP5 carry device interrupts from
Ethernet, SCSI or the UART. These are level interrupts on a single
CPU.

With forced threading, handle_percpu_irq() unmasks the line on EOI
as soon as the primary handler wakes the thread. If the source is
still asserted the CPU can take the same interrupt again before the
thread gets to service it.

Use handle_level_irq() on these three lines to keep a oneshot IRQ
masked until its thread finishes. Leave the two cascades and the
CP0 timer alone.

Both 32-bit and 64-bit PREEMPT_RT kernels stopped before userspace
on a Cobalt Qube 2. With this change both ran the serial console and
bidirectional network tests with threaded handlers. OpenAI Codex
diagnosed the boot failure, prepared the change and ran the tests.

Fixes: 0f462e3c1281 ("MIPS: Allow forced irq threading")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/cobalt/irq.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/mips/cobalt/irq.c b/arch/mips/cobalt/irq.c
index ead5ae41378d..d1aae343f2da 100644
--- a/arch/mips/cobalt/irq.c
+++ b/arch/mips/cobalt/irq.c
@@ -48,6 +48,15 @@ asmlinkage void plat_irq_dispatch(void)
 void __init arch_init_irq(void)
 {
 	mips_cpu_irq_init();
+
+	/*
+	 * IP3 through IP5 are wired directly to level-triggered devices.
+	 * Keep them masked until a threaded handler has cleared the source.
+	 */
+	irq_set_handler(ETH0_IRQ, handle_level_irq);
+	irq_set_handler(ETH1_IRQ, handle_level_irq);
+	irq_set_handler(SERIAL_IRQ, handle_level_irq);
+
 	gt641xx_irq_init();
 	init_i8259_irqs();
 
-- 
2.53.0

