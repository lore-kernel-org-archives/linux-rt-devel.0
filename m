Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189277;
	b=p1nOZJaSmP9TmDmRzpBU2OdvB4Cxayr0ErVhgAasrjPNvpPOf7RnSlRCt8ZmLG7IKEvD
	 1VBjXrKgQC2e2//pN14KuKxXGukqUdUuUENJeUICAuNgTIZWGhYhN+sRCtpj++QJNSyU9
	 otRIDDU/F56AoCws/iYocbb7CbgmJA/Z/8GaIOUA7ca4u8RPttYThSHUmdFZC3lhjqim6
	 08nwiV8e8MSJzG+zPljj4bIBUTLuC8DKVhne68W//e8eM3GTEpjFhcnFPc9H86PltWYtf
	 n5ARaWaL8UObAmOs+0zpsEHs7K4hDzYgo+KK7sSlSUR7KBNM489kcKf7FAZYsOwm/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189277;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6oyobZdTXWCFGCFSv8cHOjbkgxkTTL0NqsXmZaM0v80=;
	b=Jk6ZwWlRPg2ilk+5sqt7SKYQ3gClVr8B23/u8lv+MMRkesiarFRWY5xw14vp60bY2qFJ
	 JgvAjsuY4XP2gYwvFSSxvxloKIy+p+ENh3SPY1JMVLkP9F9M9P+joPPrVpORUZFNpmwVD
	 K3gxoRGKQ3Asu3jkiLTFNqKfTnJ+YvK1gOU4HF48QOjiB3GYNlCA/z8xWU8KghxgJg5aR
	 WJdDYi/Ml+M6YkastGqcnNmPXKj3B053CySpoG/m5+nhXeiAtmZ3EhJQzMdcYSrCsKZq8
	 CjPg7uXYq/R31G7FAUXjoNxSyTR0e+1UrSNHUsH3DCRFmaXFWMsklDOROeXOGrqiUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=KZ48g8Wz;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="OjqjFA/0";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367C1606A688
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367C1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=KZ48g8Wz;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=OjqjFA/0
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189262; bh=6oyobZdTXWCFGCFSv8cHOjb
	kgxkTTL0NqsXmZaM0v80=; b=KZ48g8WzwYqDnTpQ5sgJWPV962So3UHMq0/+AJy/9rn7RuI+b5
	jPLOcnQ8E8mqGdcqzzv+76q15gqREnmubwAw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189262; bh=6oyobZdTXWCFGCFSv8cHOjb
	kgxkTTL0NqsXmZaM0v80=; b=OjqjFA/0yoC+h6+XQsMaTTMw1UzWPKrHqdWSoq/h6P4Gq64Jal
	xJC0SLfnM0nr5GXBdXi9lGO3lgE563ljDjcR4AtTibbx7FRCgoXbYYgsp4nsLobqCVYBwFp1810
	1ZWvS7NYMAR3RiUJitl1hEd70mYdV4HOkit4yldaPghSy4L4btLcVIHYMLjAu9/JejmQ35PyiEG
	xp63VDt6hY6JeQZtN5DO/O/CqN+aOWFXHq8MtQsTk6gUITDvGESseRHm1EfTxHMJwptb3DBmS3D
	iVQ56wOlVbkxENFz9Z3gs+wEY3574zrFXYcHkOsxT6PMt1/EBdf0Bl/ptaj9WXXzujw==;
Message-Instance: m=1; h=sha256:7eVXjCqXKigjjHjqd4hkfpxaJUujeH5WKpMeRhRx
	TCw=:0tMRmCfCGb/dqOrdnV99NmRBMrFCmd6sqx+KRx8ulNU=;
DKIM2-Signature: i=1; m=1; t=1797189262; d=mainlining.org; mf=PHNldG90YXVA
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
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:mXBUCYYjo2brorxEWjXql970Hen0
	goqVuMPGfQusuAMJTdZoW+Gz4xeUzdicF1/5LgVE1zxtzqOk5FSojUI6Cw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAsWLDk=|v2-rsa-20261206:rsa-sha256:rX7nHh3oDmNT6wYSqmV+bD40qrgw
	O0vl0+vAZYWH9vqgaDCyReri/RXKf0Ysyc0uj4Amc4yURsWqWW4lIf2aCVrerXThnLXukGpT
	7mREr61eDHvCZB1t5sDjv2JyIgkWKGI/ULNq5B4MfbDIjnIA0lbjxhp0pyS8Lr3oNDN/ocXy
	eXV50n5zgp2hQd5nWErdHrVlfl0sCEVEhvci2YeGXqy7XovPRVBwRnYLppVf5Z9droPictaV
	zHje/RrJZzgFDuVvN3KnvoLy8Nm9qxF94pGUXKhSXHWD6zZbgPb5CzTdwk0t1/lEKTDvDF+h
	XqC8u2l7TPmjHBDiy9pe4ATgHw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:16 +0300
Subject: [PATCH v3 05/16] dmaengine: qcom: bam_dma: add a polling API for
 completed descriptors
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
Message-Id: <20261213-qcom-ipa2-support-v3-5-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=7669;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=0tMRmCfCGb/dqOrdnV99NmRBMrFCmd6sqx+KRx8ulNU=;
 b=LPhH5ZVFNLphe30hi46x0HARumT616lXGMoq5W5wc2jV+BBO1mCE7ZR62fvJIl5CFNfFhyz4U
 R4Cboo9sQhFCj9mM9n3+OZ/S/B5fliHwG38ooTarITXR3mrsNw9vloW
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Refactor the interrupt handling into bam_chan_process_done(), which
retires the descriptors a channel's hardware has finished with, and
export it to clients as bam_dma_poll(): some BAM instances never raise
their completion interrupt (the IPA BAM on some Qualcomm SoCs is one),
so clients can poll periodically to process finished descriptors and
complete their cookies.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/dma/qcom/bam_dma.c       | 180 +++++++++++++++++++++++++++------------
 include/linux/dma/qcom_bam_dma.h |   4 +
 2 files changed, 131 insertions(+), 53 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 851b8ea7a6d6..d0314cf22f93 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -951,75 +951,149 @@ static void bam_update_rx_result(struct bam_chan *bchan,
 }
 
 /**
- * process_channel_irqs - processes the channel interrupts
- * @bdev: bam controller
- *
- * This function processes the channel interrupts
+ * bam_chan_process_done_locked - retire descriptors the hardware has finished with
+ * @bchan: BAM channel to process
  *
+ * The channel lock must be held, and register access requires the BAM
+ * clock to be enabled (runtime PM).
  */
-static u32 process_channel_irqs(struct bam_device *bdev)
+static void bam_chan_process_done_locked(struct bam_chan *bchan)
 {
-	u32 i, srcs, pipe_stts, offset, avail;
+	struct bam_device *bdev = bchan->bdev;
+	u32 pipe_stts, offset, avail;
 	struct bam_async_desc *async_desc, *tmp;
+	u32 i = bchan->id;
 
-	srcs = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_EE));
+	/* clear pipe irq */
+	pipe_stts = readl_relaxed(bam_addr(bdev, i, BAM_P_IRQ_STTS));
 
-	/* return early if no pipe/channel interrupts are present */
-	if (!(srcs & P_IRQ))
-		return srcs;
+	writel_relaxed(pipe_stts, bam_addr(bdev, i, BAM_P_IRQ_CLR));
 
-	for (i = 0; i < bdev->num_channels; i++) {
-		struct bam_chan *bchan = &bdev->channels[i];
+	if (!bchan->initialized)
+		return;
 
-		if (!(srcs & BIT(i)))
-			continue;
+	offset = readl_relaxed(bam_addr(bdev, i, BAM_P_SW_OFSTS)) &
+			       P_SW_OFSTS_MASK;
+	offset /= sizeof(struct bam_desc_hw);
 
-		/* clear pipe irq */
-		pipe_stts = readl_relaxed(bam_addr(bdev, i, BAM_P_IRQ_STTS));
+	/* Number of bytes available to read */
+	avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
 
-		writel_relaxed(pipe_stts, bam_addr(bdev, i, BAM_P_IRQ_CLR));
+	if (offset < bchan->head)
+		avail--;
 
-		guard(spinlock_irqsave)(&bchan->vc.lock);
+	list_for_each_entry_safe(async_desc, tmp,
+				 &bchan->desc_list, desc_node) {
+		/* Not enough data to read */
+		if (avail < async_desc->xfer_len)
+			break;
 
-		offset = readl_relaxed(bam_addr(bdev, i, BAM_P_SW_OFSTS)) &
-				       P_SW_OFSTS_MASK;
-		offset /= sizeof(struct bam_desc_hw);
+		bam_update_rx_result(bchan, async_desc);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
+		/* manage FIFO */
+		bchan->head += async_desc->xfer_len;
+		bchan->head %= MAX_DESCRIPTORS;
 
-		if (offset < bchan->head)
-			avail--;
+		async_desc->num_desc -= async_desc->xfer_len;
+		async_desc->curr_desc += async_desc->xfer_len;
+		avail -= async_desc->xfer_len;
 
-		list_for_each_entry_safe(async_desc, tmp,
-					 &bchan->desc_list, desc_node) {
-			/* Not enough data to read */
-			if (avail < async_desc->xfer_len)
-				break;
-
-			bam_update_rx_result(bchan, async_desc);
-
-			/* manage FIFO */
-			bchan->head += async_desc->xfer_len;
-			bchan->head %= MAX_DESCRIPTORS;
-
-			async_desc->num_desc -= async_desc->xfer_len;
-			async_desc->curr_desc += async_desc->xfer_len;
-			avail -= async_desc->xfer_len;
-
-			/*
-			 * if complete, process cookie. Otherwise
-			 * push back to front of desc_issued so that
-			 * it gets restarted by the tasklet
-			 */
-			if (!async_desc->num_desc) {
-				vchan_cookie_complete(&async_desc->vd);
-			} else {
-				list_add(&async_desc->vd.node,
-					 &bchan->vc.desc_issued);
-			}
-			list_del(&async_desc->desc_node);
+		/*
+		 * if complete, process cookie. Otherwise
+		 * push back to front of desc_issued so that
+		 * it gets restarted by the tasklet
+		 */
+		if (!async_desc->num_desc) {
+			vchan_cookie_complete(&async_desc->vd);
+		} else {
+			list_add(&async_desc->vd.node,
+				 &bchan->vc.desc_issued);
 		}
+		list_del(&async_desc->desc_node);
+	}
+}
+
+/**
+ * bam_chan_process_done - retire descriptors the hardware has finished with
+ * @bchan: BAM channel to process
+ */
+static void bam_chan_process_done(struct bam_chan *bchan)
+{
+	guard(spinlock_irqsave)(&bchan->vc.lock);
+
+	bam_chan_process_done_locked(bchan);
+}
+
+/**
+ * bam_dma_poll() - retire completed descriptors without an interrupt
+ * @chan: BAM DMA channel
+ *
+ * Some BAM instances never raise their completion interrupt (the IPA BAM
+ * on some Qualcomm SoCs is one).  Clients can call this periodically to
+ * process finished descriptors and complete their cookies.
+ */
+void bam_dma_poll(struct dma_chan *chan)
+{
+	struct bam_chan *bchan = to_bam_chan(chan);
+	struct bam_device *bdev = bchan->bdev;
+	unsigned long flags;
+	bool work;
+	int ret;
+
+	spin_lock_irqsave(&bchan->vc.lock, flags);
+
+	/*
+	 * Don't wake the device for a channel with neither descriptors in
+	 * flight nor transfers queued.
+	 */
+	work = bchan->initialized &&
+	       (!list_empty(&bchan->desc_list) ||
+		!list_empty(&bchan->vc.desc_issued));
+
+	spin_unlock_irqrestore(&bchan->vc.lock, flags);
+
+	if (!work)
+		return;
+
+	/* Register access requires the BAM clock, held via runtime PM */
+	ret = pm_runtime_resume_and_get(bdev->dev);
+	if (ret < 0)
+		return;
+
+	spin_lock_irqsave(&bchan->vc.lock, flags);
+
+	bam_chan_process_done_locked(bchan);
+
+	/*
+	 * Descriptors split across FIFO batches, and transfers queued
+	 * while the channel was busy, are started by the tasklet; on a
+	 * channel without completion interrupts nothing else schedules
+	 * it.
+	 */
+	work = !list_empty(&bchan->vc.desc_issued);
+
+	spin_unlock_irqrestore(&bchan->vc.lock, flags);
+
+	if (work)
+		tasklet_schedule(&bdev->task);
+
+	pm_runtime_put_autosuspend(bdev->dev);
+}
+EXPORT_SYMBOL_GPL(bam_dma_poll);
+
+static u32 process_channel_irqs(struct bam_device *bdev)
+{
+	u32 i, srcs;
+
+	srcs = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_EE));
+
+	/* return early if no pipe/channel interrupts are present */
+	if (!(srcs & P_IRQ))
+		return srcs;
+
+	for (i = 0; i < bdev->num_channels; i++) {
+		if (srcs & BIT(i))
+			bam_chan_process_done(&bdev->channels[i]);
 	}
 
 	return srcs;
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index e07fdece9258..445f2899c5b7 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -37,6 +37,8 @@ struct bam_dma_config {
 };
 
 #if IS_ENABLED(CONFIG_QCOM_BAM_DMA)
+void bam_dma_poll(struct dma_chan *chan);
+
 int bam_dma_set_config(struct dma_device *dma_dev,
 		       const struct bam_dma_config *config);
 #else
@@ -44,6 +46,8 @@ int bam_dma_set_config(struct dma_device *dma_dev,
  * The engine is not built: provide stubs so that clients treating BAM
  * as an optional transport still compile and link.
  */
+static inline void bam_dma_poll(struct dma_chan *chan) { }
+
 static inline int bam_dma_set_config(struct dma_device *dma_dev,
 				     const struct bam_dma_config *config)
 {

-- 
2.56.1

