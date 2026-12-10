Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906753;
	b=NWJMIHp1NUSukuhJyhgqPEb5YQ46Wpe89AJ8tZckJUQLmX06tIYl7r8jB1EGAtQHZFbQ
	 fEVtwq46Ll3YhbrjYBC9K92zgt3utLKGzI6kTb9SqRlT5XcAnG662S9rwXEf9YuHj+SZz
	 Z1TngpKPLff6/zaSQW/XP/V9nQmio7U5yywmDCysfCktFajCWaLfDBJPGdZw7mmGqH0lB
	 3GNjOL9EVqtUY2wdv/OTjm5bCUnEaPgchT5Z8exu/Rsza8TBnl5uOdMe1QMqimBL7x7WD
	 ccR40PCpMZYf+w/Rsu/SefGOww9IvgZItF6dXewGjSiA1OBABQMMTgCx7ZTpLoWEpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=10QjegtwLOGz6MkKfpMBHhdTmUnW8IoWLMcXrp3Iwpg=;
	b=aeYO7G4AfFTh1TXaN9iqvBLf+7Uttb2NO8JyarBUU+OOo8ZfJN/9EHA/Id2sTZW06X4T
	 CZOGIgLGVjKCFplNTLrp10OprtW3NXjDIEKDKJDy7WbmJWWcalWd32W3b4jHAroVCElJp
	 iewvJMReDT4oVbBc+jSU3RG0ThwSKimmXpBe8xQwhPpooaknlLqvVztx37fQ/UI0mKWAW
	 5IWLk09+O1mtZXhmBeaP+LCw96oslFWIPRqUX6byzBSV4cRphRdh5LrcsqJiaXAYCZFKo
	 mmZd6XWhOtCfACPCoWPqzJ5Ro3TU0s//y2deB49wT30KSMHs4W+CXedKNtgJfkQCjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5KxzFw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB49606A330;
	Thu, 10 Dec 2026 12:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5KxzFw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2651F0092B;
	Thu, 10 Dec 2026 12:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906753;
	bh=10QjegtwLOGz6MkKfpMBHhdTmUnW8IoWLMcXrp3Iwpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h5KxzFw0kBdj7Srievs4Eut9CkTD9eMu3dFz/MGlqYXJLr/8cqRsUZYhr2DRDuRd5
	 u5fPQA1sNlPHwaXwLxiYx82SrKvqi2YmAgs/mZLY2EbH4kkwK0k7WLrRL+3IQMya5t
	 a+0EkAOsDRH5c89v2L/VuyL6JyyHumdmiaS8/w6WbBnqI4X1NqDsQPZPOnSlkk9/YY
	 ThqA6GbJqmIHuz1hk+599morbZQ6hV4QrwwHIHkLlVe44SbZ93XRJV/o3Ju6IM0iJu
	 nSJbcSgTsh4xiiLJeFXpPBlPEgnWAGburtiozqntlKEjG3vaSEwzVtJIb1hvpwpw5K
	 pFDV9G3Uxr1Lw==
Message-ID: <sashiko-outbox-261078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-safety_fix-v2-2-4412819ed6ef@oss.qualcomm.com>
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
 <20261209-safety_fix-v2-2-4412819ed6ef@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 12:45:53 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: stmmac: phylink_start() races ahead of
  stmmac_request_irq()
- [Medium] net: stmmac: dwmac5_safety_feat_config() does not disable or
  drain IRQs
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() silently deletes
  XGMAC_DCEIE
- [Medium] net: stmmac: unsynchronized safety register drain vs hardirq
  handler
- [Medium] net: stmmac: dwmac5_safety_feat_config() skips disable/drain
  on zero cfg
- [Low] net: stmmac: commit message contradicts diff and omits bundled
  changes
- [Low] net: stmmac: commit message misstates stmmac_hw_setup() drain
  placement
--

commit 35d2f5886868593f842810d2604d841937345bfd
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.
>
> Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt enables
> and drain stale status registers when called with a zeroed safety_cfg.
> Add such a call at the end of stmmac_hw_setup() before request_irq().
> When called with NULL, skip disable/drain and re-enable all features
> directly (the platform provides no per-feature config).
>
> Rework dwmac5_safety_feat_config() to return early if it is called with
> a zeroed safety_cfg.
>
> Rework stmmac_safety_feat_configuration() to accept a boolean enable
> parameter. Call it with false in stmmac_hw_setup() to drain and suppress
> safety interrupts before the safety IRQ handler is registered, and with
> true in stmmac_mac_link_up() to re-enable safety features after link is
> established. Also call it with false in stmmac_mac_link_down() to
> suppress safety interrupts during link-down/up cycles.
>
> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety I=
RQ")
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

[Severity: Low]
Several functional changes in this patch are not mentioned in the commit
message:

- dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
  before writing back XGMAC_MAC_DPP_FSM_INT_STATUS.
- struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
  XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_errors[]
  exposes a new RXFCES ethtool -S counter.
- XGMAC_DCEIE is deleted from dwxgmac2.h and dwxgmac3_safety_feat_config().
- stmmac_safety_feat_configuration() downgrades netdev_info() logs to
  netdev_dbg().

Should these changes be split out or documented in the commit message?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/e=
thernet/stmicro/stmmac/dwmac5.c
> index 37e70b82c8b56..eb14250eb0eef 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -204,8 +204,16 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
> =20
> -	if (!safety_feat_cfg)
> +	if (!safety_feat_cfg) {
>  		safety_feat_cfg =3D &all_safety_feats;
> +	} else {
> +		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
> +		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> +		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
> +		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
> +		    !safety_feat_cfg->epsi)
> +			return 0;
> +	}

[Severity: Medium]
Does returning 0 here leave DWMAC5/GMAC4 safety interrupts armed and stale
fault status undrained before request_irq()?

When stmmac_hw_setup() calls stmmac_safety_feat_configuration(priv, false),
it passes an all-zero disable_cfg.  On DWMAC5/GMAC4 controllers (including
qcom,sa8775p-ethqos, which uses the common sfty IRQ from 5c2215167d12
("net: stmmac: Add driver support for common safety IRQ")), this early
return turns the disable-and-drain call into a no-op without masking
MTL_ECC_INT_ENABLE or DMA_ECC_INT_ENABLE or draining the status registers.

Passing an explicit bool enable parameter or adding a dedicated disable
callback instead of overloading safety_feat_cfg (NULL vs all-zero) would
also avoid having each implementation inspect every struct field.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..5d74402d339e7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -841,26 +843,106 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg,
>  			    unsigned int csr_clk_mhz)
>  {

[ ... ]

> +		value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +
> +		value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +
> +		/* 2. Disable and drain FSM/DPP interrupt sources */
> +		if (asp !=3D 0x4) {
> +			bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
> +
> +			value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> +			value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> +			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> +
> +			value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> +			value |=3D XGMAC_DPP_DISABLE;
> +			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> +
> +			value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +			if (w1c)
> +				writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +
> +			value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +		}

[Severity: Medium]
Can draining the safety status registers here race with the hardirq safety
handler?

stmmac_mac_link_down(), stmmac_mac_link_up() (with non-NULL
plat->safety_feat_cfg), and stmmac_resume() -> stmmac_hw_setup() call
dwxgmac3_safety_feat_config() in process context while safety IRQs are
registered and active, with no IRQ-safe lock serializing against
stmmac_safety_interrupt() or stmmac_interrupt():

CPU0                                CPU1 (<hardirq>)
stmmac_mac_link_down()              stmmac_safety_interrupt()
  dwxgmac3_safety_feat_config()       dwxgmac3_safety_feat_irq_status()
    ...                                 readl(XGMAC_MTL_SAFETY_INT_STATUS)
    /* clears detail status */          /* sees uncorrectable error */
    readl(XGMAC_MTL_ECC_INT_STATUS)
    writel(..., XGMAC_MTL_ECC_INT_STATUS)
                                        dwxgmac3_handle_mtl_err()
                                          readl(XGMAC_MTL_ECC_INT_STATUS)
                                          /* reads 0, logs nothing */  <--
                                        return 1 -> stmmac_global_err()

CPU1 can trigger a full adapter reset without logging the fault or updating
priv->sstats.  On the same CPU, hardirq preemption between readl() and
writel() on a W1C status register can also silently clear a newly asserted
error.  Serializing these register accesses with an IRQ-safe spinlock or
synchronizing the safety IRQ before draining would prevent this.

[ ... ]

> -	/* 3. Enable DMA Safety Interrupts */
> +	/* 5. Enable DMA Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> -	value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
> -	value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> +	if (safety_cfg->tsoee)
> +		value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);

[Severity: Medium]
Why is XGMAC_DCEIE removed here?

Step 1 clears XGMAC_DMA_ECC_INT_ENABLE to 0x0, and step 5 no longer sets
XGMAC_DCEIE even when safety_cfg is NULL.  This permanently disables DMA
Descriptor Cache correctable ECC error interrupts on all DWXGMAC/DWXLGMAC
controllers with ASP support, even though DCES/DAMS/DUES remain in
dwxgmac3_dma_errors[].

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15a3fa41879c2..460c881743e04 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);

[Severity: Medium]
Does stmmac_mac_link_down() leave DWMAC5 safety checkers and interrupts
enabled across link-down/up cycles?

After stmmac_mac_link_up() enables MTL/DMA ECC interrupts, DPP, and FSM
parity/timeout (including the 4s FSM active timer) via
dwmac5_safety_feat_config(), calling stmmac_safety_feat_configuration(priv,
false) here passes a zeroed disable_cfg that dwmac5_safety_feat_config()
ignores.  All safety checkers and interrupts remain active while the MAC is
disabled and after stmmac_free_irq() during teardown.

[ ... ]

> @@ -1200,6 +1227,8 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: High]
As reported by Lorenzo Bianconi on v1 [1], can phylink_start() race ahead of
stmmac_request_irq() and re-enable safety interrupts before the handler is
registered?

__stmmac_open() calls phylink_start() before stmmac_request_irq(), and
phylink_resolve() runs asynchronously without rtnl_lock():

CPU0                                CPU1 (kworker)
__stmmac_open()
  stmmac_hw_setup()
    /* masks and drains FuSa */
  phylink_start()
    queue_work(..., &pl->resolve)   phylink_resolve()
  stmmac_vlan_restore()               phylink_link_up()
                                        stmmac_mac_link_up()
                                          stmmac_safety_feat_configuration(
                                              priv, true)  <-- re-enables
  stmmac_request_irq()                                         before IRQ

On fixed-link or already-up links, this reopens the pre-registration safety
IRQ storm that this patch aims to fix.  During stmmac_reset_subtask(),
STMMAC_DOWN also stays set across dev_open(), so a safety IRQ firing before
clear_bit(STMMAC_DOWN) hits the early return in stmmac_safety_interrupt()
without clearing hardware status.  Requesting the IRQs before
phylink_start() would close this window.

[ ... ]

> @@ -3796,8 +3808,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			return ret;
>  	}
> =20
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);
> =20
>  	ret =3D stmmac_rx_ipc(priv, priv->hw);

[Severity: Low]
The commit message states that the disable-and-drain call is added "at the
end of stmmac_hw_setup() before request_irq()", but this replaces the
existing mid-function call before stmmac_mac_set(),
stmmac_dma_operation_mode(), and stmmac_start_all_dma().  Either the call
should be moved to the end of stmmac_hw_setup() or the commit message
updated to match.

[1] https://lore.kernel.org/r/axbD9gec_j6knHb_@lore-desk

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-safety_fix=
-v2-0-4412819ed6ef@oss.qualcomm.com?part=3D2
