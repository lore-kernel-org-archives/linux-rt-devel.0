Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858298;
	b=sPDWmbS9IuoDoKXI85Y4YlHRyLBLbHoozSwRF3rxAN2zRTxQBzAylo0bvkKL6XAb5aq/
	 UtMU2ClDQ/xgiQQAKmn18G6PT4mr6qHCxfRZI/Rio1lPaY/R/xkfd9tjvl3BKtvLofCCK
	 7r49vIJ5JPfDT87k5KEeuQPcvrzfEq2LCaSut7nU/IiUBCdylWsBE9IPAufEBK+yZmG3S
	 kcSQsCu/Nq4EoxgIQbtB4/TyTgur3xKLc8jmWrdl7Cs4yrtApw16PNUsWcFWU7X4d+6PI
	 NOsZQ0FjgKA/Hg6fgg6hossi3Rr3lAPQrsgXKngIr4LSHBW2sUXIXKSvfRYnrNdgL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858298;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Y5fsuofaptJBt5N411ymlmAOGm4svfMKTXA5TOEQCP4=;
	b=ODbUe3BCTXrs6ov73PCehARTukNIFIBE3JijUPJ68xEG292hVWsnPEQFdXyCNKuCT7E5
	 LKqLzGT9UDzWnMhb8HzaQloeoNKCCFnnpc+YfAmbwp2KHVqqX3Ubpw/4IeiUPZdvC7w11
	 OOHB5ZurJ6gqdi7fOPj6r2LCUwxibtE1Km7H+K6F0LeymcXSo6gzRVo/rTEMXufWNkLqB
	 jw91XSyn0POV0/1hpJB4BWeh7AotqShqZSlZS0Jdk8hikg/6ugLS4pBnFPw+uJJThxra2
	 iCRZCmoqwxq36FGu2dSRGuMwJUhYD16mB1MAFThooMrOA+//X7SRMIcUMBaeMVE03OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SKuDvONM;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278BB606A336
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278BB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SKuDvONM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D8C7A1A1B7F;
	Mon, 21 Dec 2026 13:04:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A282560360;
	Mon, 21 Dec 2026 13:04:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D6B1D103C0FB2;
	Mon, 21 Dec 2026 14:04:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858293; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Y5fsuofaptJBt5N411ymlmAOGm4svfMKTXA5TOEQCP4=;
	b=SKuDvONMmldpEbu4+xr6shzodcGdFg9c2K8m+NWIvBQea5n7kd79mlypGkMfZ0gor+YUcK
	VPL5oAV1l/aSXWPFuNcxM+RlWoJwODqbSVCdf7vRAWEZ2NDB3RuJ9XVwDJ4+UsCWSujWGz
	GsTDfYqawClKSTaH/5zkag2+qe+Yk8MPzSPbcOaSZeBlxqlDJfJ3GHrDfpZhMW9qfxpf1w
	1aK2AnYfYf/cBfMjK80G2NOFys6DHF5ElXnkO07j6YRrwcfpm8IEHHzSGu8KkWUE0goUf2
	zrR4noAC7V3jINPvPj6xayWy+MnOe+fUWbEa46bgOmpMrdo8MGUJH+KVsZ10/w==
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
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH 16/21] MIPS: SGI-IP22: mark the EISA cascade interrupt IRQF_NO_THREAD
Date: Mon, 21 Dec 2026 14:03:41 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-16-860f28dc63e9@bootlin.com>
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

ip22_eisa_intr() demultiplexes the EISA interrupts and calls do_IRQ() on
the pending one. That type of irq demultiplexing was designed to be done
in hard irq context, which needs to be explicitly requested using
IRQF_NO_THREAD for PREEMPT_RT systems.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/sgi-ip22/ip22-eisa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/mips/sgi-ip22/ip22-eisa.c b/arch/mips/sgi-ip22/ip22-eisa.c
index f3b0e90e0135..37532e7d9556 100644
--- a/arch/mips/sgi-ip22/ip22-eisa.c
+++ b/arch/mips/sgi-ip22/ip22-eisa.c
@@ -131,7 +131,8 @@ int __init ip22_eisa_init(void)
 
 	init_i8259_irqs();
 
-	if (request_irq(SGI_EISA_IRQ, ip22_eisa_intr, 0, "EISA", NULL))
+	if (request_irq(SGI_EISA_IRQ, ip22_eisa_intr, IRQF_NO_THREAD, "EISA",
+			NULL))
 		pr_err("Failed to request irq %d (EISA)\n", SGI_EISA_IRQ);
 
 	EISA_bus = 1;

-- 
2.56.1

