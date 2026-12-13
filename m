Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168427;
	b=5P2Yz2gyZxT0/MINzJFt3BpW3zj7l2Z9daOnkz8tjL4SNOtEYsRhpsN/+yJTeK0Gp6R7
	 JGyRhINEgFEmyRkqli7EAjLXQiyzdpFaokt5AxbuIY7TsY5jM6xjwOs0qXuZMnH4wjMpL
	 RaVjBj67KA1IIz+Vaa6sE2ZgL2G9fEfZka+bY+IUAesL/hg+h6cnt9QWH7zKkOQG0wBGV
	 Zoa7kRiQFseURLv1tbCKuEi8zSoRF3BTC6v7G6uTxa98TQKHjXinn98yX/3TRKxJCdoq3
	 DuEBx0W0XBCMZr7Yv1Xk2ThisdYIzCNph2p+C4H/bfZOkYtN/nh4T6XkooS/ShrQ62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmeGz0dirN4bOxvZmaCR8ohFeBKIdSUWnsTdBRrao7I=;
	b=cBbLtBzOr7BVyOHvF+MeWIk/eAtRmKfg0zNECiRLVKqyvvMvyCf1rfMJtLiZWXCUCCO/
	 7SjQFimmsSKqzsP2Q4RY2iC6p3oUeMQ6LL2VsJHKqosuRDZClwBKPuys/IJ1T5k1cg+b9
	 gnU0YI1Kc4aFBkgky+VBH9iHjZuW7RxQIjvLe1uuZmbjqvwzeZa/FnhbZrN8+H31vsWqd
	 StAweHRfkzBaxfvkhSc6FDCsepLG+ZiViO18uXopSoC4FzIddwecUP740T32G+pPiur1Z
	 WSPoj1DujQPJ8JKxEpB2Jv9CbBwdqUejJ0EqBNY2Z/fC1vH0GKQsaGNT9bwKtVPN8Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ROP/zGmu";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0329606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 13:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0329606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROP/zGmu
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so8476025ad.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 05:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168426; x=1797773226; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmeGz0dirN4bOxvZmaCR8ohFeBKIdSUWnsTdBRrao7I=;
        b=ROP/zGmuxZx7aJWataNE5dh0dL2f1mezW67bVMazKlsxzJOALHdDblBAJP4dn8WNmr
         kLVgI0ZeAcBC7UMml4B1IR5r9eXpF6samEhET74Ss190NuZ0uchRdYyo2cH6w5bi3VZ6
         Cp5pgzVfStzLM7NIKtpKnR4I4fAgsF4sg+hS+iX+hivaXR4C8iLPqwKGx1xIErBl0+x8
         ClKiNBRySA9uOS3CKYopRMLo2bIohF72ll1h5Wu6PM23ObX99n/X91zm5YUX6k4bpK5z
         jfK0cdoR+wQSi7X8vzLh7XDZvvA2hJKcS6NdGHh8XRzj1bICyOCeqXM/XkAXdh8nILPl
         virA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168426; x=1797773226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmeGz0dirN4bOxvZmaCR8ohFeBKIdSUWnsTdBRrao7I=;
        b=Pp7ONBGoCukb+ltePdwhjmXhg/LJ7pDqx7ft22SGVMsAsJoN1IhykQ7bJhr0WF4B2y
         3wj3F7242DbXdPe9Jt1cxb/8puegjjknzbEajoiJO33Q/TrDCe09ojH8dXCz0rX78PNn
         FmLEd1boJaNth92Shq8DphzHmlutRRAea05IL7g6yFrGOReGM/3Q6S0pAOSQ/YanbI5W
         qGCqCJcbLT2027DQ0g7LAF4fV5FEzE690ZX3czxBdru3mm4pHb5C81RCClDzoZHUeSfX
         N3IfTFNNbv3ZunygNqdeqWYpEKfwupLVtN4/IqnIb89tVpN7ohLEKKj5epueNz46hFFx
         2bGw==
X-Forwarded-Encrypted: i=1; AL+hErHxy3SmVlLzyi0vKZ7E0XMDVjtW9SC4Ldlt2GANI5X3bvnLXCgSaNpQBBQCv/eK3f6gvzapft0BGefeN9dv8w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+BCsa55d///dyzWqaiXNlw56WARfBiOO6j+GqVyggU4jjBfNKf
	3NGqMxh4sb3N32THCM7OnZUk/vrc6f56SNB6N2D2APLPC8ADqIyjf+rq
X-Gm-Gg: AZFdTZf4eWcjyiPVZK8Z7q9MPQZv1f8mMaAqv61v7JziMrXRs5KuwR56QePwnyAHysQ
	XawoydDYcpXg/t7zewZI0Fe823veSOlJRk3VoOk3lkDGrZDcesU4XNU4tG3cWV3dkJYyAFa7xC1
	sQG2YUHbuZ9Tk5++PtJBM8D+pVj5RVo/nlUyl2XNH5ad2LCxq+KuNZujcUmiepRc6yBlZpQ47mN
	/CXavK17SHgmmQngvrJ9f7+c6H98CXWCPmbcUX7JBBa6PtaTL5k/fVBtlpioJlpjkuoHWelGhMi
	zLOjxYNAVkW9ImdwV68VjZsZe9E355CYFKYBFVGwGWxWT9U/w4rtOlnjC36wgocLaWzKd+MrRjV
	SAc9MLOz2byByVRNrS8+6Y7vUnvHYcz0f2VZzEz+03e9YS7K9On4WwvMl/jUrbPJtopMvDM5ZVT
	7o1RZMp6S68D0POp8suWDjKJuqEi/v//ulGHKwIh3EvQHB10qaheDb1Z+5ondjWTkZSsz1Vt6/0
	S5FM8mxLJjxVoOBUNYN0thtwPd9maHwq0oaNmltaRLNovgjBjRdjhKuUdopdVI1IbAKsoPx8xNj
	jTMxolDzrD8lbNZxQmR03xA8uR6PddLbfYnh4IBsbB6fdVRI33ER9Gzmng2U/+Wt4sXnOhOBgGr
	ci3DPVLuO/TaITFDFVjE=
X-Received: by 2002:a05:6a21:8285:b0:3fa:7d82:5e9b with SMTP id adf61e73a8af0-42342314ae7mr3204918637.64.1797168425967;
        Sun, 13 Dec 2026 05:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:27:05 -0800 (PST)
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
Subject: [PATCH v2 3/3] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Sun, 13 Dec 2026 21:26:05 +0800
Message-ID: <8fe51cf517dea676f95ae4bbc1d5e21818d35e2c.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com> <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com> <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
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

