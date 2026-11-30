Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054662;
	b=5iPs/nZSYN8aC2CDAjBwGra2SInYqNTfrcP/DvRAsoZPN/8VYUyIfrrjxAHhMVWGK6pP
	 bbzJh+sFpFML2f0mrVyuWHol/goBRmG3+1vaP+sdk5jYEo2xaYeFnSpi48de0wE1ef9+g
	 w4FqrJmwXttggk8PdYaBbasYyCf1WgTpkbY9uRAGW5dlr9Cu3ENtvcQhClzSnqEo25n1x
	 IT+B9JA71h3XIWeC1/GTWsT55+rPfVJ6HGqBG2PDEOJfSzUlmuin3/az1PWyuGM0DiZpj
	 s4FlANua0NLKWzABcdsfYtw4ROJNriwwfBS0znuzg1E5TehTC+xUnbX38XX+RiCq4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=x8KYxT5EQw/oj6Nd5fPyPFkGoWiQjPfcY3C7w+QDghY=;
	b=XtoTNFW7mK/bgZsLdbV7XftPDyf33AHFAmdtwHaYZKkc8VWLb2NpQflfT979OpRjUHg3
	 r2Zt/gX1rdYmcCQ8ynBe1CZvq85Z+XdoRpQEq+JTni8+jih0pi2DO9DNN45VaJeHCz7F+
	 UDufUwDl2EL9Sgg6+3+rjoj3TowMmQ8WlpyvpNwf/nGbz9fH8Gf2fxoENHxCauiqLKwpM
	 TCsl5ri3TDiXy7FXYaB+z2h6p/6miCTkydoCi+iC/80DTSaAT3qLkfpkZ3C2uFjiBZeYz
	 w1NkNETjHSgAsa226xy4yjcMfynrXhaYN7qZo/TTMbQ2Zq8XEOTmM37NeQNI2pfiwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=akdjMQGw;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D437606A338
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D437606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=akdjMQGw
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c515369b627so1188305566b.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 08:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054661; x=1796659461; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8KYxT5EQw/oj6Nd5fPyPFkGoWiQjPfcY3C7w+QDghY=;
        b=akdjMQGwsoT/xM12s7D7e6d+6BOtJU1dWmK8Lgp6giEjX6rNiTn7TKA1nV5T9v4Ry6
         LdIJWDB6aojiHtRPSt2rkwM+2j/bkYgYoz5x2jdieDWhMl+8+FdsT6a0ZQfJR41AszuS
         MJHaoBethz5xA4O1EhTOtPO0QiM3FlG3KkFpzdc/LhrWQnwKK/EDOtk3uNr/iUVjb8lZ
         WJq6EmPItXUxhcAIjTkhn6SjLWAGFKohPZOHylXYBLhWKNOOINL4LVyOMSSVZ3jm8lDL
         9IK2Dg5lmUASrNUJdiUe9t4t3bmKV8dNTFBtpFMTNzUsg+PtMo8REpcOvfuG8QgjBKSh
         u+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054661; x=1796659461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8KYxT5EQw/oj6Nd5fPyPFkGoWiQjPfcY3C7w+QDghY=;
        b=NzWlYuPq8trOoQzX4/6gdktrhaBFnUwVM4qYRu4amqQ2mAo2i2KzFY1cLH5T9r8Uve
         WDGpIpsWxJK9V13ywKu+fRO1uJOW/er5oA5QDezOZFubLEb8h1L0TVm9gL7m+iSzSJij
         2k9Ko14Lu8IZoASCEkIzjhFWnVg4r/Ok9VsLLqJWHGm1Kz+A2CwkkTWkF+6DLrq+tro+
         uyZ2k0EJs2JBhukyWElFxGPID7S0T2CmJzfSonu/vXZdCkdTdG90rNrLuBvesSaAUTeL
         JwiOR/TwW8vpAl5JN+zHaUpfoyEXrAZrb+WCfgmqoyLzSUPZJRD/bcKEhepKYmdZXwbL
         zqJg==
X-Forwarded-Encrypted: i=1; AL+hErG5hHfPk29jEFMHm9PVPjvaI1uZvgCuip/IrfqEhq5uLXnfwfIgQcuzobOq80L/IubsNs6z20+wWnUfOu0OOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9nRdRoKz14D/jkubXCvPaRBPaW8Xhf/lKN+medp/ETXqcQY3v5
	4RPpNig6SvHN1hZ63DWzccxpIFDMAwkUHCnZXYqeWsKVmMi/z3xyAgzT3FEhRIOYYNc/1EzUUTW
	8IYqztOw=
X-Gm-Gg: AZFdTZeW+003xkbpGrhCX97EK0T9FaAQLX7Jya/fRYxwmlCURPItHImrMtfIZPSwjzF
	lccYYVLzm8KPofgui+EtUMyMpX/7sm36XHse4oqTJOQEj0DkabClPzGC0z0n7bsSjSMei9BboGE
	P89sWv184ltFb8nnX7IdO49oly4k5N/5XlugUc0v26Q3Kem6qaSVkC7IWsQE9fAoUawfREuXxxU
	f3C2Brq916dL+l1lqOC6K126tFjElQoh/FmGtJeDk/9actnYDwrfV3PaBVHQfzl1Eyg53zxvxCR
	VoM4FraxP+CnNn8jWQ//HSWYKdHq9RVLgil1wC3AYKjQ+dY604nTXHKverJB60VklfONSkKLoNk
	ZT7Vw/7JUi8J2nMtKam6lyM+5kkaY3a8jWQb7gihTaUBc1vA6kJONoIF3zjPClVtEUQWctM/HB1
	/LkPxMiUPJYaAwp8WgD4yaD0pB4qPa/ZSv2xk7MkusS75GTos0POOO6LcxkBZKXgHVckCziq9dN
	fcfssM9ZAJ7cSmwH/2XCuC7jXByCqfxrd8fK++i5yvHowO25v/qktMQM5BaswHoL3Bv3Ci1JTms
	5rJ8WBRlG5KggLxij0EoUtGVAnNNI3BAfsCJkzvNXhoRSm+P2CIEY6cJET5ghNuSX2QCN7Q4MwV
	612JkVNK6fixfZgO00Q==
X-Received: by 2002:a17:907:a4cb:b0:c4c:ddd1:cffa with SMTP id a640c23a62f3a-c513ab48b7emr2575722966b.29.1796054660432;
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:03:59 +0000
Subject: [PATCH v3 1/4] usb: typec: tcpm/tcpci_maxim: fix invalid wait
 context
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-max77759-wait-v3-1-1ee9034dd228@linaro.org>
References: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
In-Reply-To: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Lockdep reports the following with CONFIG_PROVE_RAW_LOCK_NESTING=y:

    [ BUG: Invalid wait context ]
    swapper/0/0 is trying to lock:
    (&dev->power.lock){-...}-{3:3}, at: pm_wakeup_dev_event+0x38/0x80
    other info that might help us debug this:
    context-{2:2}
    locks held by swapper/0/0: 0, on CPU#0
    Call trace:
     _raw_spin_lock_irqsave+0x60/0x98
     pm_wakeup_dev_event+0x38/0x80
     max_tcpci_isr+0x2c/0x58 [tcpci_maxim]
     __handle_irq_event_percpu+0xc4/0x4d8
     handle_irq_event+0x4c/0x100
     handle_level_irq+0xe8/0x188

max_tcpci_isr() calls pm_wakeup_event(), which acquires two spinlocks
(spinlock_t): dev->power.lock and the lock of the device's wakeup
source. On PREEMPT_RT, spinlock_t turns into a sleeping lock. Since the
interrupt is requested with IRQF_ONESHOT, max_tcpci_isr() is never
force-threaded and runs in hard irq context even on PREEMPT_RT. Taking
a sleeping lock in hard irq context is invalid, triggering the lockdep
report above.

Move pm_wakeup_event() to the interrupt thread max_tcpci_irq() instead.
Drop max_tcpci_isr() altogether, since its chip->port check is already
duplicated in max_tcpci_irq(), and request the interrupt without a
primary handler.

Note: Moving pm_wakeup_event() to the interrupt thread doesn't allow
the system to suspend before the event is reported:
suspend_device_irqs() uses synchronize_irq() to wait for the interrupt
thread to finish, and pm_wakeup_pending() is checked after
suspend_device_irqs() returns. Once suspend_device_irqs() has armed the
wake interrupt, the interrupt core reports the wakeup itself and
doesn't call the driver's handlers.

Fixes: 6f413b559f86 ("usb: typec: tcpci_maxim: Chip level TCPC driver")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index a19f52515429..6e202171f57a 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -411,6 +411,8 @@ static irqreturn_t max_tcpci_irq(int irq, void *dev_id)
 	irqreturn_t irq_return = IRQ_HANDLED;
 	int ret;
 
+	pm_wakeup_event(chip->dev, PD_ACTIVITY_TIMEOUT_MS);
+
 	if (!chip->port)
 		return IRQ_HANDLED;
 
@@ -430,18 +432,6 @@ static irqreturn_t max_tcpci_irq(int irq, void *dev_id)
 	return irq_return;
 }
 
-static irqreturn_t max_tcpci_isr(int irq, void *dev_id)
-{
-	struct max_tcpci_chip *chip = dev_id;
-
-	pm_wakeup_event(chip->dev, PD_ACTIVITY_TIMEOUT_MS);
-
-	if (!chip->port)
-		return IRQ_HANDLED;
-
-	return IRQ_WAKE_THREAD;
-}
-
 static int max_tcpci_start_toggling(struct tcpci *tcpci, struct tcpci_data *tdata,
 				    enum typec_cc_status cc)
 {
@@ -538,7 +528,7 @@ static int max_tcpci_probe(struct i2c_client *client)
 
 	chip->port = tcpci_get_tcpm_port(chip->tcpci);
 
-	ret = devm_request_threaded_irq(&client->dev, client->irq, max_tcpci_isr, max_tcpci_irq,
+	ret = devm_request_threaded_irq(&client->dev, client->irq, NULL, max_tcpci_irq,
 					(IRQF_TRIGGER_LOW | IRQF_ONESHOT), dev_name(chip->dev),
 					chip);
 	if (ret < 0)

-- 
2.56.1.839.g22a8290db9-goog

