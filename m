Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858318;
	b=B4OdJABeEuHiPm8yQGe4AT8h8MecFUbsB1HIj43D4x6nwyeNG/Fu8ByVtFogxjH7QMyd
	 L38yi+kILRYxNlZ3cM6De/W7FJn2C7ZfHCTopyHVxuFeikYPFXR6ZkPPvCOnVkFvuUqse
	 BODL/YGYnVmzPtVUpHIrBNnmqiLgjJbG7Zp3/6F4PchzTWchnI4WBsmWIkNL5uKWiOy10
	 uQ3kxGUaiw52awWkhHNMKt0ceivRgwmSyJe6DcHZS69+H2cqSV8LZJ9ZaW/MP8SUS7lwi
	 xllY/SzFlOd18QSDrjJRr9Bonj/iAAMQTyokqg4OG9W+VoDl38qk2wIsvc89D3Xddnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858318;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=M33WuzuYMeuiMbjVRkjsqkc1abZCUNi5PGoqJEAlCUg=;
	b=tdvNCSdtK1fTO6WNfO5sFJK12p+l4AgpVqbwcV6cxtE0LpS73XX4C1Qznpqy94gLJF7y
	 uvWhFEN/flGg0pY4ztW9rNuZIlmRpQiGUfmsFCwUVRr/KKpiG3HqmCkBAFNxdLAhAdk2J
	 dSY4we/dh+S7Vs3cbYR5BDX2Ld5xmvinkxdXvaXkdL8EI2OffUM2bjATBuP/ofxmTGqSb
	 TCZg/Qok2GSHBok6sWd97bJKC7D5MFH5qM2gnsCnCXg7ySFya/gsFbRlE3L+jimkITIcP
	 xXr4TgNPHaCgn5A0LdrTvhyk7ztjYnuFIXKLR4HXmMIYSAoxi7eYPC2JXnDaZBTHm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gulVU4rB;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29679606A335
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29679606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gulVU4rB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C87854E41A74;
	Mon, 21 Dec 2026 13:05:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9AAD060360;
	Mon, 21 Dec 2026 13:05:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 032A7103C0FB2;
	Mon, 21 Dec 2026 14:05:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858313; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=M33WuzuYMeuiMbjVRkjsqkc1abZCUNi5PGoqJEAlCUg=;
	b=gulVU4rBik7JiC3CXmceqWSqUcseBJNGyfT91+Uj4zQAnomGcHNxKgJ2/pdwHASepkiidJ
	wf/Ku6GqSgZskusCtUhrurX1cBWf8c7CjcM5cj4rlA9P12/iANofsEGsMPw8UUktEjUQAx
	LJXXRgvZxDC+GafNvV0CaoKOT9VcI/3qwz/uK0XyhOGBkunVjOs7oZgUx2/ODdVzx1bvcI
	RWceo5X1yqMJg1T6pn3Y/K7GQO5E6K3wov5nhGuPWP4gc/w+N/jMiWyAxBmLARIVO5V7vr
	f6AWb3Yt9uD9PgNis3S2DsaCsilqGAqLgwtIxvzUnDzxJ6bqsM0SGR/QGheoyA==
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
Subject: [PATCH 18/21] MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
Date: Mon, 21 Dec 2026 14:03:43 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-18-860f28dc63e9@bootlin.com>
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

comparecount_timer is cancelled with irqs disabled, from
kvm_arch_vcpu_load() and the VZ vcpu_load()/vcpu_put() callbacks.
On PREEMPT_RT, hrtimer_cancel() of a soft hrtimer may sleep.

Mark it as hard (like the arm64 and x86 KVM timers), and replace
hrtimer_restart() by hrtimer_start_expires() with HRTIMER_MODE_ABS_HARD.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kvm/emulate.c | 5 +++--
 arch/mips/kvm/mips.c    | 2 +-
 arch/mips/kvm/mmu.c     | 3 ++-
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/mips/kvm/emulate.c b/arch/mips/kvm/emulate.c
index 0feec52222fb..bd029e44e4f2 100644
--- a/arch/mips/kvm/emulate.c
+++ b/arch/mips/kvm/emulate.c
@@ -426,7 +426,7 @@ static u32 kvm_mips_read_count_running(struct kvm_vcpu *vcpu, ktime_t now)
 			expires = ktime_add_ns(expires,
 					       vcpu->arch.count_period);
 			hrtimer_start(&vcpu->arch.comparecount_timer, expires,
-				      HRTIMER_MODE_ABS);
+				      HRTIMER_MODE_ABS_HARD);
 		}
 	}
 
@@ -515,7 +515,8 @@ static void kvm_mips_resume_hrtimer(struct kvm_vcpu *vcpu,
 
 	/* Update hrtimer to use new timeout */
 	hrtimer_cancel(&vcpu->arch.comparecount_timer);
-	hrtimer_start(&vcpu->arch.comparecount_timer, expire, HRTIMER_MODE_ABS);
+	hrtimer_start(&vcpu->arch.comparecount_timer, expire,
+		      HRTIMER_MODE_ABS_HARD);
 }
 
 /**
diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
index 7a183a51703f..4c3d18c62feb 100644
--- a/arch/mips/kvm/mips.c
+++ b/arch/mips/kvm/mips.c
@@ -289,7 +289,7 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 		return err;
 
 	hrtimer_setup(&vcpu->arch.comparecount_timer, kvm_mips_comparecount_wakeup, CLOCK_MONOTONIC,
-		      HRTIMER_MODE_REL);
+		      HRTIMER_MODE_REL_HARD);
 
 	/*
 	 * Allocate space for host mode exception handlers that handle
diff --git a/arch/mips/kvm/mmu.c b/arch/mips/kvm/mmu.c
index 997b526b3452..e215e59fde1b 100644
--- a/arch/mips/kvm/mmu.c
+++ b/arch/mips/kvm/mmu.c
@@ -696,7 +696,8 @@ int kvm_mips_handle_vz_root_tlb_fault(unsigned long badvaddr,
 static void kvm_mips_migrate_count(struct kvm_vcpu *vcpu)
 {
 	if (hrtimer_cancel(&vcpu->arch.comparecount_timer))
-		hrtimer_restart(&vcpu->arch.comparecount_timer);
+		hrtimer_start_expires(&vcpu->arch.comparecount_timer,
+				      HRTIMER_MODE_ABS_HARD);
 }
 
 /* Restore ASID once we are scheduled back after preemption */

-- 
2.56.1

