Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138019;
	b=nKzulwmEKDstL53aoD3phzXWDR9PlK0Yo7c8aNG/ZWjhrxqEa0zgp0UScEYWNrp9F4ys
	 CvwPavc5gMj1UXL+FktramHo7yQ7wEgV7qSLmJxp+mJSIheIVSgarJ/+/roEHyggaQd8/
	 sPLjW/A9O1J15Z0+GE6Iu6wmL/vhHytvRpVsbMBx6rGFKXEdcVCp/K7/a1OtjSg0i1Q77
	 KK7XDgSzEoagyRWCk9hrNkkTZOM2zBYmSv4E5VDIIau+unFZFTzv4qVUkA8Ufi2H/u6oV
	 hrXIZ0yfcrU5asxsnd+ebbjH8ymdJrdi5QMgEyjr7GMUXRnH3hoVzOTdTlNwCsj1Qqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138019;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=R+J5ALxULSobQNzJQOAjYZupTd79tGC/UDvZA4a1mWk=;
	b=V2a0GtgTCqHAu8FVTDfLfClowUbU6ZbS5Gwmfm8iVwZBwyS5ob6u7kPFLnM7HpPqO0Cm
	 ZuttbkvGRNf9zlGMoUzrqMt4K/QctDlweaLjmkEVZ2lQZma0cle9a78Mkrk0x9VBFUaIB
	 88JHtJVKNyD159pHvUBzL2RIyLg7VUNX4M6UqVAWQqEfiMxWBcCwfACRo6UOCXrN5vHXf
	 Gj5t7ok3YjPm12wc2fM5Kcm43O302gqqBoIvGKJ+puigAbzpOZre7RYDy+Cxck240JZ07
	 cFa8pz+MqnX1gG6JMX1grVccVg+Iw2b2xoDpvTjoKL0m+eteZKgwKEKw5GcNK9UEiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CmGTi65J;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27A606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C27A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CmGTi65J
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 64CCD1A1BEF;
	Thu, 24 Dec 2026 18:46:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 32248608A0;
	Thu, 24 Dec 2026 18:46:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 505DC11550168;
	Thu, 24 Dec 2026 19:46:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138015; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=R+J5ALxULSobQNzJQOAjYZupTd79tGC/UDvZA4a1mWk=;
	b=CmGTi65JlwiQMYBQHtCeuc0gDpHGOfdvGyc9ApRxjR8PRqnLUptFeg7tzDgP4mRqmmEWYf
	wCsidSzQOEGPMiHbqnc5r6XZMByptWhGfb67NyICh3LcdzpXrHUEGIr8/lGQaVJ0u4LTPN
	4l02Cz7zxPSBMy8Wtv7fPwEZISUssMWBxV2ekAB+zXyVVfG8ecDN4WwHG58zjnKSi0DWV9
	3vOStQXiud2Lk6kRuJSh1mzCK9qXpa2h91GIbr4bVHRuA6H3Ohk/NOf4zvDirRxThLkA/B
	34rFzNS/1+F2carRD70RdAYBq4HkE0eDZLIAJIo2TAqDspHSjUYW5SJMOZc52Q==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:38 +0100
Subject: [PATCH v2 08/33] MIPS: lantiq: irq: make ltq_eiu_lock a raw
 spinlock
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-8-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Petr Cvek <petrcvekcz@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ltq_eiu_lock protects a register in ltq_eiu_settype(), the
irq_chip::irq_set_type() callback, called with irqs off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. The critical section is a single
register read-modify-write.

Cc: Petr Cvek <petrcvekcz@gmail.com>
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/lantiq/irq.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
index f54735653c6f..7a691397ac81 100644
--- a/arch/mips/lantiq/irq.c
+++ b/arch/mips/lantiq/irq.c
@@ -65,7 +65,7 @@ static u32 ltq_eiu_irq[MAX_EIU];
 static void __iomem *ltq_icu_membase[NR_CPUS];
 static void __iomem *ltq_eiu_membase;
 static struct irq_domain *ltq_domain;
-static DEFINE_SPINLOCK(ltq_eiu_lock);
+static DEFINE_RAW_SPINLOCK(ltq_eiu_lock);
 static DEFINE_RAW_SPINLOCK(ltq_icu_lock);
 static int ltq_perfcount_irq;
 
@@ -192,11 +192,11 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 			if (edge)
 				irq_set_handler_locked(d, handle_edge_irq);
 
-			spin_lock_irqsave(&ltq_eiu_lock, flags);
+			raw_spin_lock_irqsave(&ltq_eiu_lock, flags);
 			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &
 				    (~(7 << (i * 4)))) | (val << (i * 4)),
 				    LTQ_EIU_EXIN_C);
-			spin_unlock_irqrestore(&ltq_eiu_lock, flags);
+			raw_spin_unlock_irqrestore(&ltq_eiu_lock, flags);
 		}
 	}
 

-- 
2.56.1

