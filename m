Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037063;
	b=H+v0osWkQuB4qbrlS1gDjmlNEnk6Qk3vi+vF20Q/Wsu7bKAihbypsyPZQ2XK8TyTE7jx
	 FSFJRXmdYkzfyRhxLO3HCLr4KvpWG9CE3z7QrM/IwUtBs2vTGEfvu4eO98KYAufyAbuIf
	 xqDx/VjIu/GElPLDlBYIx/IQQCnlzE+IeOzlMjqMIl8f/S26TCEBGDKUhYa6tfUCfhMkK
	 DHeoHpeVxV5Y2+vEQxpyc/uXfGGQHS9Ngo9VYbLlzHPrJRrirOev7PhBPW+Q8Csrn7NWZ
	 XNH68DLEfXMkovThPiMyDmRNodVM6YjI57LmEoz79xSFX0wjqchtdAeVgL/GE+FXbLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DlLOjjoW1C8uA89HQ2SRy9UgSm99bqNbnrwXuKO5TG4=;
	b=RJlbESeJys1XyPzvHa78ZB8onl/mMcu7+xb2G+fZ1Vr12rkrvehVJ6nosl+fEEGLk7ws
	 5hTTLNRvePH67VluNJ641YJEJlKUjRba/1/UkCnrdPuV3gxEVdzp8U3gMzSMbEmRNxhrY
	 5SpHQXmWF6GuiAld6907eATgfYXpqkVGDbmSLQql1AXHq2AECFlAB1YWVtLjEoWbkYEGy
	 lbwLxBFIhiArDrNQYq3I7uShSFJLmlvOije8EP1MjURBu2PgC70RDHYAWjfEOj3ZCZ9Au
	 gHA6/qmuik/r8oPgLAy7YMeQeHAwbcTzMC5hwPq4K+e4/xG10L2/BHXr/qenwnDCLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDbZmlMv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2250606A33E;
	Wed, 23 Dec 2026 14:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDbZmlMv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265B21F000D9;
	Wed, 23 Dec 2026 14:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037063;
	bh=DlLOjjoW1C8uA89HQ2SRy9UgSm99bqNbnrwXuKO5TG4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EDbZmlMvcF6vUXAwxjcWeGuBf5mp5Jh16wj7UvHX8pv7dyY8A3ftO+mjlYwO8aq6y
	 dBZXvHAOUCGPOPhoFxOC9Uz9rfahE9mVN+VfsSLLiKOfNTi9AnQzYsuPmaEmPWZCPi
	 vT/kkO/y8ALP49Bcbilwx5pgIfjtCLCOo68/KTq/GpxmSYl8urNB1wZkdBbCnULs0i
	 yi2WIi75fipWSOyo8i3ujF3ddi7OHIiQ4t8Pvb/F4kq48/ALITvE0vRGCX5XVNlVhr
	 X6vYuVlUteMFaGGl1JHZaKvtG40bIfFbG6SZqWfKQuj8SeGeRz8MEJiSY5Opbfnr6h
	 PEV5RS5ujHZLw==
Message-ID: <sashiko-outbox-286300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/16] dmaengine: qcom: bam_dma: add a polling API
 for completed descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-5-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-5-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: bam_dma: bam_dma_poll() skips queued transfers if
  uninitialized
- [Low] dmaengine: qcom: bam_dma: silent void bam_dma_poll() stub
  contradicts comment
--

commit eca4c78a58116d2bdd8b79f2b511fee2b460d7e1
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: qcom: bam_dma: add a polling API for completed descriptors

This commit refactors BAM channel descriptor retirement out of the IRQ
handler into bam_chan_process_done_locked() and exports bam_dma_poll() so
clients can poll for completed descriptors on BAM instances that do not
raise completion interrupts.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index 8bab23c2481a2..22d45e5774e01 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -947,75 +947,163 @@ static void bam_update_rx_result(struct bam_chan *=
bchan,

[ ... ]

> +void bam_dma_poll(struct dma_chan *chan)
> +{
> +	struct bam_chan *bchan =3D to_bam_chan(chan);
> +	struct bam_device *bdev =3D bchan->bdev;
> +	unsigned long flags;
> +	bool work;
> +	int ret;
> +
> +	spin_lock_irqsave(&bchan->vc.lock, flags);
> +
> +	/*
> +	 * Don't wake the device for a channel with neither descriptors in
> +	 * flight nor transfers queued.
> +	 */
> +	work =3D bchan->initialized &&
> +	       (!list_empty(&bchan->desc_list) ||
> +		!list_empty(&bchan->vc.desc_issued));
> +
> +	spin_unlock_irqrestore(&bchan->vc.lock, flags);
> +
> +	if (!work)
> +		return;

[Severity: Medium]
Can gating work on bchan->initialized strand queued transfers?

If pm_runtime_get_sync() fails on the first bam_issue_pending() ->
bam_start_dma() call before bam_chan_init_hw() runs, descriptors stay
queued on bchan->vc.desc_issued with bchan->initialized still 0.  Later
bam_dma_poll() calls then return early and never start them.

Dropping the bchan->initialized check here would let bam_dma_poll() start
those transfers, since an idle uninitialized channel already has both
lists empty, bam_chan_process_done_locked() checks bchan->initialized,
and bam_start_dma() initializes the hardware on demand.

[ ... ]

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index b600078a6a3bd..9ce1ee288db61 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h

[ ... ]

> @@ -88,6 +90,8 @@ int bam_dma_set_config(struct dma_device *dma_dev,
>   * requires the engine at runtime must have CONFIG_QCOM_BAM_DMA=3Dy;
>   * otherwise the stubs report failure.
>   */
> +static inline void bam_dma_poll(struct dma_chan *chan) { }
> +
>  static inline int bam_dma_set_config(struct dma_device *dma_dev,
>  				     const struct bam_dma_config *config)
>  {

[Severity: Low]
Does the void bam_dma_poll() stub contradict the comment directly above
it?

The comment says the stubs report failure when CONFIG_QCOM_BAM_DMA is not
reachable, which holds for bam_dma_set_config() (-EOPNOTSUPP), while
bam_dma_poll() returns void and silently does nothing.

A built-in client calling bam_dma_poll() without first checking
bam_dma_set_config() when CONFIG_QCOM_BAM_DMA=3Dm would silently drop polls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D5
