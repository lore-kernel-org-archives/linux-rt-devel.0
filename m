Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128674;
	b=25GvuFLqfY3EFHONJS5Tg36XKZB1jjIXemSWOOdp8oplKt4cfNEoQw4MyAmDJsbnQItg
	 Lm5pUZOthVb1I/mhiiXNzJSkqzwZ/fMcVUG6MkekcuXWuK+CPjCI5dgfEu93PMsyQjCeh
	 A6OV7SDTAkqrmYONWhNT4lQ/oObNfSxYRpPcfRB4WXt4Kns/gKxMzG06QjU1p89SuOqJm
	 lmg6GhQpZR/kUwDrhftOQ43KCB+m8diaG8Vdsk8v8UXDf+0GVVZsMCTGPkk3xn5G3ajKp
	 YK8hudUnRgEfqyXWZn/FDvIGYexFTEzmZtLVbJKBKO2b2rMZwH/jtBoo6SrMGkFXukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
	b=GsTyZaFtAHoYiLAohCNXDQLdC6am1bFKuYSQaWrmzprNYRoKL7hLodZ8v/rF5e61WT01
	 afDajKSp9WqlJvZaz95lv9xbb7cvIWWhvJ4CEYVjb0DmskQp5nQLwBgOZJgVHECR+7Ruy
	 830iYWB6iAU992Qx3EV135MHmnwdgdvk7rsMsEQvQI0gxJRMJ40XHc/mMVMqqkcOYOriK
	 FLfUC9EGh1foXlkHNypu9XWZWjunVHUYKajNaek8AMduMP9TGL2aOYbCkqA0EcExSgB1p
	 p8BjEy4oJdn9IQC5H7DRRJk1PA7T4ILqTIuF4DfOGdQhCB3zCPaRpTurqN8GMzsTy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/5zMDtA";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF02E606A32E
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 02:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF02E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/5zMDtA
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so10700875ad.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 18:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128673; x=1797733473; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
        b=S/5zMDtAzdvD9hKtWo4cch7d6be+T16q8WnhHcX8mhVjap9C1Yw4Tir1OoL0nc67Sy
         7rZZbujkS3qcOxQuPpn4WsbF2Y9kWVj/NMcXZUGkCiHZBRUIFxCw4uP6jNdX4ogaaprL
         0Mkh3A1xLWzfu5EKMV3qDWMHd0eIbCskrWNtTpT7qS7NbC8/3rJvlM6YBOa9kKw63Ckp
         YQ00X2D5Yeh+ttnE7efBFcMat8fn5wbJ85YFfgNJzwLiw9GjOfhhJ82KJZd8bFyvI0ZS
         WmbcETYrFTLku6bGJ5oefZXNqH87GK8TBr2MiTEfffrbtg2kGzc2HCMiu2iHAanEziwm
         pxvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128673; x=1797733473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
        b=d1gV3BMzcj9XqxVTVBVNTOQRP33CQQ4kfLIXCZ5rzCa9qHWIO7zR+3BeUMedJ3qtOh
         /VeASxBIZvO5+HxcQSFpu5T6jKRVJMFeXhgEYyfEzFvFNFGpzbpzUu60j7aVLlEYDkhc
         EL19/7l2+kB4RkUyd81SS+N5XnOj5IIQ60WOs1sxZ44wjlhnxtg7fdkbkyU/THKAawJy
         V4GIG/xhiMsO5rPaEbRSgVxOvrgeM5B6cspKPIQCvUfL65ogCiRliah16BGxyuGEAGzx
         51TPlqu34B14fQbYmGmxmkXpu47IxVlOUABPjO5cMGG7rrz5Gr9R0VRLtrZeEY1rJpII
         QgIQ==
X-Forwarded-Encrypted: i=1; AL+hErHTv0Sn+RJrQCUdbWKnmpdVv/3QEwvMnfKAkn6ccABbpP5gT6b6/qS0T8i6Yl0n0phi2M6I4cTG7s3F+oLepA==@lists.linux.dev
X-Gm-Message-State: APuU4Z850GPBqTEyGq4F9oh+9jb+e+Yzz/nD4Ou8Ac41hbKmEUm9AEMK
	+x1zsYUwtm+jr1ANR34uzFoBXtE4qeURT/xCRatSSd1aR5x0+rpR1tCd
X-Gm-Gg: AZFdTZe9dsx2s2q2Eh57fCt01JEGkHXDqgbabnmwJD9fHlTi585B0yJ68SUqKoxAbcV
	ALUi60maw8TIxkcsZbxXoQBb4A9dnhqOfTDgBJ8+LW5eB/ujslZhBEwtlFIV0q/GUmJZUqifamt
	CMuQ8zCAO0RdoxcmvbcXt9oW8jhYR5O9rrcEhmFQ+ubYLKuX2aZi6Ndfmw3zIwPrFFEfhxVOWJ5
	mafEZEU5e8d7Um1wWHjew8cJA6csgbIGEH1GyAbl7TD/tUCytdixvYsZb0hPqF0Q3vW7R8vFaI/
	kHHPAJlsOY6GD5G8RkhpwXonOvaL0irFaIz3iJ8Bbovx1uMv1n+jzhkRSopAAlfM6GssL4aopOn
	tcKXojmYExzDld2WxGFWprdHtJsoSTqiaX4+UYmx3POcoxNcOx3ZPzMAjMZ9mRWjdtL2XG+hYVa
	VgtGldUJxIOD37ZXBHW1RimUUf2/9RfPFfFtOkGoQ6KTlZ6Y7j6M4RorQgC961w/hPzblZieKDS
	qWEHsmmgRUxsczpyBzTNpSlt/3t8fxLMQlnqBwAthuATl8TMN1G8ouwtGvj6HfR0WsoP5bO6DmV
	ufR2i+fLlOiUZ5jYYtu6xjTS7uc+1FkU2ecuvt4pHtW1maa2Knq1pl4hJ8yk8fOHg53nkMcx1Fs
	ecATEZaZcl9qsXqOnaks=
X-Received: by 2002:a05:6a20:7d99:b0:41d:ec38:6c57 with SMTP id adf61e73a8af0-42341815fd7mr1671180637.40.1797128672860;
        Sat, 12 Dec 2026 18:24:32 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-95-40-187-104.ap-east-1.compute.amazonaws.com. [95.40.187.104])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbd95a4sm242393a12.13.2026.12.12.18.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:24:32 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	John Ogness <john.ogness@linutronix.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH] serial: 8250: Pin runtime PM across RS485 stop delay
Date: Sun, 13 Dec 2026 10:24:23 +0800
Message-ID: <20261213022423.117892-1-shanshanzhang711@gmail.com>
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

The RS485 stop-delay hrtimer is not marked HRTIMER_MODE_HARD.  On a
!PREEMPT_RT kernel it therefore runs in hard interrupt context.  Its
callback takes the 8250 runtime PM guard, which calls
pm_runtime_get_sync(); if the device is not active, the runtime PM core
can wait and the callback can sleep in atomic context.

Commit 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
removed the irq_safe runtime PM flag which had previously made the
callback's synchronous get safe.  The generic RS485 stop-timer path was
not updated at that time.

This is reachable on UART_CAP_RPM hardware, currently OMAP, when the
hardware falls back to software RS485 and a nonzero RTS-after-send
delay is configured.  After the last FIFO byte is written, the stop
timer may be armed and the TX runtime PM reference can be dropped
before the timer callback accesses the hardware to deassert RTS.

Keep an atomic noresume runtime PM reference for the armed stop-delay
window.  At that point the device is already active by the normal TX
or stop_tx reference, so no synchronous resume is needed.  Track the
reference with a new rpm_held bit and release it from the stop timer or
from the em485 destroy path if the timer is cancelled first.  Use an
asynchronous autosuspend put, which is atomic-safe.  This preserves the
existing RTS timing and avoids sleeping in hard IRQ.

Fixes: 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 49 +++++++++++++++++++++++++----
 include/linux/serial_8250.h         |  1 +
 2 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..f2812bd2d016 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -585,6 +585,7 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	p->em485->port = p;
 	p->em485->active_timer = NULL;
 	p->em485->tx_stopped = true;
+	p->em485->rpm_held = false;
 
 deassert_rts:
 	if (p->em485->tx_stopped)
@@ -608,14 +609,24 @@ static int serial8250_em485_init(struct uart_8250_port *p)
  */
 void serial8250_em485_destroy(struct uart_8250_port *p)
 {
+	bool put_rpm = false;
+
 	if (!p->em485)
 		return;
 
 	hrtimer_cancel(&p->em485->start_tx_timer);
 	hrtimer_cancel(&p->em485->stop_tx_timer);
 
+	if (p->em485->rpm_held) {
+		p->em485->rpm_held = false;
+		put_rpm = true;
+	}
+
 	kfree(p->em485);
 	p->em485 = NULL;
+
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_destroy);
 
@@ -1356,16 +1367,30 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
 			stop_tx_timer);
 	struct uart_8250_port *p = em485->port;
+	bool put_rpm = false;
 
-	guard(serial8250_rpm)(p);
-	guard(uart_port_lock_irqsave)(&p->port);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (em485->active_timer == &em485->stop_tx_timer) {
+			p->rs485_stop_tx(p, true);
+			em485->active_timer = NULL;
+			em485->tx_stopped = true;
+		}
 
-	if (em485->active_timer == &em485->stop_tx_timer) {
-		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
-		em485->tx_stopped = true;
+		/*
+		 * This reference was taken in atomic context when the stop
+		 * delay timer was armed.  Release it only after leaving the
+		 * port lock, although the async runtime PM call itself is
+		 * also atomic safe.
+		 */
+		if (em485->rpm_held) {
+			em485->rpm_held = false;
+			put_rpm = true;
+		}
 	}
 
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
+
 	return HRTIMER_NORESTART;
 }
 
@@ -1388,6 +1413,18 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	 * AND flush RX FIFO if required.
 	 */
 	if (stop_delay > 0) {
+		/*
+		 * The hardware is active here: serial8250_start_tx() has the
+		 * TX runtime PM reference, or serial8250_stop_tx() has a
+		 * synchronous reference.  serial8250_rpm_put_tx() may drop the
+		 * TX reference before the stop delay expires, so keep another
+		 * reference until the timer has deasserted RTS.
+		 */
+		if ((p->capabilities & UART_CAP_RPM) && !em485->rpm_held) {
+			pm_runtime_get_noresume(p->port.dev);
+			em485->rpm_held = true;
+		}
+
 		em485->active_timer = &em485->stop_tx_timer;
 		hrtimer_start(&em485->stop_tx_timer, ns_to_ktime(stop_delay), HRTIMER_MODE_REL);
 	} else {
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d91c0477be9d..c4811b94c131 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -103,6 +103,7 @@ struct uart_8250_em485 {
 	struct hrtimer		*active_timer;  /* pointer to active timer */
 	struct uart_8250_port	*port;          /* for hrtimer callbacks */
 	unsigned int		tx_stopped:1;	/* tx is currently stopped */
+	unsigned int		rpm_held:1;	/* stop delay pins runtime PM */
 };
 
 /*
-- 
2.43.0

