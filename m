Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950611;
	b=pO4VL8lOzZxoUpi2yE+dpBSIrpUs/FEISH0LzPSpRhtKgGbleu1ZUqH79v0SYbVQZHpc
	 9THMtHF6g35p/J33FMnZokKF8fSxCfhxJvhrenZ/bzi+Ye2ZGYFo+YE1ycn1aVOBhg7aq
	 mH8OxN759UiA1ZeQn6DJpmGtqNSYnCqHZcH9sIevTe2CEDTXEZc4ZSjJYZLj0tcZJTM0M
	 IMnTbUZ0D52x5RdbtKcynC9OJsA3g9xDotrSUnIdvgMVeDoXK8ppEnEJlafAQ1zBwK34t
	 KnPD0I+5ZvN7aN0Cfe1VgaUOWfhtBepSJc3j69pBlxPLS24AGhuvcSPn0zAW4yiiw8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DXBJ3n85lKmV09nI21/ptdboDt8UFWdjcqNYJ0S4maw=;
	b=yYkMkCRtNmEfiAuSO0HS+l3nQ2Ii807y4fziEiNjpDHLm9vLlJqWW29t3u+ul9vu3vF9
	 HywXBQ6rq1+lA2HhiZbF7woQWVcGUVbt1f+4k0XrKeNcZgWO/MU5di6rmXB/B4Uo5f6oH
	 lRSxYeUb3P9dFyT4XfrVlwl9bNacNT1QYStk3FjKtT1ZNKKVGxDYhhvIkUH7/yPn27sG/
	 t+1wID0gL5yYVPypM9OjiCNSTVT0xR0QdPtzu6yuRf7a7TPagYk5QIWuD86xwTQuh9L8+
	 DELfHx+Tb2kQ0G9tfV/7/P7++clYECUG46d094HFS31sFidc7JLcs3BE0b2Q+7qmEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=3B9f9TV6;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=d2lZk9UV;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11F5606A697
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11F5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=3B9f9TV6;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=d2lZk9UV
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950604; bh=DXBJ3n85lKmV09nI21/ptdb
	oDt8UFWdjcqNYJ0S4maw=; b=3B9f9TV6gx5uCBZwWIFe7acWlsLlPCWlmpm7ohjFKmB7FT9X0W
	uOzgnsRMJPBsteT+OxCcDfHAVdLR1YlDKDDQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950604; bh=DXBJ3n85lKmV09nI21/ptdb
	oDt8UFWdjcqNYJ0S4maw=; b=d2lZk9UVb30FOestnjyKuyJY6goG5m8Iu7+5f6Qmu2znhTONHK
	kvxc+VErG0r9ylVpoQtno084KaWCzWJzmOEuwBuMoG26Ynq9TES19jLFiMZEJ5J+R1QF2h1NNz3
	iA/qDyZaFWNKj85GseeiJZ4IX2jR1qxtSzWpEZJLY8t3du6IGDTMAuJCY12+B4Tf3ddgLaS5EqX
	U1dhbsnWTLrAqAmmpMJ1kOcE/4ZaNEhUFQvRjgF5ufHxdMaE+SkY6Xb+rFgrCo3zvnN0iPSI1jV
	0VUhHvbzZtGW1KxD3r+6wcJlI7LLBtVX+yvQyLCFvtso0Evs+xMhg6CYzHchQs5BnvA==;
Message-Instance: m=1; h=sha256:ju2m0s0XJnu0ywE208g/8xCnsv4f9q3ueknrLzfO
	pu0=:ABljqPMcvSxZBSoB8umihj1KglFjvw3hjYBHkZnymlA=;
DKIM2-Signature: i=1; m=1; t=1797950604; d=mainlining.org; mf=PHNldG90YXVA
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
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:+HK56PNqJ0IVzwwwJtQuTf84HjO0
	iFfa2jFpCQYzpH5GgcJwf38Ttx0TxWppLXya0BosMGZTjBK3CQpPp3E2Cw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABQgL0I=|v2-rsa-20261206:rsa-sha256:ZNgTSh6qg4Gk5CboHwPW+YpBiMzv
	Bz1RTTYI8MJMZOSxUn2qJO+Y+4fmFUC1q5Cl3rk1Luh385DV3W5zWk0Z+dylRxwm3eLzNUBy
	Skz1JeU3HBb+p3C1HKJzHKRJKrqcuHPAs48BsQGygfTUwMhNEjIw31wjYYBDEYGyNav9gbI9
	J+ng/Mqh1eFZeK/Cq9m73Bim1d5uDYxKlKceAffEvL1TT7quKtTeaXqsVJLkNeuN0iitd29E
	MHABMO7Nn5FJLrBsXCgdCH9cNwDN4SZRvPDcaQOQQKi7EOs1UgqWhzuZvKctTS07s/o8xNRn
	iVusvge3CQ9xL/xhuppJ+xj3Yg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:19 +0300
Subject: [PATCH v4 05/16] dmaengine: qcom: bam_dma: add a polling API for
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
Message-Id: <20261222-qcom-ipa2-support-v4-5-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=8546;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=ABljqPMcvSxZBSoB8umihj1KglFjvw3hjYBHkZnymlA=;
 b=ZgTaG5TkZ5C0PNlmdmgx7sOx6NTwhT+4LwF+LjOU7tkQsL9JjRNwr30bTGdulJu5KO5gUp9lk
 Y7dP34y2GEnAhDeoQut35zWoHmbjm+fkuoI4Jc1aTsMXV33ioKtu/As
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
 drivers/dma/qcom/bam_dma.c       | 194 ++++++++++++++++++++++++++++-----------
 include/linux/dma/qcom_bam_dma.h |   4 +
 2 files changed, 145 insertions(+), 53 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 8bab23c2481a..22d45e5774e0 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -947,75 +947,163 @@ static void bam_update_rx_result(struct bam_chan *bchan,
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
+static void bam_start_dma(struct bam_chan *bchan);
+
+/**
+ * bam_dma_poll() - retire completed descriptors without an interrupt
+ * @chan: BAM DMA channel
+ *
+ * Some BAM instances never raise their completion interrupt (the IPA BAM
+ * on some Qualcomm SoCs is one).  Clients can call this periodically to
+ * process finished descriptors and complete their cookies.  The call is
+ * a no-op, and does not wake the device, when the channel has neither
+ * descriptors in flight nor transfers queued.
+ *
+ * The channel lock is taken with interrupts disabled, and the BAM clock
+ * is held via runtime PM across the register accesses.  Probe marks the
+ * device pm_runtime_irq_safe(), so the call is safe from any context,
+ * including timer and softirq context.  Besides retiring completed
+ * descriptors, it starts transfers queued on the channel once the
+ * hardware has freed up space for them.
+ *
+ * The call reports no result: when the BAM cannot be resumed, the poll
+ * is skipped, and the next call retries it.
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
+	 * while the channel was busy, are started once the hardware has
+	 * retired enough descriptors to free up space.  Do it here
+	 * rather than scheduling the tasklet: on a channel without
+	 * completion interrupts nothing else would start them, and the
+	 * tasklet skips a channel that is still busy anyway.
+	 */
+	if (!list_empty(&bchan->vc.desc_issued) && !IS_BUSY(bchan))
+		bam_start_dma(bchan);
+
+	spin_unlock_irqrestore(&bchan->vc.lock, flags);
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
index b600078a6a3b..9ce1ee288db6 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -78,6 +78,8 @@ struct bam_dma_config {
 };
 
 #if IS_REACHABLE(CONFIG_QCOM_BAM_DMA)
+void bam_dma_poll(struct dma_chan *chan);
+
 int bam_dma_set_config(struct dma_device *dma_dev,
 		       const struct bam_dma_config *config);
 #else
@@ -88,6 +90,8 @@ int bam_dma_set_config(struct dma_device *dma_dev,
  * requires the engine at runtime must have CONFIG_QCOM_BAM_DMA=y;
  * otherwise the stubs report failure.
  */
+static inline void bam_dma_poll(struct dma_chan *chan) { }
+
 static inline int bam_dma_set_config(struct dma_device *dma_dev,
 				     const struct bam_dma_config *config)
 {

-- 
2.98.0

