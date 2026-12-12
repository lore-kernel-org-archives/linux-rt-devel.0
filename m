Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063710;
	b=z5J3CoDH7SyHJmLSYdAnf3NGtks8LurmWE9kd6KDf8nCk/Zi7p0Z+POd3dLX3Ilriq+G
	 eN3/LAzeOxsy0fkcZwFNE8B3YEV8+lrDbg3ffRjdlEVFTFJz/5pa1eIRA7g09k88QZOoC
	 niv74aTJq6hrj/XfYUG3Y8WRT0+IF6cKiQ/M3Fnr02ddrduR5frTGNqKWp7KKeeKZ2n4q
	 59rrdTRDWfrltIDn+s9Yfb5xXE4mgihsc2cUqJiOAd4JsYV/b4hjiMxLxAwpSWJD4dBTQ
	 cEI80wzfdLDq+nlj7YUxv26OdiP+To5FyxUmR3ptf2EAiG5NGAFxxWySzHxp7eIH3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=POfMbPCQw2FZz27O34W0VcuGHkY0//V4DB1HRBy8NWk=;
	b=yQOma3ssvTXIIkStwUgTbQ9qviVy2bAJ77xFgAdMM4m0AFYy5ljUV+yniy02noFgaDH0
	 fcnS9FL9KziYx6fZUxMNu+js6qIHGg0jIxFAy31S1hEblKddcBB2892U69ZjQNrtFmaOI
	 gJx4QyxjAP8lfETZMUFRVBOXIQm6wql+n5Y5lfnyTnAVhhUkTgUK9UPy4IMNmJpNIJg2v
	 UxMgpqhbKJUPyLxfNoOyC6L0aXje+Aurv49k6V5QByXZP/SEYyZCYuYBblwK9HWSngDhA
	 MVPLW25eCDfJEA/7548iw8O6wCRdp2aWDPgwzi25UoVx2aX/4bnDKvS89Ld4zPokxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwOuPBko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79803606A329;
	Sat, 12 Dec 2026 08:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwOuPBko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39EF41F01562;
	Sat, 12 Dec 2026 08:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063710;
	bh=POfMbPCQw2FZz27O34W0VcuGHkY0//V4DB1HRBy8NWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QwOuPBko7MhCAl6phUkQsJATVNLscd6iLdjLEyYrzguk+/PoBrMU8GoKBNsiY/kgx
	 eBNOF9bViV+PVwXPh7f/I+zqGUmMaNah6NHgun8taTCKQf6r9j45sKmDDfcVISVw0s
	 Wv8oaYA/VySx+pNMqIRZ3xSlwwrXC4uLdQdvU0YjFATi2gmAMFaWezCRXKMv0KeDmi
	 oXqKv0coXYP46qM8FlNPj54zve/z7ot5cnxpDaFDBt+qo5KyXqMn6MdPLlfRsxVdD5
	 4i0Ld5dFGoHd40C5hqxqNC95fsg8OOG9oI4/wxgx+al7drdY3hZNumz4yn+FgZPXuL
	 RXoiAV28hqVwA==
Message-ID: <sashiko-outbox-265208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-safety_fix-v3-2-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
 <20261211-safety_fix-v3-2-b083bfdba935@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 08:21:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: stmmac: unbalanced phylink_stop() on irq_error in
  __stmmac_open()
- [Medium] net: stmmac: dwmac5_safety_feat_config() fails to drain
  MAC_DPP_FSM_INT_STATUS
- [Medium] net: stmmac: safety_lock shares cacheline with hot priv->plat
  pointer
- [Medium] net: stmmac: unconditional safety_lock in
  stmmac_safety_feat_interrupt()
--

commit 7f00a2fd5d71b8fd778769a100157864974e443f
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit reworks DWMAC5 and DWXGMAC3 safety feature configuration to
disable and drain safety interrupt sources before IRQ registration,
re-enabling them on link up and suppressing them on link down.  It also
adds a spinlock to serialize safety register accesses with the interrupt
handler.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/e=
thernet/stmicro/stmmac/dwmac5.c
> index 37e70b82c8b56..3804ce4a624da 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -204,8 +204,42 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
> =20
> -	if (!safety_feat_cfg)
> +	if (safety_feat_cfg) {

[ ... ]

> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {
> +			value =3D readl(ioaddr + MAC_FSM_CONTROL);
> +			value &=3D ~(PRTYEN | TMOUTEN);
> +			writel(value, ioaddr + MAC_FSM_CONTROL);
> +
> +			value =3D readl(ioaddr + MTL_DPP_CONTROL);
> +			value &=3D ~(EPSI | EDPP);
> +			writel(value, ioaddr + MTL_DPP_CONTROL);
> +		}
> +
> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
> +		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> +		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
> +		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
> +		    !safety_feat_cfg->epsi)
> +			return 0;

[Severity: Medium]
Should this also drain MAC_DPP_FSM_INT_STATUS when asp > 0x1, as
dwxgmac3_safety_feat_config() does for XGMAC_MAC_DPP_FSM_INT_STATUS?

Without reading and writing back MAC_DPP_FSM_INT_STATUS (as
dwmac5_handle_mac_err() does), any MAC DPP or FSM fault latched at boot
or during link down keeps MCSIS asserted in MTL_SAFETY_INT_STATUS and
DMA_SAFETY_INT_STATUS when stmmac_request_irq() runs, causing an
immediate uncorrectable safety IRQ and stmmac_global_err() reset.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/e=
thernet/stmicro/stmmac/stmmac.h
> index fcc395321816f..ab593d251a23c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -300,6 +300,8 @@ struct stmmac_priv {
> =20
>  	struct stmmac_extra_stats xstats ____cacheline_aligned_in_smp;
>  	struct stmmac_safety_stats sstats;
> +	/* protect safety register reads/writes */
> +	spinlock_t safety_lock;
>  	struct plat_stmmacenet_data *plat;

[Severity: Medium]
Does placing safety_lock directly before plat introduce cacheline false
sharing with the hot read-mostly priv->plat pointer?

xstats is ____cacheline_aligned_in_smp and sstats is an exact cacheline
multiple (four unsigned long[32] arrays), so safety_lock and plat land on
the same cacheline.  In single-IRQ mode (priv->sfty_irq <=3D 0),
stmmac_interrupt() takes priv->safety_lock on every RX/TX interrupt,
dirtying that line against CPUs dereferencing priv->plat in stmmac_xmit()
and NAPI paths.  Moving safety_lock to a cold area of struct stmmac_priv
(for example next to sfty_irq) would avoid this.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15a3fa41879c2..ea09994084ace 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -3152,8 +3186,10 @@ static bool stmmac_safety_feat_interrupt(struct st=
mmac_priv *priv)
>  {
>  	int ret;
> =20
> +	spin_lock(&priv->safety_lock);
>  	ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
>  			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> +	spin_unlock(&priv->safety_lock);
>  	if (ret && (ret !=3D -EINVAL)) {
>  		stmmac_global_err(priv);
>  		return true;

[Severity: Medium]
Can stmmac_safety_feat_interrupt() return false early when
!priv->dma_cap.asp instead of taking safety_lock unconditionally?

In single-IRQ mode (priv->sfty_irq <=3D 0), stmmac_interrupt() calls this
helper on every RX/TX/MAC interrupt.  Because
stmmac_safety_feat_configuration() skips safety_lock when
!priv->dma_cap.asp, devices without FuSa support now pay an unnecessary
atomic spinlock (or rt_mutex on PREEMPT_RT) on every packet interrupt.

[ ... ]

> @@ -4288,14 +4309,14 @@ static int __stmmac_open(struct net_device *dev,
> =20
>  	stmmac_init_coalesce(priv);
> =20
> -	phylink_start(priv->phylink);
> -
> -	stmmac_vlan_restore(priv);
> -
>  	ret =3D stmmac_request_irq(dev);
>  	if (ret)
>  		goto irq_error;
> =20
> +	phylink_start(priv->phylink);
> +
> +	stmmac_vlan_restore(priv);
> +
>  	stmmac_enable_all_queues(priv);
>  	netif_tx_start_all_queues(priv->dev);
>  	stmmac_enable_all_dma_irq(priv);

[Severity: Medium]
Will the irq_error path now call phylink_stop() without a matching
phylink_start()?

If stmmac_request_irq() fails during stmmac_open(), the irq_error label
still calls phylink_stop(priv->phylink) -> phy_stop() while the PHY is in
PHY_READY, triggering WARN(1) in phy_stop() and unbalanced
sfp_upstream_stop() / phylink_pcs_disable() calls.  Since nothing after
stmmac_request_irq() jumps to irq_error, phylink_stop() can be removed
from that cleanup path.

Also, the commit message does not mention reordering phylink_start() and
stmmac_vlan_restore() after stmmac_request_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-safety_fix=
-v3-0-b083bfdba935@oss.qualcomm.com?part=3D2
