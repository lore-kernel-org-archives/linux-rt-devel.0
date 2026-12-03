Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338205;
	b=L7wI8y1glB1KuA2FZVPYRookLDeEdhJnwhJ3oe77fYnUJ2yxAj7l0wvmi36Zjr6rROZu
	 Ohg10z19pjbw7I2xQhCs435y87Bblnu/hDjUn1lJjC6JMuCBQq8Gm77xmKjisx73dcMGg
	 4pMCKkpkW8B51wACQI4OmnvX6GxGHVZW3br2lfRTQmosvSgcc13lE/IJj0g880I54sJTv
	 tp58rarke2S8wdWbj7DN1rtDfPV00LAmEMiY1RGGNv/LM3s+6j9OVkbM5xerx7SVoGynh
	 RDRfzqfZEBRsKZzwJEe7gZ43l/JGhZiPYrVTwEqv02bjAiO+cOFe2kCmMHTQtZgK8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338205;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/f49ngv4peaQ2DS1DI/A1wk8gq5E2wvaBmlg1hu/+U=;
	b=nI87mZaV6avPYhGV4zkFiaZIulQICRNYXgL5BeAISc2X+KY+y5jjoHQFzlHvWpsaNcms
	 wvKfYWH1aJuqrf0om4fV3Iutd1u5b6q0uW7KbyLng6xLew975FKoRSHKWbXsDdkMFj8ht
	 rbMZrJrPTLGjKUfUt3S8bAL67vciiM4ENiU9kw3NQsgjhcpxun9swagNSSdGUubK2ZDr4
	 WlVPOIdeCfdcsgWqjQxOfyTuHN5rDlj6Ni8aMEdrG42rZz/8evSdOPquzHiP+LDL2xcZG
	 SzP6JOOaaCPr80GIwYkAVHD82AdRZPen/bUZqaMP4QnxWis4nG1qaqRnfToj3sb1GIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bjreO58F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/F6J+071";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593D9606A32C
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 22:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593D9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bjreO58F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/F6J+071
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796338203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d/f49ngv4peaQ2DS1DI/A1wk8gq5E2wvaBmlg1hu/+U=;
	b=bjreO58F1vd9rgxm1vQdUHwLyxiimltc6TRmPfvK+ZshrwwGu4EL7xYJL9TeeH2t+P6+NB
	GrEEv/yea/+VioYoYSS3aVQbmdGIw28T+2gNFGqHLkOfLYYVMgDlmW1ZM8S+diYw1T5mmm
	zG1Sx3EwfYs798TiOcgzoGATzlU17bCswHcbGuRpLzjTbQzXZAYpEj66uOtnUMdLMvhWi6
	qNsswfdJA1HwDZNxCzXTxDkyd2mvWXBLA4aQmWx29UoRmXOhbyCrhw14cxGDpHfW+GmLq3
	jPZggXq5f7VWN4u+XG65IeuNxG9WNluMGExjDjh58YYLg9A0FNyPrbWFfmP/Cw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796338203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d/f49ngv4peaQ2DS1DI/A1wk8gq5E2wvaBmlg1hu/+U=;
	b=/F6J+071OF8HsQNyME4r9abaEmdXM8nrD7zRqFlz82NQlOkVWNdE8Zy/XXwlgOF2shvHtU
	vQQihbhim+lKILBw==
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
Subject: [PATCH v2 11/11] Documentation: Describe auditconfig build target
Date: Thu,  3 Dec 2026 23:49:12 +0100
Message-ID: <20261203224916.118064-12-darwi@linutronix.de>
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

Document the auditconfig target, its POLICY and OVERLAY arguments, and the
diagnostics it reports.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 Documentation/admin-guide/README.rst  | 29 +++++++++++++++++++++++++++
 Documentation/tools/kconfig-audit.rst |  3 +++
 2 files changed, 32 insertions(+)

diff --git a/Documentation/admin-guide/README.rst b/Documentation/admin-guide/README.rst
index 77fec1de6dc8..6f78988d4005 100644
--- a/Documentation/admin-guide/README.rst
+++ b/Documentation/admin-guide/README.rst
@@ -256,6 +256,35 @@ Configuring the kernel
       should probably answer 'n' to the questions for "development",
       "experimental", or "debugging" features.
 
+Checking the kernel configuration
+---------------------------------
+
+The kconfig build system can validate the generated kernel ``.config``
+against a selected rules profile. Running ``make auditconfig`` prints
+usage information and the available profiles::
+
+  Usage: make POLICY=<profile> [OVERLAY=<overlay>] auditconfig
+  Available POLICY: preempt_rt
+
+For example, to validate the current configuration against the PREEMPT_RT
+profile, run::
+
+  make POLICY=preempt_rt auditconfig
+
+``auditconfig`` reports kconfig options whose values do not match the
+selected rules profile. Each diagnostic includes a severity, such as
+``FATAL`` or ``INFO``, plus the suggested configuration change.
+
+Apply the reported changes as needed and run ``make auditconfig`` again,
+against the same rules, until no relevant diagnostics remain.
+
+The ``OVERLAY=`` parameter specifies an overlay file whose rules overrides
+the built-in mainline profile selected by ``POLICY=``. It is intended for
+distributions kernel packaging scripts, CI systems, and board support
+packages.
+
+For more information, see Documentation/tools/kconfig-audit.rst
+
 Compiling the kernel
 --------------------
 
diff --git a/Documentation/tools/kconfig-audit.rst b/Documentation/tools/kconfig-audit.rst
index e83eb56e43ed..7c1280e7e352 100644
--- a/Documentation/tools/kconfig-audit.rst
+++ b/Documentation/tools/kconfig-audit.rst
@@ -37,6 +37,9 @@ Example invocation from within the kernel tree:
    ~/linux$ make defconfig
    ~/linux$ tools/kconfig-audit/audit.py check -c .config -p preempt_rt
 
+As described in Documentation/admin-guide/README.rst, the checker is also
+used by ``make auditconfig``.
+
 External dependencies
 =====================
 
-- 
2.56.0

