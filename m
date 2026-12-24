Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138041;
	b=Gt5G7QV5LYP9xcciqi+jsSPgdqNKKCLHEkS9za3mB6CaW6hXU4bfwsytibT7Aydsq2En
	 z/QUj5zx+JUxf3XurfMP9FY1EvS17k/GEuVZaAbM2fzD3m2jdAHEoGWep6ZV4b23eY3XK
	 63M+3nrxdq4zbWdcV0CzSLV82QpfNjxcG1nV2Y3KBL+n6oaVT5s32btgutupeqq8uHwZX
	 OaQ1c5uaF0YnUKqsBDwERrV2bv0mM3ZlhuJNqxGhJz0chO3eX9LRChYhHw9H8EQp/GHTP
	 wc9wEM4kC7uQY39+qRpmRyQhRIcq2cEs0Y5KKDOZfSpCz5SbZHtrgeB1xSMhKeJF60w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138041;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5tTeYgHxRxz4IEfBUVuC0O4Cy6JM9S6EsPGZyC+yCko=;
	b=PHjrDdlBDABapWq1og0rtoWs4SqWliwXzElv0guREkUOlOT17KQw6V6AwSThD2vdJ/Lh
	 km+seVR21dMgx+AbWmrU047QUO39w6zk8Zc7bo9DeswZM7NTw8hYF40ZTB2LCWSCV1imF
	 IvRZbm/6Gmv9Z+KuHMj4WXsQNpul1HSA6MztyODUehW2ZLhrq/kELBmeMCPPAqM4S+5Mx
	 E2ZxdmblgfphPOXeVN5S19Q3C31jNapMGgb0uPJ2nMGkzlbn6WW6xt+QwGCyY+SyPI7um
	 hB8EBzXWlXhiLBwMkgzMyV+OJ+Ml8NJXPofaioL9oxApiqKfPzP0eJXSQkWQwIGdGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v8XzMZ1X;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688C7606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688C7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v8XzMZ1X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 458FFC0D61E;
	Thu, 24 Dec 2026 18:47:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21991608A0;
	Thu, 24 Dec 2026 18:47:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F371311550168;
	Thu, 24 Dec 2026 19:47:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138037; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5tTeYgHxRxz4IEfBUVuC0O4Cy6JM9S6EsPGZyC+yCko=;
	b=v8XzMZ1X7Y5ZuHhOFER7C5nB105fW9byNCdiE4aOiGGMeX6hVItiPLSbR9Xw3wQ49qimdh
	P5lcoNQ2gDqxCImCCtbjkCDgc9kCB+PJwUQp1lsN6ACBYTp+93DTsxxUpHmRv517ZKwcOz
	Nkt6PyXrqZ+NBaeOEwy7WIAzl3LTyyyPjY6TrwuKI6g7xIxPsJRfqHtpaz7VfnZrE3ftlN
	yr88F0U/qB0TPIAGtCfsMY753zVLQwXg500sn1/yyZ5CqCqAxYRxNZndAPlCp9eugL9uE/
	VLVLYMkiPIB026VbYBsQ8dOHxLQod+ijVTjOiymGLOLMmtMPrn8auu+2D/sxMw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:43 +0100
Subject: [PATCH v2 13/33] pinctrl: ingenic: Use a raw spinlock for GPIO
 interrupt registers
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-13-be8ce9341ef3@bootlin.com>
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
 Florian Fainelli <f.fainelli@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

With PREEMPT_RT and lockdep on the CI20, setting the GPIO interrupt
type reports an invalid wait context. __setup_irq() holds the raw
IRQ descriptor lock when ingenic_gpio_irq_set_type() reads the pin
state. The MMIO regmap then tries to acquire a sleeping spinlock.

The GPIO mask, acknowledge and interrupt dispatch paths also access
the register map in atomic context. Use a raw spinlock so these
operations remain safe with forced interrupt threading.

OpenAI Codex identified the lock nesting from the CI20 boot trace,
prepared the fix and tested it on the board.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index e2c3ac8c1242..fbb9975db400 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4389,6 +4389,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {

-- 
2.56.1

