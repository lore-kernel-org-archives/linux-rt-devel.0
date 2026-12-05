Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440278;
	b=E4G/XflX17RkEpaVvOfNrG4KfEz2hy77/TVfhQ8W60jgPD2SQvxMDS8fUMDwzYHF5FMA
	 v3XFwl/ytxX0/xRBFJ5wcA6kR2INxYCf5AQ5ZnE+GDcaKav6kU2Qc/KhdmikFuGevkNLE
	 R7wsNY10rbWyTZXRNrhJ6Q3Ctr5yxjbgBsiTxBeEzLveG9mOwzN+FuXxEQ1XMfVgijCxm
	 vT1o3b6zWy6gddJW4ju0zFgzpo9Bn7246xXEsszV+KZkpAkJYXQBjKpnY4Ga7hfFfFQYY
	 u768pThLusDwFF1KRsXiwLlozA1O9+qsyn7tlohdzRrWt94UeV21j4FhgNjrxsgiY5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eolTJet7XMV+5nGbdhNcqTxkAIifK6yZZrhYhHZCuns=;
	b=Y5CO05Pnr1mf3SJhlbxShYKEhF7vNm9RABkpgnIEU5xV2QsWzyXv8Ie/qGOPDWDLWUbU
	 ptdsaSyOGimvnZnshz5sB9kUXIKi3YNlf2VHJcW2NGWL5l1jvGrY8gnNcN62VpPh4x8JV
	 ihokMwB19DV9DLaBEtdA45uPruz1OnW2X/Csn+9u7b9pbS9r6E36VDaATZQ4wrvJBVLAN
	 SOfEZnwXICGbesu1R5MMINeI9GZvwGgKPJ+K+JdePOA/ZeiB0S1BG8Z4QcrbJCg7s8z9N
	 OeYhn3KzaCI+s018edkeNRTdtn/IGNcXEpSKBus86H1kY6A0/5HIjSTk+sJwGw3Mbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9PANFdm;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50ED1606A32D
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50ED1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9PANFdm
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so1084948a91.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440277; x=1797045077; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eolTJet7XMV+5nGbdhNcqTxkAIifK6yZZrhYhHZCuns=;
        b=n9PANFdmU6W9mzsLXMgoQth0ec9J7uTveBbNj0MvGdaJS2b7GNSFdGOAduljj8/4Ny
         vw1QAWYu+SI99gjIgOjqrAmOl5mFctmKfhfb3hY06Xv+/nl48Y1zOC/CoMypUpqDGJW1
         +pvIkDYWpO4BRsD6BI3utpJWANnfYSXrtQgQV0HS+LQEGFfHOKCq4iLwXymg6JmFBhr0
         wljXMES4vY3hnt6oFlNXBLrJ0s5FKOQgXQpvQT0buZ99lpCXF8wOHSLmd7pvzV2kzP1/
         jOfCKIaNry+0o5JTlykz3KpaPmxy2Ufq+1v4ZYcQXEYEGD0iGrm3Ud+M9ZzyoxO19oId
         oR3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440277; x=1797045077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eolTJet7XMV+5nGbdhNcqTxkAIifK6yZZrhYhHZCuns=;
        b=pULeJqpOOoYzoDVOqvMfVmzQK4L/IbomYgsTOXpUZcNMjIZ1cShKF4m2OgYhfSBcZT
         VFpQQg/yp5Ae3YqmnTr8o8vwm6g6Qs/tof/kNpM0XrFByaZyWVttYQoH7KvWJPHWjE2a
         5LalhJzW8/YeEAE16RIGfpIl8wtl0q2k82bFD2tkMgAZWx5s9w6huV8QBuKLvY216481
         QMN+O2dDEUwEkFBp9U7cNUKa8p6ZXZ+ekjkQaqAGicWB0nFhfCxkW8E+CGWUMvUyXe6j
         ksj++IinYy1gH1//75WLw3ydxtpp+QykBH6KMwYLZsx6es+Qt5GU2uXfvsW/Ly9vuDUL
         MWtA==
X-Forwarded-Encrypted: i=1; AL+hErHQ3pYCLumpmdX+q+LYu0zlf3YMS0h37K3KOSun3eEkfEF9KReWLMX18U46FJnCWEfnicytwS3rXlYn/OlDwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFq+k6BDw4/y8UTQGRsZYIUguFq3VBxuD3UXzIx+brmBf7rQUSa
	haxhQ5eyMl5/gzxP5n+YyFy+ULPackNufrKPIxCqP8uJGHBsunJwFP0b
X-Gm-Gg: AZFdTZf2jFnxZLvfM+2rz+T2pJf0EHeDvzYMSca0rkG7mdceA89AKIDe3WH+wk3X0hB
	TRR1qMz3q+V0tKzWv2A4qinwXkYbXKnPiIj/k2+ISnLMzlqK2foUSW+KCtMR53osf1VnC+KCSdh
	AqT6N4ax6jZcf/fvCR1zw50CInb88TBNKZeR7BnmYuZfvIBZ9Ft4hp8PyHL6QG5c6wwZRujG38K
	y7lP5BGSQ/j1R9WRIYQXM5umyRcM+v49DiX7NWhCDOjipS3qQ0A6INw4mjrWaUQFz+SbsT3wVPX
	KLAydTlg5ldTMiDf/WcCvzd6CMGqVyxzpWS8PKWCB9WoYQ9NpL6kgSJKFSzf5yrGp9xJnCbc0l1
	sVRBf4YEOyayJOQbv8XCWTwDXpJ807eOvVkhK8DUhkQ4XeVTT6oKDWzj5Ak7KvtKpIpZGVI/UGe
	UmVcSh8KsHvRmHVrTcXwVD4bNNH73AE+ONZLCL4hngYVyKd0KmOxdBu4uI0lZO/i+5RnDunLhpC
	Oo1vAFvHRu54wT9L5F3N2b21LG2nC4Xpg5iuZa7jZ0r2vA8U/ZP++8sikpb6tef4PjlF/FZEDYp
	UVm5vIBb0Wip8Fu4+8pBqYbpUqczApxyzIQ7+d38JBBaCnrytC1s5ERtba4uJJVGLuwEFSxw5JS
	yWtlLfiSIwPg7CRQBx5phQWX7UdJFZzI2fTJAUC6i5POEWdN5HP2SY+yxRjIJwFpEK+zr7BRR0E
	/j9A==
X-Received: by 2002:a17:90b:1e42:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b5e06538b0mr3321547a91.32.1796440277482;
        Fri, 04 Dec 2026 19:11:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 0/5] gpio: mvebu: resume, PREEMPT_RT and PWM fixes
Date: Fri,  4 Dec 2026 19:11:06 -0800
Message-ID: <20261205031111.12306-1-rosenp@gmail.com>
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

