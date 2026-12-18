Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626638;
	b=xghjQSO9l4E731yoXyhX0HF3n29fZGF4u+8SxWZ3rLrsud7dfSyQP73sdi8s/kUYstfP
	 fS7K9OpTvdJUEjdhXDOR4beATjgeuCSkI9eu3E2iTTBjao9b2seiIfrzUTlle7aIdXh+O
	 9nF0TLEQKOB6C1eFt2TTDWJxg2B77j7e/CC+o3Q09xUWxHd2R2f3HLylxu/QoX5q9KTCG
	 rB/3wa96jjigiAlM49450gKy+EFBIsxuILoGx6uHvvHvsa2fcH/P7odzhKwohsJabgAlL
	 lI1moQFOs9mGsnDSD8Z365hymvbDGqrjZApl7Cxli8r8F8DM5ezTao4F+efHi9o0U3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626638;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IstTZRSmuc7av26nhKIB37/HE4DGvG+1eaq8lxCFODA=;
	b=tvFeL3jL7wyJPbIcGTtIZxqKWcCtdUZBveHd/QN4BM//L3pO5OMng1Rv07gphxN+/9oJ
	 fdpITOM9VQB4C8tSMg14qCLO0ssDAW+6JL6p32qv2+VKOpq93fYl0eSTkw15HXuZkClTo
	 ueFQ+eh8m/aTSF7244+An+8q23wPb4qS6+2Gzqd+6geW5Pfg83YpmkwiqyYs/0jUTKhSd
	 hB6S0QkmcUv0vl3nrOrHwQq7+bwOYsXmAci2WvZXZKclM82Fz8PdhUxQBA3Io+OaD39aZ
	 C+HeHs/Q3tbslA8mvX6BznCMmwZIU3meVol/BlmGvnicMpLSWrh72K1BMNhdhdU+xhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PF8QCn5Y;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C60606A33D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 20:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C60606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PF8QCn5Y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 42A54C072BE;
	Fri, 18 Dec 2026 20:44:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 228646044E;
	Fri, 18 Dec 2026 20:43:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E825B103C1AF3;
	Fri, 18 Dec 2026 21:43:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626628; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IstTZRSmuc7av26nhKIB37/HE4DGvG+1eaq8lxCFODA=;
	b=PF8QCn5Y8/0WdYWJ5wUyse+A2pY3nXchaMRbWdFVq6qRI3FPp5wNlVKH3zP8s10BCI+GlQ
	6FyqLcwrRFKhjdZyvbpCT5N3adgafp8aPCxxMu5iie8BMcgFh7nJen0chq9d2WxoajikZq
	cjeQZVX0596L6aa+yeLjYqi7MUxzGeUfT3DmlK6dW29cf7ULjX4HnC+1a2n7UYdzDnXUdw
	v7mmWN6vgMA+sJMyD+sCKBR1lkTsNiY1SkeTCgYhGbhv67zGLScI5Ayls7NN2GE4ptfoq1
	InR71nQ3pizIhysNZktWr2rIokxw5Y6tPk5wQeKJUPo5xFaT9OyTeqc9BCaMIA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:42:55 +0100
Subject: [PATCH 03/21] MIPS: sysrq: make show_lock a raw spinlock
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-3-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Paul Burton <paulburton@kernel.org>, James Hogan <jhogan@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Kevin Cernekee <cernekee@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>, 
 John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Wu Zhangjin <wuzhangjin@gmail.com>, 
 David Daney <ddaney@caviumnetworks.com>, 
 Atsushi Nemoto <anemo@mba.ocn.ne.jp>, Huacai Chen <chenhuacai@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Sanjay Lal <sanjayl@kymasys.com>, 
 Kevin Brodsky <kevin.brodsky@arm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 kvm@vger.kernel.org, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

show_lock serialises the TLB dumps of sysrq_tlbdump_single(), which
runs on the other CPUs through smp_call_function(), in hard interrupt
context.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock.

The critical section can be considered long. I don't see any easy
solution avoiding the raw spinlock. Also note this is a debugging
feature only used by kernel developers.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/sysrq.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/mips/kernel/sysrq.c b/arch/mips/kernel/sysrq.c
index 2e98049fe783..fc6f1534f4f3 100644
--- a/arch/mips/kernel/sysrq.c
+++ b/arch/mips/kernel/sysrq.c
@@ -18,13 +18,13 @@
  * Dump TLB entries on all CPUs.
  */
 
-static DEFINE_SPINLOCK(show_lock);
+static DEFINE_RAW_SPINLOCK(show_lock);
 
 static void sysrq_tlbdump_single(void *dummy)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&show_lock, flags);
+	raw_spin_lock_irqsave(&show_lock, flags);
 
 	pr_info("CPU%d:\n", smp_processor_id());
 	dump_tlb_regs();
@@ -32,7 +32,7 @@ static void sysrq_tlbdump_single(void *dummy)
 	dump_tlb_all();
 	pr_info("\n");
 
-	spin_unlock_irqrestore(&show_lock, flags);
+	raw_spin_unlock_irqrestore(&show_lock, flags);
 }
 
 #ifdef CONFIG_SMP

-- 
2.56.1

