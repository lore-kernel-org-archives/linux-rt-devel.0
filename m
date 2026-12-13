Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189267;
	b=SVsbjQRJpELISUV6A6svJSgT+AnO7T6O6zvYyILa9KOG46chmuVy7Vzaw6bMhCyoEH2d
	 9hViU+lhRkCp51HKYwXHLw4/AfqLldzP0mvtabPm1wupf1GcQbcDd4OhxUDZPTbjQQhXk
	 gQTEjcGoBN1O3EN9q3UI6XzWFDLRvyH5mjEaEvXSTc4vG4/ORwe0jn6oCJJyWTIHrig7n
	 7BAZBQnhqvdmX5q4SPpjo73n5m2tv6i4v6ie9Qne87rx+8iyGds7jfeCXD4a9P5Tq9hKH
	 /qROHS/rwnAz/yYpDdUo2fayYTYh3QeiO/7Y9BsMWzBx1/c8kTwlyhCBuCoangDUryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189267;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/PpestWEa6GMcv1UD0HIgILJlQ+DyaSzaR6z7xuiD10=;
	b=EKrcPQEwi/tq1pbjLn/XyxUjAQsxcQrQVfUFG3Oyw1y1p6cORj4DWchqs/T3rqXIs1NB
	 jXPTwDD46tUWsmAovHIJ0cZmamvKM8HyMWfvJgmoahBIVsh6/i3W5VoFJiZ94pBWHuo0+
	 sMQDC/E7Bp44mx7JXlbeU1wUwJYlHU4fzIfvMUMqrDusqSctQ2u2j+KfK8qFawFAgFejY
	 lcmETuZkrqq+fKA3Q112KAS0CK102KDEvVkfVKFILSwrLNrJIt/tbv3gT0L1kJwVVigCc
	 kBuh7h5kbycptqw9rIMWloG77fHkXu7ObdTDvxmPtkfu62ZnYjlsOh0VQDDOASd/j6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ngVtPJ92;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=bTgJw3oa;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9421606A32E
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9421606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ngVtPJ92;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=bTgJw3oa
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189260; bh=/PpestWEa6GMcv1UD0HIgIL
	JlQ+DyaSzaR6z7xuiD10=; b=ngVtPJ92ixoDKewfJjacPMF71CRzf2I6cfG3kFm85MJg6O+DSq
	3diOQnxviS0njzHVpFbcXsUV5wrdoSyF2GAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189260; bh=/PpestWEa6GMcv1UD0HIgIL
	JlQ+DyaSzaR6z7xuiD10=; b=bTgJw3oaZsH3tjwFFNHGY07VDbqclsIQ4E1yUgP1ENRWvGp1OJ
	CQKCixegOcLr0EtkxjXlUC9IE8QGRFwY3/jWrd52e04sWSK5pjclpOtFqoSPeuNO0l3NmDG0807
	UbosKTDiZ6gpFQbszNZQWIfpoA6/tPkuDtJO6TPWmympqU6/1Qlmq7aVHALd0Zh8S4XmdEh8XN0
	4fxtBQTN3hKnD960UeceF5VfEcVg/vBMhNrZdv6ZGJyT8tGqQTXIsba9eZW+gkGPky3Pq0mCZW5
	wnEh/5QaoZFJcQY8vzF9B/n2yl88OcACtbgZFXpJ0FYVhB4JqwixnAQRQ5NSxprX1NA==;
Message-Instance: m=1; h=sha256:IqxGduZmwnIlVBUFqaQfN2ItIKf7p5EbT83PuNXy
	cH4=:hbaMYos84YJ4pQnykjJWY9klEi/nPKwT+LWEOmfIWmY=;
DKIM2-Signature: i=1; m=1; t=1797189260; d=mainlining.org; mf=PHNldG90YXVA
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
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:0ArGJ3LtMmVODyr2S24brV8ysFMd
	NSEr+JekL5o8KW3XhatYI/1VbCfOAYMu52J2EzuHeCUsDzg1TN5CnOKcCA==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAwbMEA=|v2-rsa-20261206:rsa-sha256:YEvf8UuhvKwTsrhkbUVWPIGvLB8s
	4tMszB3WVocd3TWewsImM45iD0xaSyU+fatdFhZbb3FEL0oKUh++k+C4lNR+YyOC+hh3xM4V
	PfkULZHk3nm32e9S1WsT54k2q/fKsUpPBiRUzn/wYoF66F9hNJgbyEMcZ+BjAAE5xlW6AzQn
	Nzq5aTKw2uWfUz5dekVPty9kaYwpwAazk2LOap6MaZpFNEnsXyaHNLD0LLp9Jwa4n3I3p5C6
	hhurksAoluTcs25dqQJTQQaSX7AoWi7ZNIn36BHK64HyM9s5yu9dwr2no1U7DgY2xXVUCzfy
	KaadxWiEKtwqgHaH3q/O9dTK8w==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:15 +0300
Subject: [PATCH v3 04/16] dmaengine: qcom: bam_dma: add a runtime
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
Message-Id: <20261213-qcom-ipa2-support-v3-4-1f3397d83fa1@mainlining.org>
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
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=8284;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=hbaMYos84YJ4pQnykjJWY9klEi/nPKwT+LWEOmfIWmY=;
 b=EP6GdyCaGvhJbV0a6A3ihh0aKmbBfJ8UvZ/3EQMCQ/2IKB0baJbzmR16R7j/lLBVl8S7sIpcH
 NKW0LhMIF3cDAIh5iBqqOqEbVvU4fDKvlwbLYn4gSFUPTbxKabS2hnc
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
 drivers/dma/qcom/bam_dma.c       | 85 ++++++++++++++++++++++++++++++++++++----
 include/linux/dma/qcom_bam_dma.h | 41 +++++++++++++++++++
 2 files changed, 118 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d3db2c0978a8..851b8ea7a6d6 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -41,6 +41,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 
@@ -420,6 +421,7 @@ struct bam_device {
 	u32 ee;
 	bool controlled_remotely;
 	bool powered_remotely;
+	struct bam_dma_config config;
 	u32 active_channels;
 
 	const struct reg_offset_data *layout;
@@ -467,16 +469,20 @@ static void bam_reset(struct bam_device *bdev)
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
@@ -486,6 +492,49 @@ static void bam_reset(struct bam_device *bdev)
 	writel_relaxed(BAM_IRQ_MSK, bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
 }
 
+/**
+ * bam_dma_set_config() - configure a BAM instance at runtime
+ * @dma_dev:	the dma_device of the BAM instance to configure
+ * @config:	configuration values; zero fields keep the defaults
+ *
+ * A DMA client that needs a non-default hardware configuration calls this
+ * before queuing transfers.  The engine programs the registers as given
+ * and stays agnostic of which client it serves.  It is safe to call after
+ * the instance has already been reset; the values are re-applied.
+ */
+int bam_dma_set_config(struct dma_device *dma_dev,
+		       const struct bam_dma_config *config)
+{
+	struct bam_device *bdev = container_of(dma_dev, struct bam_device,
+					       common);
+	u32 val;
+	int ret;
+
+	if (config->desc_threshold > 0xffff ||
+	    config->event_threshold > 0xffff)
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
@@ -534,6 +583,12 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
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
@@ -699,8 +754,17 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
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
@@ -1062,7 +1126,12 @@ static void bam_apply_new_config(struct bam_chan *bchan,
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
index 97e136a8d59a..e07fdece9258 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -10,6 +10,47 @@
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
+ * Runtime configuration for a BAM instance.  A DMA client that needs a
+ * non-default hardware configuration fills this in and hands it to
+ * bam_dma_set_config() before queuing transfers; the engine applies the
+ * values as given and stays agnostic of which client it serves.  Fields
+ * left at zero keep the engine or hardware defaults.
+ */
+struct bam_dma_config {
+	u32 ctrl_clr;		/* bits to clear from BAM_CTRL workaround field */
+	u32 cnfg_bits;		/* BAM_CNFG_BITS value (0 = engine default) */
+	u32 desc_threshold;	/* BAM_DESC_CNT_TRSHLD (0 = engine default) */
+	u32 event_threshold;	/* per-pipe BAM_P_EVNT_GEN_TRSHLD (0 = hw default) */
+	bool rx_int_desc;	/* RX pipes use interrupt descriptors, not EOT */
+};
+
+#if IS_ENABLED(CONFIG_QCOM_BAM_DMA)
+int bam_dma_set_config(struct dma_device *dma_dev,
+		       const struct bam_dma_config *config);
+#else
+/*
+ * The engine is not built: provide stubs so that clients treating BAM
+ * as an optional transport still compile and link.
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
2.56.1

