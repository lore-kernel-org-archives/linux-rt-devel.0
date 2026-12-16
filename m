Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414253;
	b=4K+uI+2WPw1X8/xDm+bKmUliTQu1ZAsEf8W1ITWVS8W/2uQS4tDq8tJQkkM6EIF1Lr43
	 zhEzXxJljek/T/GE0U8enN2nKa4mx01zyUCl0YTiJ038yiCMJFY8wA8vdXw2PlregU0yq
	 jeNQQzzM/iDFc+WO6kES9cxwBUMmFox6S6ij2JuCl7TRf5L9KQgu3O2P6fp/L8KtKU+Tx
	 PGHsPpGNjmQSXoUDRXDTy/rTWDdN+q1vP7CMhkoxpjeo1MI/40SWFCBhZoa+RYDIOMxh0
	 uaOuQjabi/7qPqcXkSSKPbnnB0Z3gr0AV9++v09jFko5El2mmoQbtEyVp0zEPVZKoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ck/eiLHY5KjVFAvbOR84z47x+njaKDmUrAfCb1AAR28=;
	b=w2lACXqF6VbOtyWjxTd8B8vktEdTc1AV8p2tSngLH6VUKOSbWOjDE7Rzt3qBxOvyZWVc
	 39XZ54btow85467p6DBYT9fZZQZNU/XB62lj/Lon1rSgLVbog/F/7rKp41XwynfOj871X
	 L5Om3MV7W8WJwP7OovRUmI/OMoYh8uGBtPRd9/C0HS+D2ylsNv7otXytBKNwK8/SL6tfT
	 gmQL1e6iEqjcfLL4gXCF33ooX8Ea0lom9PSTfRrKxbcgOSPdb4lxUETQubFB/0S3jn1B4
	 R3WfqO6LF+fSahiCZ8F+TgohCl50EeTjWUbCEwTAyw+t14muO29B7u/t6vLYb7Wt4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=magtJ+qd;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85C6606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85C6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=magtJ+qd
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so781561b3a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414252; x=1798019052; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ck/eiLHY5KjVFAvbOR84z47x+njaKDmUrAfCb1AAR28=;
        b=magtJ+qdwv8Xnme4P9O4AnX/oYOd+Yflen8qeQEILVU+p8E4A6yMk2wwyZVqbZZtr7
         3vMpgRJDmhnF7QWMYggbPW0eAPXi8hVe2dgCboBee3p6Jvh+L/wrQIwkC2qrUJJZHyeg
         yYW8XLXuvU+ejb4g0TBHXumh7umIkPsCCYBzxH7fLZVeh7cyZ6DIbe6kdSz5mIektPHH
         8DkkfVDLmSiuu26rshMu798+8YOAI5vEQE8m7ml3JSY1mPrU7Lsk++VoITYTHYaJhli/
         cOt9fZtdkyQgNrgRGh7E0Vs6YhGTW57QjKeqJrRm/N0mMJV9C06r6/bkmrsr0xS3D+6Z
         nHhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414252; x=1798019052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ck/eiLHY5KjVFAvbOR84z47x+njaKDmUrAfCb1AAR28=;
        b=BjuXSWXVBfEDinSoqnbIydvx6sgplJm5wizFjovQYsLXIftPk/jQ3PyHGVaxcz0lV5
         mf0aVmbMmwHZiCc6Ui5B27IMfgqBBzSX6q66R3KrH8+OGhGZmXUH3+Cc/af4PDWdYIuI
         PKMydXpe1VJ7IOTImLM233fH459a8k/eY6hUabtt/OuUFn1Wps2/NuH0zfnVJ+yFKRhx
         B5mWmlNGNO+rfzx/oLrouEXx01rTTGFFtN4QFvglTZobWRyFer93+yX2An7li2j2GSEP
         1cwOE13DbNq2ith9QvhFWz6JuTfZjQpo803oPUWT0IyTNo7xTohWs0BQoYLa/84i+UhH
         onjA==
X-Forwarded-Encrypted: i=1; AL+hErFX3PtV3VnV/W8rclRJfiyjejFk3g9n31eK9xnvLTSKxwRRfdigcSoQUMS3KOx3aplZRw7pvxfIOf9Xj8Fk3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFNTbUAPWn7H0RPpGp56PSiG7bbCpeCpsh0tP03+aY1GZastc4j
	0o9RpGVSvmB9GMY7//hAL43PhFjLtRGUvgpqTr7pR3xjPclfqn/1piE7
X-Gm-Gg: AZFdTZdWAg9YYpyKfpwZlPUUYZYZDf0o1U0PSm12bbLL4QHDyx7BjD8lIWHqeqKDY9U
	aQ9F6LCDd3hLs/BfKM423sPdz3BekA9ltkVfNT0Kuo/AXWwLKmcUvcrXODvFn+kkEq+Y3wcbq3V
	LIjUEC9GsE/l7cGDNJxQNx6u/iVJv+GhuKk9U3nURlnEjL2IUiI1wZtClSUa7dgx65pptf23MVI
	04KF49uCSP1cXdjSnJ1we33v9RA33c5QMyT80Mgze2kVdK652BMdLFp/ZMO3jlj97edntY6oaPL
	qALZKyRlYfmPLppG/JbCV1ApxpwZfDgdFilE8goa5GSVxWGDtf7mzDHrKrFfFyOoK6t5yuay5PN
	tJ33DBxk6RE2zyLDCC/dZ7oo4mLyS48xnnbddc3M7NyPEqPUg7Xq1LfAXXi9bViRq6dJLnp51gd
	3JeyrQJH1HscmaOOr2oSblM8KR9BvupYA2BnU6G+jDrX4KpwyHB/RNUDqC0TuZskA1fbWpVZqpH
	t1njsL19HsPQaFNizNzPn0AWhsVY/j8eT3gCpMUZRI389Fpe3ALLrKnx5C9u4a8SeWKB4t1ZECb
	gjR8FV0DtoiiyoIpfc5DBZRhfpmj44S0RClp/xvK4nqm9E77IFAetfmcDGhRQaipZHBvIPjCzmC
	+jsDbeoM=
X-Received: by 2002:a17:90b:4c86:b0:3b9:579d:40bc with SMTP id 98e67ed59e1d1-3b9579d4306mr346494a91.53.1797414251926;
        Wed, 16 Dec 2026 01:44:11 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.43.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:11 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3 0/3] irqchip/serial: Prepare PIC32 UART for threaded IRQs
Date: Wed, 16 Dec 2026 17:43:49 +0800
Message-ID: <20261216094352.137749-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The PIC32 UART registers its RX and TX handlers with IRQF_NO_THREAD.
Their handlers take struct uart_port's spinlock_t, which is a sleeping
lock on PREEMPT_RT.  The first version only removed IRQF_NO_THREAD so
PREEMPT_RT could force-thread the handlers.

Review pointed out that this change alone is incomplete.  PIC32 UART
interrupts are persistent level interrupts handled by the EVIC, so a
threaded handler needs IRQCHIP_EOI_THREADED; the RX close path can
otherwise deadlock in pic32_uart_stop_rx(); and shutdown can disable
the UART clock while an IRQ handler is still active.

Split the fix into three parts:

1. Set IRQCHIP_EOI_THREADED for EVIC level interrupts so a threaded
   handler completes before the level interrupt is acked and unmasked.

2. Free the UART IRQs before clk_disable_unprepare() so free_irq()
   synchronizes outstanding handlers while the peripheral clock is
   still enabled.

3. Remove IRQF_NO_THREAD from the RX and TX handlers and use
   disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for
   the RX thread while holding the port lock.

The fault interrupt remains non-threaded because its handler is a
no-op.

This was found by static analysis; no runtime trace is available and
no PIC32 hardware was available for runtime testing.  The
irq-pic32-evic and pic32_uart objects were built with COMPILE_TEST=y
and CONFIG_PREEMPT_RT=y under W=1 without warnings, and
checkpatch.pl --strict is clean.

Changes in v2:
- Add the EVIC IRQCHIP_EOI_THREADED prerequisite (patch 1).
- Free IRQs before disabling the UART clock in shutdown (patch 2).
- Remove RX/TX IRQF_NO_THREAD and use disable_irq_nosync() in
  pic32_uart_stop_rx() (patch 3).

Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Link: https://lore.kernel.org/all/20261213132605.233568-1-shanshanzhang711@gmail.com/


ShanShanZhang (3):
  irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
  serial: pic32: Free IRQs before disabling clock
  serial: pic32: Allow RX and TX IRQ handlers to be threaded

 drivers/irqchip/irq-pic32-evic.c |  3 ++-
 drivers/tty/serial/pic32_uart.c  | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

-- 
2.43.0

