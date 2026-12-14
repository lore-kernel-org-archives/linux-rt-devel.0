Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275703;
	b=cqzOuvpoPgkN2czAAy5I3AJbhAon432e+6hYk5O+2IaVtf9dMyiLBD7MPyLbjMg3yVHc
	 FFahcxIUIsyjqCm7dDKv4qZe/Rxf5QHLVy13DpVPiTBPXFM4W77ON5DbwmVY4ZhKI28aT
	 Jqm+JSuZDBL5ArFYOh3xZ5+CjB46pjnEmavVYywKffj7wRiO1/WjnZwYCdIfcbNduh9nE
	 ea9Wotl56guK+dDVaMCAkJ1yd1PXzr/yqlV4kpGLaiec6NGDCuM0Vg5M3E1/CmJqsU3vo
	 fXqGqZDWvaEqONP4GorqjdGLO5czxzYSaYg8WE5gUCbmHs5YaVrWYht1tXLVQp3UywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=os4yf5n1rTF4ALBgN6ZkA2GCAtXVWoJRLAb7GN8FT5k=;
	b=HECSgj5+HHSJcwZxbreADKFO1SAAgwFSR4HC5eejOsuf+JCrhwMj3Qipc2pAizdKjDwQ
	 JgVGwmXDWh0dMNptYZMXAGP0Se9OAWabR+fph3N7+hvfHr1k8g8h20/2aAMbFbJ7KJSzn
	 7apOElIR8WLjqwpByFCwSnguSysEd5xwtHPh4QYHK3Ziesna3lMPHFeCSTpCgYP9F0vlT
	 dZfXlkmhrleBhZSed/zIsCCfNxRg9YvFR8SEjR6oSnuA72MWV7pejFP6nGCJ/5aShgI+1
	 yYll9SGn3oYy70s5E4tTvGXIVeW0r8XwVZXAJqtNaLBNNuYqnzFo9cERTEFYOhUTKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExNgmIev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF3F606A321;
	Mon, 14 Dec 2026 19:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExNgmIev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1331F01565;
	Mon, 14 Dec 2026 19:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275703;
	bh=os4yf5n1rTF4ALBgN6ZkA2GCAtXVWoJRLAb7GN8FT5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ExNgmIevw+9QrjO2RWXbv0YQSl6P+jaceCR7rXuZ1IW+a8Y15pr/11jL2VDmbvYe4
	 L6fkQgCTA44wQ2KM4DvtGoVCg+kIvyaN8GNZnqGb7bKR/4saEjmd4d2c7taXZIEl3Z
	 0uFcSW2STrigXeHaRT0vu3ql9xLvlmVkLnah7rHeoPbRrHr7WBa+5QmvhNfN6uisXH
	 myEfAC7RR3n4dXVwz0TQLTlkLWP/O/st0hw299hcLOBYCjszuQ5XzohpJf+3WXbdgL
	 HuayFf5u1XFkiHYivAbWFF7r1N5I4B5s296RS81VqQjknuupuOPaTcVMRgud09OY1J
	 I2w3fkkkQKhjQ==
Message-ID: <sashiko-outbox-269335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/16] dmaengine: qcom: bam_dma: add a runtime
 configuration API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-4-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-4-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dmaengine: bam_dma: bam_dma_set_config() export breaks =3Dy/=3Dm
  and scoping
- [Medium] dmaengine: bam_dma: bam_dma_set_config() ignores remote
  control/power modes
- [Medium] dmaengine: qcom: bam_dma: use IS_REACHABLE() for
  bam_dma_set_config()
- [Low] dmaengine: qcom: bam_dma: missing BAM_CNFG_BITS macros in public
  header
--

commit 5bf8248db9d2620ecf9e52b8303da26a32c3043f
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: qcom: bam_dma: add a runtime configuration API

This commit adds bam_dma_set_config() so DMA clients can override BAM global
workaround bits, descriptor and event thresholds, and RX interrupt
descriptor flags at runtime.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index d3db2c0978a87..851b8ea7a6d67 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c

[ ... ]

> @@ -486,6 +492,49 @@ static void bam_reset(struct bam_device *bdev)
>  	writel_relaxed(BAM_IRQ_MSK, bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
>  }
> =20
> +/**
> + * bam_dma_set_config() - configure a BAM instance at runtime
> + * @dma_dev:	the dma_device of the BAM instance to configure
> + * @config:	configuration values; zero fields keep the defaults
> + *
> + * A DMA client that needs a non-default hardware configuration calls th=
is
> + * before queuing transfers.  The engine programs the registers as given
> + * and stays agnostic of which client it serves.  It is safe to call aft=
er
> + * the instance has already been reset; the values are re-applied.
> + */
> +int bam_dma_set_config(struct dma_device *dma_dev,
> +		       const struct bam_dma_config *config)
> +{
> +	struct bam_device *bdev =3D container_of(dma_dev, struct bam_device,
> +					       common);

[Severity: Medium]
Should this configuration go through dmaengine_slave_config()
peripheral_config instead of exporting a direct symbol?

Exporting bam_dma_set_config() breaks the CONFIG_QCOM_IPA=3Dy and
CONFIG_QCOM_BAM_DMA=3Dm build (undefined reference to bam_dma_set_config),
and even an IS_REACHABLE() stub would silently return -EOPNOTSUPP at
runtime and break IPA v2.x probe.  It also relies on an unchecked
container_of() on struct dma_device and stores per-pipe settings
(event_threshold and rx_int_desc) in controller-global bdev->config with
no per-channel scoping or teardown.

Sibling Qualcomm DMA drivers (gpi.c and qcom_adm.c) pass vendor settings
via peripheral_config/peripheral_size, which dispatches through
dmaengine_slave_config() across all =3Dy/=3Dm combinations.

[ ... ]

> +	ret =3D pm_runtime_resume_and_get(bdev->dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	bdev->config =3D *config;
> +
> +	val =3D readl_relaxed(bam_addr(bdev, 0, BAM_CTRL));
> +	val &=3D ~bdev->config.ctrl_clr;
> +	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
> +
> +	writel_relaxed(bdev->config.desc_threshold ?: DEFAULT_CNT_THRSHLD,
> +		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
> +	writel_relaxed(bdev->config.cnfg_bits ?: BAM_CNFG_BITS_DEFAULT,
> +		       bam_addr(bdev, 0, BAM_CNFG_BITS));

[Severity: Medium]
Can bam_dma_set_config() touch global registers on remotely controlled or
remotely powered BAM instances?

When bdev->controlled_remotely is set, global registers (BAM_CTRL,
BAM_DESC_CNT_TRSHLD, BAM_CNFG_BITS) are owned by a remote execution
environment and writing them can trigger an xPU fault or corrupt remote
configuration.  When bdev->powered_remotely is set, bdev->bamclk is
optional so pm_runtime_resume_and_get() does not power the hardware, and
calling this before active_channels > 0 accesses unpowered MMIO, risking a
bus stall or SError.

[ ... ]

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index 97e136a8d59a4..e07fdece9258c 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -10,6 +10,47 @@
>  #include <linux/bits.h>
>  #include <linux/dmaengine.h>

[ ... ]

> +struct bam_dma_config {
> +	u32 ctrl_clr;		/* bits to clear from BAM_CTRL workaround field */
> +	u32 cnfg_bits;		/* BAM_CNFG_BITS value (0 =3D engine default) */
> +	u32 desc_threshold;	/* BAM_DESC_CNT_TRSHLD (0 =3D engine default) */
> +	u32 event_threshold;	/* per-pipe BAM_P_EVNT_GEN_TRSHLD (0 =3D hw defaul=
t) */
> +	bool rx_int_desc;	/* RX pipes use interrupt descriptors, not EOT */
> +};

[Severity: Low]
Should the BAM_CNFG_BITS bit definitions also be exported in this header?

ctrl_clr has BAM_DMA_CTRL_* macros defined right above, but all
BAM_CNFG_BITS macros remain private in drivers/dma/qcom/bam_dma.c, forcing
clients to pass raw magic bitmasks for cnfg_bits.

> +
> +#if IS_ENABLED(CONFIG_QCOM_BAM_DMA)
> +int bam_dma_set_config(struct dma_device *dma_dev,
> +		       const struct bam_dma_config *config);
> +#else
> +/*
> + * The engine is not built: provide stubs so that clients treating BAM
> + * as an optional transport still compile and link.
> + */
> +static inline int bam_dma_set_config(struct dma_device *dma_dev,
> +				     const struct bam_dma_config *config)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif

[Severity: Medium]
Should this guard use IS_REACHABLE(CONFIG_QCOM_BAM_DMA) instead of
IS_ENABLED()?

IS_ENABLED(CONFIG_QCOM_BAM_DMA) is true when CONFIG_QCOM_BAM_DMA=3Dm, so a
built-in client such as CONFIG_QCOM_IPA=3Dy sees the extern declaration
instead of the inline stub and fails to link vmlinux with an undefined
reference to bam_dma_set_config.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D4
