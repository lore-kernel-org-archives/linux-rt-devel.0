Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958799;
	b=e6oUHAdoBq45O6d1h7eCU+3az1Hc7sO/0ZFGMxc58sU+/yWMWYhZVQqFk4GO6A4ezLcQ
	 HD9DidWZNhgcA8G87OOU+99zwK+AT9HgNopNF7C4P3c0nfg+RLzsJHIgKY+eHIUd8L0sB
	 ig7LQa0oWo0vKz5PM7nJqzQQ71UWQ8j/hn4yseu0VweMi/+HmReac+bM9FNW7zDXaZnJ+
	 bkYLIWrHab9uQAS6MnsIFAw1H6tBOqRY8ogwSN/X1Msd/QGqoxpYXbB+r3f7Y36BJGBC5
	 5VIlckHOOW3TMkNCo82UtaSMkG+EuN3VXL3NHkY0H21+jViF8Tpc9aXBagWXuN/Tdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958799;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u7uz4wzJBhZXVAlK0usd5kBbpLFYM+ASM94vLAdQVYw=;
	b=e9v6rTSKo3xeYjRVUiIcMvxKEoV8V9V0LMvpceHzNrNqzlRqJ4+6iU8XTZg3PS4htaQ4
	 Oi0i418md4YJ/HjB4fuVtmodJOsixCt5eGY891roNOIt8Gg3Nvh+SX585Jup/vSEFxMOu
	 Dy8mwsRgyKwqtebtPbQB7YpffJCVW9uempR7xqxzLAhc8HtyN9IENx4zOvQ683p4psmnb
	 8kqfB2qoagCo7TRm8DuGgI1M4HUP43ayxA8blLa7Koh3EX8I0eqeYC8uuuCIO0YyV8epz
	 /PcEUjhFLWsc6cNSKo4n9Cy86pL2jVX+tQXznNdyrY9RHsCb9apNSJNQjUppMo042xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJ8Blewn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A430B606A329;
	Fri, 11 Dec 2026 03:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJ8Blewn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9CE1F0092B;
	Fri, 11 Dec 2026 03:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958799;
	bh=u7uz4wzJBhZXVAlK0usd5kBbpLFYM+ASM94vLAdQVYw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XJ8BlewnkiPQ8bPTKhHtkwl9CxZ30uVQ0Hgd7EfMarIia4oTXOejlo/FSTON8atjh
	 aEsz8jJ70f2Xny4rbXO3pB9Ytd+jrFkC3BxzlrQFukiu5iXcPSYQuygcTsZNvD8cJR
	 okjpG8dNhiiWmnC/XptM4kk6XEEdOmvpC+xP5OoJc1Fcup4nfpgzA/J7F+SVOp/Bdy
	 cn5fPbhOL1iYZDjkq4UenlXBeX6nZF/7DMdm8gniB/fxTi/0T8R+WUlBhmivi25Mmx
	 oSyqXnBubNgVjM3HhzF6ywfl0edp4xd2qJEcCd7vpAx+DQY7x3LVotVI73l13NHysK
	 hk88+Hf+VBUJQ==
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
From: netdev-bot+sashiko@kernel.org
To: hongmei.xu@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, quic_jsuraj@quicinc.com,
 fancer.lancer@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Date: Fri, 11 Dec 2026 03:13:17 +0000
Message-ID: <179695879784.3148.8256999242980064659@kernel.org>
In-Reply-To: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 14 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 10 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Attaching or detaching an XDP program on a running interface
  leaves the safety IRQ masked permanently.
- [High] The ordering the commit message relies on ('disable the fault HW
  interrupt before registering the safety IRQ and enable it back after…
- [Medium] stmmac_safety_feat_configuration(priv, false) passes a zeroed,
  non-NULL struct stmmac_safety_feature_cfg through the generic…
- [Medium] The commit message says the patch only 'masks all FuSa
  interrupt enables'.
- [Medium] The root cause given in the commit message does not match the
  code.
- [Medium] In single-IRQ mode, stmmac_request_irq_single() requests
  priv->sfty_irq with IRQF_SHARED.
- [Medium] stmmac_safety_feat_configuration() logs at netdev_info level
  on every call, and it is now called from stmmac_mac_link_up() and…
- [Medium] dwxgmac3_safety_feat_config() has two asymmetries.
- [Medium] stmmac_mac_link_up() returns early in the 'unsupported speed'
  default case of the speed switch (line 1189), before the new…
- [Medium] The new drain step in dwxgmac3_safety_feat_config() only reads
  XGMAC_MAC_DPP_FSM_INT_STATUS (line 873).
- [Medium] Data-path parity (XGMAC_DPP_DISABLE) and FSM parity/timeout
  (PRTYEN/TMOUTEN) are now switched off in every stmmac_mac_link_down()…
- [Medium] net: stmmac: request_irq() auto-enables safety MSI before
  disable_irq()
- [Low] dwxgmac3_safety_feat_config() includes safety_cfg->epsi in the
  all-zero test that chooses between disable-only and enable, but the…
- [Low] Only the common priv->sfty_irq line gets the new 'disable right
  after request, enable at link up' handling.

--

net: stmmac: fix MAC safety IRQ storm before handler registration

With this patch, calling dwxgmac3_safety_feat_config() with a non-NULL,
zeroed safety_cfg masks the FuSa interrupt enables and drains stale
status. The disable path is called from stmmac_hw_setup() and
stmmac_mac_link_down(), and safety features are re-enabled from
stmmac_mac_link_up(). The dedicated safety IRQ is also disabled right
after request_irq() and then toggled with enable_irq()/disable_irq() on
link up and link down.

> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.

[Severity: Medium]
Is this the complete root cause? When the IRQ fires, stmmac_safety_interrupt()
is already registered. Each dwxgmac3 handler reads its status register and
writes the value back:

stmmac_safety_interrupt()
  stmmac_safety_feat_interrupt()
    dwxgmac3_safety_feat_irq_status()
      dwxgmac3_handle_mac_err()
      dwxgmac3_handle_mtl_err()
      dwxgmac3_handle_dma_err()

dwxgmac3_handle_mac_err() {
	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
	...
}

The handler only skips clearing when STMMAC_DOWN is set. That flag is set
in stmmac_reset_subtask(), not on a normal ifconfig up. So a single stale
event should be handled once.

A storm needs either a source the handler cannot clear or a condition that
keeps re-asserting, for example an FSM timeout while the link is down. The
commit message doesn't explain either one.

If a source keeps re-asserting, could re-enabling everything at link up
(now including RXFCEIE) bring the storm back? That would move it from open
to link up instead of fixing it.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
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
> +		value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> +		value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> +		writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> +
> +		value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> +		value |= XGMAC_DPP_DISABLE;
> +		writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);

[Severity: Medium]
The commit message says this path will "mask all FuSa interrupt enables".
These two writes also turn off the protection features themselves.
Setting XGMAC_DPP_DISABLE disables data path parity, and clearing
XGMAC_PRTYEN | XGMAC_TMOUTEN disables FSM parity and timeout.

This block now runs on every stmmac_mac_link_down(), and from
stmmac_hw_setup() until the first link up. Protection that used to stay on
for the whole open session is now off whenever the link is down. Is that
policy change intended? If so, could the commit message describe it?

A few other statements in the message don't seem to match the code:

"when called with a zeroed safety_cfg": the mask and drain run for any
non-NULL safety_cfg, not only a zeroed one.

"Add such a call at the end of stmmac_hw_setup() before request_irq()":
the existing mid-function enable call was replaced, and enabling moved to
stmmac_mac_link_up().

The message also doesn't mention three behaviour changes:
XGMAC_RXFCEIE is now enabled unconditionally, the XGMAC callback now
honours the per-field safety_cfg gating, and the safety IRQ is now
enabled and disabled with the link state.

> +
> +		/* 2. Drain stale status registers */
> +		readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);

[Severity: Medium]
Should this also write the value back? The other three status registers
here are read and written back. dwxgmac3_handle_mac_err() clears this same
register with readl() followed by writel(value, ...).

If XGMAC_MAC_DPP_FSM_INT_STATUS is write-1-to-clear, as the handler
suggests, then the stale MAC DPP/FSM fault status (the "MAC safety IRQ"
named in the subject) is not drained. It could assert as soon as the
sources are unmasked at link up. Clearing PRTYEN/TMOUTEN/DPP stops new
detections, but it doesn't clear a bit that is already latched.

The code alone can't tell whether the register is read-to-clear or W1C.

> +
> +		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +
> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> +		    !safety_cfg->mestee && !safety_cfg->mrxee &&
> +		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
> +		    !safety_cfg->tmouten && !safety_cfg->edpp &&
> +		    !safety_cfg->epsi)
> +			return 0;

[Severity: Low]
epsi is part of this all-zero test, but nothing below reads
safety_cfg->epsi. A cfg with only epsi set is treated as an enable
request. It writes 0 to MTL_ECC_CONTROL, enables RXFCEIE and DCEIE, and
never programs anything EPSI-related.

dwmac5_safety_feat_config() maps epsi to EPSI in MTL_DPP_CONTROL. Should
the XGMAC version either program it or drop it from this check?

In-tree XGMAC users pass NULL today, so there is no visible effect yet.

> +	} else {
> +		safety_cfg = &all_safety_feats;
> +	}

[ ... ]

> -	/* 2. Enable MTL Safety Interrupts */
> +	/* 4. Enable MTL Safety Interrupts */
>  	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> -	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> -	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
> -	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
> -	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
> +	value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */

[Severity: Medium]
XGMAC_RXFCEIE is enabled here with no cfg gate, so safety_cfg->mrxee has
no effect on it. Status bit 16 in dwxgmac3_mtl_errors[] is still:

	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */

When this source fires, dwxgmac3_log_error() logs it as "UNKNOWN: Unknown
Error". The counter it increments is hidden by dwxgmac3_safety_feat_dump()
because valid is false. Should the table entry be updated along with the
new enable?

The asp == 0x4 case is also asymmetric. The disable block above always
writes XGMAC_MAC_FSM_CONTROL and XGMAC_MTL_DPP_CONTROL. The enable path
returns before steps 6 and 7 for that configuration:

	if (asp == 0x4)
		return 0;

With asp == 0x4, this path clears PRTYEN/TMOUTEN and sets
XGMAC_DPP_DISABLE in registers the original code left alone, and nothing
restores them. Is that intended?

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index ca4c7fb11b73f..86e022cdf6ecc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
>  	return 0;
>  }
>  
> +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, bool en)
> +{
> +	if (priv->sfty_irq > 0 && priv->sfty_irq != priv->dev->irq) {
> +		if (en)
> +			enable_irq(priv->sfty_irq);
> +		else
> +			disable_irq(priv->sfty_irq);

[Severity: Medium]
In single IRQ mode, stmmac_request_irq_single() requests sfty_irq as a
shared line:

	ret = request_irq(priv->sfty_irq, stmmac_safety_interrupt,
			  IRQF_SHARED, dev->name, dev);

disable_irq() changes the irq_desc depth and masks the line for every
sharer. While this port's link is down (cable unplugged, for example),
would other devices on the line stop getting interrupts?

Sharers also change each other's depth. With two stmmac instances A and
B, the sequence "A disable, B disable, A link up" leaves the line masked.

__stmmac_release() calls phylink_stop() (link_down, then disable_irq())
before stmmac_free_irq(). If another sharer is still registered,
__free_irq() doesn't reset the depth. The line stays masked after close,
and the depth goes up again on reopen.

The XGMAC disable path already masks at the device level by writing 0 to
the ECC INT_ENABLE registers. Is the line-wide disable_irq() needed?

> +	}
> +}
> +
> +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
> +{
> +	if (priv->dma_cap.asp) {
> +		if (en) {
> +			netdev_info(priv->dev, "Enabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> +						  priv->plat->safety_feat_cfg);
> +		} else {
> +			netdev_info(priv->dev, "Disabling Safety Features\n");
> +			struct stmmac_safety_feature_cfg disable_cfg = {};
> +
> +			stmmac_safety_feat_config(priv, priv->ioaddr,
> +						  priv->dma_cap.asp, &disable_cfg);

[Severity: Medium]
Does every safety_feat_config implementation treat a zeroed, non-NULL cfg
as "disable"? Only dwxgmac3_safety_feat_config() was updated.
dwmac510_ops uses dwmac5_safety_feat_config(). That function only
substitutes all_safety_feats for a NULL cfg, and then enables the
interrupt sources unconditionally:

dwmac5_safety_feat_config() {
	...
	if (!safety_feat_cfg)
		safety_feat_cfg = &all_safety_feats;

	/* 1. Enable Safety Features */
	value = readl(ioaddr + MTL_ECC_CONTROL);
	value |= MEEAO; /* MTL ECC Error Addr Status Override */
	...
	value = readl(ioaddr + MTL_ECC_INT_ENABLE);
	value |= RPCEIE; /* RX Parser Memory Correctable Error */
	value |= ECEIE; /* EST Memory Correctable Error */
	value |= RXCEIE; /* RX Memory Correctable Error */
	value |= TXCEIE; /* TX Memory Correctable Error */
	writel(value, ioaddr + MTL_ECC_INT_ENABLE);
	...
	value |= TCEIE; /* TSO Memory Correctable Error */
	...
}

On GMAC5 cores with asp set (dwmac-intel, dwmac-mediatek, stmmac_pci),
this seems to have three effects:

- The mask and drain in stmmac_hw_setup() before request_irq() does
  neither. It unmasks the sources instead.

- Each link down logs "Disabling Safety Features", but nothing is
  disabled in hardware.

- The protections configured in plat->safety_feat_cfg (TSOEE, MRXEE,
  MTXEE, EDPP, PRTYEN, ...) are no longer programmed in stmmac_hw_setup().
  They are applied only at the first link up, after the MAC and DMA are
  running, and never if the link doesn't come up.

> +		}
> +	} else {
> +		netdev_info(priv->dev, "No Safety Features support found\n");

[Severity: Medium]
This is now called from stmmac_mac_link_up() and stmmac_mac_link_down().
Won't every stmmac device without ASP print "No Safety Features support
found" at info level on each link transition?

Devices with ASP will print "Enabling/Disabling Safety Features" on every
flap. Before this patch, the message was printed once per
stmmac_hw_setup().

> +	}
> +}
> +
>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
> +	stmmac_safety_feat_configuration(priv, false);
> +	stmmac_safety_irq_configuration(priv, false);

[Severity: Medium]
Is this disable_irq() always matched by an enable_irq() in
stmmac_mac_link_up()? For an unsupported speed, link_up returns early,
before the new enable at the end of the function:

	default:
		netdev_err(priv->dev,
			   "unsupported speed %s on %s, leaving the MAC disabled\n",
			   phy_speed_to_str(speed), phy_modes(interface));
		return;

phylink has still recorded the link as up. The next link drop calls
stmmac_mac_link_down(), which does a disable_irq() with no matching
enable. Later link ups at supported speeds only bring the depth back to
1, so sfty_irq stays masked until close/open.

phylink's capability validation should normally keep such speeds from
resolving, so this path may not be reachable in practice.

> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
> @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_irq_configuration(priv, true);
> +	stmmac_safety_feat_configuration(priv, true);

[Severity: High]
Is the ordering "Disable the fault HW interrupt before registering the
safety IRQ and enable it back after link UP" actually guaranteed? In
__stmmac_open(), phylink_start() runs before the IRQs are requested:

__stmmac_open() {
	...
	phylink_start(priv->phylink);

	stmmac_vlan_restore(priv);

	ret = stmmac_request_irq(dev);
	...
}

phylink_start() queues the resolve work, and phylink_resolve() doesn't
take RTNL. With a fixed link, or an in-band link that is already up,
stmmac_mac_link_up() can run before stmmac_request_irq(). It can run on
another CPU, or preempt the opener on PREEMPT_RT:

CPU1                          CPU2
__stmmac_open()
  phylink_start()
                              phylink_resolve()
                                phylink_link_up()
                                  stmmac_mac_link_up()
                                    enable_irq(sfty_irq)
                                    stmmac_safety_feat_configuration()
  stmmac_request_irq()
    request_irq(sfty_irq)
    disable_irq(sfty_irq)

That enable_irq() runs with no action installed, and the XGMAC FuSa
sources are re-enabled before the handler is registered. This is the
situation the patch is meant to prevent.

request_irq() then resets the depth to 0, and the new disable_irq() raises
it to 1. The link is up and the hardware sources are enabled, but the
safety IRQ line is masked.

Each later flap does one disable and one enable, so the line stays masked
until close/open and safety faults are lost.

[Severity: Medium]
Data path parity and FSM parity/timeout are re-enabled here, after
stmmac_mac_set(priv, priv->ioaddr, true) has already enabled MAC TX/RX.
stmmac_mac_link_down() turns them off before stmmac_mac_set(..., false).
The DMA engines started in stmmac_hw_setup() keep running across link
flaps.

Before this patch, these protections were set once in stmmac_hw_setup(),
before stmmac_mac_set() and stmmac_start_all_dma().

Is it safe to change parity generation and checking while data is in the
MTL FIFOs or the DMA pipeline? If words written without parity are later
checked with parity, that could show up as spurious uncorrectable DPP/FSM
errors. Those go to stmmac_global_err() and a full adapter reset on link
transitions.

Whether this is a real hazard depends on the hardware databook.

>  }

[ ... ]

> @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct net_device *dev)
>  			irq_err = REQ_IRQ_ERR_SFTY;
>  			goto irq_error;
>  		}
> +		/* disable the irq at bootup and only enable at link up */
> +		stmmac_safety_irq_configuration(priv, false);
>  	}

[Severity: Medium]
The comment says the IRQ is disabled at bootup, but the request_irq()
just above is called with flags 0 on an exclusive MSI line. Without
IRQF_NO_AUTOEN, __setup_irq() starts the interrupt before
request_irq() returns:

	if (!(new->flags & IRQF_NO_AUTOEN) &&
	    irq_settings_can_autoenable(desc)) {
		irq_startup(desc, IRQ_RESEND, IRQ_START_COND);

That means sfty_irq is live from inside request_irq() until the
disable_irq() here runs. Any fault that is asserted or latched at that
point invokes stmmac_safety_interrupt() in the window this patch is
trying to close.

That window isn't necessarily quiet:

- On GMAC5 cores, dwmac5_safety_feat_config() treats the zeroed
  disable_cfg from stmmac_hw_setup() as an enable request. It unmasks
  RPCEIE, ECEIE, RXCEIE, TXCEIE and TCEIE without clearing any status.

- On XGMAC, stmmac_hw_setup() starts the MAC and DMA after the drain.
  XGMAC_MAC_DPP_FSM_INT_STATUS is also only read there, never written
  back.

Could sfty_irq be requested with IRQF_NO_AUTOEN in
stmmac_request_irq_multi_msi() and enabled from stmmac_mac_link_up(),
instead of requesting it and then calling disable_irq()? That keeps
the line masked from the start and drops a synchronize_irq() from the
open path.

That approach doesn't carry over to stmmac_request_irq_single(), where
sfty_irq is requested with IRQF_SHARED. request_threaded_irq() rejects
IRQF_SHARED combined with IRQF_NO_AUTOEN. Would device-level masking
in the safety_feat_config callbacks be enough for the single IRQ case,
so the line-level gating isn't needed there at all?

[Severity: Low]
Only priv->sfty_irq is disabled after request and enabled at link up.
msi->sfty_ce_irq and msi->sfty_ue_irq are requested just below with the
same stmmac_safety_interrupt handler. Neither
stmmac_safety_irq_configuration() nor the link callbacks touch them.
Should all three safety lines be gated the same way?

The only in-tree user of sfty_ce/ue is dwmac-intel (GMAC5), and its
behaviour is unchanged by this patch.

> @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_device *dev)
>  			irq_err = REQ_IRQ_ERR_SFTY;
>  			goto irq_error;
>  		}
> +		/* disable the irq at bootup and only enable at link up */
> +		stmmac_safety_irq_configuration(priv, false);
>  	}

[Severity: High]
Can this leave sfty_irq masked when no link up follows
stmmac_request_irq()? stmmac_xdp_set_prog() does a release and open on a
running interface:

stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0)  /* no phylink_stop() */
  stmmac_xdp_open()
    stmmac_request_irq()
      stmmac_request_irq_single() or stmmac_request_irq_multi_msi()
        request_irq(sfty_irq)
        disable_irq(sfty_irq)

phylink's link state doesn't change, so stmmac_mac_link_up() isn't called
and the matching enable_irq() never happens. stmmac_xdp_open() also skips
stmmac_hw_setup(). The FuSa sources enabled at the last link up stay
enabled while the line is masked.

Would safety errors then be lost, including uncorrectable ones that
should trigger stmmac_global_err()? Each later link flap does one disable
and one enable, so the depth doesn't return to 0 until a full close/open.

This happens whenever an XDP program is attached or detached while the
link is up, on platforms with a separate sfty_irq. The identical call in
stmmac_request_irq_multi_msi() has the same problem.

>  
>  	return 0;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-safety_fix-v1-0-ff8edc23f44c%40oss.qualcomm.com
