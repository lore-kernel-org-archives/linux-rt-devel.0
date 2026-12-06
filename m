Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549030;
	b=MMFrjR0w6WelRzIBKT9kv0+7fAJ3+VkZMWePAtgKWuE3W5Ys+tzOYl3DDFudvEA+J93G
	 vpvQgOV+jwbwW2DWUcxerxnWfzrulSmXzWbqyjh5p4yETOUge/vmw1P0NcZQWjPtMv3Hl
	 PSTt1peNRf9/uafG7AC48whgkzmwB51i3jUNASoZnOk/VJCUfuuuoRcceuj49csTzusyd
	 A4iANBReg0uNijd2TOlB9lStEhdt4Fz3TAU6LY5w1WpdxM1EFyDWA1LDJFBiYZ/GXiLlP
	 kw8iJVRjItPLW08G3CtumqG3/uTVuxwZjhVT2Ik1UDhqfyLEQe9e3hzVMdVV3g9V18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9VgwhTRanmwONXtJSo4dlKvs4hU8z4NR14bT1nwoM6k=;
	b=fJDZ6Cb91zFJj+qKzFq3lO65RJWrxhrU50UNErGE9BicDP0Uy42t3wJMr/XIxSat0Ndx
	 MLVADTlIKSKjBJ3cgyX3CI3Lk9Zlo0pmU85BxjinqSVxOOrsJJmTyCtj/DR0jvDiCjbbu
	 DhkRI6h6MtJ9XPGs9V6zLvZGO9SPc/gg3fxBokg/2cSKVZSf4M9af+WrbVjeneqPtEHYe
	 86oR/zaNYOhrcNj8A8GStBIJ14txWxsspYWgTlETgOv7VEJHU+uNNuhtupIiITBmTN15M
	 8iO8cqA3pukVaqQmYmiTiCVpqhKIiR5AOEKYmCt+aMQjzTFMXQCKJuX3cDzlOfHNpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/2JeCyw";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845B7606A33C
	for <linux-rt-devel@lists.linux.dev>; Sun,  6 Dec 2026 09:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845B7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/2JeCyw
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so967402a91.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 01:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549027; x=1797153827; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9VgwhTRanmwONXtJSo4dlKvs4hU8z4NR14bT1nwoM6k=;
        b=u/2JeCywFyMg4PK8Wt42eL7BaesB0KO/3dI/xOd+qaod7FQoljgYl2qlA/HiTFUU/G
         /VPEgHqUGWYCyXyKTBbVnF2H6JBEkPfaT+OXt2tS+qjHcIZ6ytYr4tnVyojZGJpTFhRL
         puGIbk3HJ+g6vt6uqV92ujTy3P9dG19TtN7PH4igbqqCc3O1h1FO61NAi3zoFItBNGkZ
         nas1gKo3aWpFMzxELswR9FPwZ4RvEjvZJRgrcgwemhEP8hP+4VuCrlxPma1yhVzE1Z3a
         n+QnI0HFxmMX7J3Kg90TfgNqwMrC0igGBTJ41lYhuTDUE9wUbI27Bvbo1xulTtINd/gK
         HhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549027; x=1797153827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VgwhTRanmwONXtJSo4dlKvs4hU8z4NR14bT1nwoM6k=;
        b=WRlTNPnmNFNb6aw6/2iOEdLEvZXiKMSbcTZZQoY0uiMQ/A8AM7s4xE5amcQW1RZ2sy
         mzKksNT6TLtD+ajhBzqAdE3q9oksHnERzme2x7QgoYoYy+0nbdOqMqcuDRgTxx8swnr+
         suarK+FNO19LgE0wbKSrmMGKNvUopM70Imk8D/jRQGxD9ByH+wJU+Asuy23T/XsLzU7c
         TRjZVcaz+sCWHRleFvy9q5oARWO8kbxkSSmBcukxK7CVexj8PbaaLP4uNvrp3qv/z+CL
         M+i/Ns+4J5DimnDjHzQWlEbQtOXhqbcRuGvhFcCcLLzH+OCnqbYrymw1/GMMKh3d+qr5
         moRw==
X-Forwarded-Encrypted: i=1; AL+hErE6QmsGevQ1QEgMwutwcc6D7ZJYxcF/eVbhmfe+YufbcZHQZiTgPo7XYjUX8VxufeNC4N1FAqKWNAMUfh14xw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGr6b0qFabuCAcrIi1i4HFJHWOD8Sw4hOLCX1LT6GpA3eVRdoWS
	uxSKyAuzz65mhHZcySufFynTseJpu1eeF4KP9fE2Vhhh8x8jG4Yj0DcQ
X-Gm-Gg: AZFdTZfmSXY4fbR13by1Bb3OSAPi0kvdYG8euyG4vxFmcQxoiMyGKbiEKxM84YC/xlC
	o6hEi8mWGzMMjGevAjxEEuxMGq6sjokaWR7Pu1U2OO0s24d73n29knuhJzSkVcdqUi9FBpYDh/G
	xFnYsjT7Q3Oa2DXoI4+KDfQlf6RRU85La9XSxt680HZ63BA3nNcHNps0/33rZ7sqqxMtfg3LSve
	N3+Hu7g/nGV4sGFSPky29aloKK/LHJ6HBX1mqeAqUL1nm/SUjXgv7ixz7z8Sky2fs0hmxgRIFPl
	7c+Q9/prMX4KToeVcvyFbKabJvyHQwIx9AxYOLhntuEct3HSm8ZP5QMoHVV5In93b/O+7xleUGZ
	wWZjcBTdENJ828Ebfzajco/GbDXOOkHn+lSFVvWux23aJT+NBOMJ3SewGOHqE0JdMWaWgohQrQf
	N4PLuosPX+qg9kCo1Rk8b4ydvX2qtUkVk0KPCxvvyP8qmj0j9N/glwEoRMDlnqYLb4apFPgLTLH
	m8yfDEMBIjGSzEPAaOcBFrsgJwDjVm8XofQUQ72REQpSiywhPAlxTNt7OY02dsn9xcvLFgGPG2p
	4A0ahJxBGt4irhpJGDLGkwtlb5M36BUsxBiIUFCyyptSw+LtQUGfvHJCbVtRsa2dUVNaVWbrZ7R
	HUrigRzV2ZCOVqrsH/tCP15l4nadYcLV5ZoAYWJ7VWZ71OnNcuWBeIpFAzFt+GyphkEP38byYY1
	MTlA==
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr5724605a91.22.1796549026809;
        Sun, 06 Dec 2026 01:23:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 0/5] gpio: mvebu: resume, PREEMPT_RT and PWM fixes
Date: Sun,  6 Dec 2026 01:23:36 -0800
Message-ID: <20261206092341.951083-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fixes for the irq mask restore on resume and for the PWM code.

Patch 1 extends commit
42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()")
to Armada 7K/8K. There the
driver used the parent's syscon regmap, which has an ordinary spinlock,
so the mask/unmask callbacks still slept under the raw gc->lock on
PREEMPT_RT. The driver now maps the parent's range and uses its own
raw-locked regmap.

Patch 2 closes a race in resume. The mask registers were rebuilt from a
snapshot of the irqchip mask cache taken under gc->lock, but written
after the lock was dropped. A mask or unmask in between was lost.

Patch 3 stops the restore from masking a line that was masked at
suspend time but unmasked again before the GPIO driver resumed, for
example by enable_irq() in another driver's resume_noirq callback.

Patch 4 stops requesting the PWM's GPIO line under a spinlock, which
can sleep. Patch 5 makes the PWM state report only its own line's
enable bit.

The series is based on gpio/for-current, which has commit d8e27d042747
("gpio: mvebu: fix Armada XP per-CPU mask register save/restore").

Each patch builds with W=1 for arm (mvebu_v7_defconfig + PWM +
PREEMPT_RT + PROVE_LOCKING). None of them has been tested on hardware
yet.

Changes in v3:
- Patch 3: point Fixes: at b5b7b487431b ("gpio: mvebu: add
  suspend/resume support"), which introduced the re-masking, instead of
  02af7eac17bc (review).
- Add Linus Walleij's Reviewed-by to all patches.
- v2: https://lore.kernel.org/linux-gpio/20261205031111.12306-1-rosenp@gmail.com/

Changes in v2:
- Move the Armada 7K/8K regmap patch first, so the resume patch no
  longer takes the syscon regmap's lock under gc->lock at any point in
  the series (review).
- New patch 3: keep lines unmasked during early resume unmasked
  (review).
- New patches 4 and 5: PWM fixes.
- v1: https://lore.kernel.org/linux-gpio/20261203225820.83277-1-rosenp@gmail.com/

Rosen Penev (5):
  gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
  gpio: mvebu: restore suspend-time irq masks under gc->lock
  gpio: mvebu: don't re-mask irqs unmasked during early resume
  gpio: mvebu: don't request the PWM GPIO under a spinlock
  gpio: mvebu: report the PWM line's own enable bit

 drivers/gpio/gpio-mvebu.c | 178 +++++++++++++++++++++++---------------
 1 file changed, 107 insertions(+), 71 deletions(-)


base-commit: f4379936003e4a233ed8d7b8ab299630bae85fec
-- 
2.56.1

