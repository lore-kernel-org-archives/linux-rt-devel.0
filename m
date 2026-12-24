Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138033;
	b=grIOOMyd56bNDHHhF07/r/t75rWResyNQ9rT31xkg88EDxqGXPb/96UtgbRyO9GXAzC/
	 6SAydEk+qB9RewtqV6LRWNRFelWnJlCMGxAgX6hCZSAhhWhoa1cgNlwQcdALqBWcV6+hW
	 yAbFPUW2CIIGFnyLxonyuNtMHNAgy8m3wO3KGUJNd2vM25IMNqjhmNcUqe9xwE1Zn0brU
	 aOlf8K8QMWtrw0me83nT5ctHURIuqTjh6uKJ3/oI4FgcK3YOP4ry8ieS12oKiLOl0lkm0
	 yEv9KSwRopPQ8OrsZMf9NrTLBREPlx+5XglUmYKDQK/Anm7BZ0v8s8W8BVal8kd/ywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138033;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=I7mRAynse6DH0YlSQE/BAttj0h/WazD/VB6ztclkah0=;
	b=hU3lvybXrKiK0279Q4X3FHPwil78bYHaIHvwozgOVJIC8mpYVMHJu0xf7gUxOiNGJYdG
	 Z0ZK9QMUS1Vi1JhfZ3AmYVsecpHrKW5tUapnDtsM81GbuFy2AlAALl8TuWThVQ2/8oaIE
	 EO7XiIUKi9g3SHwNKsvm2MSUgiKkq6jqZwX4yzbewqWKtre6FkX13D2z+fWKsX+YNAf1z
	 RmFIkHlFMtvSJ1VEXD52LDdxmembz66Co10kSvHst8R9ig7nNrQPYW2oX1mYugQJVxMZf
	 ZN3jIcxw07A+N6ZbFwHl8QoZkSrtX6tFg+GjojUpvVlju5mvpupvmXVr05P753mBJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2WP8fIKc;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3990606A326
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3990606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2WP8fIKc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 77B5EC0D61E;
	Thu, 24 Dec 2026 18:47:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 54699608A0;
	Thu, 24 Dec 2026 18:47:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E93641155015C;
	Thu, 24 Dec 2026 19:47:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138028; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I7mRAynse6DH0YlSQE/BAttj0h/WazD/VB6ztclkah0=;
	b=2WP8fIKcvaJ9isQQjZ9WQEbzdKSaAoe3Iu6F9RWXRhgZrUyTixObZ+AVk5yGHZ7MgeuySK
	Mq3Qwy32V8uz4tmF0Lj3kIEAK4/IDCc++UcEo+kDdoIK1RqjV7a0LdeiciM0zV52zmkkj4
	bEdsVFD597YAf8DuQM4oPwYd0IuEpGIillbk6avZME9dwueuMrAWZEQmfbBkj2XdUAYaSk
	o5rTH7fhTZ5tQ3x4+Moogorhd4LSCrydH1dkcbdJwrBwMJiAM7zd9nuXfjbAyRCmp0eqWw
	4IayIJaQpsPmVntB1O2WckZ5BMXgterMEZTHoUXz0w2gwpkfpOnEL5cOUXl2wA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:41 +0100
Subject: [PATCH v2 11/33] MIPS: Alchemy: make the BCSR locks raw spinlocks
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-11-be8ce9341ef3@bootlin.com>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

bcsr_regs[].lock protects the board CPLD registers. db1x_pm_enter()
takes it with irqs disabled during suspend, and db1x_reset() may take it
in hard irq context through emergency_restart().

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using raw spinlocks. Critical sections are tiny: they access
one register.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/alchemy/devboards/bcsr.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/mips/alchemy/devboards/bcsr.c b/arch/mips/alchemy/devboards/bcsr.c
index 8df0ccdc9287..eac8461f284e 100644
--- a/arch/mips/alchemy/devboards/bcsr.c
+++ b/arch/mips/alchemy/devboards/bcsr.c
@@ -20,7 +20,7 @@
 
 static struct bcsr_reg {
 	void __iomem *raddr;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 } bcsr_regs[BCSR_CNT];
 
 static void __iomem *bcsr_virt; /* KSEG1 addr of BCSR base */
@@ -43,7 +43,7 @@ void __init bcsr_init(unsigned long bcsr1_phys, unsigned long bcsr2_phys)
 			bcsr_regs[i].raddr = (void __iomem *)bcsr1_phys +
 					(0x04 * i);
 
-		spin_lock_init(&bcsr_regs[i].lock);
+		raw_spin_lock_init(&bcsr_regs[i].lock);
 	}
 }
 
@@ -52,9 +52,9 @@ unsigned short bcsr_read(enum bcsr_id reg)
 	unsigned short r;
 	unsigned long flags;
 
-	spin_lock_irqsave(&bcsr_regs[reg].lock, flags);
+	raw_spin_lock_irqsave(&bcsr_regs[reg].lock, flags);
 	r = __raw_readw(bcsr_regs[reg].raddr);
-	spin_unlock_irqrestore(&bcsr_regs[reg].lock, flags);
+	raw_spin_unlock_irqrestore(&bcsr_regs[reg].lock, flags);
 	return r;
 }
 EXPORT_SYMBOL_GPL(bcsr_read);
@@ -63,10 +63,10 @@ void bcsr_write(enum bcsr_id reg, unsigned short val)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&bcsr_regs[reg].lock, flags);
+	raw_spin_lock_irqsave(&bcsr_regs[reg].lock, flags);
 	__raw_writew(val, bcsr_regs[reg].raddr);
 	wmb();
-	spin_unlock_irqrestore(&bcsr_regs[reg].lock, flags);
+	raw_spin_unlock_irqrestore(&bcsr_regs[reg].lock, flags);
 }
 EXPORT_SYMBOL_GPL(bcsr_write);
 
@@ -75,13 +75,13 @@ void bcsr_mod(enum bcsr_id reg, unsigned short clr, unsigned short set)
 	unsigned short r;
 	unsigned long flags;
 
-	spin_lock_irqsave(&bcsr_regs[reg].lock, flags);
+	raw_spin_lock_irqsave(&bcsr_regs[reg].lock, flags);
 	r = __raw_readw(bcsr_regs[reg].raddr);
 	r &= ~clr;
 	r |= set;
 	__raw_writew(r, bcsr_regs[reg].raddr);
 	wmb();
-	spin_unlock_irqrestore(&bcsr_regs[reg].lock, flags);
+	raw_spin_unlock_irqrestore(&bcsr_regs[reg].lock, flags);
 }
 EXPORT_SYMBOL_GPL(bcsr_mod);
 

-- 
2.56.1

