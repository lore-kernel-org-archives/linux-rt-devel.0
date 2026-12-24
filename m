Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138076;
	b=D1xp2LD4Mi9Ok8i0BbW+4FHQArdR9UWd5UVCK7cxS98AZjFXGNImN05lQQM0+E6I169o
	 6sZ4Rx4OO4jraEa1xFbLPdVhMiteMgZlw6/TdldolhxRfkuBW+Ow0nMoi0I15vbnLwlKN
	 qUbpkYkCHIuvXZmFzsMd9+3kVs2QANdsYTXgX2iRFyT0s36HF6FqLexs2Gwks/tzyE5Eu
	 oMY2jUheHP8LQYvnLbQT93fAUTHep6GBCVk6pvsH6BRYSmrq+j/DcShNH6GFBFUz4qQl5
	 K3+Iu2ftWEeTY8w3nz3YFMtui6etxV5HcmnsqJ5bHtlc+dMP8LcOo+TOglkGJbeKOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138076;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=6Lp4hgUvQgfMxHw9hD0qofdCUq6kiw2ZdW0lbMysC5M=;
	b=uS33hWo2aHU3eubrr7gbijHK7f6z63wz/Zduv5mytTbY+XdYDPQkJDzBCSpUPYEgGjqN
	 OwIbMMSkNjUSsQ0Vn1BtQQOrsZmKRwGRRPMj0Zy0W+pn249nM3mMHaF/ZDuRhZ6HnDubq
	 jFN+1tynppXb8w+q5PI9NbD5PWt3pY7FujUpqfj9RdCtzZRqzpeXF5xBbYuDJ+K8dDcZQ
	 RIIbLDcisrVaZPiqZBtof6ZsY7j2rrwPRvec8+BejrLB0YaISphaWYjZRb3sTGb5LPQ4c
	 J68Qv82sB/a/eQVvUgsviOKz+aXhEGCiDjbx3mRoeuttt/4kz+XBG6u0/kBoiRV1lrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ol9c6qRC;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3515606A31F
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3515606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ol9c6qRC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5E8631A1BEF;
	Thu, 24 Dec 2026 18:47:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 29707608A0;
	Thu, 24 Dec 2026 18:47:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D54011550169;
	Thu, 24 Dec 2026 19:47:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138067; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6Lp4hgUvQgfMxHw9hD0qofdCUq6kiw2ZdW0lbMysC5M=;
	b=ol9c6qRC8yjj7el+e3k0tnJMPYwomotczDEchtmCrcWNsbECfCUUMdwSaP8BzzPKopKybU
	UpbCU3XP3WPQJ819TLGsgxPA05gXM3Dxqpin4INM7enol2v1TRwuIngHBCkNE7XQslVStF
	l5KDCp9Ze8yWj3Mcdy5sTEfLonbv9VhrmByZ7MA2YzjpI2kJ7W0g4Y07pC+TnzrI/EsNbN
	ShGRpOycdfgsynvndbDQNghdwU5JZs+O0wAbwxkmYncZvZ0WY+k0c7qyl5htBAf4gY4KZi
	9zUO6YNKfFmm9OPMEIXfzRLtgCRpIpV2ayDQ2KPoDlQmBSx2+CcuHRcuMBorig==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:49 +0100
Subject: [PATCH v2 19/33] MIPS: cacheinfo: Use the CPU passed to the
 cacheinfo callbacks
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-19-be8ce9341ef3@bootlin.com>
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
 Florian Fainelli <f.fainelli@gmail.com>, 
 Justin Chen <justin.chen@broadcom.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

init_cache_level() and populate_cache_leaves() use current_cpu_data
to fill the cache information of the CPU passed to the callback.
With DEBUG_PREEMPT on a uniprocessor MTX-1 the implicit call to
smp_processor_id() warns because the online callback runs in a
preemptible context.

Index cpu_data with the same CPU number used by get_cpu_cacheinfo().
This also makes the CPU whose cache attributes are read explicit.

OpenAI Codex diagnosed the warnings on the MTX-1, prepared the fix
and tested it on that board.

Fixes: ef462f3b64e9 ("MIPS: Add cacheinfo support")
Cc: Justin Chen <justin.chen@broadcom.com>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/cacheinfo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/kernel/cacheinfo.c b/arch/mips/kernel/cacheinfo.c
index 495dd058231d..29adf88f764d 100644
--- a/arch/mips/kernel/cacheinfo.c
+++ b/arch/mips/kernel/cacheinfo.c
@@ -19,7 +19,7 @@ do {								\
 
 int init_cache_level(unsigned int cpu)
 {
-	struct cpuinfo_mips *c = &current_cpu_data;
+	struct cpuinfo_mips *c = &cpu_data[cpu];
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 	int levels = 0, leaves = 0;
 
@@ -76,7 +76,7 @@ static void fill_cpumask_cluster(int cpu, cpumask_t *cpu_map)
 
 int populate_cache_leaves(unsigned int cpu)
 {
-	struct cpuinfo_mips *c = &current_cpu_data;
+	struct cpuinfo_mips *c = &cpu_data[cpu];
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 	struct cacheinfo *this_leaf = this_cpu_ci->info_list;
 	int level = 1;

-- 
2.56.1

