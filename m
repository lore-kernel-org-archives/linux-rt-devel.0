Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137998;
	b=C0AC5ZESUqeeRw+HStXv0eVzpY0a0hEGDW0jBL/UBg1T1KmCyU9uV64Gp26nRd9ZzB/Z
	 lE7igiyXTmvs8m01vLCnHqrxwvHjMYZFDHkbIj9fXORBXBmJums9Sa+jcFEnREPXd1qO4
	 L9d5gWs6VDYYzIk2Iqjc9AaPbSfQxu/UcvF3P81Po4YCGc+Czr06lFA4prTFf2CCkfBVP
	 B/Fr/shX84Jfbv4gbLTwRQuW5IlPvMEibnW2rnSTSUR/vOz0zGvZdEZpGF8t4sv8wWctR
	 gZtfca5a1RbSH4IajGTlmnO/l4OU+O+SXUYGfkLEBe6lutEKakoGid88cKR1iHBbC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137998;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=KetSiDTbYw4WeS+wNiDBFm7Bhu0/mv+NYfHx38Cdf48=;
	b=4mAFomVpENWd6cbveLYPMoAGp4YXTvKOIazaBtAFUS9UqTDYh8hWM2I9luLCpr/37Ms2
	 TB/2UXo0JkZ9cXw0OHLeLaXefI9TDMeJf1X8s4iI6+gNm+90gmLdkweABu1uhy+NEplPg
	 mFk46uhAcsOU6vWerC9KFZiol/InSUdRvK/GTvrNYwvtukJqfNnE27cJQX80xGlnn45a2
	 ZjJ7BhkfQR32f7awHuSCsqBt6CdoUwTgUMIlW31WKhaqECVqA7EEZFiyu3wndOCsQUyGJ
	 S3/sUhL+QyxEtL/rSyvuJFG1ypvSVlXQih2pMmv/uXq3dRZfEkra2a5lmDPrNFliDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b97ki11q;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDB1606A321
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDB1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b97ki11q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A75184E41A98;
	Thu, 24 Dec 2026 18:46:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B531608A0;
	Thu, 24 Dec 2026 18:46:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2ECA11550168;
	Thu, 24 Dec 2026 19:46:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137989; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KetSiDTbYw4WeS+wNiDBFm7Bhu0/mv+NYfHx38Cdf48=;
	b=b97ki11q9Q71OvUUQUO6RqUKDnXtFTO39SlnypJRNTNdvQWtOI+WjGy5pWJjjKcLScRi0M
	jZJjGaen0E0sFOhDVNKLH49KfsGAIh0ZwHG+NqFs5Yx1wQEcxsmD1glv6qK3IhrJ5DHKAi
	tv168KSCk9as6QH8/cg18VDv1rc/VC1UBcmJM3Bw/GBL1s/Wh+FXz9/hmhR+qcw8qDz5Bn
	UmPY9y2vuMJRxjI2DacfBbN72/P/Qcw8jZ+0V2sqk8eF02zduAXu3jfJ/cVnKByPLh3QcS
	wxnWHovZKt4u59BjexwhIxKXwUYNLU21ggZVZ6TSnZIoT3c4lJ4uUuOpunxI4g==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:35 +0100
Subject: [PATCH v2 05/33] MIPS: BMIPS: make ipi_lock a raw spinlock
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-5-be8ce9341ef3@bootlin.com>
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
 Kevin Cernekee <cernekee@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ipi_lock serialises IPI sending and acknowledgment on BMIPS43xx, shared
between:
 - bmips43xx_send_ipi_single(), potentially called with irqs off,
 - bmips43xx_ipi_interrupt(), in hard interrupt context.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. Critical sections are tiny, they touch
a CP0 register and a per-CPU mask.

Cc: Kevin Cernekee <cernekee@gmail.com>
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/smp-bmips.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/mips/kernel/smp-bmips.c b/arch/mips/kernel/smp-bmips.c
index 35b8d810833c..ce247b14b5a1 100644
--- a/arch/mips/kernel/smp-bmips.c
+++ b/arch/mips/kernel/smp-bmips.c
@@ -324,18 +324,18 @@ static void bmips5000_send_ipi_mask(const struct cpumask *mask,
  * same spinlock is used to protect the action masks.
  */
 
-static DEFINE_SPINLOCK(ipi_lock);
+static DEFINE_RAW_SPINLOCK(ipi_lock);
 static DEFINE_PER_CPU(int, ipi_action_mask);
 
 static void bmips43xx_send_ipi_single(int cpu, unsigned int action)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&ipi_lock, flags);
+	raw_spin_lock_irqsave(&ipi_lock, flags);
 	set_c0_cause(cpu ? C_SW1 : C_SW0);
 	per_cpu(ipi_action_mask, cpu) |= action;
 	irq_enable_hazard();
-	spin_unlock_irqrestore(&ipi_lock, flags);
+	raw_spin_unlock_irqrestore(&ipi_lock, flags);
 }
 
 static irqreturn_t bmips43xx_ipi_interrupt(int irq, void *dev_id)
@@ -343,11 +343,11 @@ static irqreturn_t bmips43xx_ipi_interrupt(int irq, void *dev_id)
 	unsigned long flags;
 	int action, cpu = irq - IPI0_IRQ;
 
-	spin_lock_irqsave(&ipi_lock, flags);
+	raw_spin_lock_irqsave(&ipi_lock, flags);
 	action = __this_cpu_read(ipi_action_mask);
 	per_cpu(ipi_action_mask, cpu) = 0;
 	clear_c0_cause(cpu ? C_SW1 : C_SW0);
-	spin_unlock_irqrestore(&ipi_lock, flags);
+	raw_spin_unlock_irqrestore(&ipi_lock, flags);
 
 	if (action & SMP_RESCHEDULE_YOURSELF)
 		scheduler_ipi();

-- 
2.56.1

