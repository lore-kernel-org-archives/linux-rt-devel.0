Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189288;
	b=jPuxEwNEvcWU0DNhu5tLW77gzScVrcnDqg9mkMJz3atCAQ9KcBfhe+0JI7Diq75vnqB4
	 DUB5xsq0X3wbw/6joomGFqhL/cxhCrAxdFETyiBmtAx3+IgaNNGCR31cR6Rmwlje13pVE
	 8C3CzwSqM8GAPvlPwYgetTXuTDgMHOJHauZ0k4weAZLMObKYlgPlRMman3zDhl1feewBM
	 PzqjaeOMymlxHF2rqRepEW6YQsE5M+bU87zGpPmy6KMsFY4w0Ez/umMmVc8kxraVUfjny
	 Oq35fWcAur1uNOMtpSBeTDwwKTWENtnq785kim9DeRm8ajq/aS5+6baxkqIyDntG+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189288;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W7dwlWxHKJKwp0btWdO9mic3xPHnb8hBHtDK53OFreY=;
	b=qDHmG5cPLXlnNoS/ksyuPqkFynduKjFSRu8X/mXDPVLKBazREtpItECzpypJK/nA8Hr7
	 aRxZ53J5OaSVfOxvRWdddpbcnbXfKiP2RKWK0Phyj4VemxGM+3rfBVsngLJ3HqB2poAjr
	 Tf75VdSO3NWDH6JFUcHvzosxHONMxXuAtKmxh4OzhGX0atZ9QCch0fNzhb9gnsmPL+EBk
	 ag6SqFX8iMqlUZKJ9BbOiXqpmPfxv+QC5kQdC8zRpKygGe3kBedYuJAZH+1BqfzAJilgB
	 RIKBaxHfb9As97TqPj61CI6TP0uH5LzbrbESUzc1PvQyK9fI8nxsudiWs9dVUT2ItbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=TVuKgYOr;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=LDsPNP9E;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA98606A695
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA98606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=TVuKgYOr;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=LDsPNP9E
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189273; bh=W7dwlWxHKJKwp0btWdO9mic
	3xPHnb8hBHtDK53OFreY=; b=TVuKgYOr54LbYL6wmv+wlFF17xnpqrRY5P1KkN2i0NSaENJ4nS
	Ci5AOzUtU/HycACFIPTCxBrJ5GOk8ScKOCDQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189273; bh=W7dwlWxHKJKwp0btWdO9mic
	3xPHnb8hBHtDK53OFreY=; b=LDsPNP9EwvI8BBw+qj1RHVaOwygTRa2RXEBXVIBXNutVcwR5jQ
	6WID8etlQDX7spF6JH8l0mwdJpQU+P9hTWhnxHpipYZid2IbDBzdwcL+WIf3ghR2WqOuXVXEmIB
	Yz/5gTa4qN60XghrqrBJrRxItMLqA9+e5lcTt1wDlWZTzS+6KDYIM6+UfdUblRPywr0hfjdFD47
	1ae0gAGPNK7W1IjicP7OILNtZr+wGj5FJTWi4Th84GFGh0xZWTvbh2joK56yycra89MpxPpGIwx
	QMxp5HOD0a4HeMJGQqsCAvt63z9CAIG87qQ1OpyUQKVdhU45RGVxxwdxNvIkXDvcZBQ==;
Message-Instance: m=1; h=sha256:/otphesE5ZtaPOe+N85aiaYV+8K/BS5maNoqH4ca
	zL8=:77ts2PXjA4qr1EAeguilWvYSKJETGYHqSUtyf8nDMnM=;
DKIM2-Signature: i=1; m=1; t=1797189273; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1pcy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,
	PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxt
	c0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5v
	cmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lv
	QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJv
	YmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5k
	ZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVu
	bi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJu
	ZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtl
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:moT71aXBgMulR9yUOiwhuGwn
	EmGTC8Qt/Bwb6u4w3DkXAfNuUTPVKpBZNChG4Fa8TP2l/Xr4j2HuQXJQ9+caBA==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAoeLkM=|v2-rsa-20261206:rsa-sha256:fZhtCGtL8kL9lFb8rhy83veA3+pT
	qagfSYz2ehHXUowiQjM5FRiQurpRhBobtsJ76yGGUQDb1Qo1QPIT1ZmQtS0xnZ+VDSgS7Vbp
	OQK04jV9U4Tn3d4WaMVLwJ3aKbWKjOdlKg5FJ3wELNS4kMB3yUwFr4Sg/bHny0WVGEESjZUB
	SQ2cunLrO6KGMdqZlhaEfcfBBCtZ2OIjX6zKnSWH1vVMmGtOB3QDDoUQPyeo9sT+QCJU3bL/
	wBwz3TOsLXGcYqGrgB+52TiDwuIXJ6uXNItiLdaiCos9EwFqPTvE6s2ryBoc5wwHGUdDDbeb
	yBrO/rH+psdksDslOMuffZxQlA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:24 +0300
Subject: [PATCH v3 13/16] net: ipa: add IPA v2.6L initialization sequence
 support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-qcom-ipa2-support-v3-13-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
In-Reply-To: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=7502;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=77ts2PXjA4qr1EAeguilWvYSKJETGYHqSUtyf8nDMnM=;
 b=WxoIeiHDPkAHDr6dxSq+lL+bJLSYhqSnh/i/Gkrt2AfLH5FvEpU1xzR+pbUENwRVZbXVX0TCl
 bLH+ubOIy16BI9hoItXgx/4zOiS/q741xZUEsTTOXN9GAzRKiiKMyYg
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x has no GSI, so the initialization sequence differs from v3.x
in several places:

- Hardware config: v2.x needs a software reset (COMP_SW_RESET) and the
  core clock enabled (COMP_CFG), instead of the v3.x TX/clock-on/
  compression/DCD sequence.  Also program the aggregation timer
  granularity (COUNTER_CFG), which is 0 after reset.

- DMA: use bam_init() instead of gsi_init(); there is no GSI to set up.

- Firmware: v2.x has no GSI firmware to load; skip the load, and treat
  the loader specification as IPA_LOADER_SKIP, so a modem-init or
  missing-property DT cannot leave the driver waiting for a load (or a
  Trust Zone firmware) that will never happen.

- SMP2P: v2.x uses plain IPA interrupts, so the SMP2P setup is skipped;
  the microcontroller panic notification is set up on its own (on panic,
  tell the uC to save state if the device is runtime-active), so the uC
  is still notified when the AP dies.

- Resource config: v2.x has no resource groups to configure.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_main.c     | 42 ++++++++++++++++++++++++++++----
 drivers/net/ipa/ipa_resource.c |  4 ++++
 drivers/net/ipa/ipa_smp2p.c    | 54 ++++++++++++++++++++++++++++++++++++++----
 3 files changed, 91 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 51487ae6210d..a29c416d901f 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -494,6 +494,28 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
  */
 static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 {
+	const struct reg *reg;
+
+	/* IPA v2.x requires a software reset and the core clock enabled */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		reg = ipa_reg(ipa, COMP_SW_RESET);
+		iowrite32(1, ipa->reg_virt + reg_offset(reg));
+		iowrite32(0, ipa->reg_virt + reg_offset(reg));
+
+		reg = ipa_reg(ipa, COMP_CFG);
+		iowrite32(1, ipa->reg_virt + reg_offset(reg));
+
+		ipa_hardware_config_bcr(ipa, data);
+
+		/* Program the aggregation timer granularity; it is 0
+		 * after reset, and the endpoint configuration assumes
+		 * IPA_AGGR_GRANULARITY.
+		 */
+		ipa_hardware_config_timing(ipa);
+
+		return;
+	}
+
 	ipa_hardware_config_bcr(ipa, data);
 	ipa_hardware_config_tx(ipa);
 	ipa_hardware_config_clkon(ipa);
@@ -513,7 +535,8 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 static void ipa_hardware_deconfig(struct ipa *ipa)
 {
 	/* Mostly we just leave things as we set them. */
-	ipa_hardware_dcd_deconfig(ipa);
+	if (ipa->version > IPA_VERSION_2_6L)
+		ipa_hardware_dcd_deconfig(ipa);
 }
 
 /**
@@ -814,7 +837,14 @@ static int ipa_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	loader = ipa_firmware_loader(dev);
+	/* IPA v2.x (BAM) has no GSI firmware to load; the loader
+	 * specification is irrelevant, so don't even look it up.
+	 */
+	if (IPA_HAS_GSI(data->version))
+		loader = ipa_firmware_loader(dev);
+	else
+		loader = IPA_LOADER_SKIP;
+
 	if (loader == IPA_LOADER_INVALID)
 		return -EINVAL;
 	if (loader == IPA_LOADER_DEFER)
@@ -864,8 +894,12 @@ static int ipa_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_mem_exit;
 
-	ret = gsi_init(&ipa->dma_subsys, pdev, ipa->version, data->endpoint_count,
-		       data->endpoint_data);
+	if (IPA_HAS_GSI(ipa->version))
+		ret = gsi_init(&ipa->dma_subsys, pdev, ipa->version,
+			       data->endpoint_count, data->endpoint_data);
+	else
+		ret = bam_init(&ipa->dma_subsys, pdev, ipa->version,
+			       data->endpoint_count, data->endpoint_data);
 	if (ret)
 		goto err_mem_exit;
 
diff --git a/drivers/net/ipa/ipa_resource.c b/drivers/net/ipa/ipa_resource.c
index 1b0c4695c32a..8ff5d63b4dce 100644
--- a/drivers/net/ipa/ipa_resource.c
+++ b/drivers/net/ipa/ipa_resource.c
@@ -164,6 +164,10 @@ int ipa_resource_config(struct ipa *ipa, const struct ipa_resource_data *data)
 {
 	u32 i;
 
+	/* IPA v2.x has no resource groups to configure */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return 0;
+
 	if (!ipa_resource_limits_valid(ipa, data))
 		return -EINVAL;
 
diff --git a/drivers/net/ipa/ipa_smp2p.c b/drivers/net/ipa/ipa_smp2p.c
index 331c00ad02c0..b0625baf983a 100644
--- a/drivers/net/ipa/ipa_smp2p.c
+++ b/drivers/net/ipa/ipa_smp2p.c
@@ -122,6 +122,22 @@ static int ipa_smp2p_panic_notifier(struct notifier_block *nb,
 
 	smp2p = container_of(nb, struct ipa_smp2p, panic_notifier);
 
+	/* SMP2P is not used on IPA v2.x; just tell the microcontroller
+	 * to save state, and only if the device is runtime-active (a
+	 * panic must not wake it up).  The check must be lockless: this
+	 * runs on the panic path with interrupts disabled, and taking
+	 * dev->power.lock (as pm_runtime_get_if_active() does) could
+	 * hang if a stopped CPU holds it, or violate atomic context
+	 * rules on PREEMPT_RT.  No reference is needed: no other CPU
+	 * runs to suspend the device in the meantime.
+	 */
+	if (smp2p->ipa->version <= IPA_VERSION_2_6L) {
+		if (pm_runtime_active(smp2p->ipa->dev))
+			ipa_uc_panic_notifier(smp2p->ipa);
+
+		return NOTIFY_DONE;
+	}
+
 	ipa_smp2p_notify(smp2p);
 
 	if (smp2p->power_on)
@@ -228,6 +244,28 @@ ipa_smp2p_init(struct ipa *ipa, struct platform_device *pdev, bool modem_init)
 	u32 valid_bit;
 	int ret;
 
+	/* IPA v2.x uses plain IPA interrupts instead of SMP2P; set up
+	 * just the microcontroller panic notification.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		smp2p = kzalloc_obj(*smp2p);
+		if (!smp2p)
+			return -ENOMEM;
+
+		smp2p->ipa = ipa;
+		mutex_init(&smp2p->mutex);
+		ipa->smp2p = smp2p;
+
+		ret = ipa_smp2p_panic_notifier_register(smp2p);
+		if (ret) {
+			ipa->smp2p = NULL;
+			mutex_destroy(&smp2p->mutex);
+			kfree(smp2p);
+		}
+
+		return ret;
+	}
+
 	valid_state = qcom_smem_state_get(dev, "ipa-clock-enabled-valid",
 					  &valid_bit);
 	if (IS_ERR(valid_state))
@@ -309,16 +347,22 @@ void ipa_smp2p_exit(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
+	if (!smp2p)
+		return;
+
 	if (smp2p->setup_ready_irq)
 		ipa_smp2p_irq_exit(smp2p, smp2p->setup_ready_irq);
 	ipa_smp2p_panic_notifier_unregister(smp2p);
-	ipa_smp2p_irq_exit(smp2p, smp2p->clock_query_irq);
+	if (smp2p->clock_query_irq)
+		ipa_smp2p_irq_exit(smp2p, smp2p->clock_query_irq);
 	/* We won't get notified any more; drop power reference (if any) */
 	ipa_smp2p_power_release(ipa);
 	ipa->smp2p = NULL;
 	mutex_destroy(&smp2p->mutex);
-	qcom_smem_state_put(smp2p->enabled_state);
-	qcom_smem_state_put(smp2p->valid_state);
+	if (smp2p->enabled_state)
+		qcom_smem_state_put(smp2p->enabled_state);
+	if (smp2p->valid_state)
+		qcom_smem_state_put(smp2p->valid_state);
 	kfree(smp2p);
 }
 
@@ -326,7 +370,7 @@ void ipa_smp2p_irq_disable_setup(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
-	if (!smp2p->setup_ready_irq)
+	if (!smp2p || !smp2p->setup_ready_irq)
 		return;
 
 	mutex_lock(&smp2p->mutex);
@@ -345,7 +389,7 @@ void ipa_smp2p_notify_reset(struct ipa *ipa)
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 	u32 mask;
 
-	if (!smp2p->notified)
+	if (!smp2p || !smp2p->notified)
 		return;
 
 	ipa_smp2p_power_release(ipa);

-- 
2.56.1

