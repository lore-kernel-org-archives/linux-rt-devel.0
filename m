Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137989;
	b=HDD23XF/JNqQdrONWTI2/0CAGKnXwo8O0QzKzhR66FvE+5hgYLS5MR6bv4OJM+nHzHIt
	 ZqDeldKzGeSbe2NnqjL6Mds8RM3/S37uUQg/EkwgYZ/VpG579Z2t865cUXFiTd2O9iPE5
	 YJWuE8kKXvzCQKdojrrZp1E5p2iJfYuSnKWmF5vmaTQySdIERvPsKnmcHWb5gEVJdSsVT
	 +QaqnUjQsKf6ja2hMn+xmO9T04OJ5D2/zP51N5/6F3rRw4B79+OwRIk4U6RN9seDuZL6s
	 LrxLkL1OLKzNi0CpZ2wC4WCF2wjEiUyyRfwzSAmINwK0XOKWZpZng+DQd9aS7z78YSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137989;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=i6SnIs72+iKOZs35P0Gcq40xFz1hk8ZCOuToOyd2SiI=;
	b=VaO2n171uSsY8kuCrS/PYJV5PtJVLzZKfqDLPzaw81V/dWdNESs5A2LXonhc3w0jwTb1
	 KtUbRZ1CcuDV1ybu2Zpz+JSSQjp3oUt9/o2ldkRPJqPd3av5aJo3m5ML2V8vrSBviNrir
	 hIXLkEUKy+vD37xbcTjZeFt3qBFwfIoYNcaEC8z0IStiPxUVmX57FMwg9u7BJzOVh/l9m
	 8bHpVNBCZMM6Q8EF5JjojkLE+OmYTFE/n8OLBYodk9d1kpgqYDHjcdn76XdY+o1EgNNL8
	 NiPZG1+v+l1cYzbXuB34Tsh9hQW2DTWix5t71F+AxVuSaG02rbSHQmapt0iIbzj2MSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HizAB5X9;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE16606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HizAB5X9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 57FD7C0D61E;
	Thu, 24 Dec 2026 18:46:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3721F608A0;
	Thu, 24 Dec 2026 18:46:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 93E391155016A;
	Thu, 24 Dec 2026 19:46:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137981; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=i6SnIs72+iKOZs35P0Gcq40xFz1hk8ZCOuToOyd2SiI=;
	b=HizAB5X92iJGjfFrSiEZQmIgdpVCKkNjO189gZqqhdDtnZsDUGgGKgFvQm3XbfS2UAr35L
	lpG7oUv+3eN0NhmoBRUOy2Urna6a2d2rkLjgyNn2+hwIpvAAR6gjesWOCw6wJk/miuITPy
	xXjipIquC6xU+F7vB9LKB1aE0MOjl8xllpHmfzjPP3zpH1MCTsdb22wWY0ywnW7vHdFJLq
	JXvlS+OGtXLeJfu8SZ+QhNIpCkbYLTd1d+J8Bm8TQ36A+DSaWuOwALF23/PAa9wPx6VoLB
	9INADrBtoyhpxb0Zi6s2YZmaLfu7D00dhnw4LIXDcvNVLlosG5CIoFv8ql2paw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:34 +0100
Subject: [PATCH v2 04/33] MIPS: perf: convert pmuint_rwlock to a raw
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-4-be8ce9341ef3@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

pmuint_rwlock is shared between the PMU interrupt handler, a reader in
hard interrupt context (IRQF_NO_THREAD, or the timer interrupt through
perf_irq), and the pmu_disable() callback, a writer called by the perf
core with interrupts disabled.

On PREEMPT_RT kernels, a sleeping rwlock_t is not the right lock and
there is no raw rwlock: switch to using a raw spinlock, renamed to
pmuint_lock.

With that change, readers now fight with one another.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/perf_event_mipsxx.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/mips/kernel/perf_event_mipsxx.c b/arch/mips/kernel/perf_event_mipsxx.c
index 196a070349b0..d4d96487cc3e 100644
--- a/arch/mips/kernel/perf_event_mipsxx.c
+++ b/arch/mips/kernel/perf_event_mipsxx.c
@@ -122,7 +122,7 @@ static struct mips_pmu mipspmu;
 #define CNTR_BIT_MASK(n)	(((n) == 64) ? ~0ULL : ((1ULL<<(n))-1))
 
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-static DEFINE_RWLOCK(pmuint_rwlock);
+static DEFINE_RAW_SPINLOCK(pmuint_lock);
 
 #if defined(CONFIG_CPU_BMIPS5000)
 #define vpe_id()	(cpu_has_mipsmt_pertccounters ? \
@@ -561,7 +561,7 @@ static void mipspmu_read(struct perf_event *event)
 static void mipspmu_enable(struct pmu *pmu)
 {
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	write_unlock(&pmuint_rwlock);
+	raw_spin_unlock(&pmuint_lock);
 #endif
 	resume_local_counters();
 }
@@ -571,9 +571,9 @@ static void mipspmu_enable(struct pmu *pmu)
  * not be directly accessed across CPUs. Hence if we want to do global
  * control, we need cross CPU calls. on_each_cpu() can help us, but we
  * can not make sure this function is called with interrupts enabled. So
- * here we pause local counters and then grab a rwlock and leave the
+ * here we pause local counters and then grab a lock and leave the
  * counters on other CPUs alone. If any counter interrupt raises while
- * we own the write lock, simply pause local counters on that CPU and
+ * we own the lock, simply pause local counters on that CPU and
  * spin in the handler. Also we know we won't be switched to another
  * CPU after pausing local counters and before grabbing the lock.
  */
@@ -581,7 +581,7 @@ static void mipspmu_disable(struct pmu *pmu)
 {
 	pause_local_counters();
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	write_lock(&pmuint_rwlock);
+	raw_spin_lock(&pmuint_lock);
 #endif
 }
 
@@ -1589,7 +1589,7 @@ static int mipsxx_pmu_handle_shared_irq(void)
 	 */
 	pause_local_counters();
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	read_lock(&pmuint_rwlock);
+	raw_spin_lock(&pmuint_lock);
 #endif
 
 	regs = get_irq_regs();
@@ -1609,7 +1609,7 @@ static int mipsxx_pmu_handle_shared_irq(void)
 	}
 
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	read_unlock(&pmuint_rwlock);
+	raw_spin_unlock(&pmuint_lock);
 #endif
 	resume_local_counters();
 

-- 
2.56.1

