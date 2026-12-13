Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157679;
	b=I10KizUyqkf5PNV7OKf/MI5phnqNyAG3TYvQ0BwW0ENmqoQycApnRa0g+ZYI9yhDrVsh
	 gVNZXEEq0Kgi3L0o6Uzh2a39hsTOxbM1bGOiMj9T7bWWHdsKSkNlQ/yEHm4a1UmSCajvU
	 F26ci4gO44zVQwurXLXHtHliVUjWRNDfeOubBYB0PCECQLDH5wDi045DOfYMaSjlv/62C
	 bSjnWspr/zlwfjlz5lXRQHU+ltCfK9pafGADEVrHp494Bxu4b353rkFYJGiKZ69RBXgKR
	 BM4soQnagGIORxmvpg9Jfi8OsuV7IvpMeLZbsyXYL961HzhQOfeAzM1apBmvt5neyQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vZtV+cx6+EU1f8dNr25Q6Wq4kCZl77hg8MTEu9G/xoo=;
	b=fMtKMkGp9QarBc/EoExh45vovT+GWFk93KuB+RHUQFympBTwq5JVNY0T0YyfvjwJiJKp
	 /Fv5sCuL8h+a3cooI8dWlPjtAJYMLDOK/Iag27L4WyPrZuhPsb+olml5W2q7GRbkrWVPn
	 ahkqIr2LvUX/CwZWu7lsZj1Pj9YBfOd+CJto+noWx+24zmgoySpWZc1v69MUbLFxcqj6q
	 gtsLZ8xDPsXkUWCsVUtsximAgoU18sigO423LCskzkv+nfs6z5gqOFymEduCQjoOMTt0r
	 vELibu/n+kBGn11jVegg3zD9AP4mTB7RE/IYnUZL7nZkcJpEq7oEPAHA2xN8PGIsdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhsZ+qWz;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADCA606A31D
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 10:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhsZ+qWz
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so437022c88.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 02:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157678; x=1797762478; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZtV+cx6+EU1f8dNr25Q6Wq4kCZl77hg8MTEu9G/xoo=;
        b=fhsZ+qWzMh8adMUgN4QcT8JKFOZnDbTYrqnjMphf6qfYy6ZAsBayUfTPLdVBSeFSSF
         IHsfjKDlkTEJ4uLjcceLefYmFuilD82tIkXAHuKdAcKwof9WWx5lsEKhESogpi+AKz7y
         yGuLG/yOVrz+xyrsntXRKaGN65rmVb4xFuIMDQlYjY4HrwMltv2x/zD9CJNJ9jueOnS4
         x5bmV6ofvhGbrk/CQKtmIGvXoNjdOfiPXX2KXCmQzUKJAjTo9Hu5Tn9zqNmKijhQH+1h
         n+v3inhusw9/aRTlfJyjtunHkdDELtM0/PD6/pQWL8ANT30ejG12ZW3IsbprYQsVx2yi
         OVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157678; x=1797762478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vZtV+cx6+EU1f8dNr25Q6Wq4kCZl77hg8MTEu9G/xoo=;
        b=tbyT6FI01+KIizSCN4MrvL3+daznLDt80XexBMZKh/tzdQPYh+g/3ADGnY0j3u1GGP
         DDExa7ITwFQc4RACkTk3ReT2ikkngbDTC1jz3ckxXHZp5mINH4h49S110iSoLEYoaRTe
         w3PReEPck7lj838TkBI40gmfACnQnoubj7xY+03BZZDp10+MX9erPR2fMT9I7/CP767h
         SNGTwSdzyZgvlsUj5Oe1Qd4zEu2KbUmrj/fqvEvdR9Nq2ZDAsk+bjl9nZihMA9CzoLVO
         UyIitoIXtC2EqLPlqRIx/E2mFLSAy7kKkMWRJRgFVEFFWhU4//EtoM0PkQdIiCBKhdvg
         YHCg==
X-Forwarded-Encrypted: i=1; AL+hErHHv+aNZormkoSYEJjIogpexxtBvxhH6t1R6Em0qG3BRVZ4DcdQVWksnzaayzJvK/YlwJTB/oAcgPdPMPAx4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3BjyFAdeeAw93z79JtoaLAydEJG0+ABQT0WRMRwcyZ1lov49E
	KU4AbrvXu+T/F97zLvYgWQw59izzAaXGsX5m+c+0Yip9UrhwlbApcvm/
X-Gm-Gg: AZFdTZchvqXOkcWag29eeVRJX3OGp9mHfQe8fAbG01UKAgE5heu/MvaY3UH2nFeGspV
	uVTP3uwXGLDtz1ain3++EPHSPci/WgW3QaRpoJcRmKbY8Gy6j20YImQLyhRBb9wgLzJv8OPFxJi
	8c5xUYcEpQQAA75fNlDilW8chDIR9AWOPKWSEnEh4jrtRzv1hK+QMC2z3k6qJifUYk6gfVeXly/
	YbELj7VU5K0W2mCf5Pfzv7ifXO/0sqxMt5pcUAHi4YLqnGo1cGdLzb/2UxB/MXpdF/WC3RQ/2aN
	pVnDobjokA89sJJo9tr2R0K1p11q2fXzC4LuNdEwx66Qw+Vzn2wwWQhLoXn4MTLXtVbVlegjESm
	sOevJ26uVW4PasYJQJFASaIBfmSD+JesfxacWQw1L+r6f9c1VSzaq++ersFrgDgyDOTVsk1mPxl
	XiRta1HoKbq5bqMJSR7FxvlzKluapaSchs3qMu2THeHTy1oLUV4/dcT+1sXI6H2ev2XZr1NcCUb
	sWsXm1zzKJqMsya6SIdS8CweZH7IAKB51VC+y1bC3oJNJZvLz6qhGPlfhNftWrs8H2J9+lUPrfn
	yRxBt0BMpFxcAqJ9lRLG9SDYL/qo+8E7UpWBFHLqBlCldzJ7vUKPbKKiuSbA2TkhD37fSX7YmkT
	EeawF7Eb8fX1L/46FQHXnt2iU/M7Mdw==
X-Received: by 2002:a05:7300:3b03:b0:386:aa60:d560 with SMTP id 5a478bee46e88-389fc92d4afmr3812743eec.8.1797157677648;
        Sun, 13 Dec 2026 02:27:57 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-52-220-120-208.ap-southeast-1.compute.amazonaws.com. [52.220.120.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm19444500eec.7.2026.12.13.02.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:27:57 -0800 (PST)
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
	baijiaju1990@gmail.com
Subject: [PATCH v2] serial: 8250: Fix RS485 stop-delay runtime PM and cleanup
Date: Sun, 13 Dec 2026 18:27:46 +0800
Message-ID: <20261213102746.202567-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213030458.123667-1-shanshanzhang711@gmail.com>
References: <20261213022423.117892-1-shanshanzhang711@gmail.com> <20261213030458.123667-1-shanshanzhang711@gmail.com>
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

The RS485 stop-delay hrtimer is not marked HRTIMER_MODE_HARD, so on a
!PREEMPT_RT kernel its callback runs in hardirq.  The callback previously
used the 8250 runtime PM guard, which calls pm_runtime_get_sync().  Since
8250_omap no longer marks runtime PM irq-safe, that synchronous resume can
sleep in hardirq.

serial8250_em485_destroy() is called with the UART port lock held from
rs485_config paths.  It called hrtimer_cancel(), which waits for a running
callback.  Both em485 callbacks take the same port lock, so waiting under
the lock can deadlock.

Keep a noresume runtime PM reference for each armed stop-delay window.  The
device is already active when the timer is armed, so the noresume get does
not sleep.  The stop callback now touches hardware only after checking that
its instance is still attached, and it releases its reference with an
atomic-safe asynchronous autosuspend put.

Cancel without waiting in the destroy fast path.  Only when a callback is
already running, detach the em485 state and defer waiting, cancellation and
freeing to a work item.  Stale callbacks no longer touch hardware or resume
the device before checking attachment.  Export a flush helper and use it
before system suspend and after unregistering a port so delayed cleanup
cannot race with suspend, port removal, or slot reinitialization.

This also fixes the runtime PM reference leak when start_tx_rs485()
successfully cancels a pending stop-delay timer.  If the callback is
already running, it consumes the reference instead.

Changes in v2:
- Merge the two v1 fixes because they operate on the same em485 state and
  cannot be applied independently.
- Replace the synchronous runtime PM get in the stop callback with a
  noresume reference taken while arming the timer.
- Track stop-delay references so cancellation and stale callbacks cannot
  leak or resume from hardirq.
- Add a fast destroy path with hrtimer_try_to_cancel(); defer waiting only
  when a callback is already running.
- Export and call the cleanup flush before suspend and after unregister.
- Update the Fixes tags to the commits that introduced the hrtimer and
  removed OMAP runtime PM irq-safe operation.

Fixes: 6e0a5de2136b ("serial: 8250: Use hrtimers for rs485 delays")
Fixes: 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
Link: https://lore.kernel.org/all/20261213022423.117892-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261213030458.123667-1-shanshanzhang711@gmail.com/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   1 +
 drivers/tty/serial/8250/8250_core.c |   8 +-
 drivers/tty/serial/8250/8250_port.c | 162 +++++++++++++++++++++++++---
 include/linux/serial_8250.h         |   4 +
 4 files changed, 157 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..0337646edd7b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -235,6 +235,7 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 void serial8250_em485_start_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
+void serial8250_em485_destroy_flush(struct uart_8250_port *p);
 extern struct serial_rs485 serial8250_em485_supported;
 
 /* MCR <-> TIOCM conversion */
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 42319843cb5b..9931f235c4ec 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -608,6 +608,8 @@ void serial8250_suspend_port(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 
+	serial8250_em485_destroy_flush(up);
+
 	if (uart_console(port)) {
 		/* No irq_work may be queued when suspending */
 		scoped_guard(uart_port_lock_irq, port)
@@ -947,12 +949,12 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
-	if (uart->em485) {
-		guard(uart_port_lock_irqsave)(&uart->port);
+	scoped_guard(uart_port_lock_irqsave, &uart->port)
 		serial8250_em485_destroy(uart);
-	}
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
+	serial8250_em485_destroy_flush(uart);
+
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..a6dc989fee93 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -33,6 +33,7 @@
 #include <linux/uaccess.h>
 #include <linux/pm_runtime.h>
 #include <linux/ktime.h>
+#include <linux/workqueue.h>
 
 #include <asm/io.h>
 #include <asm/irq.h>
@@ -522,6 +523,7 @@ EXPORT_SYMBOL_NS_GPL(serial8250_clear_fifos, "SERIAL_8250");
 
 static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t);
 static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t);
+static void serial8250_em485_destroy_work(struct work_struct *work);
 
 void serial8250_clear_and_reinit_fifos(struct uart_8250_port *p)
 {
@@ -571,6 +573,10 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	/* A previous instance is still being released by destroy_work. */
+	if (READ_ONCE(p->em485_zombie))
+		return -EBUSY;
+
 	if (p->em485)
 		goto deassert_rts;
 
@@ -585,6 +591,7 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	p->em485->port = p;
 	p->em485->active_timer = NULL;
 	p->em485->tx_stopped = true;
+	p->em485->rpm_refs = 0;
 
 deassert_rts:
 	if (p->em485->tx_stopped)
@@ -593,6 +600,22 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	return 0;
 }
 
+/*
+ * The noresume references are taken only while the device is already active.
+ * They prevent it from autosuspending before the stop-delay callback has
+ * deasserted RTS.  The asynchronous put is safe in the hardirq callback.
+ */
+static void serial8250_em485_put_rpm_refs(struct uart_8250_port *p,
+					  struct uart_8250_em485 *em485)
+{
+	unsigned int refs = em485->rpm_refs;
+
+	em485->rpm_refs = 0;
+
+	while (refs--)
+		pm_runtime_put_autosuspend(p->port.dev);
+}
+
 /**
  *	serial8250_em485_destroy() - put uart_8250_port into normal state
  *	@p:	uart_8250_port port instance
@@ -608,17 +631,52 @@ static int serial8250_em485_init(struct uart_8250_port *p)
  */
 void serial8250_em485_destroy(struct uart_8250_port *p)
 {
+	struct uart_8250_em485 *em485 = p->em485;
+	bool defer = false;
+
 	if (!p->em485)
 		return;
 
-	hrtimer_cancel(&p->em485->start_tx_timer);
-	hrtimer_cancel(&p->em485->stop_tx_timer);
+	em485->active_timer = NULL;
+	em485->tx_stopped = true;
 
-	kfree(p->em485);
+	/*
+	 * hrtimer_cancel() may wait for a callback that takes p->port.lock, so
+	 * it cannot be called here.  Use the non-waiting fast path first.  If a
+	 * callback is already running, detach the instance and let a work item
+	 * cancel it outside the lock.  A detached callback no longer touches the
+	 * hardware.
+	 */
+	if (hrtimer_try_to_cancel(&em485->start_tx_timer) < 0)
+		defer = true;
+	if (hrtimer_try_to_cancel(&em485->stop_tx_timer) < 0)
+		defer = true;
+
+	if (!defer) {
+		serial8250_em485_put_rpm_refs(p, em485);
+		kfree(em485);
+		p->em485 = NULL;
+		return;
+	}
+
+	WRITE_ONCE(p->em485_zombie, em485);
 	p->em485 = NULL;
+	queue_work(system_wq, &p->em485_destroy_work);
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_destroy);
 
+/**
+ * serial8250_em485_destroy_flush() - wait for a detached RS485 instance
+ * @p: uart_8250_port port instance
+ *
+ * This function may sleep and must not be called with p->port.lock held.
+ */
+void serial8250_em485_destroy_flush(struct uart_8250_port *p)
+{
+	flush_work(&p->em485_destroy_work);
+}
+EXPORT_SYMBOL_GPL(serial8250_em485_destroy_flush);
+
 struct serial_rs485 serial8250_em485_supported = {
 	.flags = SER_RS485_ENABLED | SER_RS485_RTS_ON_SEND | SER_RS485_RTS_AFTER_SEND |
 		 SER_RS485_TERMINATE_BUS | SER_RS485_RX_DURING_TX,
@@ -1356,16 +1414,31 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
 			stop_tx_timer);
 	struct uart_8250_port *p = em485->port;
+	bool put_rpm = false;
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (p->em485 == em485 &&
+		    em485->active_timer == &em485->stop_tx_timer) {
+			p->rs485_stop_tx(p, true);
+			em485->active_timer = NULL;
+			em485->tx_stopped = true;
+		}
 
-	guard(serial8250_rpm)(p);
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	if (em485->active_timer == &em485->stop_tx_timer) {
-		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
-		em485->tx_stopped = true;
+		/*
+		 * Consume the pin even for a detached timer.  The noresume pin
+		 * keeps the device active through the delay, and the asynchronous
+		 * put is atomic-safe.  Any remaining pins are released by
+		 * destroy_work().
+		 */
+		if (em485->rpm_refs) {
+			em485->rpm_refs--;
+			put_rpm = true;
+		}
 	}
 
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
+
 	return HRTIMER_NORESTART;
 }
 
@@ -1388,9 +1461,31 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	 * AND flush RX FIFO if required.
 	 */
 	if (stop_delay > 0) {
+		/*
+		 * The hardware is active here because normal TX or stop_tx holds
+		 * the device.  serial8250_rpm_put_tx() may drop the TX reference
+		 * before the stop delay expires, so add a noresume reference that
+		 * is consumed by the callback.  This also keeps a stale callback
+		 * from having to synchronously resume the device in hardirq.
+		 */
+		if (p->capabilities & UART_CAP_RPM) {
+			pm_runtime_get_noresume(p->port.dev);
+			em485->rpm_refs++;
+		}
+
 		em485->active_timer = &em485->stop_tx_timer;
 		hrtimer_start(&em485->stop_tx_timer, ns_to_ktime(stop_delay), HRTIMER_MODE_REL);
 	} else {
+		/*
+		 * A previous stop-delay pin is no longer needed if its timer was
+		 * not running.  If try_to_cancel() reports that the callback is
+		 * already running, leave the pin for that callback.
+		 */
+		if (em485->rpm_refs &&
+		    (em485->active_timer != &em485->stop_tx_timer ||
+		     hrtimer_try_to_cancel(&em485->stop_tx_timer) >= 0))
+			serial8250_em485_put_rpm_refs(p, em485);
+
 		p->rs485_stop_tx(p, true);
 		em485->active_timer = NULL;
 		em485->tx_stopped = true;
@@ -1507,6 +1602,7 @@ static bool start_tx_rs485(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct uart_8250_em485 *em485 = up->em485;
+	bool released = false;
 
 	/*
 	 * While serial8250_em485_handle_stop_tx() is a noop if
@@ -1518,10 +1614,20 @@ static bool start_tx_rs485(struct uart_port *port)
 	 * em485->active_timer when &em485->stop_tx_timer is armed again.
 	 */
 	if (em485->active_timer == &em485->stop_tx_timer)
-		hrtimer_try_to_cancel(&em485->stop_tx_timer);
+		released = hrtimer_try_to_cancel(&em485->stop_tx_timer) >= 0;
 
 	em485->active_timer = NULL;
 
+	/*
+	 * If the callback was cancelled successfully it cannot consume the
+	 * noresume reference.  If it is already running, leave the reference for
+	 * that callback.  This also fixes the stale-callback race in which the
+	 * callback could synchronously resume the device before seeing that the
+	 * instance had been detached.
+	 */
+	if (released && em485->rpm_refs)
+		serial8250_em485_put_rpm_refs(up, em485);
+
 	if (em485->tx_stopped) {
 		em485->tx_stopped = false;
 
@@ -1544,16 +1650,41 @@ static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t)
 			start_tx_timer);
 	struct uart_8250_port *p = em485->port;
 
-	guard(uart_port_lock_irqsave)(&p->port);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (p->em485 != em485)
+			return HRTIMER_NORESTART;
 
-	if (em485->active_timer == &em485->start_tx_timer) {
-		__start_tx(&p->port);
-		em485->active_timer = NULL;
+		if (em485->active_timer == &em485->start_tx_timer) {
+			__start_tx(&p->port);
+			em485->active_timer = NULL;
+		}
 	}
 
 	return HRTIMER_NORESTART;
 }
 
+static void serial8250_em485_destroy_work(struct work_struct *work)
+{
+	struct uart_8250_port *p = container_of(work, struct uart_8250_port,
+					       em485_destroy_work);
+	struct uart_8250_em485 *em485 = READ_ONCE(p->em485_zombie);
+
+	if (!em485)
+		return;
+
+	/*
+	 * The port lock is not held here, so waiting for a running callback is
+	 * safe.  The callback has already checked p->em485 before touching the
+	 * hardware and consumes its own noresume reference.
+	 */
+	hrtimer_cancel(&em485->start_tx_timer);
+	hrtimer_cancel(&em485->stop_tx_timer);
+
+	serial8250_em485_put_rpm_refs(p, em485);
+	kfree(em485);
+	WRITE_ONCE(p->em485_zombie, NULL);
+}
+
 static void serial8250_start_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -3236,6 +3367,7 @@ void serial8250_init_port(struct uart_8250_port *up)
 	struct uart_port *port = &up->port;
 
 	spin_lock_init(&port->lock);
+	INIT_WORK(&up->em485_destroy_work, serial8250_em485_destroy_work);
 	port->ctrl_id = 0;
 	port->pm = NULL;
 	port->ops = &serial8250_pops;
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d91c0477be9d..621aabbe83bf 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -11,6 +11,7 @@
 #include <linux/serial_core.h>
 #include <linux/serial_reg.h>
 #include <linux/platform_device.h>
+#include <linux/workqueue.h>
 
 struct uart_8250_port;
 
@@ -103,6 +104,7 @@ struct uart_8250_em485 {
 	struct hrtimer		*active_timer;  /* pointer to active timer */
 	struct uart_8250_port	*port;          /* for hrtimer callbacks */
 	unsigned int		tx_stopped:1;	/* tx is currently stopped */
+	unsigned int		rpm_refs;	/* pins active across stop delay */
 };
 
 /*
@@ -173,6 +175,8 @@ struct uart_8250_port {
 	void			(*dl_write)(struct uart_8250_port *up, u32 value);
 
 	struct uart_8250_em485 *em485;
+	struct uart_8250_em485 *em485_zombie;
+	struct work_struct	em485_destroy_work;
 	void			(*rs485_start_tx)(struct uart_8250_port *up, bool toggle_ier);
 	void			(*rs485_stop_tx)(struct uart_8250_port *up, bool toggle_ier);
 
-- 
2.43.0
