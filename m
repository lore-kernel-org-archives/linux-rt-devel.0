Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950616;
	b=NdHXN1JVfRfjhua9fsspw2P95sO+TtHe58mdrUpGhMbjhpRlBs6FLfxImlMsY2H2A67N
	 +gnrYio6cdyri8zV8x+KT8TltcAXNoEnQ/gD3frJ06WfC31FwLH4yi856XBA5EyEyp/C9
	 3AO06Twrk7a1CZKNRgoVXuipj0yZaVklAPiBLVfEjW+zvrJErmKhpGbmIk8B0rk1H1q+z
	 gdwZk9X7b8D8feDJv9eWrMM7pGODa6stY1GWfeoZE0EKb2l5ZgrSVNYwTN6VVvSKGvazS
	 1JDQJ2IQV9+L5v+Rm0UZCvrtnKs9hQhs96ZI3mXzxb9t/yvkWMYmBreAYtC7FCSH6Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950616;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8v1u9gHhca0jVzDrHAmUp4+3MZk626gEh1nOF30UPSo=;
	b=dUrxdyM6RS41Lf5UpSIQ6dijFbDVucNAHdU4iyRXpgt60LgwYJ/cXbX6BIH/n9bTcXc/
	 NBsJabqNgKme44kPjMjFWHtuhNJClCauB8rtlITBJHpm6Im2ipe1NrcWw84gYKcuxLckW
	 /j8fDATf4DRTb499rC7cePRDjXfLBUchFoL7u5cel0MmYm6+yDFivGRWFKCSKIRXvWpfh
	 TD5/9I/zDqdOgWi7IptpsgMeDECNIffP3hVxA5tS0mvbA6ByzB6ZAzJ+Rxo5fTnyINYA2
	 SCvv6cJf0YtRFWIwB9/fKrds8i5OYYptI48UjdW7mW8hyFS5yLduej1zwg2k5uyBVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=1aybIANz;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=XnsAx9ej;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2D7606A68B
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2D7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=1aybIANz;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=XnsAx9ej
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950614; bh=8v1u9gHhca0jVzDrHAmUp4+
	3MZk626gEh1nOF30UPSo=; b=1aybIANzdJI1mgLpqLOf+NWx7+OIDzdhvBl6M9qW0znVkIycY5
	IK2P2Z4iXLqySlL3VTQ+n+dcNDHw7Jvc9BCw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950614; bh=8v1u9gHhca0jVzDrHAmUp4+
	3MZk626gEh1nOF30UPSo=; b=XnsAx9ejeB0usCShi83JfPuNJ/ECRgpXthdZ1Dyt7HKvL7R6C+
	ziUIapZsxeHnPK7r8hk7RqElI4GvPYQ6xjLOUfByRPZL5AdahdC3T0WWUUTCfBLzEwNUyV+7KdD
	qtHRkv4dQxWRU3DdCdx5BSNhhSBzgZl80oHKQnkmxVcHL0WjAyWrVkJtJxEPTOiNIMqt7Kph3vm
	aRXagIg6hKETOAmNXrqJ0PCyISfqdm0VP+/esGWdpy/ZW6hCBw7d+2VuSPGxMI4l3s+2GbOrL6N
	LYDoDgxqYPnXHEUaa9mZq/n7gtmOT5GlhFoYsQW134qpTlyUnpDBiQD+HttI3dkYTdQ==;
Message-Instance: m=1; h=sha256:zEQUmtc3cNQOgCb62FClBzCkvnJrKrKVn8lWsror
	BBA=:JZvQZstRPpUrX1q2eQ8930IoWnXmK6RIpuLGBWtQ0AM=;
DKIM2-Signature: i=1; m=1; t=1797950614; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:uv5liZZtVu+Gop6twoChAIQM
	jYHnbeK3Z0x80B0QR+yd3SOaZEaXoGNipofo2cWEEiA6nFTVipyb9WdjTlgjDw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABQjMkU=|v2-rsa-20261206:rsa-sha256:MocqOinX16NB6IICxVQVBOK/Fa1/
	LcVFH79A40ZRxBoBaME9nTuG3alo++Xq3Z4N5I/OI9AmsApRSyxE8RRSVtJPfPgCGD4mBTlp
	XdBy82m4EHB7/kY6DvPjuFO6Hl2GyCUpAcZIuAr++AdHYslJo7zMcclTVCuKXVedIOIeqtVG
	YD+xPmJsO6xqdjDc3OrYev0zzF8rXAaVGyScDhfsplwBaT92ZrjYrWU1baDzutk1Lj5OBPWe
	btlhrpuJpA0rjobOYWSVzB+YXjT/1QNNGfMTd26jBrtmAiHEftPgiiHBeOiXghgQHa97kbry
	GuyvCIxDiIAOTDFuTWjfNXOR7Q==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:27 +0300
Subject: [PATCH v4 13/16] net: ipa: add IPA v2.6L initialization sequence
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
Message-Id: <20261222-qcom-ipa2-support-v4-13-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
In-Reply-To: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=8006;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=JZvQZstRPpUrX1q2eQ8930IoWnXmK6RIpuLGBWtQ0AM=;
 b=iAqVanO8kwRLtslX6WXSqIwoGNZEz9grE0axuFBt/7C/sAvKyKlsGDJS5qT+aO3BX3Bqr2iwn
 TcpAjkzxU15CUsdqeTljxOWYw18opK1qSCU8ADKBEM//Ws3olxADxzB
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
  is still notified when the AP dies.  While here, make ipa_smp2p_exit(),
  ipa_smp2p_irq_disable_setup() and ipa_smp2p_notify_reset() tolerate a
  NULL ipa->smp2p: ipa_smp2p_init() leaves it NULL on its error paths,
  and the helpers dereferenced it unconditionally before.

- Resource config: v2.x has no resource groups to configure.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_main.c     | 43 ++++++++++++++++++++++++++++---
 drivers/net/ipa/ipa_resource.c |  4 +++
 drivers/net/ipa/ipa_smp2p.c    | 58 ++++++++++++++++++++++++++++++++++++++----
 3 files changed, 96 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 51487ae6210d..bc48970d05d2 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -494,6 +494,29 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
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
+		iowrite32(reg_bit(reg, COMP_CFG_ENABLE),
+			  ipa->reg_virt + reg_offset(reg));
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
@@ -513,7 +536,8 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 static void ipa_hardware_deconfig(struct ipa *ipa)
 {
 	/* Mostly we just leave things as we set them. */
-	ipa_hardware_dcd_deconfig(ipa);
+	if (ipa->version > IPA_VERSION_2_6L)
+		ipa_hardware_dcd_deconfig(ipa);
 }
 
 /**
@@ -814,7 +838,14 @@ static int ipa_probe(struct platform_device *pdev)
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
@@ -864,8 +895,12 @@ static int ipa_probe(struct platform_device *pdev)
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
index 331c00ad02c0..533e148b3d84 100644
--- a/drivers/net/ipa/ipa_smp2p.c
+++ b/drivers/net/ipa/ipa_smp2p.c
@@ -122,6 +122,26 @@ static int ipa_smp2p_panic_notifier(struct notifier_block *nb,
 
 	smp2p = container_of(nb, struct ipa_smp2p, panic_notifier);
 
+	/* SMP2P is not used on IPA v2.x; just tell the microcontroller
+	 * to save state, and only if the device is runtime-active (a
+	 * panic must not wake it up).  pm_runtime_active() is also true
+	 * while runtime PM is disabled - e.g. in the system-suspend
+	 * window, with the clocks gated - so pm_runtime_enabled() is
+	 * required too.  The checks must be lockless: this runs on the
+	 * panic path with interrupts disabled, and taking dev->power.lock
+	 * (as pm_runtime_get_if_active() does) could hang if a stopped CPU
+	 * holds it, or violate atomic context rules on PREEMPT_RT.  No
+	 * reference is needed: no other CPU runs to suspend the device in
+	 * the meantime.
+	 */
+	if (smp2p->ipa->version <= IPA_VERSION_2_6L) {
+		if (pm_runtime_enabled(smp2p->ipa->dev) &&
+		    pm_runtime_active(smp2p->ipa->dev))
+			ipa_uc_panic_notifier(smp2p->ipa);
+
+		return NOTIFY_DONE;
+	}
+
 	ipa_smp2p_notify(smp2p);
 
 	if (smp2p->power_on)
@@ -228,6 +248,28 @@ ipa_smp2p_init(struct ipa *ipa, struct platform_device *pdev, bool modem_init)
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
@@ -309,16 +351,22 @@ void ipa_smp2p_exit(struct ipa *ipa)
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
 
@@ -326,7 +374,7 @@ void ipa_smp2p_irq_disable_setup(struct ipa *ipa)
 {
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 
-	if (!smp2p->setup_ready_irq)
+	if (!smp2p || !smp2p->setup_ready_irq)
 		return;
 
 	mutex_lock(&smp2p->mutex);
@@ -345,7 +393,7 @@ void ipa_smp2p_notify_reset(struct ipa *ipa)
 	struct ipa_smp2p *smp2p = ipa->smp2p;
 	u32 mask;
 
-	if (!smp2p->notified)
+	if (!smp2p || !smp2p->notified)
 		return;
 
 	ipa_smp2p_power_release(ipa);

-- 
2.98.0

