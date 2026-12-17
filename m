Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489528;
	b=VRmwQEJBGwsFMwQirt38WbfpcJbavENUZLNg5k6eI4yDiMaM0q2KGiKCSAwaLIRHGGxm
	 hxuLs5LgDsQ/E/DHjx/4ZGWXZ9ThWe09XmfeSf7RTkE7Ogq2Uhy1uPe3jQqysAjqLuSnp
	 +IODkW0kHRTXsXVzx/gYvOR2slyeh4CIOJffWb9eTWqibskkP1QrAlG8NxFD/1bSf4laS
	 gLkGQ6QZIhsi17qh2LLjzmyFmCohDwZyBwq7GzLoZwqTgpHX48mx1T2/TGFIP3dx4Pu8y
	 8u0CCVlkRoaT1QekoOVe0rsJpqIUkcMzLFzUgQbFCiztyb/z7yW9ZZB1CvUEmOh9e8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v22GKo8NhTmHi5tcqzBllmTpZTszgkqizjpYLIUO9g0=;
	b=2FBLOXTRklk5K2llJZtqIpujbqz2SaBIaZl55KGKyiMN9+u8setxrIjcpagkLQ93gfuj
	 oYfxxgWFnP/rX64RRPsjX3TVxfPJNDldUWU0uVIcnGC/2z/XOW7yJVhSpYx9JOgrMr/4+
	 GWk4h7FSIbB1w9JEvMNarw2vSNiolB3mJOXpL9bcnAJPlj7GHWu6mxjTKX7O+hTkNuTQD
	 9em4NnmN/ksa9yBbdOfseUdLelfdI/faADS/QJeV+zKm9YR/mWmdH37Mgrx21LC917Ydq
	 lcfz+natqFTgA2QelDij+YiL4Vc2394cXDSJhSHNDZ6xPTjbhJHh508U6eF+QAZKJZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aj+7IT30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6081A606A31D;
	Thu, 17 Dec 2026 06:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aj+7IT30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20A21F00936;
	Thu, 17 Dec 2026 06:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489527;
	bh=v22GKo8NhTmHi5tcqzBllmTpZTszgkqizjpYLIUO9g0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aj+7IT30Vx/JZNmuZwsHV8HslcgmHnlAHuR19LRBj2uWOXCUcx/sObp1JgfGHodsN
	 KOV2E2A6grRrZ5iQ1PHEJkYcwih58LguCJCxQ1qagMdEqU0dPJBDj6GXeapGxSncmz
	 ScbUpA3qjOAC2SIxNeQULQfKfoK9rOsPkvFMrsKAHGYdWhEkUbtrGbBzCqbldaOpm1
	 7kzN907Fgise0MrvHYSiOBF35iD44HrlPHsFMcKIN3uvlXH1TvX1OOjyGdna2XtMFS
	 xfFu1lGn+jKQVsZxAeSMmhSs7ZNl8piW+/4Qel/56FT88UJRufmIDIVFMCSPumAbc7
	 0VGslqHnYZ7cg==
Message-ID: <sashiko-outbox-274612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-safety_fix-v5-2-29d639b506a1@oss.qualcomm.com>
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-2-29d639b506a1@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 06:38:47 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
- [Medium] net: stmmac: incomplete XGMAC_MTL_ECC_CONTROL mask and
  ungated DCEIE
- [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
- [Medium] net: stmmac: XDP guard breaks safety lifecycle on link and
  XDP transitions
- [Medium] net: stmmac: data race on xdp_prog and TOCTOU with
  phylink_resolve()
- [Medium] net: stmmac: safety_lock adds single-IRQ overhead and false
  sharing with state
- [Low] net: stmmac: commit message omits hdmaee, 5 ethtool stats, and
  XDP gate
--

commit de8a9d594c2bcd5dd54db6669178d3868f81ebd7
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit disables and drains MAC safety interrupts during hardware
setup and on link-down transitions, re-enables them on link-up when XDP is
not enabled, adds per-feature safety gating for XGMAC3, and serializes
safety register accesses with a new spinlock.

> Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> mask all FuSa interrupt enables and drain stale status registers when
> called with a zeroed safety_cfg.
[ ... ]
> Rework stmmac_safety_feat_configuration() to accept a boolean enable
> parameter. Call it with false in stmmac_hw_setup() to drain and suppress
> safety interrupts before the safety IRQ handler is registered, and with
> true in stmmac_mac_link_up() to re-enable safety features after link is
> established. Also call it with false in stmmac_mac_link_down() to
> suppress safety interrupts during link-down/up cycles.
>
> Several functional changes:
[ ... ]
> - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
>   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_errors[]
>   exposes a new RXFCES ethtool -S counter.

[Severity: Low]
The commit message does not match all of the changes in the diff:

- struct stmmac_safety_feature_cfg also adds hdmaee, and
  dwxgmac3_mtl_errors[] exposes six new ethtool -S counters (SCES, SAMS,
  SUES, RXFCES, RXFAMS, and RXFUES), not just RXFCES.
- stmmac_mac_link_down() and stmmac_mac_link_up() gate
  stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled(priv),
  which is not mentioned.
- The disable-and-drain path in dwxgmac3_safety_feat_config() and
  dwmac5_safety_feat_config() runs for any non-NULL safety_cfg, not only a
  zeroed one, and dwxgmac3_safety_feat_config() also adds per-field
  safety_cfg gating.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/e=
thernet/stmicro/stmmac/dwmac5.c
> index 37e70b82c8b56..79114ec86432b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
> =20
> -	if (!safety_feat_cfg)
> +	if (safety_feat_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
[ ... ]
> +	} else {
>  		safety_feat_cfg =3D &all_safety_feats;
> +	}

[Severity: Medium]
Should the status-register drain run even when safety_feat_cfg is NULL?

All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() takes the
else branch in both dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config() and skips draining the ECC and DPP/FSM
status registers before re-enabling interrupts.  If a status bit latched
after stmmac_hw_setup() started MAC/DMA, or during a link-down cycle while
XDP was enabled, re-enabling on link-up fires a spurious safety interrupt
and can trigger an adapter reset via stmmac_global_err().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index 1fd501728b184..36f16976abe54 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -277,10 +277,20 @@
[ ... ]
>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)

[Severity: Medium]
Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?

Each correctable-error interrupt enable bit in XGMAC_MTL_ECC_INT_ENABLE
matches its 4-bit-strided CES bit in XGMAC_MTL_ECC_INT_STATUS, where
dwxgmac3_mtl_errors[] puts SCES (MTL SGF GCL) at bit 16 and RXFCES (MAC
RXF) at bit 20.  With BIT(16), enabling mrxfee in
dwxgmac3_safety_feat_config() leaves MAC RXF correctable-error interrupts
masked while enabling SGF GCL correctable-error interrupts instead.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..909fb1aa4a7cf 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
[ ... ]
> @@ -841,26 +843,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
[ ... ]
> +	if (safety_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> +		writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +		       XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +		       XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +		       XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_ECC_CONTROL);
[ ... ]
> +	/* 5. Enable DMA Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>  	value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
> -	value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> +	if (safety_cfg->tsoee)
> +		value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);

[Severity: Medium]
Can the raw writel() to XGMAC_MTL_ECC_CONTROL leave omitted active-high
disable bits cleared (enabled) on the disable path and clobber unrelated
control bits?

The disable mask sets bits 0-4, 6, and 16, leaving bit 5 (between TSOED
and HDMAED, corresponding to DMA Descriptor Cache ECC) at 0 on both the
disable and enable paths.  Because XGMAC_DMA_ECC_INT_ENABLE only gates
correctable-error interrupts, leaving a checker enabled during
stmmac_hw_setup() allows an uncorrectable or address-mismatch error to
assert the safety IRQ before request_irq().  Using a read-modify-write
with the complete disable mask would avoid this.

Separately, step 5 still enables XGMAC_DCEIE unconditionally for any
non-zero safety_cfg rather than gating it on a safety_cfg field.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/e=
thernet/stmicro/stmmac/stmmac.h
> index fcc395321816f..997945cfb703b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -362,6 +362,8 @@ struct stmmac_priv {
>  	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
>  	unsigned int num_svlans;
>  	int sfty_irq;
> +	/* protect safety register reads/writes */
> +	spinlock_t safety_lock ____cacheline_aligned_in_smp;
>  	struct stmmac_msi *msi;

[Severity: Medium]
Does putting ____cacheline_aligned_in_smp on safety_lock alone still leave
it sharing a cacheline with priv->state, and add lock overhead to the
single-IRQ datapath?

____cacheline_aligned_in_smp aligns the start of safety_lock without
trailing padding, so msi, dbgfs_dir, and the hot read-mostly priv->state
field pack into the same 64-byte cacheline.  When safety_lock is acquired
in stmmac_safety_feat_interrupt(), it dirties that cacheline and causes
false sharing with readers of priv->state in stmmac_xdp_xmit(),
stmmac_xsk_wakeup(), and the multi-MSI RX/TX handlers.

In addition, on ASP-capable devices without a dedicated sfty IRQ
(priv->sfty_irq <=3D 0), stmmac_interrupt() calls
stmmac_safety_feat_interrupt() on every RX/TX/DMA interrupt, paying
spin_lock/spin_unlock (or rt_mutex on PREEMPT_RT) overhead on every
interrupt and serializing the primary ISR against link transitions.
Moving safety_lock to its own cacheline (or the end of struct stmmac_priv)
and using disable_irq()/synchronize_irq() on the cold configuration path
would avoid both regressions.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15a3fa41879c2..d0ca4506c3a52 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1086,11 +1086,44 @@ static int stmmac_mac_finish(struct phylink_confi=
g *config, unsigned int mode,
[ ... ]
>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);

[Severity: Medium]
Does gating stmmac_safety_feat_configuration() on
!stmmac_xdp_is_enabled(priv) leave safety hardware out of sync across XDP
attach and detach?

If the link comes up without XDP (enabling safety features) and an XDP
program is attached on the running interface, stmmac_xdp_set_prog() calls
stmmac_xdp_release() and stmmac_xdp_open() without disabling or draining
safety hardware before freeing and re-requesting IRQs, and later
stmmac_mac_link_down() calls (including __stmmac_release() and suspend)
skip disabling safety features.  Conversely, if XDP is attached before
link-up, stmmac_hw_setup() disables safety features and
stmmac_mac_link_up() skips re-enabling them, leaving safety permanently
disabled even after XDP is detached until the next link flap.

> @@ -1200,6 +1233,9 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: Medium]
Can stmmac_xdp_is_enabled(priv) here race with stmmac_xdp_set_prog() and
re-enable safety interrupts while IRQs are unregistered?

stmmac_xdp_is_enabled() performs a plain unlocked read of priv->xdp_prog,
and phylink_resolve() invokes stmmac_mac_link_up() and
stmmac_mac_link_down() without holding rtnl_lock(), while
stmmac_xdp_set_prog() updates priv->xdp_prog and cycles IRQs under
rtnl_lock() without stopping phylink:

CPU0 (stmmac_xdp_set_prog)        CPU1 (phylink_resolve)
stmmac_xdp_release()
  stmmac_free_irq()
xchg(&priv->xdp_prog, NULL)
                                  stmmac_mac_link_up()
                                    !stmmac_xdp_is_enabled(priv)
                                    stmmac_safety_feat_configuration(true)
                                      <-- enables safety IRQs early
stmmac_xdp_open()
  stmmac_request_irq()

This causes a data race on priv->xdp_prog and re-opens the pre-registration
safety IRQ storm window on XDP detach; the reverse interleaving on XDP
attach can also re-enable safety features after attach completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-safety_fix=
-v5-0-29d639b506a1@oss.qualcomm.com?part=3D2
