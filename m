Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414300;
	b=SlVwjGWaDOCvvjVMl+yeUDlC4UO12oKbWtnXUTDW6PMpwVHmURgS4gO4OIwVSYcFMEkI
	 tGic1EWIgL/TidMqtFuhQ1W895Vx29Qt6KTCNdZIHyQZYbrwdQoMlmHfV9GyRxJhQkl4Y
	 yKjI8Aqjlkn/kwaS3m3DpyvBIbo0nxOXBIoQinL4jY5OT6BnUjy8NjxKn/V67ediUxNsR
	 Kd3y8Syiujy6iSGW/tVjpIogbCbgEAvHQqy7h+Hb2m3YvgwgrhzNVJgcdkmnsYRn7Ttf1
	 kPvHmNa6iU/uOUzazIOMqxfdp6528yZPzYpBHthqsXEdcNxr7m6J7YOSqP+jmTve+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
	b=0OBRtUXcatoUGdSNklTc8MS1+jNKM1vOJRuaoZueriahF0l9Renfi35cE/SAC2GJM5UP
	 ziwU/5ySxXF22VMOiLwd/WQzu3lG/hOpisz5570wcNkMK/2SP8Vz4UMT1vndX8vV7ocO0
	 /Jg2eNC7nOv8Jw8GiXqZ6ZqjlCSmFWf8frlE69/RjZkklNnG79XcSUoCXLZso7Yp/BGQ6
	 nW2fsOaq5g6ht3h9uioD5RPH5cJTzLjwTLK607ii4FhxHxFBxp/wFOD58/znZuGHAsMcQ
	 sG6FiYLmvv2stGZDWucZhij94kRWoYaq11EcvpH5jqYGo7Z5CVcg7Sju/aV7uyl4isg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkEndUUK;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751A3606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkEndUUK
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1780380a91.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414299; x=1798019099; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
        b=UkEndUUKa+TxNwO8e+CO8gvPwqMa/5oLtVgiNFntA6PX06LBg35R2SFbPEHmCs+WqM
         jMqiYclsHP0BkfMEEj+Vmy0UcbCw57K5QiTzb7LfQpRhUCJulzWk8KiCwurCubwOfHCA
         +8Dgb+cDa989SLbYBlsFazBUZhuNuLFH7xoFkwk+o7tyai+nwye6UI8PmQDrB5btCpJh
         RRsVo8nU7jfYefocrfmAQm9zoUPnXDWzwO+cQoKnARFXioVI2tp6GLloVvydqSX2fgxp
         0Un3+huAc7b2cah/vo5g0uT+C72KSIbkgZNEc/dhnRQ4bEvNXH8eYA2hdD33u65wNk3f
         i/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414299; x=1798019099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
        b=eAPFCwkZEBhVvDsSKD0NxWkpuURqmuoMW299MtC/zIQ9Pdx6j9LOUSQoV4hgDmE+Tg
         /rt2AMY20Jqz92Fq/1pl0eIFNmr6P2dWdcXShsA65kXs6pOGEpwW8HCozpzv8vVH+Ayp
         p6uLcWXCuC96FR5O2RQ3rsITzvNYBbh92IBnnAEWcxbGIuIWjfYUdt4oQzt0rcW//AYj
         fPsNXb7h9kA7i/MRImTk5vHelrwdJWryXyITcDYgb/QcehYQcAQxJMIhbd2MYsUESYQi
         kD5VaKWDI/RYBR+/EYOBLwdJ1U7jdd66JaQvKoEn8VQBIB30nsc7iy2Aj/JAM7b9hHW7
         pLTA==
X-Forwarded-Encrypted: i=1; AL+hErFHah6eRn5O0qxcVoXLF/tPu9LxfJlhn7QF2y03h2CfRLOk+4pycLYRnqa4TARbMLyXel4HJjt6X3n3zH+TPQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIJ0d7N/ha+mlnGDvoVF8mdcMCWX7tJlFHtYfa/fjjre8dvZNn
	FdAShLyP8a20YMokIUT9APEUFlNq1/p389a/q/9zdmcgul2D0NYbw9i7
X-Gm-Gg: AZFdTZfq4cpVI72mgdRpboC5uSOrF4zSHMS3FHvw4dqlMoYmaxZIjN8EVlPGKO51olF
	277pTS/V2YyUTlL080kag2EZPe3+wrmgekaqthv5oEGqBzrxRl0e8F+qksSOrVqCfpbID2tCGRJ
	iTgjcK6brReC/xrSg71CiKkUp8GaPSHZ3s24FOmv1SPaMlniZ40ac0YKZwPjgOdFe8Td6PqSt6h
	PZkoNbXtU3FM63RCnskvtOWBFq/+TIDkT0xPhES9sz46BR0XeOht2YY/PlrlDVsTnNQTcIz0kXp
	Yt4bp6gzZBpZL4q4yiCRAZaWvgUB3rwl5AE2RNBojbhRW/uYquzdc/NlW5dPZReg/kBAnNtc5qV
	c/4rh9jqnGZ6UaKM+cFK1ECxH6HzQQInNMQJfg1h/7+lSxq7xrGFQ0ru/MqbXQ9/0UTD31SqJ6P
	MqF/Arx9EmtHBjm6BghiVMr5OVhbTfx2goLa8kMIY2NpzuYKB5/BTUSfi9Fl4bwSBECB9qtEXA1
	XYVLIXYTXHYoVEPLLfILHkUrFoL3XLqqPw/rkxrGpO7YPNsa4HFs6eO8MPbDRWbTYpZ1gsZPCjg
	SL99DHUmuZnm2WWJa/KiRDITKAvMFvZfxy610/E2NPufA+Awn/mNqOeHowUUdCU=
X-Received: by 2002:a17:90b:2245:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b94c90c2b5mr1109176a91.12.1797414298666;
        Wed, 16 Dec 2026 01:44:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:58 -0800 (PST)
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
Subject: [PATCH v3 3/3] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Wed, 16 Dec 2026 17:43:52 +0800
Message-ID: <20261216094352.137749-4-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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

pic32_uart_rx_interrupt() and pic32_uart_tx_interrupt() are registered
with IRQF_NO_THREAD, so they remain in hardirq context even on
PREEMPT_RT.  The RX handler calls uart_port_lock(), and the TX handler
calls uart_port_lock_irqsave().  Both wrappers use struct uart_port's
spinlock_t, which is a sleeping lock on PREEMPT_RT.  Keeping these
handlers in hardirq therefore makes sleeping-while-atomic unavoidable.

Drop IRQF_NO_THREAD from the RX and TX interrupts so PREEMPT_RT can
force-thread them, and so the handlers can also be threaded when
threadirqs is requested.  The fault interrupt is a no-op, so leave it in
hardirq context.

PIC32 UART interrupts are persistent level interrupts.  The EVIC level
chip must defer EOI until after a threaded handler has cleared the
peripheral condition; otherwise unmasking can retrigger the interrupt.
The preceding IRQCHIP_EOI_THREADED patch provides that behavior.

pic32_uart_stop_rx() can be called by the serial core with the port lock
held.  Once the RX handler can be threaded, disable_irq() there would
wait for the RX thread while the thread may be waiting for the same port
lock.  Use disable_irq_nosync() instead; later free_irq() in
pic32_uart_shutdown() still synchronizes the handler.

pic32_uart_shutdown() now frees all IRQs before disabling the peripheral
clock, so no outstanding RX/TX thread can access UART registers after
the clock has been turned off.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/20261213070643.144455-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Remove IRQF_NO_THREAD from the RX and TX handlers so PREEMPT_RT can
  force-thread them.
- Use disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting
  for the RX thread while the port lock is held (Sashiko).

Changes in v2:
- Add the EVIC IRQCHIP_EOI_THREADED prerequisite to the series.
- Add the shutdown clock-ordering fix to the series.
- Use disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for
  a threaded RX handler while the port lock is held (Sashiko).
- Explain the RX/TX locking, EVIC level-IRQ, and shutdown-ordering
  constraints.
---
 drivers/tty/serial/pic32_uart.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index b210224e1c14..b08b789d5208 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -228,8 +228,12 @@ static void pic32_uart_stop_rx(struct uart_port *port)
 {
 	struct pic32_sport *sport = to_pic32_sport(port);
 
-	/* disable rx interrupts */
-	disable_irq(sport->irq_rx);
+	/*
+	 * The serial core may call this callback with the port lock held.
+	 * Use disable_irq_nosync() because disable_irq() would wait for a
+	 * threaded RX handler that may be waiting for the same port lock.
+	 */
+	disable_irq_nosync(sport->irq_rx);
 
 	/* receiver Enable bit OFF */
 	pic32_uart_writel(sport, PIC32_CLR(PIC32_UART_STA),
@@ -511,7 +515,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_rx_name, port);
+			  0, sport->irq_rx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
@@ -529,7 +533,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_tx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_tx, pic32_uart_tx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_tx_name, port);
+			  0, sport->irq_tx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_tx, ret,
-- 
2.43.0

