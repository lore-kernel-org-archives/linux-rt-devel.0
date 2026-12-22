Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950611;
	b=QN1AT+D96Ltwl75qZjeO7bjxUo7ofilgb7KH2S7+/hkNV8e13WCk9VSVW52lg1QpAA7M
	 6JGRiVCqELcgzSvmaP23xva4VFdibUTrqL/Ys61iP5jORmT/ZAhnYNzOxNJlyUz+y8ErF
	 uOn9dphpxq906B+0kruYV5RWaWmDHVlsFLtdKx41AYto920Cy8J+DZAnPkgxNYXcudRwb
	 ME0mEw1aLMan9GHBSpiu9yktEL2MDIWLbbojdEGpx2T9em9gwLZ6om+jItgrLeb5U2ioS
	 2tNQ6N+OKCoAP6C0e+RqKgMETlY6w4znUsekmWccDHDs8i15cHgj2sPiiKRpbT9Ky7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5z7kyDWVKHrmtGgsAbeXtJ92R4POZYa+Gfeih9Cg0eg=;
	b=jlBlghjXuS0gaETSXaT8Gsm1OMWesNxJsNE5IqCzITAEwh687ouralG0zOyrEiXCZJaK
	 Kb+zCVRJ1Lbq074cvKGyQk9sFy3C+VU88A4Eu5nWGJef87X+kZaSzGZnsuINzZdLl94Of
	 s0d8IUM6/W+MBm5yQuC8vMilvK6xf03/qP9fjmdTPvnZ5GxUCAAcKeG83CMGmZVQ1pECT
	 rFPVB9Mwy5iNko6hEArNul2aL3EI7eFV+4nDXLP/YLY0eVfCSbiCgl7SPvtdRGXwnLLFq
	 eupf+SPxYwHm6XhanUJBxPiBvYFQ1nK+t10Qejbjc92F9oljJMhxV0o8B+P+lQMLhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Wp5cC5hg;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=G9BZ4BqR;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12A9606A699
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12A9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Wp5cC5hg;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=G9BZ4BqR
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950603; bh=5z7kyDWVKHrmtGgsAbeXtJ9
	2R4POZYa+Gfeih9Cg0eg=; b=Wp5cC5hgvPxxt1nU8wDVhiQQslhkqAA11d4QBgkDvdJnz646a5
	uYYLvcBizAHyatQ5kZ9e/7HK1b36QSRqzwCw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950603; bh=5z7kyDWVKHrmtGgsAbeXtJ9
	2R4POZYa+Gfeih9Cg0eg=; b=G9BZ4BqRjkCVS0ZK26JjofOnHF0ZXgGEnYUsn9UvsBitm4R/I3
	DJst++X1ekG30cemvEpucDsoWQF4q6CO3AddPfL1i1kVCIIEmOT2SXlgi/TFK4fkO3OkihLs8IC
	EBF23xZKICdw57/GlasWaPYXVacNgvMSo9+ljs8/FgZqSZLyBxS6XZ+SN7gf/APSGDe4IM0DmmY
	bCuX5+hYdgUN2QPygX5rP4t/FIjZWrJaJhoOawMqLCL/3xiMOl509u30z7egCqKY63Cc8et0s7X
	cxdm9MPAuPqDuw5H5jIU+AMI91QEQBHUTIDZKfdiit3Jdd0L2+OQzIqnjYNaUdxzlNA==;
Message-Instance: m=1; h=sha256:mHfpKzG5OlqbZvB0i/WkFPpEWLaDD+FEE3x9ChoE
	UAs=:rmcympGK7JnwuvbVBdMxHbi7o+2ATGcKJnEfUUxHYcE=;
DKIM2-Signature: i=1; m=1; t=1797950603; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,
	PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwu
	b3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5l
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:s1UeFEyBpFkqhBYseQ9x9vMTrcaN
	bssO5L0feXrrhowHGKeLb/co0BnwgMQc8/pIGc8EEGYjklBLBiplu/asBw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABYiMUE=|v2-rsa-20261206:rsa-sha256:BFISdoH6DkuTGwS/I0zcKflfmabW
	eY4x7G2haONx1MPXUTcBx8jtdS4maVurXg2VAyld1BK+t/Wea/ChhT24oZln5tJySCzyTSYH
	I67f0DG4GpCkJ35IW98Qf45LubAJ5kDHEEM344aPiuvzy9wPrLRXMHxTMozc4cUP5j8VYt+6
	yhS6N8EvIyzhKcRrNa43z5SlZTSncDm4TW46bKUuAgsTH8Hm2VB0H0ugMowP5zgXchpO9J6i
	fL4xZzNVoY1Cw9bKqutDoc1eyFkMm+6LL+G6gbR0EPL7Z6H54BlbmqvvomVOIcOCzsFeOt17
	1kFRw7NcwNwQHntGSI3srrye2g==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:18 +0300
Subject: [PATCH v4 04/16] dmaengine: qcom: bam_dma: add a runtime
 configuration API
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
Message-Id: <20261222-qcom-ipa2-support-v4-4-ac7b6601260d@mainlining.org>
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
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=12400;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=rmcympGK7JnwuvbVBdMxHbi7o+2ATGcKJnEfUUxHYcE=;
 b=QKBMCVYxCDfYL2A18sWAsMJjl3xZT7665mN/caPHz8TXKnYc+PvtfZnFSKk7PrQl+qX9JUzCI
 eAzTMvZDgxqAMfiSSbbaZcexU/uA9Z1+v7J39OaAOtPYCw0deSj7Fxf
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x uses BAM as its DMA transport, and its BAM instance needs a
configuration that differs from the BAM instances used by other DMA
clients: a reduced set of global workaround bits (no cache-miss error
responses, no local clock gating, no cancelled-writeback messages),
fixed per-pipe event and global descriptor-count thresholds, and
interrupt descriptors rather than end-of-transfer descriptors on RX.

Let the DMA client provide that configuration at runtime instead of
describing it in device tree: add bam_dma_set_config(), which a client
calls with the BAM_CTRL workaround bits to clear, the BAM_CNFG_BITS
value, the event and descriptor-count thresholds, and whether RX pipes
use interrupt descriptors.  The engine programs the registers as given
and stays agnostic of which client it serves; an instance that is never
configured keeps the previous defaults.  The descriptor-count threshold
is global, so once a client has fixed it the per-channel slave maxburst
no longer overwrites it.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/dma/qcom/bam_dma.c       | 157 +++++++++++++++++++++++++++------------
 include/linux/dma/qcom_bam_dma.h |  85 +++++++++++++++++++++
 2 files changed, 196 insertions(+), 46 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d3db2c0978a8..8bab23c2481a 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -270,44 +270,6 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 #define BAM_NON_PIPE_GRP_SHIFT		24
 #define BAM_NON_PIPE_GRP_MASK		0xFF
 
-/* BAM CNFG BITS */
-#define BAM_PIPE_CNFG		BIT(2)
-#define BAM_FULL_PIPE		BIT(11)
-#define BAM_NO_EXT_P_RST	BIT(12)
-#define BAM_IBC_DISABLE		BIT(13)
-#define BAM_SB_CLK_REQ		BIT(14)
-#define BAM_PSM_CSW_REQ		BIT(15)
-#define BAM_PSM_P_RES		BIT(16)
-#define BAM_AU_P_RES		BIT(17)
-#define BAM_SI_P_RES		BIT(18)
-#define BAM_WB_P_RES		BIT(19)
-#define BAM_WB_BLK_CSW		BIT(20)
-#define BAM_WB_CSW_ACK_IDL	BIT(21)
-#define BAM_WB_RETR_SVPNT	BIT(22)
-#define BAM_WB_DSC_AVL_P_RST	BIT(23)
-#define BAM_REG_P_EN		BIT(24)
-#define BAM_PSM_P_HD_DATA	BIT(25)
-#define BAM_AU_ACCUMED		BIT(26)
-#define BAM_CMD_ENABLE		BIT(27)
-
-#define BAM_CNFG_BITS_DEFAULT	(BAM_PIPE_CNFG |	\
-				 BAM_NO_EXT_P_RST |	\
-				 BAM_IBC_DISABLE |	\
-				 BAM_SB_CLK_REQ |	\
-				 BAM_PSM_CSW_REQ |	\
-				 BAM_PSM_P_RES |	\
-				 BAM_AU_P_RES |		\
-				 BAM_SI_P_RES |		\
-				 BAM_WB_P_RES |		\
-				 BAM_WB_BLK_CSW |	\
-				 BAM_WB_CSW_ACK_IDL |	\
-				 BAM_WB_RETR_SVPNT |	\
-				 BAM_WB_DSC_AVL_P_RST |	\
-				 BAM_REG_P_EN |		\
-				 BAM_PSM_P_HD_DATA |	\
-				 BAM_AU_ACCUMED |	\
-				 BAM_CMD_ENABLE)
-
 /* PIPE CTRL */
 #define P_EN			BIT(1)
 #define P_DIRECTION		BIT(3)
@@ -420,6 +382,7 @@ struct bam_device {
 	u32 ee;
 	bool controlled_remotely;
 	bool powered_remotely;
+	struct bam_dma_config config;
 	u32 active_channels;
 
 	const struct reg_offset_data *layout;
@@ -467,16 +430,20 @@ static void bam_reset(struct bam_device *bdev)
 	/* make sure previous stores are visible before enabling BAM */
 	wmb();
 
+	if (bdev->config.ctrl_clr)
+		val &= ~bdev->config.ctrl_clr;
+
 	/* enable bam */
 	val |= BAM_EN;
 	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
 
-	/* set descriptor threshold, start with 4 bytes */
-	writel_relaxed(DEFAULT_CNT_THRSHLD,
-			bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
+	/* set the descriptor count threshold */
+	writel_relaxed(bdev->config.desc_threshold ?: DEFAULT_CNT_THRSHLD,
+		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
 
-	/* Enable default set of h/w workarounds, ie all except BAM_FULL_PIPE */
-	writel_relaxed(BAM_CNFG_BITS_DEFAULT, bam_addr(bdev, 0, BAM_CNFG_BITS));
+	/* Enable the workaround bits the client configured */
+	writel_relaxed(bdev->config.cnfg_bits ?: BAM_CNFG_BITS_DEFAULT,
+			bam_addr(bdev, 0, BAM_CNFG_BITS));
 
 	/* enable irqs for errors */
 	writel_relaxed(BAM_ERROR_EN | BAM_HRESP_ERR_EN,
@@ -486,6 +453,84 @@ static void bam_reset(struct bam_device *bdev)
 	writel_relaxed(BAM_IRQ_MSK, bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
 }
 
+/**
+ * bam_dma_set_config() - configure a BAM instance at runtime
+ * @dma_dev:	the dma_device of the BAM instance to configure
+ * @config:	configuration values; zero fields keep the defaults
+ *
+ * A DMA client that needs a non-default hardware configuration calls this
+ * before queuing any transfer on the instance.  The engine programs the
+ * registers as given and stays agnostic of which client it serves.  It is
+ * safe to call after the instance has already been reset; the global
+ * registers are re-applied, but the per-pipe event threshold only takes
+ * effect when a pipe is initialized, so a pipe already in use keeps the
+ * value it was initialized with.  When desc_threshold is set, the engine
+ * keeps that value in BAM_DESC_CNT_TRSHLD and does not apply the
+ * per-channel maxburst that dmaengine_slave_config() would otherwise
+ * program.
+ *
+ * The configuration fields are published to the transfer paths without
+ * synchronization; reconfiguring an instance that already has transfers
+ * queued or in flight is not supported.
+ *
+ * The configuration applies to the whole instance and persists for its
+ * lifetime; a BAM instance is expected to serve a single DMA client.
+ *
+ * Instances that are controlled or powered remotely are not
+ * AP-configurable and are refused with -EOPNOTSUPP.
+ */
+int bam_dma_set_config(struct dma_device *dma_dev,
+		       const struct bam_dma_config *config)
+{
+	struct bam_device *bdev = container_of(dma_dev, struct bam_device,
+					       common);
+	u32 val;
+	int ret;
+
+	/*
+	 * The global registers belong to the remote execution
+	 * environment, and the hardware may be unpowered from the
+	 * AP's point of view (the clock is optional in that case).
+	 */
+	if (bdev->controlled_remotely || bdev->powered_remotely)
+		return -EOPNOTSUPP;
+
+	if (config->desc_threshold > 0xffff ||
+	    config->event_threshold > 0xffff)
+		return -EINVAL;
+
+	/*
+	 * ctrl_clr may only name the BAM_DMA_CTRL_* workaround bits
+	 * from the header; engine-managed bits such as the enable or
+	 * the software reset must not be cleared from here.
+	 */
+	if (config->ctrl_clr &
+	    ~(BAM_DMA_CTRL_LOCAL_CLK_GATING |
+	      BAM_DMA_CTRL_CACHE_MISS_ERR_RESP |
+	      BAM_DMA_CTRL_MESS_ONLY_CANCEL_WB))
+		return -EINVAL;
+
+	ret = pm_runtime_resume_and_get(bdev->dev);
+	if (ret < 0)
+		return ret;
+
+	bdev->config = *config;
+
+	val = readl_relaxed(bam_addr(bdev, 0, BAM_CTRL));
+	val &= ~bdev->config.ctrl_clr;
+	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
+
+	writel_relaxed(bdev->config.desc_threshold ?: DEFAULT_CNT_THRSHLD,
+		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
+	writel_relaxed(bdev->config.cnfg_bits ?: BAM_CNFG_BITS_DEFAULT,
+		       bam_addr(bdev, 0, BAM_CNFG_BITS));
+
+	pm_runtime_put_autosuspend(bdev->dev);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(bam_dma_set_config);
+
 /**
  * bam_reset_channel - Reset individual BAM DMA channel
  * @bchan: bam channel
@@ -534,6 +579,12 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 	writel_relaxed(BAM_FIFO_SIZE,
 			bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
 
+	/* Program the client-configured event threshold on each pipe */
+	if (bdev->config.event_threshold)
+		writel_relaxed(bdev->config.event_threshold,
+			       bam_addr(bdev, bchan->id,
+					BAM_P_EVNT_GEN_TRSHLD));
+
 	/* enable the per pipe interrupts, enable EOT, ERR, and INT irqs */
 	writel_relaxed(P_DEFAULT_IRQS_EN,
 			bam_addr(bdev, bchan->id, BAM_P_IRQ_EN));
@@ -699,8 +750,17 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	if (flags & DMA_PREP_FENCE)
 		async_desc->flags |= DESC_FLAG_NWD;
 
-	if (flags & DMA_PREP_INTERRUPT)
-		async_desc->flags |= DESC_FLAG_EOT;
+	if (flags & DMA_PREP_INTERRUPT) {
+		/*
+		 * A client may configure RX pipes to use an interrupt
+		 * descriptor instead of an end-of-transfer one; TX and
+		 * commands always use end-of-transfer.
+		 */
+		if (bdev->config.rx_int_desc && direction == DMA_DEV_TO_MEM)
+			async_desc->flags |= DESC_FLAG_INT;
+		else
+			async_desc->flags |= DESC_FLAG_EOT;
+	}
 
 	async_desc->num_desc = num_alloc;
 	async_desc->curr_desc = async_desc->desc;
@@ -1062,7 +1122,12 @@ static void bam_apply_new_config(struct bam_chan *bchan,
 	struct bam_device *bdev = bchan->bdev;
 	u32 maxburst;
 
-	if (!bdev->controlled_remotely) {
+	/*
+	 * The descriptor-count threshold is a global BAM setting.  A client
+	 * that fixed it at runtime via bam_dma_set_config() owns that value,
+	 * so do not let the per-channel slave maxburst overwrite it.
+	 */
+	if (!bdev->controlled_remotely && !bdev->config.desc_threshold) {
 		if (dir == DMA_DEV_TO_MEM)
 			maxburst = bchan->slave.src_maxburst;
 		else
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 97e136a8d59a..b600078a6a3b 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -10,6 +10,91 @@
 #include <linux/bits.h>
 #include <linux/dmaengine.h>
 
+struct dma_chan;
+struct dma_device;
+
+/*
+ * BAM_CTRL workaround bits, for clients that configure a BAM instance at
+ * runtime via bam_dma_set_config().
+ */
+#define BAM_DMA_CTRL_LOCAL_CLK_GATING	   (BIT(17) | BIT(18))
+#define BAM_DMA_CTRL_CACHE_MISS_ERR_RESP	   BIT(19)
+#define BAM_DMA_CTRL_MESS_ONLY_CANCEL_WB	   BIT(20)
+
+/*
+ * BAM_CNFG_BITS workaround bits, for clients that configure a BAM
+ * instance at runtime via bam_dma_set_config().
+ */
+#define BAM_PIPE_CNFG		BIT(2)
+#define BAM_FULL_PIPE		BIT(11)
+#define BAM_NO_EXT_P_RST	BIT(12)
+#define BAM_IBC_DISABLE		BIT(13)
+#define BAM_SB_CLK_REQ		BIT(14)
+#define BAM_PSM_CSW_REQ		BIT(15)
+#define BAM_PSM_P_RES		BIT(16)
+#define BAM_AU_P_RES		BIT(17)
+#define BAM_SI_P_RES		BIT(18)
+#define BAM_WB_P_RES		BIT(19)
+#define BAM_WB_BLK_CSW		BIT(20)
+#define BAM_WB_CSW_ACK_IDL	BIT(21)
+#define BAM_WB_RETR_SVPNT	BIT(22)
+#define BAM_WB_DSC_AVL_P_RST	BIT(23)
+#define BAM_REG_P_EN		BIT(24)
+#define BAM_PSM_P_HD_DATA	BIT(25)
+#define BAM_AU_ACCUMED		BIT(26)
+#define BAM_CMD_ENABLE		BIT(27)
+
+#define BAM_CNFG_BITS_DEFAULT	(BAM_PIPE_CNFG |	\
+				 BAM_NO_EXT_P_RST |	\
+				 BAM_IBC_DISABLE |	\
+				 BAM_SB_CLK_REQ |	\
+				 BAM_PSM_CSW_REQ |	\
+				 BAM_PSM_P_RES |	\
+				 BAM_AU_P_RES |		\
+				 BAM_SI_P_RES |		\
+				 BAM_WB_P_RES |		\
+				 BAM_WB_BLK_CSW |	\
+				 BAM_WB_CSW_ACK_IDL |	\
+				 BAM_WB_RETR_SVPNT |	\
+				 BAM_WB_DSC_AVL_P_RST |	\
+				 BAM_REG_P_EN |		\
+				 BAM_PSM_P_HD_DATA |	\
+				 BAM_AU_ACCUMED |	\
+				 BAM_CMD_ENABLE)
+
+/*
+ * Runtime configuration for a BAM instance.  A DMA client that needs a
+ * non-default hardware configuration fills this in and hands it to
+ * bam_dma_set_config() before queuing transfers; the engine applies the
+ * values as given and stays agnostic of which client it serves.  Fields
+ * left at zero keep the engine or hardware defaults.
+ */
+struct bam_dma_config {
+	u32 ctrl_clr;		/* BAM_DMA_CTRL_* workaround bits to clear */
+	u32 cnfg_bits;		/* BAM_CNFG_BITS value (0 = engine default) */
+	u32 desc_threshold;	/* BAM_DESC_CNT_TRSHLD (0 = engine default) */
+	u32 event_threshold;	/* per-pipe BAM_P_EVNT_GEN_TRSHLD (0 = hw default) */
+	bool rx_int_desc;	/* RX pipes use interrupt descriptors, not EOT */
+};
+
+#if IS_REACHABLE(CONFIG_QCOM_BAM_DMA)
+int bam_dma_set_config(struct dma_device *dma_dev,
+		       const struct bam_dma_config *config);
+#else
+/*
+ * The engine is not built, or is a module that built-in code cannot
+ * link against: provide stubs so that clients treating BAM as an
+ * optional transport still compile and link.  A built-in client that
+ * requires the engine at runtime must have CONFIG_QCOM_BAM_DMA=y;
+ * otherwise the stubs report failure.
+ */
+static inline int bam_dma_set_config(struct dma_device *dma_dev,
+				     const struct bam_dma_config *config)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 /*
  * This data type corresponds to the native Command Element
  * supported by BAM DMA Engine.

-- 
2.98.0

