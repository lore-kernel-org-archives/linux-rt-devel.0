Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338198;
	b=yk3hYD7uS/7JXYuUc6ifQuOmAWI4CvSJQyDD1tAWNLB5iEg9aJmFYePTFKltCzAySi49
	 JVaLNQ4S4QQ+IeW9AUfQeYBMUpf0x8LNO++6AbBf5YU2TBSRGdjNOHqA40mgKiiI9Gpy+
	 axlY3d0YCO7WwX/YAtXlPnsxc8/hSKQDL6kYD1U572ElfxFEWX7HY0U11ICX0hWcWQNGN
	 kbj0SKXa3s3/5mkdnWzR0Of9bdnJZSENzL7/R89XOdXfA3Xcs242Y7ip9l/zP+6jyLcUf
	 2wZoYYXScM4V164HVo/r7xtcUR9ZTI6RsOUv4GQuOVikSEjGRY4R8+E/ptWHPpukzZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338198;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v7xZ2fg0RPwX1pRySm+x85aK8cU/qYTv2PIpZ7iYn08=;
	b=eIsNxt7iLrSH1z7LKAlqpqGSAzMv1t6l/deLoZyJCvetdYUR69hTl9buNfdH7JoughQF
	 6gtbkcaRdG7x03dzbDyODJeJBTk+GJfDWMA3Ei0IM1f98bQJkb2q9KLHp6zEvZ0nlCx4g
	 zwEjiiJPf5jbqeqq7Uvr5OAUf5wIbNuYSt4u2tUCXPTj4/NXz4Augb0pXzFhTBkXQK4X9
	 EMq2arjoG44l32EvJ25JIlIoLt3570gK6pCssy2qbYEhNqrgbVDFq803fNqrqyQJw8IA6
	 O1UK0Vpkz/njxvXcOBFgHbLrY3FH1PEXkaEnv8CSUKvNc4rDoQQ80qRcujiz06GKMGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hMGyVvUv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sU3qX4sg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2777606A681
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2777606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hMGyVvUv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sU3qX4sg
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796338195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v7xZ2fg0RPwX1pRySm+x85aK8cU/qYTv2PIpZ7iYn08=;
	b=hMGyVvUvYFnj5V7if+2H0NkvF/rIXYfGOMiG/q6euGldZN/ABN/B2eXpllEB8PG+OiVZxN
	1zSDeU+26QEmn1rKTkkBVYMDplkh/kf5kCLojTR8aVBXbyZEwkSnI8w+8Qbe1BoOCEcd1n
	CVWf44mQS293tipUTvefjMUVBf25Q+nAB1ZWEE770P91ngdyTutEN7OX+8/AIyGkWoVn/A
	unB5FOhlv/tGk2AsxgbrYiYqT83MrvZqDlZHvhPNrZTl4U6yqPr93YWIxctCUuoLXLXAyY
	qqPoU2MaiHnZwv39IupnkW+E9s9DSw+Z4utEDXn6NLZxcukpE8sJ6L2VqIoQyQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796338195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v7xZ2fg0RPwX1pRySm+x85aK8cU/qYTv2PIpZ7iYn08=;
	b=sU3qX4sgP1aneZFHYEKTmzNvRa6ySskExjtyExSJrujpUWKVEi/Z6iBm3InvzV0/zdDy2f
	XQhadHFawTfCuPDA==
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	=?UTF-8?q?Zbigniew=20J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev,
	debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ahmed S. Darwish" <darwi@linutronix.de>
Subject: [PATCH v2 09/11] MAINTAINERS: Add entry for kernel configuration audit
Date: Thu,  3 Dec 2026 23:49:10 +0100
Message-ID: <20261203224916.118064-10-darwi@linutronix.de>
In-Reply-To: <20261203224916.118064-1-darwi@linutronix.de>
References: <20261203224916.118064-1-darwi@linutronix.de>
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

Add a maintainer entry for kconfig-audit.

Put the PREEMPT_RT kernel configuration policy under Real-time Linux.

Note, include kernel-configuration.rst under the kconfig-audit entry as
well, beside its default inclusion under 'Real-time Linux.'  kconfig-audit
produces multiple links (with HTML fragments) to that document and I would
like to make sure that this keeps working in the future.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
Link: https://msgid.link/avWy2r1BcDatzwo1@lx-t490
Link: https://msgid.link/20261112175042.GD4107043@ax162
Link: https://msgid.link/awXN9RY3x5xEGFe4@lx-t490
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..93fe8d31b7fe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14475,6 +14475,15 @@ F:	scripts/mod/
 F:	scripts/package/
 F:	usr/
 
+KERNEL CONFIGURATION AUDIT
+M:	Ahmed S. Darwish <darwi@linutronix.de>
+R:	Nathan Chancellor <nathan@kernel.org>
+L:	linux-kbuild@vger.kernel.org
+S:	Maintained
+F:	tools/kconfig-audit/
+F:	Documentation/tools/kconfig-audit.rst
+F:	Documentation/core-api/real-time/kernel-configuration.rst
+
 KERNEL HARDENING (not covered by other areas)
 M:	Kees Cook <kees@kernel.org>
 R:	Gustavo A. R. Silva <gustavoars@kernel.org>
@@ -23597,6 +23606,7 @@ M:	Steven Rostedt <rostedt@goodmis.org>
 L:	linux-rt-devel@lists.linux.dev
 S:	Supported
 F:	Documentation/core-api/real-time/
+F:	tools/kconfig-audit/policy/preempt_rt.yml
 K:	PREEMPT_RT
 
 REALTEK AUDIO CODECS
-- 
2.56.0

