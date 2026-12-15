Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313343;
	b=3PecyfyQ2dOqBVU6drA+NzwUx2aUkLTcn0LFLaqNJIl242yUV6ofhIsw82t57hDLno10
	 tsf1QBdA/Byz2ZaKvhQ8wtmdOvx52WiSQc+sb4Dc8R19Ulu9pFizOFNlvnx6Pg1IBlVnV
	 ZCW2cTG+24wa1AnFN2HnH2aJggtqirEAA0kTvwfZfQEENLZBfvcZVztQH2yGzGCcll1AV
	 onRbsi7XtDfzPk2gFflMykYENcjv5t5vclWqg/g5AG9Fboy/fj7xl4nvU/2O2uPJDwTck
	 Sa2jf25a/VygfH8pXofQiMMLmjGB4HtTdMyROGil+yw6/AI7VwKSW5lSgWcBKWMtt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bSIfD8NcpVPZgF46tkqyqqMT+HHU2GoT+GlXb3CfenE=;
	b=PgfEqwH1v1G0qCm6vMRdr1BN/Tgh07pL5xPYRNQZvWqzZY1K4wEyH4vVYtstkwo6xQ5k
	 sHe3HGmYOee+B26tKuyqQiItmDHih4htUYLozfS8QZ8i43vc5Nb7ZiwpWbXlSkk0XWByu
	 OvbcSqjind4O5wjxbZdTA16j1xWsGtcCsjDyLWWf9RF28gSIYhlgpzozV7uQJqo2irTD4
	 kcO4k4xuRuorsF5wQVgYvJuyM9DLZ1ga7W4lixy9+QnObv/O21V+gwqLBXrYh1eRuQ8/U
	 AZu7Im/xZ2WAYQnDwP4HR/cS3o/j67OAq3gHQCyi1OeFyHTrezIFY4vVa9nODbfOiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kr3YTN7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6635606A31D;
	Tue, 15 Dec 2026 05:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kr3YTN7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BCC71F00936;
	Tue, 15 Dec 2026 05:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797313342;
	bh=bSIfD8NcpVPZgF46tkqyqqMT+HHU2GoT+GlXb3CfenE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kr3YTN7RXL6Ba7ejyBdj1jpYi3/ZJdplCtyB9F7xJ6fPSBNY/ZBbZUPDOohVbjBHR
	 /ipYEVzp/LYaJ+kh37FX3Zemj0fP/HPO82g1EH6FCGMqff31Uhge4NMe3jsB9eOgKh
	 +LYcz8v6lccGT0gbAT34NfZFHIZbv2/uqFz+XE3Op6OC54UOuLJWfc3PSeHG7sgSgp
	 FIF3Tr2eyOrIWJ5s35pHM24QXj6oPw4lDyOc0zNqELtrKLvXtjkjvOe5PUHVgkLznB
	 nhMPNQE0nu5/ncebW+CM2CLYEFHo+GPm7ncaB0SbZEGtD1fTrJDZqHrRHK1gfYstsi
	 9H1mUmyUu9wWA==
Message-ID: <sashiko-outbox-270022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-safety_fix-v4-2-46e0555123c9@oss.qualcomm.com>
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
 <20261214-safety_fix-v4-2-46e0555123c9@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 05:42:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: stmmac: XDP reopen leaves safety IRQs armed and races
  with link-up
- [Medium] net: stmmac: NULL safety_cfg skips drain and XGMAC gating is
  inconsistent
- [Medium] net: stmmac: safety_lock adds per-IRQ overhead and false
  sharing with state
- [Low] net: stmmac: missing RXF AMS/UES entries in
  dwxgmac3_mtl_errors[]
--

commit 38e1b9f8e39567868082f15974896227c8e33315
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit disables and drains MAC safety interrupts during
stmmac_hw_setup() before IRQ registration, toggles safety features on
link up and link down, and adds safety_lock to serialize safety register
accesses with the interrupt handler.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..0c363fff4f0ab 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -713,7 +715,7 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_=
errors[32]=3D {
>  	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
>  	{ true, "RPUES", "MTL RX Parser Memory Error" },
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
> +	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 16 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */

[Severity: Low]
Should bits 17 and 18 also be populated for MAC RXF address-mismatch
and uncorrectable errors (RXFAMS and RXFUES)?  Every other MTL memory
in dwxgmac3_mtl_errors[] defines the full 3-bit CES/AMS/UES triplet,
and leaving bits 17 and 18 as invalid UNKNOWN entries causes
dwxgmac3_handle_mtl_err() to log "UNKNOWN: Unknown Error" and omits
them from ethtool -S.

[ ... ]

> @@ -841,26 +843,107 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg,
>  			    unsigned int csr_clk_mhz)
>  {

[ ... ]

> +	if (safety_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> +		writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +		       XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +		       XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +		       XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_ECC_CONTROL);
> +
> +		value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);

[ ... ]

> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_cfg->mrxfee && !safety_cfg->tsoee &&
> +		    !safety_cfg->mrxpee && !safety_cfg->mestee &&
> +		    !safety_cfg->mrxee && !safety_cfg->mtxee &&
> +		    !safety_cfg->prtyen && !safety_cfg->tmouten &&
> +		    !safety_cfg->edpp && !safety_cfg->epsi)
> +			return 0;
> +	} else {
> +		safety_cfg =3D &all_safety_feats;
> +	}
> =20
> -	/* 2. Enable MTL Safety Interrupts */
> +	/* 3. Enable ECC control based on safety_cfg */
> +	value =3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +		XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +		XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_RXFED;

[ ... ]

> +	/* 5. Enable DMA Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>  	value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
> -	value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> +	if (safety_cfg->tsoee)
> +		value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);

[ ... ]

> @@ -869,10 +952,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, u=
nsigned int asp,
>  	if (asp =3D=3D 0x4)
>  		return 0;
> =20
> -	/* 4. Enable Parity and Timeout for FSM */
> +	/* 6. Enable Parity and Timeout for FSM */
>  	value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> -	value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> -	value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> +	if (safety_cfg->prtyen)
> +		value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> +	if (safety_cfg->tmouten)
> +		value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
>  	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);

[Severity: Medium]
Should the status-register drain also run when safety_cfg is NULL?
All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() skips
draining stale status registers before enabling safety interrupts in
both dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config().
Any fault latched during MAC or clock setup will then immediately fire
a safety interrupt and trigger stmmac_global_err() on link up.

There are also a few gating inconsistencies in
dwxgmac3_safety_feat_config() for non-NULL partial configs:

- The enable path overwrites XGMAC_MTL_ECC_CONTROL without
  XGMAC_MTL_ECC_CONTROL_HDMAED and unconditionally sets XGMAC_DCEIE in
  XGMAC_DMA_ECC_INT_ENABLE, enabling HDMA and descriptor-cache ECC on
  any non-zero safety_cfg.
- XGMAC_MAC_FSM_ACT_TIMER is programmed whenever csr_clk_mhz is
  non-zero without checking safety_cfg->tmouten, unlike
  dwmac5_safety_feat_config().
- The all-zero guard checks !safety_cfg->epsi even though epsi is
  unused in this function, so a config with only epsi set bypasses the
  disable-only return.
- Adding mrxfee to struct stmmac_safety_feature_cfg leaves it zero in
  callers that only populate the existing fields, disabling MAC RXF ECC
  via XGMAC_MTL_ECC_CONTROL_RXFED.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15a3fa41879c2..8ee35a3b0c7aa 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -1200,6 +1232,8 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: Medium]
Can XDP reconfiguration on a running interface leave safety interrupts
armed across stmmac_request_irq() and race with stmmac_mac_link_up()?

stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
under rtnl_lock without stopping phylink or calling stmmac_hw_setup().
stmmac_xdp_release() frees IRQs and halts DMA/MAC without calling
stmmac_safety_feat_configuration(priv, false), and stmmac_xdp_open()
calls stmmac_request_irq() without draining safety status first (and
leaves safety hardware armed on error paths).

Because phylink stays active and phylink_resolve() does not hold
rtnl_lock, link-up can also re-enable safety hardware during the XDP
reopen window:

CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq()
    stmmac_stop_all_dma()
    stmmac_mac_set(..., false)
                                  stmmac_mac_link_up()
                                    stmmac_safety_feat_configuration(
                                      priv, true)
  stmmac_xdp_open()
    stmmac_request_irq()          <-- safety IRQ armed and undrained

If a safety status bit latches during teardown or concurrent link-up,
stmmac_request_irq() in stmmac_xdp_open() triggers the same safety IRQ
storm (and RCU stall on PREEMPT_RT) fixed for __stmmac_open().

[ ... ]

> @@ -3152,8 +3186,13 @@ static bool stmmac_safety_feat_interrupt(struct st=
mmac_priv *priv)
>  {
>  	int ret;
> =20
> +	if (!priv->dma_cap.asp)
> +		return false;
> +
> +	spin_lock(&priv->safety_lock);
>  	ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
>  			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> +	spin_unlock(&priv->safety_lock);
>  	if (ret && (ret !=3D -EINVAL)) {
>  		stmmac_global_err(priv);
>  		return true;

[Severity: Medium]
Does taking safety_lock here add per-IRQ overhead and cacheline false
sharing on the datapath in single-IRQ mode?

When no dedicated sfty IRQ is configured (priv->sfty_irq <=3D 0),
stmmac_interrupt() calls stmmac_safety_feat_interrupt() on every
RX/TX/DMA interrupt, executing a spin_lock()/spin_unlock() cycle (or
rt_mutex acquire/release on PREEMPT_RT) around the MMIO reads.  In
struct stmmac_priv, safety_lock sits on the same cacheline as
read-mostly sfty_irq and state, so dirtying safety_lock on every
interrupt causes cross-CPU cacheline bouncing with stmmac_xdp_xmit()
and stmmac_xsk_wakeup() reading priv->state.

Serializing the cold stmmac_safety_feat_configuration() transitions
with disable_irq()/synchronize_irq(), or moving safety_lock to its own
cacheline, would avoid the datapath regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-safety_fix=
-v4-0-46e0555123c9@oss.qualcomm.com?part=3D2
