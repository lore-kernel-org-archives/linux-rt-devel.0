Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958798;
	b=dv3OkdVf+5ZAh/m/V8OaWeFwYIdVUkCwSanIZTfzu+ui5u4nQO3ugCFX9Yp7CfEhNYbS
	 dSGfVOEqXZCBDFHUF4SNetgdfUsbeOpIxJ1uHFWttmiLmlKRQShWFPsmozFuce8ZldfM9
	 lhi09Bjqma8VGy1NFYLCd+UfzTjf6/4FWu6Pusv07/rdp8AmwByv7d7LxqGtvhsE2Pv8H
	 T+RQKOvu6Xe3TZX1igj3e3vNQ/kszDSInVNk6p2rWvJamBP2FuAl5A+FaOKbhltsZaa7u
	 PZ9ZaARdwMr2GmZXsTcCwlDs4E9loHZwfaZco+QEjhYqsJpWb5vl7YIXFuO8toHALcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958798;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ib89CPw+YNVYa2eJZ68xoCbzOI8qVY3lvals8PJRIL4=;
	b=T6OaeMx0cmqV9rcqRYIwFSNh5hiU0/JVplpOqmRZTT2JsEvR2CD1h2RgD+ZsfmODvIZa
	 ySpFjjqqarOwl+rpoIdghNStyBzfqGebcIbQ33AQ02TzNnl7NXMRrI9dpQmpZ0M62rfnm
	 2IJ+Bo6FU42MCrsCr5vMEHMm0v2G2b8d4MF4tqrU4whF7ZBHzygsb+P+BmAeJ5R4KfonH
	 M/JaTbj4Q/6wECM63WBkqRteAVAATE+ltC2xrnkyvD+Tpm1E6yr1D5Zgc6yBqc+Ux6BIa
	 lJYYtBa2poBlHQMqO0lj3c54vV5oRCyBG+O85NFarBKwp9mf3GarL5LAspyT5lLyTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdtD+Vxa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE97606A325;
	Fri, 11 Dec 2026 03:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdtD+Vxa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C1E1F0092B;
	Fri, 11 Dec 2026 03:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958797;
	bh=ib89CPw+YNVYa2eJZ68xoCbzOI8qVY3lvals8PJRIL4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IdtD+VxaDE4Z1L/QBTxFcAUoy5NfpTAcaYGmGfP18TQVtqxrFmRA2ZPeJ66AXwDA7
	 ghj/T2LMz2qJYJgR9MSCxM4U74tAqi/F44X2a/X+Loi7VGP3JBk6Jef58cy69pGrrW
	 Pyu5vFG88l/bJPsVHNv5QSs/BhnY5HHGVkScp5iZQ8ArVhyK0KFjyUOi28DGCh9Smo
	 /Fxbc/CKLg7NetWD4DcBVS8fyP7kzKPFcUJ8apeKDL2/HtDCblSo23AbrQRWFcbrn1
	 PCeytsCuqdyR5pSY3mauC+K0nKcjCsIygM1Wkh/CUV88dSYvqTkG88jDH1Ur2l0iT7
	 wTLpkm/5o/V+A==
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Date: Fri, 11 Dec 2026 03:13:15 +0000
Message-ID: <179695879595.3148.13010877189617951108@kernel.org>
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says the SGMII TX-to-RX loopback enabled by
  the new qcom_ethqos_dma_reset() hook "is cleared by…
- [Low] The Fixes: tag points at 5c2215167d12 ("net: stmmac: Add driver
  support for common safety IRQ", 2024-02-09).
- [Low] The commit message blames the DMA reset hang on the external PHY
  not regaining CDR lock after serdes_powerup().
- [Low] In qcom_ethqos_probe(), the new hook is registered under `if
  (plat_dat->core_type == DWMAC_CORE_GMAC4)`.
- [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
  qcom_ethqos_dma_reset()

--

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This patch adds a fix_soc_reset hook to dwmac-qcom-ethqos. The hook turns on
SGMII TX-to-RX loopback and FUNC_CLK_EN before the GMAC4 DMA soft reset.
The goal is to fix a DMA reset timeout that happens when
stmmac_reset_subtask() runs dev_close()/dev_open() after a functional safety
error.

> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

[Severity: Low]
The driver already turns on SGMII loopback and FUNC_CLK_EN before a DMA
reset, in ethqos_clks_config():

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_clks_config() {
    ...
		qcom_ethqos_set_sgmii_loopback(ethqos, true);
		ethqos_set_func_clk_en(ethqos);
    ...
}

That code runs at probe time and on every runtime-PM resume. Could the
commit message explain why it does not cover this path?

The likely reason is that it never runs on this path:

stmmac_reset_subtask()
    dev_close()
        stmmac_release()
            pm_runtime_put()               <- async, no autosuspend
    dev_open()
        stmmac_open()
            pm_runtime_resume_and_get()

The device may never really runtime-suspend between the two calls. In that
case clks_config(true) is skipped. The loopback that
ethqos_mac_finish_serdes() cleared at the previous open is then not turned
back on before stmmac_reset().

The clks_config comment in qcom_ethqos_probe() already notes that this
depends on "whether the device has already gone through one real
suspend/resume cycle".

The message also presents this as a TXUES safety error problem. However,
stmmac_reset_subtask() runs the same dev_close()/dev_open() sequence for TX
watchdog timeouts and DMA TX hard errors.

Would it be worth mentioning those triggers too? It might also help to say
that the new hook makes the loopback enable in ethqos_clks_config() partly
redundant.

> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.

[Severity: Low]
Is this description accurate for this tree? There is no function called
ethqos_fix_mac_speed(). Neither ethqos_fix_mac_speed_rgmii() nor
ethqos_fix_mac_speed_sgmii() touches the loopback bit.

The only place that clears loopback is ethqos_mac_finish_serdes():

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_mac_finish_serdes() {
    ...
	qcom_ethqos_set_sgmii_loopback(ethqos, false);
    ...
}

phylink reaches that function through stmmac_mac_finish() during a major
config (phylink_start() or phylink_resume()), not on every link-up.

Commit 834c72ca306cf4 ("net: stmmac: qcom-ethqos: move loopback disable to
.mac_finish()") moved the clear out of fix_mac_speed. Its changelog says it
moves "the qcom_ethqos_set_sgmii_loopback() call which disables loopback
from ethqos_fix_mac_speed() into ethqos' SerDes specific .mac_finish()
method".

Could the message be updated to name the callback that actually undoes the
loopback?

> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")

[Severity: Low]
Is this the right commit for the Fixes: tag? 5c2215167d12 only added
handling for a common safety IRQ line. It also predates the helper this fix
depends on: qcom_ethqos_set_sgmii_loopback() was added later, in
3c466d6537b99f.

Stable trees that have 5c2215167d12 but not 3c466d6537b99f would pick up a
patch that does not build.

The hang is also not specific to the safety IRQ. Each of these callers
reaches the same stmmac_reset_subtask() close/open sequence through
stmmac_global_err():

stmmac_tx_timeout()
stmmac_dma_err_interrupt()        (DMA TX hard error)
stmmac_safety_feat_interrupt()

Would 3c466d6537b99f, or 834c72ca306cf4 which moved the loopback clear into
mac_finish, be a better match for the origin?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..e1c8451d5371d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
> +		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;

[Severity: Low]
Can this condition ever be false? Earlier in qcom_ethqos_probe(), core_type
is set unconditionally:

	plat_dat->core_type = DWMAC_CORE_GMAC4;

So qcom_ethqos_dma_reset() gets installed for every ethqos variant.

The comment above qcom_ethqos_dma_reset() says that "QCOM GMAC4 DMA soft
reset requires an internal clock reference (SGMII TX-to-RX loopback)".
However, qcom_ethqos_set_sgmii_loopback() returns early unless both of these
hold:

- needs_sgmii_loopback is set, which is true only for emac_v4_0_0_data and
  emac_v4_0_0_scmi_data.
- phy_mode is SGMII or 2500BASEX.

	if (!ethqos->data->needs_sgmii_loopback ||
	    (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
	     ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII))
		return;

On emac_v2_1_0, emac_v2_3_0 and emac_v3_0_0, and on any RGMII setup, the
hook provides no loopback clock reference. It only adds a FUNC_CLK_EN write
before the normal dma->reset.

Should the guard be dropped, or changed to check the condition that
actually matters? Should the comment also be narrowed to the v4
SGMII/2500BASEX case?

>  
>  	/* Enable TSO on queue0 and enable TBS on rest of the queues */
>  	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

[ ... ]

> @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
>  	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
>  }
>  
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
>  {
>  	struct qcom_ethqos *ethqos = priv;

[Severity: Low]
This open-codes the DMA reset dispatch rather than using the existing
hwif helper. stmmac_reset() in hwif.c already does the same thing
through the callback macro once fix_soc_reset is absent:

	return stmmac_do_callback(priv, dma, reset, ioaddr);

stmmac_do_callback() checks both priv->hw->dma and
priv->hw->dma->reset and returns -EINVAL if either is missing. The
version here only checks the reset op, and dereferences priv->hw->dma
unconditionally.

That is not a runtime problem today, because priv->hw->dma is set up
for GMAC4 before stmmac_reset() is reached. But as far as I can see,
this would be the only place in the stmmac directory that reaches into
priv->hw->dma directly instead of going through the hwif wrappers.

Could the last four lines simply become:

	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);

hwif.h is already pulled in via stmmac.h. That keeps the glue code on
the same abstraction as stmmac_reset() and drops the duplicated
-EINVAL fallback.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-safety_fix-v1-0-ff8edc23f44c%40oss.qualcomm.com
