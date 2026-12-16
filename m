Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414288;
	b=yj0BHdRxr3wXjUYtpS7OmJMxjMt/H3L3P3qjimjbJ4gKp20Ma4QSNqpAYT50xiXvLwK1
	 88wtpRrYu5zPf6knZmwz3C7R7VbnVR1vQykmT+dM24F4kgwHdFk3l/qCUUuR0AYKOi3Xy
	 17xRPsyU/ruB+pWMbg8M0fNv95/l5Bc5ZSye0wzeaHWfnm1KRlRh8YQGQCwoDQVVfDv2s
	 imeJ8wIk3honDCvkYf4eugDOFeW6dfZNPEZzStnj7GAPNRy5m1zTBtB2iUqJ7oMCkhvp9
	 kiLAyam8IgyBfZaf/i9dMcuQF4m8NTSvmG6z3FqhkFPFJh4Sc+iIheTve9Gthr8pO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
	b=s0nrn91TDSphsCO2kC2NjcFMeTDCl/A8/NYy0zadngIk704qyjU1J9Nf/7EKztRsNb99
	 N09bFqAWhY0Zv4T3ROV3mqfY4lxCItb7PZ0Kn5LGaijAEiuM2jMOAC61LgoNGBmQrkqhu
	 z9w6DRkCuu97cYFQ4KYX5kp8KDCYEEGNKCkaySuEBEtp+svl3oLEzfALd8iWzDPKRCn4d
	 7JIbAapuJCVhWQwapUSvm+RogRRgDO/MYtFu51nyjfYvEcXlxRiPPN/eBagC0L/O6cMSi
	 ivBjA1XFGGrftamxdtDA8tFhRQcJ4kKNP1b1ODbfIqlLQ5T2wqXJZuN69K1jPjOGAjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weYMZU+Q;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52A3606A68E
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52A3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weYMZU+Q
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f4f5bf835dso13097055ad.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414287; x=1798019087; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
        b=weYMZU+QqLha/+ntPVlkfPC5Ts+GHefxHqy4Y7BQvXwRI4j9cGugBC27AiE6IiMXqJ
         BFAS4NRdNM3r3tk93qMIqAKRFxrqnHLmJQr01OUBK8jLvcAM4KURxIYJ3+XwV3yoo7S4
         MLfj3P7Uu2TfBkVg/rrlxacPz24nGR8sWTnfCtltnj79qhf/BjRp8vaLu9/1RGU4AqQz
         YKQYEIuiOBEcw3FJLBEmVH7HbzvSZPd72lqKbfGGyyNGhmSQ9PvNSdD2sxgoWR2udqH4
         EVKbeIqMtwdf0QM086jD3qPaHXejR6cFlBOfjyigHeymJEk3bXiHezPNrAWYx5dSCn2I
         lKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414287; x=1798019087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
        b=v5jI3MMNVH3o7VnNSRcNYgRyLh8sBQAPheurycza1aIvA722pPS/qlrdPiCFk7vUxH
         XRO5MUhcRKwttJBKUl5GbqanVmmVXl990IcCxFYz8W/2Qyyk0Pt1vw09GEp9zBqfpsMe
         tDMjVGzxuO58u3pEU8Tzxjv0dFZX4QmrEgGkATAyI2bPb3Sn4gr2aSZIVdh8++61hG+a
         vUyyOdGDskBRW4tiayzzBUlwC6+OwxU41TG+PLFvJYq3UVYSpEZalSbuCgFYDbMv+rn0
         wKUolDTdrXcHlQp9A8VUYNS/8i/KHCHdp6ATpPLG3nkr8/mqRUrY8+NcNBPzLIKJim30
         6jFg==
X-Forwarded-Encrypted: i=1; AL+hErFlF0lQazADBhtwGFY3cjcJGgxOHhPdov+2R1cpPfMPekY/bTYVstqeYqPdwQhH0sDG0vThHO2ReAL+C3/jSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqoadlDVRN/VFk7Hidg4whvGDNE1Vhl3MynioS4DdFhSpxmCzn
	U4Ek7pUPGHZkE/yaxSX7hkKJhNu5IcKRH5p2zu0LIXOFnU8xf6F6fE8f
X-Gm-Gg: AZFdTZeDK0ownwlMIO3UTGkslNGRUAZ9pRcSMDQh2/EmUnML9IMJv5Ebvbc6Py5+iRS
	6rvnDrBQtvJ2LTXD+C5skTxwVgFmYl5pPJf46rtcMdi4hvs0E+pDIHwfEIRoy98a3CikXR8qi5T
	YnazrUF+3c5XyOtHjiWIE4YhQt0N7+yTyEM5izoWB5fRBU5eJuHbZycxYv+o9YgZpwk1bBIyUv6
	qlBi3VVyApSb0pE2aP8FwO83V7hckDddgpmVYjNtlcl/Ir6mtTsho3+vOm/9L9dv0sH1dGPmjsj
	BpqcmOLVt6vI+aSVXQ3T1CY9+zwTB9eggv2GytB500csGGmI0pJ6EENWbDIeur8l8CBxmrWpBx7
	GeiMOvT9cr3h2lgnIemk4pa2ImkMxX7yi+/kKbmOitUd6oS1VIvcih4BiSDj3bYmgNJwLXeaNHU
	fsD6JFvaI9/uV84rhPx2pa/a8HK+DjvW+fUnD8RK0mQtMb/eEaen3k+YPLWsk5M81Cv+FLkkJv9
	WecedaBWRrWzDEoXVBn11LnwQtjQ8wUc8nsVpI3aXY5OAzAUEOA2ou6Pfw+8yQOWsEnZYk/EPNC
	MTA/Od87xicLZ8FdtI/ypR05bkYQ6cST4LUk4G2BE2S9vUhyng9pH87v+7Bh6Q==
X-Received: by 2002:a17:902:ecc4:b0:2e9:5c55:c472 with SMTP id d9443c01a7336-2f51f2bf557mr18055405ad.42.1797414287006;
        Wed, 16 Dec 2026 01:44:47 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:46 -0800 (PST)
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
Subject: [PATCH v3 2/3] serial: pic32: Free IRQs before disabling clock
Date: Wed, 16 Dec 2026 17:43:51 +0800
Message-ID: <20261216094352.137749-3-shanshanzhang711@gmail.com>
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

pic32_uart_shutdown() masks and disables the UART, then disables the
peripheral clock, and only afterwards calls free_irq().  free_irq()
synchronizes outstanding IRQ handlers, but by that time the port clock is
already disabled.  An already-running or newly queued RX/TX handler can
therefore access PIC32_UART_STA or PIC32_UART_TX without an enabled
peripheral clock.

Move all free_irq() calls before clk_disable_unprepare().  This ensures
that any outstanding handler has completed before the clock is turned
off.  Keep the existing fault/TX/RX freeing order.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Free the UART IRQs before clk_disable_unprepare() so free_irq()
  synchronizes outstanding handlers while the peripheral clock is
  still enabled (Sashiko).

 drivers/tty/serial/pic32_uart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..b210224e1c14 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -581,7 +581,6 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	uart_port_lock_irqsave(port, &flags);
 	pic32_uart_dsbl_and_mask(port);
 	uart_port_unlock_irqrestore(port, flags);
-	clk_disable_unprepare(sport->clk);
 
 	/* free all 3 interrupts for this UART */
 	free_irq(sport->irq_fault, port);
@@ -590,6 +589,8 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	kfree(sport->irq_tx_name);
 	free_irq(sport->irq_rx, port);
 	kfree(sport->irq_rx_name);
+
+	clk_disable_unprepare(sport->clk);
 }
 
 /* serial core request to change current uart setting */
-- 
2.43.0

