Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073769;
	b=TdglgQAO7foMYV6vrS1BHrjk3XxrlXvLUpuMQl73tUKOxKYPI6OXeejU/ZNSt77o1To5
	 VAcaBxHIBp6O8EZBzOr+E4RATiqaVTtCo/VMypFke4LDMegMVaVH27cUHbyAiGZ6T2B9g
	 OJ3TYFhOR2wsrPKejjCykS+VdC0PiFF/QbrBJzZqvPM66zMmAZhPOpMN2oyC//0KLMAfX
	 9aA5LeA99kwNK6fnOd8C/YIWZkw2p2Rq7kqoW9Kx1eWwuL5hta/w27bE1uMRfaMKsBc/Z
	 nV5N5ufxms+cYcuZwVRCVRu1XuU3uGw8Yid9eT8IKJfBdijcUgFuSd9dRmUtzABufLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MORulip/yGlKRdiQMWcH6vz4xziGmrx8J0hZqLRn9kA=;
	b=C8z0992oVsThNp/pkZEwr2BT0mj6jlP1DKonHT4r+WprjXeBk9Caf9cj0pYUQCIL+fG4
	 U6g1lwNnX4xguuX6Bc39iz1fJmU3SEWF9WPYR7MKt7BWZCtPEgbdjTAI1ou8dgWj7bIvi
	 n74SVflRLJJHmDxqTDiiaNrger3x2hkenMDMfwinRUGWrXEv1raRd4/uL0ndFRKTWG7Hv
	 QTtbGnDL7Uyz283EMsAE4qHmC+ERcVEXLmZrKax08t51dyQK/kkgOrkCHQjLifHQs7CG0
	 QWhRcxnPvIxTkIiokpi5NZL8McF3zxbJlmDd3qEm96PUuuFYsWoGl/YVxA024TAKQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaJ9FAgt;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D08B606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 11:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D08B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaJ9FAgt
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so1509670eec.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 03:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073768; x=1797678568; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MORulip/yGlKRdiQMWcH6vz4xziGmrx8J0hZqLRn9kA=;
        b=AaJ9FAgt71bkLv/uSbGcO892egwmUXeoHe5He1Qcogy1AgT9EmKqggbhh/ftmsQuIG
         xgSyESMiZ1PZDObktAUHXocXAfB7wETtoY0clmeB4xhROEXVj3HNsPKgHgjicoYN8ICe
         Pa02Qa5t4T1fFh/dFu2I522eZT6Zo+gGutuXTq4WBCm8lPgzE4QwzGRkhhLnptoVNLB/
         BR5Udn1Daso+DNbv32dhJsj7ZKp7B+Hf96ngXDcagGRkw4y638S8JmOzo3+D8eVuRN4D
         l/6ieJ9qe04SNyHscyHPQ2VtHRhLlz4WX6WFjp0c/qV6+xsuBPXsK9AYPT29g1c8a4+F
         J7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073768; x=1797678568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MORulip/yGlKRdiQMWcH6vz4xziGmrx8J0hZqLRn9kA=;
        b=JlHuPjY6A85vfD1GnsYtFb0VhPHIBqe4CDz5S5+I2wAFCMSUEVGUuYismQsvVlRQwz
         bHoMLJjB9tuMZENdTn8eR6/ZCP7Fl9FCDPT98Z9oPSbOolC5JwAjBFnTAeHmqFiYHiI+
         BdoH4auXY51we7B9oJ6b6ZPorJSY2s4YV/Qcn3ok65gBMx/y9llgWBSmsDQhH+U7POQ7
         Scc/OFdhcKtmNe8q9P2Himvv2mwyRd0yWOO8Mmgn2Fx1df7AZSxOBqg+HGwoBn4Vt5IJ
         HwBMK7lRcgCshFnXti+yVlLesHh2Ged+EQ9TpsKXhvcrfawSHHffpcK5SXcxutNvnHvD
         Uz+A==
X-Forwarded-Encrypted: i=1; AL+hErGAk11pcgrxDGfplqFwrAjn2wS7Ix9SvAUtJ3rMlnv+CQqXkjlS68jUPq+4BvC1NfPVzAjY6/bNHh9Nsbeybw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9tUZQSgjXX2v7hTUptUvjqnViZVNQmAQcuFZMego7w4XvMnQBr
	8fmrczF63Cp6Kfc39Q6LV2UE4caX9bXX2BvcKhhd+UePOaWjlTOqm6kf
X-Gm-Gg: AZFdTZfXV/33PcE81Mv17/c5KhybM++hfkhEg2CasJYgL8J15fzvzKWczd/zrrNNQ3q
	Y5W0nx/3hFEz5NYWoe9BlWfEA/qdy6jPb9M4MCXIXzvGT/VRD2gvXmK9IiV7lPepYzU0uq1kVpP
	7DP0lxYeNc0vOM9QeN5DjxgqQcoM68gJPrdURYNkBA+qemEnK+mi7G5amIodjHZ+ympU3RS2pg9
	5s4ILYrm/W5mxq/02LGaDqtKrFBOQhjB0ip1Krrsnd9dnGrd70PCMJhGhewFXNGLQ7q11pudk9y
	tAH/ew3TQW6q/xQzEsS/YDHa2drXyqavIKxuBdlMalPZfbPJe/3ONRzt23q4bDI24r4jk5drzDX
	C2auZ3A4trcO1lu3O9+B3TofF/LGXrmBlWI84IjeuPDMjW1DJgVxieRdgxsRAxM3EF61YJRGAwx
	G/uKGm3HzxwEZF1T/PxToEyntDKi3Cl47Y035rSzJ1JtlAEoX10Nfl7EJsB+2j+U0RCUh6RMkHj
	h46pOguyLce50755Xa7ywOxoRO6b/g8IcEVJj9GqC7XUkSH8X6sSBwz/WfOM1x3PN7ylTCWv3+h
	3CzuE2y/fB6uhwdMFh8PZ4VlnzJmGE96nDkLOu1IP/JUkp4vwKy/VrtElM/H7SSNWUuCUGakOYA
	eOirIXkLDcjOFsHZYbFsduAjVPjI=
X-Received: by 2002:a05:701a:cc03:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b621657455mr1143128c88.7.1797073768232;
        Sat, 12 Dec 2026 03:09:28 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-56-10-170-118.ap-southeast-1.compute.amazonaws.com. [56.10.170.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm4658426c88.7.2026.12.12.03.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:09:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Danilo Krummrich <danilokrummrich@dk-develop.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-input@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] Input: ps2-gpio - Defer serio interrupt delivery
Date: Sat, 12 Dec 2026 19:09:17 +0800
Message-ID: <20261212110917.99844-1-shanshanzhang711@gmail.com>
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

The PS/2 GPIO bit-banging driver requests its IRQ with IRQF_NO_THREAD to
keep sampling the clock and data lines in hardirq context.  After a
complete RX byte, ps2_gpio_irq_rx() immediately calls serio_interrupt().
That helper takes serio->lock, which is a sleeping spinlock_t on
PREEMPT_RT, and invokes the bound serio driver callback while holding
it.  Such a callback can continue into the input core; for example, an
AT keyboard reaches ps2_interrupt() -> atkbd_receive_byte() ->
input_event(), and input_event() takes input_dev->event_lock, which is
also a sleeping spinlock_t on PREEMPT_RT.  Therefore converting
serio->lock to a raw spinlock is not a safe driver-local fix.

Store completed RX byte/flag pairs in a small FIFO protected by a short
raw_spinlock_t critical section, and schedule the serio delivery into a
workqueue.  The workqueue drains events in order and calls
serio_interrupt() from task context.  GPIO sampling and protocol timing
remain in the hardirq handler, while only downstream serio delivery is
deferred.  ps2_gpio_close() waits for queued delivery after disabling
the IRQ so a port cannot unregister while the worker is running.

Fixes: 9ee0a0558819 ("Input: PS/2 gpio bit banging driver for serio bus")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/input/serio/ps2-gpio.c | 61 +++++++++++++++++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/drivers/input/serio/ps2-gpio.c b/drivers/input/serio/ps2-gpio.c
index eae491dda5b0..a8225615d5ba 100644
--- a/drivers/input/serio/ps2-gpio.c
+++ b/drivers/input/serio/ps2-gpio.c
@@ -7,6 +7,7 @@
 
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
+#include <linux/kfifo.h>
 #include <linux/module.h>
 #include <linux/serio.h>
 #include <linux/slab.h>
@@ -44,6 +45,13 @@
 
 #define PS2_CMD_RESEND		0xfe
 
+#define PS2_GPIO_RX_FIFO_SIZE	16
+
+struct ps2_gpio_rx_event {
+	unsigned char byte;
+	unsigned char flags;
+};
+
 /*
  * The PS2 protocol specifies a clock frequency between 10kHz and 16.7kHz,
  * therefore the maximal interrupt interval should be 100us and the minimum
@@ -81,6 +89,10 @@ struct ps2_gpio_data {
 	struct {
 		unsigned char cnt;
 		unsigned char byte;
+		raw_spinlock_t lock;
+		DECLARE_KFIFO(events, struct ps2_gpio_rx_event,
+			      PS2_GPIO_RX_FIFO_SIZE);
+		struct work_struct work;
 	} rx;
 	struct {
 		unsigned char cnt;
@@ -110,6 +122,7 @@ static void ps2_gpio_close(struct serio *serio)
 
 	flush_delayed_work(&drvdata->tx.work);
 	disable_irq(drvdata->irq);
+	cancel_work_sync(&drvdata->rx.work);
 }
 
 static int __ps2_gpio_write(struct serio *serio, unsigned char val)
@@ -159,6 +172,49 @@ static void ps2_gpio_tx_work_fn(struct work_struct *work)
 	gpiod_direction_input(drvdata->gpio_clk);
 }
 
+static void ps2_gpio_rx_work_fn(struct work_struct *work)
+{
+	struct ps2_gpio_data *drvdata = container_of(work,
+						     struct ps2_gpio_data,
+						     rx.work);
+	struct ps2_gpio_rx_event event;
+	unsigned long irqflags;
+	bool have_event;
+
+	do {
+		raw_spin_lock_irqsave(&drvdata->rx.lock, irqflags);
+		have_event = kfifo_get(&drvdata->rx.events, &event);
+		raw_spin_unlock_irqrestore(&drvdata->rx.lock, irqflags);
+
+		if (!have_event)
+			break;
+
+		serio_interrupt(drvdata->serio, event.byte, event.flags);
+	} while (have_event);
+}
+
+static void ps2_gpio_rx_queue(struct ps2_gpio_data *drvdata,
+			      unsigned char byte, unsigned int flags)
+{
+	struct ps2_gpio_rx_event event = {
+		.byte = byte,
+		.flags = flags,
+	};
+	unsigned long irqflags;
+	bool queued;
+
+	raw_spin_lock_irqsave(&drvdata->rx.lock, irqflags);
+	queued = kfifo_put(&drvdata->rx.events, event);
+	raw_spin_unlock_irqrestore(&drvdata->rx.lock, irqflags);
+
+	if (!queued) {
+		dev_err(drvdata->dev, "RX: event queue overflow\n");
+		return;
+	}
+
+	schedule_work(&drvdata->rx.work);
+}
+
 static irqreturn_t ps2_gpio_irq_rx(struct ps2_gpio_data *drvdata)
 {
 	unsigned char byte, cnt;
@@ -244,7 +300,7 @@ static irqreturn_t ps2_gpio_irq_rx(struct ps2_gpio_data *drvdata)
 				break;
 		}
 
-		serio_interrupt(drvdata->serio, byte, rxflags);
+		ps2_gpio_rx_queue(drvdata, byte, rxflags);
 		dev_dbg(drvdata->dev, "RX: sending byte 0x%x\n", byte);
 
 		cnt = byte = 0;
@@ -461,6 +517,9 @@ static int ps2_gpio_probe(struct platform_device *pdev)
 	drvdata->tx.cnt = 1;
 
 	INIT_DELAYED_WORK(&drvdata->tx.work, ps2_gpio_tx_work_fn);
+	raw_spin_lock_init(&drvdata->rx.lock);
+	INIT_KFIFO(drvdata->rx.events);
+	INIT_WORK(&drvdata->rx.work, ps2_gpio_rx_work_fn);
 	init_completion(&drvdata->tx.complete);
 	mutex_init(&drvdata->tx.mutex);
 
-- 
2.43.0

