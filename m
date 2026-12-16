Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381675;
	b=y0/taKWci8Je5RZAVeftg4MOjY7JugPHONpYsghWX2/CkNCwaZ8q0aJx/rlOn5zGm98p
	 vtWiJgCw4PFrt+PCbsbGkqUBSEwy+i+34tHEgsTaxWgkY5lNmRyIlBzGxGjQ+DRl32oua
	 KeCdslgXQ6mTUj6MLa1GSv8YPusdnZbCaEOTlEPptVGY8N12yJ/AUrkKyN9bO38lKjc/5
	 dtFH/syd6+xf12bSYEW3SlbW/zmcCMYoZOi5NAIDPWE+F8/ToMaQepHoqIG4WoUpBXtSW
	 XXVFZX7C3fxKvsbtgjqHKSDDBHSk6nKIZnfpqL3zUj4KnzsDAYBfgYx6N7u7T9yQzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yX0O8haMsdaGMOSvaghokGUMG7BeuxkfuyoeeGAlxjs=;
	b=1vKu0PO/8o4YmkEcepjm9mUnMhgneT28PLlkdxLA938/ZrBZhP2oGTrOYKXLNfSBval+
	 rGX3wILxVGWhXlXBoJle9/dDPtVaX7YyUZyaTagCFKYXYsZ1BfFLTw1a8HTwhyIh4auyo
	 VQO7K8DJ0jlY/GUcePXrPMI9iaH2W+cMQqPeLJ9rwshRZBj+rkCG1RkF8nPyAXjuGT4dS
	 Js+2Nvc0hSo+h/+VcXf4wXOlPDqEkeqx00uc8K/nOi6RLhaPuKlIkxSAXGT3DbdoCFrys
	 /F8k9CzlhMDLsjS9ePfoH3USp4RupqWU60UH4YMqmFPZwRwcBd58MGyR5uwmVjUwtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHlAme8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF951606A31F;
	Wed, 16 Dec 2026 00:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHlAme8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DCE21F00936;
	Wed, 16 Dec 2026 00:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381674;
	bh=yX0O8haMsdaGMOSvaghokGUMG7BeuxkfuyoeeGAlxjs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YHlAme8QECp4ZABuh2vvZ7wKh9mF5TLVXaogmT4PIczrxBAoAy2c/UGZXhW4PKjD6
	 knRQwRXnTcnDjh4eH/iKdED7vGE+KhVTk5qHXIj3OA/O3v9ouKRkBK7gEuT0JGLOV9
	 m3W3yd3AsV3T2eOa2JBjt6EhRvoftkvT3a8O5//f/LPN0aRHmKrDm9vg8lyb4lZtil
	 mpDzY4e53THXZTEWd84yC/lIxTRn1Q25NDEb8NrZh8++J+b7dThzrS2aBaG20QWQXA
	 NxlxbrTVCUECMFWvxNHqYKbcsdwynm9mZQvO9FS92MtjpofzC05D2GNGdSLE3Agic6
	 uETYFCHkNAGhw==
Message-ID: <sashiko-outbox-271723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next] net: stmmac: add platform flag to run NAPI
 in threaded mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sagar Cheluvegowda" <sagar.cheluvegowda@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
References: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 00:41:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: stmmac: netif_threaded_enable() in probe names kthreads
  napi/eth%d-0
- [Medium] net: stmmac: unconditional netif_threaded_enable() regresses
  non-RT NAPI path
- [Low] net: stmmac: probe netif_threaded_enable() spawns unused
  rxtx_napi kthreads
- [Low] net: stmmac: unused STMMAC_FLAG_USE_THREADED_NAPI encodes RT
  policy as hw flag
--

commit 876091606a4a9cd46e5ab774c2857919b9c0eeed
Author: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>

net: stmmac: add platform flag to run NAPI in threaded mode

This patch adds a STMMAC_FLAG_USE_THREADED_NAPI platform flag and calls
netif_threaded_enable() during __stmmac_dvr_probe() when the flag is set.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c9..d57d84e5994eb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -8327,6 +8327,9 @@ static int __stmmac_dvr_probe(struct device *device,
>  	/* Setup channels NAPI */
>  	stmmac_napi_add(ndev);
> =20
> +	if (priv->plat->flags & STMMAC_FLAG_USE_THREADED_NAPI)
> +		netif_threaded_enable(ndev);
> +

[Severity: Medium]
Will calling netif_threaded_enable() here leave every NAPI kthread
permanently named napi/eth%d-0?

At this point in __stmmac_dvr_probe(), register_netdev() has not yet
expanded ndev->name from "eth%d", and napi_enable() has not yet assigned
napi_id (it is still 0).  netif_threaded_enable() calls
napi_kthread_create() immediately, which formats the thread name as
"napi/%s-%d" once at creation time, and nothing in net/core renames it
later.

This breaks monitoring and PREEMPT_RT priority or affinity tooling such
as chrt and taskset that match kthreads by interface name and NAPI ID.
It also differs from writing 1 to /sys/class/net/<if>/threaded after
registration.

[Severity: Medium]
Could enabling threaded NAPI unconditionally regress non-PREEMPT_RT and
latency-sensitive workloads?

Setting NAPI_STATE_THREADED unconditionally causes ____napi_schedule()
to wake a kthread instead of running NET_RX_SOFTIRQ inline on the
interrupting CPU, even on non-PREEMPT_RT kernels.

This adds wakeup and context-switch latency per NAPI activation and
bounces ch->lock and descriptor ring state across CPUs when the kthread
migrates away from the IRQ CPU.  Even in the PREEMPT_RT UDP TX test,
average %sys rose from 31.38% to 37.82% with unchanged throughput.

[Severity: Low]
Does calling netif_threaded_enable() during probe spawn permanently idle
kthreads for unused NAPI instances?

stmmac_napi_add() registers ch->rx_napi, ch->tx_napi, and the mutually
exclusive AF_XDP ch->rxtx_napi for every channel.

Calling netif_threaded_enable() right afterward spawns up to 3 * N
persistent kthreads immediately, leaving all rxtx_napi kthreads idle
when AF_XDP zero-copy is unused and keeping all 3 * N kthreads alive
even if the interface is never brought up.

> diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> index a67f1f71eb284..5e8b839e61c77 100644
> --- a/include/linux/stmmac.h
> +++ b/include/linux/stmmac.h
> @@ -211,6 +211,7 @@ enum dwmac_core_type {
>  #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
>  #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
>  #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
> +#define STMMAC_FLAG_USE_THREADED_NAPI		BIT(17)

[Severity: Low]
Should this scheduling policy live in a new STMMAC_FLAG_* bit with no
in-tree user?

Unlike the other STMMAC_FLAG_* bits and existing netif_threaded_enable()
callers, which reflect fixed hardware properties or IRQ-topology
constraints (such as one IRQ serving multiple NAPIs), this flag encodes
a PREEMPT_RT scheduling preference for a platform with per-channel IRQs.

Userspace already has /sys/class/net/<if>/threaded and netlink
NETDEV_A_NAPI_THREADED to configure threaded NAPI per deployment without
adding an unused platform flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215004053.3250=
838-1-sagar.cheluvegowda@oss.qualcomm.com?part=3D1
