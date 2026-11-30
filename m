Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054665;
	b=T1ajBy3wYfLU05THyCbFcX/yEdrV95iPz2BqDU9lAJl/3adKpt0Vk+oNRhEGBQQTKaaC
	 Iimd3etCaovn8UKXcYP87Fagmy4cB7kjczazYp7iIPZ6RZracPtB5k3nLm9oRvQcSOSCN
	 tvNvFMcYlkwZWGtPYY+4v2lrxbt+i5GGdl1G3+MSo+mfwGLw2k11OxlWeC+TlSSm5QkwT
	 oAbTsFrW7UVr/bHkgqRx2PjOr+Rl0H/t8UrglwN7rZiKgYmZ08t9c/dJT00DmBiFYizA9
	 g5mVkz9Xn9HQ5622qMzUvW6mi23DlBy6tPJX+BtRN/WB9NGeD9wJ9uxqMhOfkLkN/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
	b=VHNHqedIjEdMChxrZwzuB+EIq+vCbq9SlS9UtJ+ibYd0yVJLzookqgSuzh25g75Sa8cF
	 2KTqBYjPx4NxTU2XPrjiD2uXVSAEGTH70MAITAHQrVqx7gK3VC2l8ydSflsrgaA/rDBJV
	 Cn1xryicVTbEPrVnTKjF7msu4QhrzNpv1FF/HdU8pFRjr1godJrHjBb5zTx3itrL0PnBp
	 9nTN4AX5Up5+YQtIpJ9o6fCL4MhNFNwI/NATyDDRJ5JAA8UJVi22MVG6HtMq3qEASE1F3
	 cjF03D3EcAN8En13h3k44v0BbZj//Q6IqYi8Wi9aYVx9xJANP+QgJ+H+072nYKt2hdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FZ51VXlW;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96CA606A33B
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96CA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FZ51VXlW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1632434966b.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 08:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054663; x=1796659463; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
        b=FZ51VXlWCCwkPQd8cF4kqxy89ioAhNClEf1pD1PjQSnMe1c2uLzEkw+k9ndrmzZ7Nt
         7QC4Ys+ZN4Z6Q59Zn8mlksfncKEvHt98ylIsZdnwjPOe9MnTTkoQqRLtZnE2pjklWJxw
         S3Kq85tZOnu9Xp6Pd77ujZw8bXKoI8vAtS6iIv7K87NddMzaxEWrYb9LiNPWloulicmb
         4gLW1KGiPCVRoBSbbS+HEn5yOesS3UBOVJoAJfOLEdEd17j2I61qYTeGCL5Pj5xsnRwM
         EWIWF3KLuB5HK3+dO7PD0z3tm4/IM/V/zQNmRCmXXX6xe9Hn6tvU5BcFgmB1iAMgpGnV
         0LqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054663; x=1796659463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
        b=bKj5inOSYVTnWHvOfsb17ayLvBNVpZucztZgfLZUt/I1OgGOPEp3PcAmhvHFYp8vdk
         STUg1M35ur7W7i4Vs+6TIsQyOYKNTqX8cxyzJCTtverAOJ+e3zLBiqxi+seBlei3yrGv
         jqaRUi+Xt2s+rTPAKfsRY6KFpo6REEPuLPeW7uo7zDJkCd+q7Sb/iQjiOSLVUssHF+rS
         UXZg5vzVjn9PSmpvT2lPwLTqPFaxS2HmXyB4xcgekBUVaaPlqvBBBdkUC1cFA3g5/E6T
         3kBSkZNRRDWhLjRmlKRAVFKapBGsXsYH0nzFou95yEdmD5jNbSGRDiQL5E8I4kFvNYbZ
         Xhmg==
X-Forwarded-Encrypted: i=1; AL+hErG2bT7yRVqAl/DDDrf1dVnnWDZzd/eoaz7wGTV0sfrFSKYbtPpRnbc4yFSZiAgUCupsmbesK1OFeaJp7fwVxA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8tjr+0+kvmivnvWWiCgqWXORCOKcJVH3Q/Ewvtckw/QmCne7XG
	PYj8vsI3caXtp5jXe1Vy4iIC/CQ6ZbHv/p90prWkm0UPDIJXhoJzV1gzBgB+oSMtf1K2S5YsBpv
	z0B2Bvag=
X-Gm-Gg: AZFdTZdtMSsTPV7ZC58d/b5r1lprb6rA1M44H/REgCnt51hW2bBRgjJ4sUuGW8ZIrMU
	Fv/NbDziwgK4xyv8ta9pg2lLSfd63KSk7/5/t8A+0yz0xqUnij+i8PmlU0vi0UTdGpgGJxQHAlz
	WkxTqGykv4cWmwaqyZz1OKtiDeLwwRy7A82n4WD/+Lwjyw5DvtDNkolVJoIwH1D1Ta08dxBzgnl
	aUDK/TmzQydHoox34mO5qE5PLBWGYqEYwJlKzSFpupRl2JiZa546shDjmSgC5YOWDKmxet4afMk
	xO2dJyDLiXmJhXjEBwk2oeTTXpNE7DN0nnmkJhajmAfc3ofZ7tm3LPScdnUg8mHFVsaMVnHIJtE
	hC+XoL+CBbL7apc+/rH+BPNPls1SjYJNnfklRUG7h/UpQrn28FzPjETvTPT7g8tZmYxuuwHCvEf
	8b0/VmZh31P1/PSpgvHARxPkXR7HnmjE21Y92NyaakPcjoY5jxStV6vW6UouSC3wDHVxkOi2pwq
	ui5yc6lrKVm2sUlFe4YjLZ8/StbUTdsJyTh/TOJ/WOmtG0wgRU32EWqwGMJrAfnGALovWtli0Nd
	SB0D/GaRXQ/g3QKW5tfmPTVOL2BMVTQDxu4RNr9GKzEDAW9nFBlToroboUg4WIBcVqv84kgmO7n
	/LFsIc6ARkulloXMBZA==
X-Received: by 2002:a17:906:b195:b0:c4d:4be1:4197 with SMTP id a640c23a62f3a-c513aabb595mr2016621866b.41.1796054662675;
        Mon, 30 Nov 2026 08:04:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:02 +0000
Subject: [PATCH v3 4/4] usb: typec: tcpm/tcpci_maxim: only complain about
 vbus when sourcing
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
Message-Id: <20261130-max77759-wait-v3-4-1ee9034dd228@linaro.org>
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

get_vbus_regulator_handle() logs a spurious "Failed to get vbus
regulator handle" error during probe and stores the ERR_PTR in
chip->vbus_reg even when sourcing VBUS is not requested.

During tcpci_register_port(), tcpm_init_vbus() calls set_vbus(false,
false) before the PMIC charger providing the vbus regulator has probed
(the charger's power supply waits for the TCPM power supply), or on
sink-only boards without a vbus regulator. Sink-only operation does not
need the vbus regulator, and max_tcpci_set_vbus() already ignores
regulator lookup failures when source is false.

Leave chip->vbus_reg untouched when regulator_get_exclusive() fails,
return the error from get_vbus_regulator_handle() silently, and log an
error in max_tcpci_set_vbus() only when sourcing is requested.

Fixes: 0c8935642cb0 ("usb: typec: tcpm/tcpci_maxim: deprecate WAR for setting charger mode")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 2e6a8906fb32..736d01694745 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -208,15 +208,16 @@ static void process_rx(struct max_tcpci_chip *chip, u16 status)
 
 static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 {
-	if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-		chip->vbus_reg = regulator_get_exclusive(chip->dev, "vbus");
-		if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-			dev_err(chip->dev,
-				"Failed to get vbus regulator handle\n");
-			return -ENODEV;
-		}
-	}
+	struct regulator *reg;
+
+	if (chip->vbus_reg)
+		return 0;
 
+	reg = regulator_get_exclusive(chip->dev, "vbus");
+	if (IS_ERR(reg))
+		return PTR_ERR(reg);
+
+	chip->vbus_reg = reg;
 	return 0;
 }
 
@@ -224,7 +225,7 @@ static void max_tcpci_put_vbus_regulator(void *data)
 {
 	struct max_tcpci_chip *chip = data;
 
-	if (!IS_ERR_OR_NULL(chip->vbus_reg))
+	if (chip->vbus_reg)
 		regulator_put(chip->vbus_reg);
 }
 
@@ -244,7 +245,12 @@ static int max_tcpci_set_vbus(struct tcpci *tcpci, struct tcpci_data *tdata, boo
 		 * Regulator is not necessary for sink only applications. Return
 		 * success in cases where sink mode is being modified.
 		 */
-		return source ? ret : 1;
+		if (!source)
+			return 1;
+
+		dev_err(chip->dev, "Failed to get vbus regulator: %pe\n",
+			ERR_PTR(ret));
+		return ret;
 	}
 
 	if (source) {

-- 
2.56.1.839.g22a8290db9-goog

