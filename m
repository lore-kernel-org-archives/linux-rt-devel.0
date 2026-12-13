Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145614;
	b=Lzya6Yq4417MqFxMpYixw0v7OZS0/EDiTQAILzP+CpEcbaeFue4uaZidtx0tPzM/Dj32
	 pnwzOv4t8arOgwlvScTeK69ysnH6OHtLfzv2wlbdNi551hQJEciUGc8fJPJINr2y+VsDa
	 dvsDs2mFlMCwbcbcsWbT9dxDiWJqQET7FMhO5jZ1drrD6n5Q+DpACU0j4/exmVRpfm+j+
	 C+qjMSz8TUtF5NrqHaQ65sO5IVzt+1LGG6uiNkKdnCHbWgLMJDfs+8Xrn+ZGOGJ7/TEwN
	 UpXUt1YQoyryxiDPg5GL4yZXgAHSfy8pacCO6MwfNt+FfembutJJZGEycDVva/Vh64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
	b=HYgCeBvwDRgKrEu20GD80wXzcSS5GWC/kNp639KBkDOVjqSuwaZZYvdPaXaLrEahHh3J
	 F10x6JyR+8Of8MIb1jEHTLmVQqLhYivEephg3iIJnU2ZeSVy3Sn7env9D9UxdNKj3+Zvg
	 JqKNZ6c7P2AxSTYYvfBFtfeWfdGec0jSsA+EKSZWm3bYn9fvpGcdF6vejQ70MghGia1xo
	 U5/UiZIT0DhDdEFT79OwXi8U5cCIUhycUAWISWmyoTuwg8uDHURumit9x4hABaHViW4Lh
	 p0lTWqr0NHGIX5XNs8NzSfqWAkoYYz7A1X5MoEp8sjRaNxm66EFd90twE9qZd9HkNnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHkuOZOX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCAD606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 07:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCAD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHkuOZOX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1158616a91.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 23:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145613; x=1797750413; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
        b=UHkuOZOXHu4e9C9lgXPvPDvuSjw8rZE2JuanXkeQjZSEGIhceRgBwFt1q4j4Jvx6iN
         v1n9GKDaZanJ8GZI3GcRQjMChN2Prw3Y+1x+vdYcc+jUGFfJ++vURW6QckSktN1erxJJ
         9DMEZQGHmGmeSZJtKwP4HxKbZ820NTwXhF7YdbUtuJb4Ee3Tn9Y1q+IjMiu8VETgZVgH
         FF0AlVb9kzv8Dt/cTjF0FJhmP0muQXWswl+cg7cHKGl7vcLS4pdP9HCrFREVlveKAi/Z
         GpYsMadOiLJ5Q5pxRO7H/7TpEpvWkX0jXhPl34BzN9U59yfZWjDPo7AKMJ7pTJs+u5wm
         Iasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145613; x=1797750413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
        b=s2SrVpXSJj/A5RPK8FCuKhduq9QON+3vyUVy/E7Dwq4kfAJ+BU3Cr+xuZL0UYxCQcO
         UpJQCBiT5LeOsjFbDLwc7HwJjzS9byD0GrCWFhIk2Xcf11dFC16vRfd+a3opHS7knWlp
         yVAcYeR7pIjckASpA3fnhd6Fp3QQa3z/wn3m6JIDWt6azQPZIYWrp7O82x6EYtl2P7Yp
         bVTd0aXZdTKXQ/qv+hwzzElPrGA7s+8g3tCokXSITeEA1WVKUQ0hYzKl00w+oUJwP1LM
         +TLmZOYhUsH1wfd7CoLe79Id1mgEY06pjNS/y4iCvXq4MsmL9RlvvygtbpBz5RhkcplW
         rgNQ==
X-Forwarded-Encrypted: i=1; AL+hErFJYuuCP9Pa4IOICu08vlGax+dS5M0D2fdSF3NBFEE6ammtehfmN0zAnOBnMhnBV04mU09/qEHBxPhafrTeKQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPORZ66freXiebVUfAom0gCk59ybRg54LW7CwuM/ZxlPhF1Q5b
	pUmoOKc9nTUHzojbItsf3eDbcie0/DH9qtCYArREq36tbn06vwYE32y4
X-Gm-Gg: AZFdTZdODBW5//og4b+80OYj1jZR1QA+NqsR2WYUYBhZkK7/USFQdc/LB2i1rvzOSUd
	fapygls7jwyPNIv/AJ6FIoj5uXBintvTQ37z+q53ja1N3f35OYQHZxIq6FgQIlwo5xzqvWZN1iU
	haAoHyN2PDRQ0e0GkdbKl4UlPcDLaTQ1FmYU3TJ5yCDp9khhH8oFZBA8CNOSEnDFUZVeBC6uyYp
	1L96Zu80dzqw7oG5ksCKK2eDzIvoAzep2vdEy10VuofQKhxJAVpKc5tjqab8RLvnQBThxCZharm
	Bi6GYeDy7gfphzFPu33JFoMCTzQT4RPu48YTgmPZKcDB+YZY4pxFVv/WbkP6EtVY2IlGrPO4ovL
	JeKx5xsEsESMkpuExSUbMk43LaOrXb/g4ClppvQPuDNxCP8Lq/IpMLdzAR3zgKYdFRufi4WB0x+
	bt6emmsRcPZj8HXJkruN7FECL0/Q6vtZO6VRqSIHnX/5ingpql3JaAqOBfkpjXmc+bINoB0pdAm
	LFxuEdYlTW7lzGdsRHyKxebPE+JBtFtkKZzbiW7Dj89F/mutsy695y1noX1EMqxn083ObAS99s1
	EnE7wVdUU/SfSU6AZVYh14Un2r4jKWtQ/auV054n/EeqQfIxOGn5fDlhCgnOK4qI7edetoy/nlK
	Efe4T3CE2R/r/doFAMixIFDlaqw4q6BIH1hbox7gN
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b8ea00f5c0mr1625153a91.10.1797145612913;
        Sat, 12 Dec 2026 23:06:52 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm9680092a91.2.2026.12.12.23.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:06:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Sun, 13 Dec 2026 15:06:43 +0800
Message-ID: <20261213070643.144455-1-shanshanzhang711@gmail.com>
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

On PREEMPT_RT, spinlock_t is sleeping and hardirq handlers may not
acquire it. pic32 UART explicitly passes IRQF_NO_THREAD for its RX and
TX interrupts, so both handlers remain in hardirq context.

The RX path is:

  pic32_uart_rx_interrupt()
    pic32_uart_do_rx()
      uart_port_lock() / spin_lock(&uart_port.lock)
      tty_insert_flip_char()
    tty_flip_buffer_push()

The TX path is:

  pic32_uart_tx_interrupt()
    uart_port_lock_irqsave() / spin_lock_irqsave(&uart_port.lock)
    pic32_uart_do_tx()
    uart_port_unlock_irqrestore()

uart_port.lock is spinlock_t. Sleeping while holding it can be woken in
threaded context, so keeping the handlers in hardirq context is unsafe
on PREEMPT_RT.

Drop IRQF_NO_THREAD for RX and TX so PREEMPT_RT can force-thread them.
The fault interrupt is a no-op, so leave its hardirq registration
unchanged. On non-RT kernels, behavior changes only when threadirqs is
enabled. The handlers already serialize the port state with
uart_port.lock, and the PIC32 EVIC implements mask and unmask operations
for one-shot threaded interrupts.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/pic32_uart.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..069c5046815d 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -511,7 +511,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_rx_name, port);
+			  0, sport->irq_rx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
@@ -529,7 +529,7 @@ static int pic32_uart_startup(struct uart_port *port)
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

