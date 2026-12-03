Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338719;
	b=TUkx+AeDipn5D3pcDtGKgz/BRS3y1v6ZPbiL7pjBsvNgoG35Y9Jn6Am4ca6rOUpQVWJD
	 /LvcZ26eGDXNvOOGpsklneNzhiPqYJrQxXhTRJQB3FnqeKaY0Znkpr60hJHvJitPVOx15
	 jS/DsPZkkV10t4ByQRxOYEkGvYb7IvsQFYkU1q0jBz9km5mYUr3/uDDetI5EfpSlQBagc
	 +L4elbcuAjrI7wbGwqOGXrdnLMYQkyHAwemBH38556SwJvWLV7Hi7tdczUSAvWH36WJXh
	 IAUE52crpLJJ4qrNvrEfgYsjqAc6udcsoYdVO25eNA41BRaSVELUSVVrhdM5gooR8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fqq+GjdomL0xtcLYi4iQwPDWBL2EWiEJJCl/gFOdtUA=;
	b=xKj/KXZGHhHIFCf83QrJVsQojtWjQ3lo1OHVJvoOq6jupV+8aSx6wPyjRrNDqWRIfdo1
	 YU2O8Uzvabc37J4xLn3dOl+ricDdKrdQwcH4MaGxGR/6wyTB5acZDZ2VC81FUeKKQzacZ
	 MAPkSakzTjKIfLOQheAcUbLpuXnugP3DWh41IW7hiVr8cAViIR5SPoDFdlD952JAIT2Ns
	 uejRwcth8OxVatLM4N2wSwWqUXhdBnW5RJu55iMJgOakJw0ZSnllQU/5mJZKFkpseK5Oo
	 iqZSCVxVtrEH+pc4d4Y/EMNtC6ZoCB4xJD71TF/TbUejk/+vQCdsoqZVbOezfT+gdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJbQyujC;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFF5606A322
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 22:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJbQyujC
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so180712a91.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 03 Dec 2026 14:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338718; x=1796943518; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fqq+GjdomL0xtcLYi4iQwPDWBL2EWiEJJCl/gFOdtUA=;
        b=zJbQyujCy0fqg9jJg70oEfccoy6GAqLsA4vzNlf+aYphNE2SbH+ESxGkGq5NI8UPEt
         F8QT3Kvc23ilYHJEeFYsYs88OJGG/0DyE7KN8fXK7RCWXwIhAV1tCJad2fadV9L5yZLd
         vMD0rdHhxV56yVtvzdPrUBIPqsJXpnihRDaEVwiUUa41eIPx5GzFRGHZIAanp1+TGay5
         szs4a/RSaf6mX3n8LfGoe90hj/yBGE31LFpOfjz7ZV2BYJrchEFM0w6BLy15Uq6xcpz7
         a9Sx5l1TewHTAoIV92hWnz4Sk7PC8SNtgNy5EFlkWNcD0T99zbvtlg7p2r/NTXvLsl/G
         PwTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338718; x=1796943518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fqq+GjdomL0xtcLYi4iQwPDWBL2EWiEJJCl/gFOdtUA=;
        b=c3wFO9X91lpzExD1wDG3XNer3t+bcbFMhF+3LZKH4p0ZgZO+UyoJFeSvxl2ZGSflux
         6kAi9npTX0T4RK6E/W2JzlJ0yG2aEtlPy5GVsCBhLzOxXjhll0VvnyJLXJQZcsPzKdBK
         5TbNu3/kfTGO4O/2aLJtUp60Oe7O3IhmZsFn8oBk/RDcKBbMw5+Wg6FAGrTxpeJwpquG
         hwpXA4/bKLHYRLN2eWCkSOnTZeJzkXviEe0V4FtySfaJOGQYjqZ1S4qooRaOPDkUccyO
         C6/6pMOacy8fxCL4RHb2XUmR2LDO1CmuQ2f0Ho3+BkbsEzOuztsBAKVbmHF+BwhfD/Q2
         V9wA==
X-Forwarded-Encrypted: i=1; AL+hErF1r+w6mtUK1l2SU1UzujkJCqbwFf3H03q8V251ODpu5hGpuT4GtC5MHiky8PqffeYq0nOOJvKgnacc47cJbQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+97U8LX6XxybqrGy+d1FeZ30pMkhlWg5AvaIgq7LqHTTUKAgY+
	S9V1OnevTU94hMl6OE4QG3zeE2638w4FvwCD8viHwmf/zR+tDkFTvrc0
X-Gm-Gg: AZFdTZeZ6urPDA/zToT1D4Ev7UFS4ZHziTMf89pEhCYev7PGSPS3jERqD76BVjWT+P2
	Hn6R1tgfdE6gm7QBOBxFXe3mwts2GBJGrnuRf0XGfWabTC5YwLqyVzw4yTYJHE2XO3lhiCpwIf+
	uBchYNfmRbazBmki9b2GCTdiBVexZ8AlvDoexpdizvAGIIhgpja5Gari3wUJ2/s7qZkWKhzT44Z
	gi5MCnRnj8SUvSpcvTG3X+VYagklgtf71WkZGd6Bzcrm1+90iXjLqBJMnxAm6nD97xTjaMyVvxx
	yndDG6RekUbHq8/l1JrrwUE14rvBaqHjvLBtCb2tMo+UXDSa0MXldWWuVmduPa2gWgE0s8T7mdi
	vuUtYsiJnR2YhkGStZR2gld7szJG0F+nwuZO2MlZ1YV0WWRkE8VXdg0D6afC7NwIH3yS6H4/WX0
	84JNAt5fAT5G5zzgX7tVRdRM42DVbBeAMbcR0kY/N6eDuhGWlQfrb+4p7Oh7UQbVJ0+gGOqlHnI
	kDnRDNr+eXHK9NNF7f7lk9dZ8/iYVRDcYcyFYkEotrUUxjXAf1WEJiPK9lqofL1w5NSCsa87Sep
	gffyunY3h+wEN2Wd91sYV/xdgBjzCiqtU9OtpydahJQJaBKc3Mn6wABdBco71WN8zRdIUixaQK6
	8mVH67iXuPg+TsAs7l3NG6B/cFFHhSumEVvpCWLZubK3O6ReBU87S/RmI3mIRy99x3tmDofeUMT
	Qc4w==
X-Received: by 2002:a17:90b:5292:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b5e0622d21mr10419a91.27.1796338717853;
        Thu, 03 Dec 2026 14:58:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm301494b3a.47.2026.12.03.14.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:58:37 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rosen Penev <rosenp@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH 0/2] gpio: mvebu: resume and PREEMPT_RT irq mask fixes
Date: Thu,  3 Dec 2026 14:58:18 -0800
Message-ID: <20261203225820.83277-1-rosenp@gmail.com>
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

Two fixes for the irq mask registers.

Patch 1 closes a race in resume. The mask registers were rebuilt from a
snapshot of the irqchip mask cache taken under gc->lock, but written
after the lock was dropped. A mask or unmask in between was lost, and
could leave a level line unmasked behind genirq's back.

Patch 2 extends commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-
atomic in mvebu_gpio_level_irq_mask()") to Armada 7K/8K. There the
driver used the parent's syscon regmap, which has an ordinary spinlock,
so the mask/unmask callbacks still slept under the raw gc->lock on
PREEMPT_RT. The driver now maps the parent's range and uses its own
raw-locked regmap.

The series is based on gpio/for-current, which has commit d8e27d042747
("gpio: mvebu: fix Armada XP per-CPU mask register save/restore") that
patch 1 builds on.

Each patch builds with W=1 for arm64 (defconfig + PREEMPT_RT +
PROVE_LOCKING). Neither has been tested on hardware yet.

Rosen Penev (2):
  gpio: mvebu: restore suspend-time irq masks under gc->lock
  gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too

 drivers/gpio/gpio-mvebu.c | 114 +++++++++++++++++++++++---------------
 1 file changed, 70 insertions(+), 44 deletions(-)


base-commit: f4379936003e4a233ed8d7b8ab299630bae85fec
-- 
2.56.1

