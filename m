Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037063;
	b=npYDuoIM2hez+/iWck7wOWog+1x4RXiAF8VrOoz6dwyNEOh4MC3oWlrMw/7ymoS4PFYa
	 JDEIZgF9a1/Zz7tqM9oOipMkQSN4ZnKBekd02vkmE+RHUrHlxy1aihmhFGZgHNTyA3/R3
	 50geHlKswC+AT1j5L/yF0l6oWEZ6nvF4hF8k2Nwq0/my/OwAMnTRCVEaDPUN9HQnPo7fI
	 qA5JM8LBq4gDMkQ7JHatCtEi3dcoXiSUNtqD72gdiV4djVhfj9Z7wskqnj1fAz9NsJF6K
	 kKEuKJyPSMVzO4pZ9b44JpRldjiD6R7EV3XvHaG5CAkFV69CO/dW99NF5L1HC48+6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rcsjRV5WpXsiCls0EPcjF0dptV3/90NL8STGKFWhhmc=;
	b=NP/M2bRvhix9ssTg72CP294CYmcYfwZ+5GdjXfUyOsYTKHZaBxuB4A+wuchFHXBQF0pH
	 vyxhz2dRHxz4XIVk3qYFhlAKhOln0DmP9OqoGLexKoojAzxbVh/WBvuW/vghKV1syqHBJ
	 fp4LXPrcBFTYX+0o7aU8GsmJ1rnaw//iTOGkwwIxs3xzFbtaNP0BpFLeGeyR2YPLcRk23
	 MGKRC4Bga2RjXamgf+NmyK05+1nFPcRHY6B9ZmzY7aj5dJc5oFiaUrv0/HFFo4VBZOl6/
	 5P19jalkg4xxYaqzQEjt5UqyjpiM/OpfupTL33hbMiA9suY0jIvmPlJRLrYZljzZ66A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CieSx3Ba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07340606A339;
	Wed, 23 Dec 2026 14:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CieSx3Ba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081661F000DB;
	Wed, 23 Dec 2026 14:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037062;
	bh=rcsjRV5WpXsiCls0EPcjF0dptV3/90NL8STGKFWhhmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CieSx3BaMyqqOk+0GFd4x+gaV5i29p0o5mJic3SgJXpzJe7TjjXfYuMmoS80/q7Gk
	 Ttgv9lySIAxOHUE296Hap1arcnEPAnRmHuU3XfCRUXnVuP6stOA43WSIY68oZo3T0r
	 VfJ+5QQb7UJid0XiZL84nvCIah1QWhgyRAO+xRjRfFU3L2FGSL6mEzbsG9R9jYJwZD
	 Me1KIj4SgT9Kg/b+hwoAuiOA9r52sHAV4GmULa1TvPERSYkxiXYgZWbuoyjS4oA135
	 tHWIMEy/YxD8URpW9vKKjJ1I7ZBcxxN0HPgQGOe1i9C/YXrxW+AeXXBqWxqWUpxDgp
	 2LobSyLGynrBg==
Message-ID: <sashiko-outbox-286299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/16] dmaengine: qcom: bam_dma: add a runtime
 configuration API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-4-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-4-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: bam_dma: bam_dma_set_config() breaks =3Dy/=3Dm and
  channel scoping
- [Low] dmaengine: bam_dma: dead config code in bam_reset() and BAM_CTRL
  mismatch
--

commit 1698f927f08ca89c11364965fe61bf0e013e7a54
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: qcom: bam_dma: add a runtime configuration API

This commit adds bam_dma_set_config() to let DMA clients configure BAM
workaround bits, descriptor and event thresholds, and RX interrupt
descriptors at runtime instead of through device tree.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index d3db2c0978a87..8bab23c2481a2 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c

[ ... ]

> @@ -467,16 +430,20 @@ static void bam_reset(struct bam_device *bdev)
>  	/* make sure previous stores are visible before enabling BAM */
>  	wmb();
> =20
> +	if (bdev->config.ctrl_clr)
> +		val &=3D ~bdev->config.ctrl_clr;
> +
>  	/* enable bam */
>  	val |=3D BAM_EN;
>  	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
> =20
> -	/* set descriptor threshold, start with 4 bytes */
> -	writel_relaxed(DEFAULT_CNT_THRSHLD,
> -			bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
> +	/* set the descriptor count threshold */
> +	writel_relaxed(bdev->config.desc_threshold ?: DEFAULT_CNT_THRSHLD,
> +		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
> =20
> -	/* Enable default set of h/w workarounds, ie all except BAM_FULL_PIPE */
> -	writel_relaxed(BAM_CNFG_BITS_DEFAULT, bam_addr(bdev, 0, BAM_CNFG_BITS));
> +	/* Enable the workaround bits the client configured */
> +	writel_relaxed(bdev->config.cnfg_bits ?: BAM_CNFG_BITS_DEFAULT,
> +			bam_addr(bdev, 0, BAM_CNFG_BITS));

[ ... ]

> +	/*
> +	 * The global registers belong to the remote execution
> +	 * environment, and the hardware may be unpowered from the
> +	 * AP's point of view (the clock is optional in that case).
> +	 */
> +	if (bdev->controlled_remotely || bdev->powered_remotely)
> +		return -EOPNOTSUPP;

[ ... ]

> +	val =3D readl_relaxed(bam_addr(bdev, 0, BAM_CTRL));
> +	val &=3D ~bdev->config.ctrl_clr;
> +	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));

[Severity: Low]
Can any of the bdev->config branches in bam_reset() actually be reached?

bam_reset() is only called from bam_init() during probe (before the device =
is
registered, when bdev->config is always zero) and from bam_alloc_chan() when
bdev->powered_remotely is set.  Because bam_dma_set_config() rejects
powered_remotely instances with -EOPNOTSUPP, bdev->config is always zero at
every bam_reset() call site.

Also, bam_reset() reads BAM_CTRL before asserting BAM_SW_RST and writes back
that pre-reset value after deasserting it, so the ctrl_clr mask operates on
stale pre-reset bits rather than post-reset hardware defaults.  In
bam_dma_set_config(), passing ctrl_clr =3D 0 only executes val &=3D ~0 and =
never
restores BAM_CTRL bits cleared by an earlier call, even though the kernel-d=
oc
states that zero fields keep the defaults.  Finally, the comment above the
remote check conflates controlled_remotely with powered_remotely, since
powered_remotely instances are still reset locally in bam_alloc_chan().

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index 97e136a8d59a4..b600078a6a3bd 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h

[ ... ]

> +struct bam_dma_config {
> +	u32 ctrl_clr;		/* BAM_DMA_CTRL_* workaround bits to clear */
> +	u32 cnfg_bits;		/* BAM_CNFG_BITS value (0 =3D engine default) */
> +	u32 desc_threshold;	/* BAM_DESC_CNT_TRSHLD (0 =3D engine default) */
> +	u32 event_threshold;	/* per-pipe BAM_P_EVNT_GEN_TRSHLD (0 =3D hw defaul=
t) */
> +	bool rx_int_desc;	/* RX pipes use interrupt descriptors, not EOT */
> +};
> +
> +#if IS_REACHABLE(CONFIG_QCOM_BAM_DMA)
> +int bam_dma_set_config(struct dma_device *dma_dev,
> +		       const struct bam_dma_config *config);
> +#else
> +/*
> + * The engine is not built, or is a module that built-in code cannot
> + * link against: provide stubs so that clients treating BAM as an
> + * optional transport still compile and link.  A built-in client that
> + * requires the engine at runtime must have CONFIG_QCOM_BAM_DMA=3Dy;
> + * otherwise the stubs report failure.
> + */
> +static inline int bam_dma_set_config(struct dma_device *dma_dev,
> +				     const struct bam_dma_config *config)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif

[Severity: Medium]
Does exporting bam_dma_set_config() under IS_REACHABLE(CONFIG_QCOM_BAM_DMA)
break built-in clients when QCOM_BAM_DMA is built as a module?

Both CONFIG_QCOM_BAM_DMA and CONFIG_QCOM_IPA are tristate with no Kconfig
dependency between them.  With CONFIG_QCOM_IPA=3Dy and CONFIG_QCOM_BAM_DMA=
=3Dm,
built-in IPA compiles against the -EOPNOTSUPP stub and fails probe at runti=
me
even after qcom_bam_dma.ko loads and hands out live DMA channels.

When both are built as modules, calling an exported symbol also adds a hard
module dependency on qcom_bam_dma even on GSI-only platforms.  In addition,
taking a generic struct dma_device * with an unchecked container_of() bypas=
ses
dmaengine dispatch, and storing per-pipe event_threshold and per-channel
rx_int_desc in controller-global bdev->config leaves them without per-chann=
el
scoping or teardown.

Passing this configuration through dmaengine_slave_config() via
peripheral_config and peripheral_size, as drivers/dma/qcom/gpi.c and
drivers/dma/qcom/qcom_adm.c do, would work across all =3Dy/=3Dm combinations
without hard module coupling or unchecked container_of() casts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D4
