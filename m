Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054663;
	b=uuDHTZLNb+ik6YjyoNUMEpxPG3j4jMeyz29CpucT42N2Ua/L3u6AY9NEafXRwSt+8UMd
	 Ydbi8RZr9cTsXr9M+dau7CklcMYn8fs49u1dVA3zc0S3T2HzNAcq+Cn34YRDmijxglAy+
	 ULkueMgadW6e7kw3JtY98jYdk+elnIdsZ4sFR+zRYxbUcaw6A9jaHnuBfqfby6b3aFg5X
	 R7uKd7gCIbDrVijEoD8RuDNqoxYwgIncvdi3uP7HpPiZ/gFlqOqcZWD2rWn7SxxkQ/DHK
	 87V1BCpS+Uj/SSrMCymFIZPnfPfWCnaVx0s5RCrCjUmyp1XXmes5fW99UiWZx53vjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
	b=oRFimXT1tkiwqJQmJVfl7hMyI2PKEf71haU+7imcU3zT9/LTz0GTLlgtTW1vBfg3qrdM
	 w4SN5PAoOxeMq4UnbUTw7BpehNG98sJOQLnuokNbDqT8+gRSKLFFdvF1pIbEpA+/cMUm2
	 HQowNY3eqK46kLLvbZqs+w4RyXDk7Fu6R5D/ixN3UVCdA5rGhLKyTG0Qp6s3Mw8LsK933
	 84eFsjzmz5f+TSxZHsM/sfsEpukU2x4lk8r2epbk6UFpiN+uYzQfsWR8Ma8mhbscc8ylZ
	 F1Wf+QS50hd3TRR4EfjpoGbX/c6GCyNaf+p3KiAybqoJMMb6/bk2swdbPrrv9TW47fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PjsM2WZZ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1349B606A33F
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1349B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PjsM2WZZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51a14bd405so724989466b.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 08:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054661; x=1796659461; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
        b=PjsM2WZZflX4Y41MXi2ZLDXGGVSFXI2MKfzwOwuOHG2ioQ9R/XejurUcShivuq2AB/
         CHnTGjos769Bk/D5NwkP/0+JCjBdbHx9dpD+LGQc8iz2KkNMduj62Bp2EplrwnCDR+tU
         ZhvJmx4voCeh2ELmO8khUzFOuLGypRG6dIAbBgwDlGIW45jXomgi7ou66qAuhUyrX+Ka
         ml4/j1RUqbkxm57JpdxG8kv3F3+JobwoI9Hp32u0Dki9l4MdDhJn30lnpZ7NwYWD0WYj
         zFpeu1BZfqtYjSJiOA/4nmI1fN5xh+17SJUFcrhP+9q5NTK/aMTtJ+3iakBDEnQln6Tr
         TAxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054661; x=1796659461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
        b=JrEvA3DtjS7s114BMGyKsR9PI/kk/7j5/+CZfHgxyPnIuj0h3wZ/mE8axZ4Sg7UFgz
         gtchcW1RhxTySFCwVSXUdzZ1LNNjePLrepyWqpuj8+2fjbdR8bUs92XBR0rLNK9TA/yB
         icNWG4c6hHMLIDV2WloO+qSt8Xa06A3BF/lAadgG+xpwDyAU2xI6xrMvBfv7FHkDFKbR
         ed2dxy7UUeDOhel8aVS9uarmS+cH+Wb+r0FLRz0+POhqYVN5A9ngMMhoeyp2BMB4lE+Z
         rec6318X4QyPcljxQRWk84M09uKziMR2lndOYrg+bpFf+c5lS8q+7PXaXzA2kToGUIyB
         7pLA==
X-Forwarded-Encrypted: i=1; AL+hErHZArKyj0cJ4+iimV/WLEReap+XMqHtmN3Ll9jaAUbL3eFXGcFu4blEnCFuExLSeuiQW4kqnHiRooTXM2Y8+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9RIp70KuXxHN5U5QjCb17bX3hBz7h/TG4WM+/vqkDOu4fz3QjF
	Xo0S80on9chfl1zcI38iZBL6JTvHt2Z8F/awT4fwR/+ap2WKIr1Nig3S3k8ewZwKz6zhBVK/Gth
	/XjmF7XY=
X-Gm-Gg: AZFdTZca5JfCTyMm/DopocKo8M66uKTcbCUfCX7C0V3lnLAwBiYFiJH1mu1cik9YVUX
	pQ4euiYMtBgr2nzslce7DiWL+8uFqhrF4K2rnIW1bjPbbqgT+Of76zFBIdjcx/RrA54hXNNwMUs
	NF+YrRSKnfpDK/EFXW8LE2JuPB0SvxiFNKA/BDKlSbfU12Pk16xxySGo8Zqyvah1KbaXLWI9V1R
	1el0Qf3R8+59Sn1BF7gKcwp4EuugsOeThycQca/mosV3O4M4fs8NG4Jt7voRGH3cEOXjANxLv2n
	fuLPAzUSkkCSwq3aa8XzDvMt0kaxhsyh1ixJy/PW5pCJ/Z40Ej+3jsUaJkAXxPy3QUrM4cUswQp
	rPCsjvX7ll3tmx3ZzlrjroUKlm67EajhV5OmBT9F64e4ihYs8TQ4A1AU4+Ze+pMs9zgOZSc7t8l
	5r+TAvbosMqP2oq5f45M3z2g6XlE8Edn941IvC3OnUF2wseFnoC3eBSMo08wRPpI1zKUEmlp0xx
	NVwWU+Cipc/L9SJ1ZzNkK56sVu9mI5KD9/8oh0CcinW4CFQRFR/S0GlypWsQHl7kt9ORvcEzFO9
	abfzPU8wi5JVjRAl0k7Zm9ztRBlvEU//83AFGr1iKwtK3flBIyoaYAFyqeB9nBqzZ5iOa4SmEwL
	v9dZbVpDAeNCOkz6OOQ==
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id a640c23a62f3a-c518f06aa3dmr1704720666b.25.1796054661131;
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:00 +0000
Subject: [PATCH v3 2/4] usb: typec: tcpm/tcpci_maxim: init wakeup before
 irq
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
Message-Id: <20261130-max77759-wait-v3-2-1ee9034dd228@linaro.org>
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

max_tcpci_probe() requests the TCPC interrupt before it initialises
the wakeup source of the device. Since the interrupt is level
triggered, an already asserted alert can trigger the interrupt handler
before devm_device_init_wakeup() is called. Its pm_wakeup_event() does
nothing while the device has no wakeup source, so the wakeup event of
such an early interrupt is not recorded, meaning the system is then not
prevented from suspending for PD_ACTIVITY_TIMEOUT_MS while handling
that alert.

When the driver unbinds, devres works in reverse order and in this case
removes the wakeup source before it frees the interrupt, which leaves a
similar window.

Call devm_device_init_wakeup() before devm_request_threaded_irq(), so
that the wakeup source exists for as long as the interrupt handler can
run.

Fixes: 6f413b559f86 ("usb: typec: tcpci_maxim: Chip level TCPC driver")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 6e202171f57a..2bb306b6b1f9 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -528,16 +528,16 @@ static int max_tcpci_probe(struct i2c_client *client)
 
 	chip->port = tcpci_get_tcpm_port(chip->tcpci);
 
+	ret = devm_device_init_wakeup(chip->dev);
+	if (ret)
+		return dev_err_probe(chip->dev, ret, "Failed to init wakeup\n");
+
 	ret = devm_request_threaded_irq(&client->dev, client->irq, NULL, max_tcpci_irq,
 					(IRQF_TRIGGER_LOW | IRQF_ONESHOT), dev_name(chip->dev),
 					chip);
 	if (ret < 0)
 		return ret;
 
-	ret = devm_device_init_wakeup(chip->dev);
-	if (ret)
-		return dev_err_probe(chip->dev, ret, "Failed to init wakeup\n");
-
 	return 0;
 }
 

-- 
2.56.1.839.g22a8290db9-goog

