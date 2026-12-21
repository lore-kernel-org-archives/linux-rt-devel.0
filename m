Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858340;
	b=WMlL4aaENVXgk0udlY1ePMqgDasg35jLpye6uAu4Ls3+YBtHTLjy2bFC1SkpOYmCrjVt
	 DTpxyk1TxcwW7AIxo0imLwpwPq/uYQ680GQHlq99+1QlWdkHk7vAasqflijGMu79mfqKQ
	 wv9zsNUo1T18uJ0QKE63YVE85L9N73o7krsy5Ye6gQyLLhCnbfy0177j8+BrIHmA8WIt4
	 u6lh9Uo6bEs1ZG1ZEdOzcMtUh/OStx8NkzoAXYqRk5DXaaGPPPvWgQg7nAc8WT6mw5zGA
	 m6GS3icH8QBTvxBA/2LV68rMsrmCG2V79qdM7xSLlJmDToYsjgYFUwkObPMlYUpksTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858340;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=JyT2F4PbkqSU/Jf/EXhzKyMT3ssfQSGIzvP3WpTvb9Y=;
	b=rmZzA4kIYNSyvHk9rS/zO/zJqEV28tYhhbRRoN/0rRpMCzWPodiocgVN5zqn1mIpah+L
	 me/4OlBVQ+9wlQ83GkZPEwOBeTBmPvucmpwbfYXzquP9D4HEODyBwK8LVXGIOYbr73EyI
	 WH9l76Cp70OknXjggFYHJDCiSRcqQCEp4vj9WS/tc/6T9fzIS2auchMkV/YdDhcC8Tcgv
	 uJnwWPfSg2EjtXJc5gIR7wFgLyMmIn/38ti4Kyj+ws1+Um7alBkN3rgV2UxFar8xVQGsw
	 Lzcdt7S9TOpTOwxGM3Modt6hGNJIdl8KKIFzOC+XJNhzYbctMABqpTGKO4i9my79i5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b60d4RXm;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A81606A333
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A81606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b60d4RXm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 79A721A1B7F;
	Mon, 21 Dec 2026 13:05:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44D0660360;
	Mon, 21 Dec 2026 13:05:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 511B2103C1251;
	Mon, 21 Dec 2026 14:05:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858335; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JyT2F4PbkqSU/Jf/EXhzKyMT3ssfQSGIzvP3WpTvb9Y=;
	b=b60d4RXm2Ch616/TR/AEsL+NpL/Gv0I89h1idzYnJqg9BrkfHRXdGbZAbQk49iKblknkgO
	K1yb38qGRf8repYa7+8Ka1gwFNp9yrkC0D0GG96f6ZUjj2btdR9OS9ulnKc3Kwru/bzQCt
	Qmei2ZZbmzBguzR+NXoLDlVynrIHJBu2DgkfuJgx0XSo9NtFjy3k7myaAxtYnleffiFj6J
	Bjl4Ljxp2PD+QGbBGQB3v1/Egp1vo28YQigu850uXSLhK7Pb4LNhYNEHbgDMnrf9l8mg+a
	dK+f6YILV0mL79Bxu9a2uOPK5eykeR0Q2LKK10tQs3pyllIDmkNuLQosN2tgbw==
From: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>,
	Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Date: Mon, 21 Dec 2026 14:03:46 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

MIPS meets all requirements in
Documentation/core-api/real-time/architecture-porting.rst:

 - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
   hard irq context.
 - Kernel preemption.
 - POSIX CPU timers expire in task context.
 - Soft interrupts do not run on a separate stack.
 - No FPU or MSA use by the kernel itself.
 - Exception handlers enable irqs before sending signals.
 - Locks taken in hard irq context are raw spinlocks.

Allow to enable PREEMPT_RT, except with MACH_DECSTATION and PCI_LANTIQ.
They take a spinlock_t shared with other drivers with irqs disabled:
rtc_lock in the DS1287 clockevent callbacks, ebu_lock in the Lantiq PCI
configuration space accessors.

Lazy preemption is not supported yet, as MIPS does not use the generic
entry code.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index b87def49930f..68eb5d97b5f4 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -26,6 +26,7 @@ config MIPS
 	select ARCH_USE_QUEUED_RWLOCKS
 	select ARCH_USE_QUEUED_SPINLOCKS
 	select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
+	select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ
 	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
 	select ARCH_WANT_IPC_PARSE_VERSION
 	select ARCH_WANT_LD_ORPHAN_WARN

-- 
2.56.1

