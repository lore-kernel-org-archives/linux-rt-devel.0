Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275704;
	b=CeOU12R4MZIE2lMB/fe7TJZpHn4+Et6qlLnQSM6JKIr0+K9O5KvavpnJcTgbGvpp+8I5
	 9Dt1lWFpT5Zi/R4o48GK4m0UGfAAUZSPuFqRg1WZkkvoQx+wzTQ2kGt9zegq8LSDaRa1a
	 YpWK67HiEJHtsPIlNVNfuSXUeHmMPES3K/SSJSajSSc44FW3xZ6/cOjETcD0gl5l5cirm
	 aiJHTHoF9C8gv9mS1pvEZDAtg7ZFpDZqrRNnm+GND6cofImn+YiAP1EE2TVL6Y9S937BK
	 m5OURBlE17mDr3pMzqFdRziOa+zwjNq5p3DCrp25tmREOdhCsB4GbRtq/jX53Fgo9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ETg3rTe3pIOlIVIJ+uzljS/yr57x6QKBxbP0Z/S7K0k=;
	b=RnA/HuQKY6i0PqMI3Zw/eXZ3GpH/QsU1zzRMIAZ6Bhp6/qRahhcb8jEMaJHUHmn0lUma
	 yECvzvPIWGazUFSs6jyjjvTvvKF3h2GWxr+l6MeFTKntM/Aekvy+iv6RFqiethSSj9aHh
	 1QWiJBWSwOf/VBRTY0UoVxaxsbgTj8zKBZuMFSTNlxUavEdi4Dz1z8SInfSkP+56qV83t
	 bukYoaJ51R0svExjyRNWjRMJroZzaBd0gfdR0ZpXiPDwldkr/6WvtFS8sr4qMMDRuzxun
	 wtKxTXRvhpD4X6zzRXBq3vs28S32KQpf3Y5A+tnWHm12ByohFjehOgZ7KJ9FTh0H8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOQMnbPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA14F606A327;
	Mon, 14 Dec 2026 19:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOQMnbPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6D961F01564;
	Mon, 14 Dec 2026 19:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275704;
	bh=ETg3rTe3pIOlIVIJ+uzljS/yr57x6QKBxbP0Z/S7K0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BOQMnbPzlGrTkKakAHxcxd/X+tgpFiPOyZvDa/IXm9IwMEMivhPW7XaOnL+FmPi+O
	 SWZtIxvDn/sFk/XecMt7NxFgFh1QLpPLBeDpC+F1s5Yvz5q2jBEUZYuszvwetLXS2r
	 anSsyhDXwnLUInp53B8YmeoG1Tw1p4RQyvhdK8r9S0bZVdxAEFDl1iebwNFBTELBf1
	 b/cCGQRsxb9jVDGe2X5CaF8jG687v9Ech1Hqmh1gX+lMl7xbcg7a5YJpl0hSqNjfxW
	 eKfY/ICpfoKJdzIcAP87s9xHmfYHDvBb9ePDaYCGP/cCOlVgCpwrlJ8uHObKDhJWvM
	 Nm3AclAs+GCUw==
Message-ID: <sashiko-outbox-269336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/16] dmaengine: qcom: bam_dma: add a polling API
 for completed descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-5-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-5-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:15:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: qcom: bam_dma: spurious dma_tasklet() scheduling
  in bam_dma_poll()
--

commit 692fbc284a52e9deba7d23bd82dfee8e09327c17
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: qcom: bam_dma: add a polling API for completed descriptors

This commit factors descriptor completion out of process_channel_irqs()
into bam_chan_process_done() and exports bam_dma_poll() so clients on
BAM instances without completion interrupts can poll for finished
transfers.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index 851b8ea7a6d67..d0314cf22f936 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -951,75 +951,149 @@ static void bam_update_rx_result(struct bam_chan *=
bchan,

[ ... ]

> +void bam_dma_poll(struct dma_chan *chan)
> +{

[ ... ]

> +	spin_lock_irqsave(&bchan->vc.lock, flags);
> +
> +	bam_chan_process_done_locked(bchan);
> +
> +	/*
> +	 * Descriptors split across FIFO batches, and transfers queued
> +	 * while the channel was busy, are started by the tasklet; on a
> +	 * channel without completion interrupts nothing else schedules
> +	 * it.
> +	 */
> +	work =3D !list_empty(&bchan->vc.desc_issued);
> +
> +	spin_unlock_irqrestore(&bchan->vc.lock, flags);
> +
> +	if (work)
> +		tasklet_schedule(&bdev->task);
> +
> +	pm_runtime_put_autosuspend(bdev->dev);
> +}

[Severity: Medium]
Can this spuriously schedule bdev->task when the channel FIFO is still
full?

When IS_BUSY(bchan) is true and transfers wait in bchan->vc.desc_issued,
every bam_dma_poll() before hardware retires a descriptor schedules
bdev->task.  dma_tasklet() then sweeps all bdev->num_channels channels
under spin_lock_irqsave(), only to skip bchan because IS_BUSY() is true.

Since bam_dma_poll() already holds bchan->vc.lock and a runtime PM
reference, it could check !IS_BUSY(bchan) and call bam_start_dma(bchan)
directly under the lock (like bam_issue_pending()), avoiding the
spurious tasklet wakeups and extra softirq and runtime PM overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D5
