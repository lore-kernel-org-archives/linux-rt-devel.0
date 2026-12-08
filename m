Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732051;
	b=j60zoHEHKZTXnrzQWhK2bLxa8Y/tZzG0So6k88FmN5yrNg8kyqoszSHfeIsod7Re2vj6
	 fHdmkhlBDG9mDzcudiLcnHgl8Y1DCWu9Pjzv5Ld7WS1QpvNtJDZJA7cOk2bSZoGEkn30N
	 qCqNC/ZITHJU5YWFE/zco990/ZKJ2MzoPdR/rNlfkfmt5JDN2UY/MSK/bPXrZ4Q7J3fl0
	 yAPn+tK5YBun26c5cdeyJRjGx2TkopyQFxIrpLHeft+FnjfmunYfOxiykYN4wWVghqPpX
	 heyyQNmto9smZWnIiWJM1hxs4Zfg0Kh+mH5d6Z6F1XeQ37A+LY/mxCOx/sCgYHjSAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xuz+bh0qoHLyKW+VHDISibJPpd9shnZGefvjdsaFdYw=;
	b=qq1AzvEPBBFicB6T8DQVqq1Zt5uBsf51JpXAbqmJoulM/iadQYqw52ibjwZxVeEv4it1
	 00IgbOgvMWF6i4oNoEDku8S6nD7usLv9rV34MbCIf7dcg8POo1+1I6x2DnfmdT2xD5lmG
	 wKoIl6w9BwQOhrVLTK17PP6YS4x62OWxDckM4u++wa+aTT9xovWV9xT13vzhfcsY/xOV2
	 0058KCBiRHyzxiypIut705uEKsPdBVpldYPdrkZIRqXll89CNYGKF6oeeZLo3Q8RFpHlt
	 KVCL6NVPSOPMqfARGZUD81kXQAvldc9oMWFROAtmxSBoifwQRpzPtb6ZYcjKTjmgt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miKBoWO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722AE606A31D;
	Tue,  8 Dec 2026 12:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miKBoWO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8D511F00936;
	Tue,  8 Dec 2026 12:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732051;
	bh=Xuz+bh0qoHLyKW+VHDISibJPpd9shnZGefvjdsaFdYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=miKBoWO5bK/Ed30xHhQUyv9yEvrjPQTtSiv7QGmJRi3YBZ/iv1/g9qiPEYIpa3QYX
	 +FONn4tHPbeGVMZDU7AT9YThbCJl8Bgbz4YODFo04GnW2IRC1KGfPxr6xQjaxQJLXT
	 O21pNgd5MlFm6f3HjE9cyAcqsTrTIKZY0mowYx8PYjTzhw3UMShi7Zmr65E1lHzgtz
	 AU0zw4o3eu3Wn9tS34PvyXqUn44Ab2sPmMv/ynj9ChyN+G3aFHbZb0PblZUks+yfh0
	 ogyiXBeV1FQYGnNfWA7AghPzIJGVNBO5tAb0/NCJxnr3ygwx8rhKhJR4BRGQXCJe1F
	 dsgrGhmYUyx0g==
Message-ID: <sashiko-outbox-256423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 12:14:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] net: stmmac: qcom-ethqos: Fixes tag cites wrong commit
  5c2215167d12
- [Low] net: stmmac: qcom-ethqos: commit message cites wrong loopback
  clear path
- [Low] net: stmmac: qcom-ethqos: redundant core_type check in
  qcom_ethqos_probe()
- [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
  qcom_ethqos_dma_reset()
--

commit 41f78021eb0a32b97cfebfe0f7e09c485a4969d9
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.

[Severity: Low]
Is this description of how loopback is cleared still accurate?

ethqos_fix_mac_speed() no longer exists, and neither
ethqos_fix_mac_speed_rgmii() nor ethqos_fix_mac_speed_sgmii() touches SGMII
loopback.  Since 834c72ca306c ("net: stmmac: qcom-ethqos: move loopback
disable to .mac_finish()"), loopback is cleared in ethqos_mac_finish_serdes=
()
via plat_dat->mac_finish rather than on link-up.

> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety I=
RQ")
> Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

[Severity: Low]
Does the Fixes tag cite the right commit?  5c2215167d12 ("net: stmmac: Add
driver support for common safety IRQ") only added common safety IRQ handling
without touching dwmac-qcom-ethqos.c, and qcom_ethqos_set_sgmii_loopback()
did not exist there, which would break automated stable backports.

Should this cite 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII
loopback during DMA reset on sa8775p-ride-r3") instead?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..e1c8451d5371d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_pri=
v,
>  	ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE_SGMII=
);
>  }
> =20
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. a=
fter
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat =3D priv->plat;
> +	struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}

[Severity: Low]
Can this use stmmac_do_callback(priv, dma, reset, priv->ioaddr) instead of
dereferencing priv->hw->dma->reset directly?  That matches stmmac_reset() in
hwif.c and also checks priv->hw->dma for NULL.

[ ... ]

> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *=
pdev)
>  		plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> +		plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;

[Severity: Low]
Is this core_type check needed?  qcom_ethqos_probe() unconditionally sets
plat_dat->core_type =3D DWMAC_CORE_GMAC4 earlier in the same function, so
plat_dat->fix_soc_reset can be assigned unconditionally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-safety_fix=
-v1-0-ff8edc23f44c@oss.qualcomm.com?part=3D1
