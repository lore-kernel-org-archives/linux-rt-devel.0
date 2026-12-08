Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732051;
	b=uMhOzhSC7vzFnFJP9vi/xsvFSFsz98TuKb5tglXoNiJXbWL5xc19mEytR2dFMzVIHcVr
	 /EgeVzUXD4QKm+sQG5oybnUy1aUa3YiXNFr9YCYpFNOb8NdAfH7VbvrMczOATpdj/PryB
	 uaELqIH7uA7VtSUZhDetuXtb+hPvP1CgEj+XKQkL6Zq9/dd9BTWczUZAtXXwBziMfCEfd
	 PIwJmSnPuZIBTE3pqQ67k49Qk7wc6Jxg5KZvjNwpI6xKIh/9Oeufuzab1sYQFw3Af+3j0
	 2pMz1/ulqpNAPCcx166XnosaqHLmlgp0UNXuOxAjkFL0Ys2220VuAJp/+Fi7eC4lq1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x5xjneviu3e86xC1oUGnRCIe+PAM3nsLg4A0S6m1ADE=;
	b=HZywPRG+SGoxEkte3oSmqnWygUf4blxnHAxvHm/7B1yt6R3+dijk5bZhYgMGXGPS+91t
	 9GWXg3g/4LwLZGG0CgOPHW0Z83bPNfri3JPvvr/gXrG76ZbuOuC7LG5PiUe/tEue3pW+g
	 9DRHls01stM8tIHTTx9+qfn+iNeKJvr2GRWiMmAabRZdG7aR0A2vSuCR1S8+iMUWfvCp1
	 U8Cdrr4ZTT3OPfxztO4/3f6k6cL6/F/lvD0Ecm6y1cpde3Fprup5HGzb/DgWc5B5H5oJK
	 vI0K5nZGKEWBES8vwPKMVQ5gvfpGajeeFmvg5ARc8NI3L7U1SZjTbSdCutT308TXoGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cc22JG6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D032C606A333;
	Tue,  8 Dec 2026 12:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cc22JG6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827761F00A06;
	Tue,  8 Dec 2026 12:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732051;
	bh=x5xjneviu3e86xC1oUGnRCIe+PAM3nsLg4A0S6m1ADE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cc22JG6YPzjQ/uV6pvU7a8t3sNQBe93HBOSo+eRn8eSWW6fAZTfFJFXjYEazsEB7k
	 zVt4Hl8GOfT7ukefWzbnaU5knl/GBOT/ZapxNQl2kuplg/4BRcyszCZ1EoqGBQ4Rtm
	 3cQ7pofdESyRi+hf2emMwhAE6diXRPlz7TrA0prpLYgIPmWaRyZVUU2q7XeokObU81
	 nSev3w0ANIW+takSSs2+CHRlxOdkMFaKs4Kl/k1X53TyxqoPpu7egt2dJ7SjjPyNu4
	 JumPiN5xiWC/fLU2sDdF8bBmYXVb3UH6hyLwSAtl/ilZS4zNXzxMACdK2lPWwq5V8j
	 mamE/Uc2UFz8g==
Message-ID: <sashiko-outbox-256424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 12:14:11 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] net: stmmac: phylink_start() races ahead of
  stmmac_request_irq() on sfty_irq
- [High] net: stmmac: stmmac_xdp_open() leaves sfty_irq disabled and
  unbalanced
- [High] net: stmmac: disable_irq() on IRQF_SHARED sfty_irq breaks
  co-sharers
- [High] net: stmmac: dwmac5_safety_feat_config() enables IRQs on
  disable path
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits W1C clear on
  MAC status
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() touches FSM/DPP
  when asp =3D=3D 4
- [Medium] net: stmmac: XGMAC_RXFCEIE enabled unconditionally without
  error entry
- [Medium] net: stmmac: request_irq() auto-enables safety MSI before
  disable_irq()
- [Medium] net: stmmac: inverted safety IRQ enable/disable order and ISR
  race
- [Medium] net: stmmac: incomplete FuSa drain on NULL safety_cfg and
  hw_setup()
- [Medium] net: stmmac: unbalanced disable_irq() on stmmac_mac_link_up()
  early return
- [Low] net: stmmac: link-event netdev_info() spam and commit message
  mismatch
--

commit 534ec35a2461c456f3fe679dc97d786d53fd2c50
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit updates dwxgmac3_safety_feat_config() to mask safety interrupts
and drain stale status registers when given a zeroed safety_cfg, disables
safety features during stmmac_hw_setup() and disables priv->sfty_irq after
request_irq(), and toggles safety features and priv->sfty_irq on link up
and link down.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 09194b9d8322e..38de6ff944397 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -839,26 +839,80 @@ static int
>  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg)
>  {

[ ... ]

> +	if (safety_cfg) {
> +		/* 1. Mask all safety interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> +
> +		value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> +		value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> +		writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> +
> +		value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> +		value |=3D XGMAC_DPP_DISABLE;
> +		writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);

[Severity: Medium]
Should the FSM and DPP register accesses here (and the
XGMAC_MAC_DPP_FSM_INT_STATUS and XGMAC_DMA_DPP_INT_STATUS reads/writes
below) be skipped when asp =3D=3D 0x4?

The enable path later in dwxgmac3_safety_feat_config() returns early when
asp =3D=3D 0x4 because those cores only implement ECC protection for extern=
al
memory without on-chip FSM or data-path parity blocks.  Running this path
unconditionally reads and writes unimplemented registers on asp =3D=3D 0x4
hardware during stmmac_hw_setup() and stmmac_mac_link_down().

> +		/* 2. Drain stale status registers */
> +		readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);

[Severity: Medium]
Does this need to write the read value back to
XGMAC_MAC_DPP_FSM_INT_STATUS?

dwxgmac3_handle_mac_err() clears this register with a read followed by a
writel() of the same value.  A bare readl() leaves write-1-to-clear MAC
DPP/FSM fault bits latched, which can keep the safety interrupt line
asserted across request_irq().

[ ... ]

> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> +		    !safety_cfg->mestee && !safety_cfg->mrxee &&
> +		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
> +		    !safety_cfg->tmouten && !safety_cfg->edpp &&
> +		    !safety_cfg->epsi)
> +			return 0;
> +	} else {
> +		safety_cfg =3D &all_safety_feats;
> +	}

[Severity: Medium]
When safety_cfg is NULL, which is the default on Device Tree platforms,
this else branch skips draining stale safety status registers before
re-enabling safety features on link up.

In addition, stmmac_hw_setup() calls stmmac_safety_feat_configuration(priv,
false) before stmmac_mac_set() and stmmac_start_all_dma(), and the disable
path only clears correctable ECC interrupt enables without touching
XGMAC_MTL_ECC_CONTROL.  Any uncorrectable or newly latched fault after MAC
and DMA start therefore stays pending until link up and can immediately
trigger a safety interrupt and interface reset.

> +	/* 4. Enable MTL Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> -	value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> -	value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> -	value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> -	value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> +	value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> +	if (safety_cfg->mrxpee)
> +		value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> +	if (safety_cfg->mestee)
> +		value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error */
> +	if (safety_cfg->mrxee)
> +		value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> +	if (safety_cfg->mtxee)
> +		value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> =20
> -	/* 3. Enable DMA Safety Interrupts */
> +	/* 5. Enable DMA Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> -	value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
> -	value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> +	value |=3D XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable Error */
> +	if (safety_cfg->tsoee)
> +		value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);

[Severity: Medium]
Why is XGMAC_RXFCEIE (BIT(16)) added and unconditionally enabled here
without being mentioned in the commit message or wired into
dwxgmac3_mtl_errors[]?

dwxgmac3_mtl_errors[16] is still { false, "UNKNOWN", "Unknown Error" }, so
an RXF correctable error logs as UNKNOWN and dwxgmac3_safety_feat_dump()
skips index 16.  Neither XGMAC_RXFCEIE nor XGMAC_DCEIE is gated by
safety_cfg either, so a caller enabling only a subset of features still
enables both interrupts.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index ca4c7fb11b73f..86e022cdf6ecc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_confi=
g *config, unsigned int mode,
>  	return 0;
>  }
> =20
> +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, bo=
ol en)
> +{
> +	if (priv->sfty_irq > 0 && priv->sfty_irq !=3D priv->dev->irq) {
> +		if (en)
> +			enable_irq(priv->sfty_irq);
> +		else
> +			disable_irq(priv->sfty_irq);
> +	}
> +}
> +
> +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, b=
ool en)
> +{
> +	if (priv->dma_cap.asp) {
> +		if (en) {
> +			netdev_info(priv->dev, "Enabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> +						  priv->plat->safety_feat_cfg);
> +		} else {
> +			netdev_info(priv->dev, "Disabling Safety Features\n");
> +			struct stmmac_safety_feature_cfg disable_cfg =3D {};
> +
> +			stmmac_safety_feat_config(priv, priv->ioaddr,
> +						  priv->dma_cap.asp, &disable_cfg);
> +		}
> +	} else {
> +		netdev_info(priv->dev, "No Safety Features support found\n");
> +	}
> +}

[Severity: High]
Does passing an all-zero disable_cfg break DWMAC5/GMAC4 platforms that use
dwmac5_safety_feat_config()?

Only dwxgmac3_safety_feat_config() was updated to treat an all-zero
safety_cfg as a disable-and-drain request.  When dwmac5_safety_feat_config()
receives disable_cfg =3D {}, it never clears previously enabled bits or dra=
ins
status registers and still unconditionally sets RPCEIE, ECEIE, RXCEIE,
TXCEIE, and TCEIE, so stmmac_hw_setup() actively enables MTL and DMA ECC
interrupts before request_irq() and stmmac_mac_link_down() leaves them
enabled.

[Severity: Low]
Because stmmac_safety_feat_configuration() is now called on every link up
and link down, these netdev_info() calls will log on every link transition,
including "No Safety Features support found" on all hardware without ASP
support.

Separately, the commit message does not match the diff: it states the
disable call is at the end of stmmac_hw_setup() and refers to an existing
re-enable call after request_irq(), while omitting both
stmmac_safety_irq_configuration() and the new XGMAC_RXFCEIE bit.

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
> +	stmmac_safety_feat_configuration(priv, false);
> +	stmmac_safety_irq_configuration(priv, false);
> +

[Severity: Medium]
Is the ordering of safety feature configuration and IRQ enable/disable
inverted in stmmac_mac_link_down() and stmmac_mac_link_up()?

CPU0 (phylink_resolve)               CPU1 (<hardirq>)
stmmac_mac_link_down()
  stmmac_safety_feat_configuration(priv, false)
    dwxgmac3_safety_feat_config()
      readl/writel(STATUS)           stmmac_safety_interrupt()
                                       dwxgmac3_safety_feat_irq_status()
                                         readl/writel(STATUS)  <-- data race
  stmmac_safety_irq_configuration(priv, false)
    disable_irq(priv->sfty_irq)

On link down, hardware registers are modified and drained before
disable_irq() synchronizes in-flight ISRs; on link up, enable_irq() unmasks
the line before stmmac_safety_feat_configuration(priv, true) runs, letting
stale faults fire immediately.  Even with the order swapped, there is no
lock serializing stmmac_safety_feat_configuration() against hardirq handlers
on shared dev->irq, multi-MSI sfty_ce_irq/sfty_ue_irq, or WoL
stmmac_resume() where priv->sfty_irq remains enabled until phylink_resume().

[ ... ]

> @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_irq_configuration(priv, true);
> +	stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: High]
Can phylink_start() in __stmmac_open() race ahead of stmmac_request_irq()
and call stmmac_mac_link_up() before priv->sfty_irq is requested and
disabled?

__stmmac_open() calls phylink_start(priv->phylink) before
stmmac_request_irq(dev), and phylink_resolve() runs asynchronously without
rtnl_lock():

CPU0 (__stmmac_open)                 CPU1 (phylink_resolve)
phylink_start(priv->phylink)
                                     stmmac_mac_link_up()
                                       enable_irq(priv->sfty_irq) <-- WARN
                                       stmmac_safety_feat_configuration(tru=
e)
stmmac_request_irq(dev)
  request_irq(priv->sfty_irq, ...)
  disable_irq(priv->sfty_irq)        <-- depth =3D 1 while link is UP

On fixed-link, in-band PCS, or already-linked PHY setups, this triggers
unbalanced enable_irq() warnings, re-enables FuSa interrupts before
request_irq(), and leaves desc->depth at 1 while the link is up so the next
link down pushes depth to 2 and permanently disables priv->sfty_irq.  In
addition, if stmmac_request_irq() fails and jumps to irq_error,
phylink_stop() can invoke stmmac_mac_link_down() and call
disable_irq(priv->sfty_irq) on an unrequested or already-freed IRQ.

[Severity: Medium]
What happens if stmmac_mac_link_up() hits the unsupported-speed early
return before reaching stmmac_safety_irq_configuration(priv, true)?

For example, genphy_read_status() can leave phydev->speed as SPEED_UNKNOWN
while phydev->link is set, causing stmmac_mac_link_up() to return early
without calling enable_irq(priv->sfty_irq) while phylink_link_up() still
marks the link up.  On the next link down, stmmac_mac_link_down() calls
disable_irq(priv->sfty_irq) a second time, bumping irq_desc->depth from 1
to 2 so later valid link-up events only decrement depth to 1 and leave
safety interrupts silently masked.

[ ... ]

> @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct net_=
device *dev)
>  			irq_err =3D REQ_IRQ_ERR_SFTY;
>  			goto irq_error;
>  		}
> +		/* disable the irq at bootup and only enable at link up */
> +		stmmac_safety_irq_configuration(priv, false);
>  	}

[Severity: Medium]
Does calling request_irq() with flags 0 here auto-enable priv->sfty_irq
before stmmac_safety_irq_configuration(priv, false) disables it?

Without IRQF_NO_AUTOEN, __setup_irq() immediately starts and unmasks the
exclusive MSI line before request_irq() returns, leaving a window where an
already-asserted safety fault can fire and storm before disable_irq() runs.

> @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_dev=
ice *dev)
>  			irq_err =3D REQ_IRQ_ERR_SFTY;
>  			goto irq_error;
>  		}
> +		/* disable the irq at bootup and only enable at link up */
> +		stmmac_safety_irq_configuration(priv, false);
>  	}

[Severity: High]
Can disable_irq(priv->sfty_irq) break other devices sharing this
IRQF_SHARED interrupt line?

Calling disable_irq() masks the entire line at the interrupt controller,
starving co-sharing devices whenever the Ethernet link is down.  Worse,
when __stmmac_release() closes the device while desc->depth is 1,
stmmac_free_irq() calls free_irq(priv->sfty_irq, dev) without balancing the
disable; because another action remains on the shared IRQ, __free_irq()
does not reset desc->depth and the shared line stays disabled permanently.
Masking should be done in the MAC hardware registers before request_irq()
rather than toggling the Linux IRQ line.

[Severity: High]
Does stmmac_xdp_open() leave priv->sfty_irq disabled and unbalanced when an
XDP program is attached or detached on a running interface?

stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
without stopping or restarting phylink.  stmmac_xdp_open() calls
stmmac_request_irq(), which disables priv->sfty_irq (desc->depth =3D 1), and
because phylink already considers the link up, stmmac_mac_link_up() never
runs to re-enable it; the next link down or close then calls disable_irq()
again and pushes desc->depth to 2, permanently disabling safety interrupts
on subsequent link-up events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-safety_fix=
-v1-0-ff8edc23f44c@oss.qualcomm.com?part=3D2
