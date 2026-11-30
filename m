Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054664;
	b=2SCfmxRDGkMP8CXOSCKqiRYdBUht7c2Ik739t9S9qcIJlbpjbvvAdfPYvwBSeBZRRRX0
	 lHBx4wlbGpIXRcduqEFZLKJQoj5DUa8FqTbYhZKQywS7j62nZyySbORbqcCbbsfwMTq1f
	 Rd+xLwLVdFX/f6/oxRgHxzKjp+PiTWqM5uhu95wAF3uMRWBt6d+NyjO78/3/AxXOO6SfJ
	 W73pWs7HJgkzUd0e9BZIBOsjKyChS4zpZ2pM+hX0aa1rq50TmzEuB5imFZrnOkKi4PejU
	 BRapmd4jGTm5+nT1bIPjn7s/nSMUJA+snwOSLAICz8kTFjE84TrV3y33iqJb9lw2x9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Em498X8Ln+/gg1fmhlUC02tvbsmO+oCEpmZbie3QPac=;
	b=1dfG6GrjUoXCOw2rInICKGmtTauhksv6rj6QcdAY79BhYt8z7Ery4SyXPaX6RwHK9s7s
	 TqzAo/tg2qZajoWLaWD5R8GosDKcPaP96wjtQ6zT1nhlysTiiJKs6Bf0Dkgu9G1PKUZo1
	 HFdmC+LntZdMBNu/WxGUnHvTFZ5xSwaCkuZS5tHReXIK1XQE1bBXY8UHwngWumDLR77p5
	 rIWnlZiyoVUJXPzJrZiiJ5wZOmWAMOH1nSdkTmP0jDz/e4oHjF31+StHg28AmjspyYHun
	 iz34uojSsd9f2b2pBdD7cUtg+gj207SKr2DcmlbpzPFC8Qhr8oAa2BGtOn0XkHPZZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AEWcqbk+;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412E4606A33B
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412E4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AEWcqbk+
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso1601351066b.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 08:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054663; x=1796659463; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Em498X8Ln+/gg1fmhlUC02tvbsmO+oCEpmZbie3QPac=;
        b=AEWcqbk+FqOwF0u4RbvGjly+RaK1yUz0pg9xkiZuvwjgwWkO50SapJGsiJbCmJ7GpO
         P/N5JUMHZZX1x3mtfLGsYT1NeV+4M3XUgh19WNc/aOAbSdjNvUB2lDyYKwIkmm+GVCH1
         rKwhcpqMeV2pB76SonD1nQC9KXBjd0lDpl1A3INt6BE12CsYVsiSi8liFRdm+Hdq/Mqh
         3JxWh4AAspadM4HxR7Cd0P+HRIM+SNc0P6K5muFd7Ey601VNZf7v0mOyC/jUkdHzAh8S
         fjT0pDOPi5U8yi4iJKzMuvuS8ZHYBAGHEZPoMfvXbuDk13RMMDgTY2BiXT/6RXlZc3PO
         tdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054663; x=1796659463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Em498X8Ln+/gg1fmhlUC02tvbsmO+oCEpmZbie3QPac=;
        b=oEL5tcJTAT03H25aGX70sfCKL1IfXJWfZ5Eo+dpvDzsHiqh0zqYqBuk8DtRijZnHoK
         xeGBC3LBfLp+aB8KS51VZmg42BTuOiBDlHGypLyJF+m7PbXJW4iFZvBu6RukqE7OolnX
         5ZEvU/lCKRx+mQbaO8wBQDHezWoqRDPN3bgggeZvZ4FKMF7n6x+D/v2VdCgJQH5cgPTZ
         sp2rnnDJKT2ZfpPSdeIt+EsoDFjE7S185Gb+2NboJRk265qw7ja6be2PtMTjCATfSFt9
         LZK5mZoARQ0yVVyATItI3AlL3QlI1t3nTEZzK8q93F6IJcARcWuX1PenujE7AAwjN/q7
         wUFw==
X-Forwarded-Encrypted: i=1; AL+hErHWihvzvuCas2HKUL4/xaYZReG8/VuwlM8fe913M0YTGXF9waIQS6potR/vCCD3LUAcP8JCNS1d7fImHk5pdw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/KKJUMeoHsLZ0JArImDBoZw+AaR60cWNuHc4mDbFThjku9rCmU
	gIUKviJbZJSQPwlFgX0IXbbnp63VPvexXmXp0Swcy/vcAv5PWgnm5AG37rbDBxhhCuNEGOrue8i
	K6I1I2eA=
X-Gm-Gg: AZFdTZd/OtcOaivvcovqTU5bD9+zpHA/Aeud8qx6ciKGlUda4Pc/q4K50b8a+IxGF/4
	Ppdz7QKOHRO/4AI4DGFi0hmqYWW1ExZtDqXdGaR1iJTJh0DqJIcWLb3issOIIeNTDOUmXQCPDh/
	PEQGRr2W7jj6PhsvS5Q+iMYuBHsrPEK0KQQZb18E6MR+mkgtecuCrI66Qefxpovl5KU0Bzfc8HC
	bl5hwVgUqHLXZNwLIVaQDk5eYwGx7KezptyZMtzdjfoiIM11+kFUqX6OR4X56dAaTPAtf9R60bS
	+xjxOwNtfRKmNuWIriSc4A7uPPRxY69LD7IcRIA9pbc5qNPX2CYu3SAnYsMo07oC5gCrU++eqRt
	UIQMybIVQoxaGoaj2/7Z9KRdHVOnT4BEBFcVnQMH4sJk/ew9Uq80is2cotMRWGmOwE0v+k7QpXa
	S94V3vRzF5pcU1VstoSeY6GoWjJ3BwaGA7dOs75DOl6WjfYH4RWhW7xGkU9fi09hlblCxxYAB0N
	4HcH/YkyMjpkz8CX5IhZOl7h8QZxY0gkHvs2Jxjy5zc/YDD/r5lnbAtEvSgW6gdYmDY+p1/OTcN
	p8/OFXW3uNwm38rvA+kfqsvH8PPafSpEGpesNFxf8Z9xviHOozCIB3V0HS4sP+Bq1zc+M8OC2nq
	lnr2xb9/o6WrsOy5RPA==
X-Received: by 2002:a17:907:3f20:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c51d34ed7ecmr931296966b.39.1796054661841;
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:01 +0000
Subject: [PATCH v3 3/4] usb: typec: tcpm/tcpci_maxim: fix vbus regulator
 UAF on unbind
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
Message-Id: <20261130-max77759-wait-v3-3-1ee9034dd228@linaro.org>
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

Unbinding the tcpci_maxim driver triggers a use-after-free in
regulator_disable() if the driver has acquired the vbus regulator:

    Unable to handle kernel paging request at virtual address
    006b6b6b6b6b6bb7
    pc : regulator_lock_recursive+0x20/0x218
    lr : regulator_lock_dependent+0x198/0x2c0
    Call trace:
     regulator_lock_recursive+0x20/0x218 (P)
     regulator_lock_dependent+0x198/0x2c0
     regulator_disable+0x4c/0x100
     max_tcpci_set_vbus+0x70/0x108 [tcpci_maxim]
     tcpci_set_vbus+0x44/0x100 [tcpci]
     tcpm_reset_port+0x13c/0x288 [tcpm]
     tcpm_unregister_port+0x70/0x120 [tcpm]
     tcpci_unregister_port+0x24/0x68 [tcpci]
     max_tcpci_unregister_tcpci_port+0x18/0x30 [tcpci_maxim]
     devm_action_release+0x1c/0x30

max_tcpci_set_vbus() obtains chip->vbus_reg lazily via
devm_regulator_get_exclusive(). When the regulator is acquired after
max_tcpci_probe() has queued max_tcpci_unregister_tcpci_port() with
devm_add_action_or_reset(), devres releases resources in reverse order
and frees the regulator handle before max_tcpci_unregister_tcpci_port()
unregisters the port and max_tcpci_set_vbus() accesses chip->vbus_reg.

Switch to regulator_get_exclusive() and register a devres cleanup action
for regulator_put() before tcpci_register_port(), so the port is
unregistered and tcpm_reset_port() disables VBUS before the regulator
handle is released.

Fixes: 0c8935642cb0 ("usb: typec: tcpm/tcpci_maxim: deprecate WAR for setting charger mode")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 2bb306b6b1f9..2e6a8906fb32 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -209,8 +209,7 @@ static void process_rx(struct max_tcpci_chip *chip, u16 status)
 static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 {
 	if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-		chip->vbus_reg = devm_regulator_get_exclusive(chip->dev,
-							      "vbus");
+		chip->vbus_reg = regulator_get_exclusive(chip->dev, "vbus");
 		if (IS_ERR_OR_NULL(chip->vbus_reg)) {
 			dev_err(chip->dev,
 				"Failed to get vbus regulator handle\n");
@@ -221,6 +220,14 @@ static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 	return 0;
 }
 
+static void max_tcpci_put_vbus_regulator(void *data)
+{
+	struct max_tcpci_chip *chip = data;
+
+	if (!IS_ERR_OR_NULL(chip->vbus_reg))
+		regulator_put(chip->vbus_reg);
+}
+
 static int max_tcpci_set_vbus(struct tcpci *tcpci, struct tcpci_data *tdata, bool source, bool sink)
 {
 	struct max_tcpci_chip *chip = tdata_to_max_tcpci(tdata);
@@ -514,6 +521,11 @@ static int max_tcpci_probe(struct i2c_client *client)
 	chip->data.cable_comm_capable = true;
 	chip->data.attempt_vconn_swap_discovery = max_tcpci_attempt_vconn_swap_discovery;
 
+	ret = devm_add_action_or_reset(&client->dev,
+				       max_tcpci_put_vbus_regulator, chip);
+	if (ret)
+		return ret;
+
 	max_tcpci_init_regs(chip);
 	chip->tcpci = tcpci_register_port(chip->dev, &chip->data);
 	if (IS_ERR(chip->tcpci))

-- 
2.56.1.839.g22a8290db9-goog

