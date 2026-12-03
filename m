Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338202;
	b=BrzHqq2p3stL5EZp3JJ4Zh/3MKYD560tnlHqYQ6IjY3kYa/hbOGrTfN3AL+YP3UT7VjL
	 yL0cFmahNo8ZRNqR1HWAHR2oE4101ailkOp/0M99MA1DnxCblxZGhbyys2pxUxGcoUx5w
	 2Zr8ikZP0i28pDVrks5uIHdIFRtWI/Efjo9c9YHnRGy+6CWJM5zGHGR/IpJfubz1Op5JE
	 F+3eSIWhHQ1mTOEl12O2iuoYhSakdTag069zJ94ihQMlcn/5zq5PUIrOx2OP7Ktho9HL6
	 3QWiJUxMkCzw90H7uEmi3DPM+NywHTWyDL1kZHlOGUfLCCjXI+8p5Rmt8xteQIIwXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338202;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mg9qvLyrDbepw1d1qc4IVw65fBLMB8EWC3TB5cv5+hY=;
	b=dyDHTcDAsPPxX8vdmcuPpNUTrITyxxAGWt3CcyLL9TaQVa7DN+tNip5mpYzIR6NYxwde
	 z2UZd2XuaFYtKATU2dSHFmWfqRPaZ4SsQeEcnCNQWArQDwFs7HjqCeRptzSXKrRAI62Ve
	 dFZnIogMpIfsjdVYiaIGGMM29i7ast16wS1bF/PsdpfAv+M13prVjA4AIyr07G1bUaPjz
	 G9SjYoJcgZg9irVuT4gtcyUor0+k+xbsqL8jgpGSJU+1ClbyB7LvP2iSW6jZsVjWKCMy7
	 Cu+4JuiWIMNSstK9a2Mv1p1OdzbIQJrcZTJOeqh0GVFMZHAhzyxW/3Aq8CKD8Pr+tFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XwrlV9cw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="bX/fnwr/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A85606A32F
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 22:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XwrlV9cw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bX/fnwr/
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796338199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mg9qvLyrDbepw1d1qc4IVw65fBLMB8EWC3TB5cv5+hY=;
	b=XwrlV9cwxJsTfVx1GHDaB4AVAwQ/BnzhgLimC6rokW0bwB9RGWl2FiB7e6Tdch7iYRiBPT
	7cZj5ctScjZdNqxuojXAPI1Ty5FyLGvSrsUv9qsFHC8nvGffzqPA8hnAPGiD6daLlu/P3D
	C85AAqPzWGBQh6x2Hecz195pMQnWnvgwpAGTGScs7GqDvsAM0y41C3sc+hd/NU0CedIWRV
	JFmX8KQcGPooVifDnt+YRUDTzC04fT4FoDTiaHwEBgwFEk8HMDi/IxwV7sOFmxCWBBjSdm
	1Lz049HaCX/P4MkIEVf9iPe/87sRXua/cyEllZfcmOzpsIOxJMNOWrP2EcCPVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796338199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mg9qvLyrDbepw1d1qc4IVw65fBLMB8EWC3TB5cv5+hY=;
	b=bX/fnwr/8Qtp1OrTe8NFrrVfpftrZLjxrLMsOAeJDF8aPzUzGVyTwZ7zDnVvxbpTVtJEdV
	3L8Ut5LcNPmh1aCg==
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
Subject: [PATCH v2 10/11] kconfig: Introduce auditconfig target
Date: Thu,  3 Dec 2026 23:49:11 +0100
Message-ID: <20261203224916.118064-11-darwi@linutronix.de>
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

Add an auditconfig target to check the current .config against a selected
kconfig-audit policy.  Accept an optional overlay through OVERLAY=.

Use kconfig-audit to perform all sanity checks.

List the target and its usage in make help.

Example usage:

   make POLICY=preempt_rt auditconfig

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 scripts/kconfig/Makefile | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/scripts/kconfig/Makefile b/scripts/kconfig/Makefile
index 5baf1c44ffa2..b216761c534f 100644
--- a/scripts/kconfig/Makefile
+++ b/scripts/kconfig/Makefile
@@ -125,6 +125,28 @@ testconfig: $(obj)/conf
 	$(if $(findstring 1,$(KBUILD_VERBOSE)),--capture=no)
 clean-files += tests/.cache
 
+auditconfig := $(PYTHON3) -B $(srctree)/tools/kconfig-audit/audit.py
+auditconfig_overlay = $(if $(OVERLAY),-o "$(OVERLAY)")
+
+list_auditconfig_rules =						\
+	echo -n >&2 "Available POLICY: ";				\
+	$(auditconfig) list-policies >&2;				\
+	echo >&2
+
+PHONY += auditconfig
+auditconfig:
+	$(Q)if [ -z "$(POLICY)" ]; then					\
+		echo >&2 "Usage: make POLICY=<profile> [OVERLAY=<overlay>] auditconfig"; \
+		$(list_auditconfig_rules);				\
+		exit 2;							\
+	fi
+	$(Q)if ! $(auditconfig) list-policies | grep -qw "$(POLICY)"; then	\
+		echo >&2 "Unknown POLICY profile = $(POLICY)";		\
+		$(list_auditconfig_rules);				\
+		exit 2;							\
+	fi
+	$(Q)$(auditconfig) check -c "$(KCONFIG_CONFIG)" -p "$(POLICY)" $(auditconfig_overlay)
+
 # Help text used by make help
 help:
 	@echo  'Configuration targets:'
@@ -154,6 +176,9 @@ help:
 	@echo  '                    default value without prompting'
 	@echo  '  tinyconfig	  - Configure the tiniest possible kernel'
 	@echo  '  testconfig	  - Run Kconfig unit tests (requires python3 and pytest)'
+	@echo  '  auditconfig	  - Check current config against sanity rules specified by POLICY'
+	@echo  '                    Example usage: "make POLICY=preempt_rt auditconfig"'
+	@echo  '                    (requires python3, PyYAML, and jsonschema)'
 	@echo  ''
 	@echo  'Configuration topic targets:'
 	@$(foreach f, $(all-config-fragments), \
-- 
2.56.0

