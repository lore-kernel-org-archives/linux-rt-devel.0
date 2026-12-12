Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063710;
	b=eJvPwvWa8P5OQ1JO5kppYBt1aHHTps6H0gJq5CRPfHCMOect65JhYqomx8F6gW5pMspR
	 gNff/jdGJqLyFwvwubQhsfACoLkdcaIjOmcH22BeQtQmBA5LK3ZdOYf0FsKJbmn7ZVD9S
	 AEqav3+uDKM4FzzmG727lCafU2TRAo2K1sv2lEgRrEbAVHr/MO6KMUA3EFHbQx14QnS48
	 S0rQHYh8SRFsuuPpDNlbMEZZwD8WcZ++l3LxlFTgun2YoqawsmhteHiFoKaHAOQNB08ke
	 ljdvNwmtwk8J9xf8wz/vzsHajtcDqm6v+fDG+j4NJjNApUoLMRBzvt3ouSFs2wXsWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w1Abmgojuc/+3uhFcfuheoRCRGnYmV+ON3Qhy/GVnd8=;
	b=WVaTN2KGsTwQcPRas+AhRBgdUAwogXdMTjiHWepQa1Us9kPcJrv5hmAlehArSv/yWuQB
	 Wqs9VgQnE+CVzPowTqHWX9qiHV0zxGQadXVlHLOQ1AsaLTWNPTpUsiqS6Kv4GxNKJCV9D
	 ZFy2qBtMBTsfs+qfAk1rDcP8VofMCRKxdqDQh7rLsUG69b9Dlkp+uw2rik3FYo1jlW8ob
	 tsHyOosxwFm61o4DHI3ZaAP8huKGaDnkS+Q26Lk4MqOhf5ZsuFSd8knZjB0ES1A46WEX3
	 nkbiAhLaY+jkeB/MjPKc/WnmbltY8Jm+7WwmUZkQabG9FFIw/5A79wKyJJlC4PAAvXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKYM3gvB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264C7606A31A;
	Sat, 12 Dec 2026 08:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKYM3gvB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8201F00936;
	Sat, 12 Dec 2026 08:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063709;
	bh=w1Abmgojuc/+3uhFcfuheoRCRGnYmV+ON3Qhy/GVnd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKYM3gvBKcTllakYEoYYlZVnlP0Enm+NpXCn5RKddUMF/I/1ODMTJXOBIeXSsQ1gc
	 gPmsgC8N0fZ4XnF1IQZYz7SfSeS0mJgs/q9tsR+nf62D+t84SsBzvFHiW/BEyOUPV0
	 JmXVbsx6pQGrUwVGxNu4LdRYf/eXSclSgu08bqagfOe3FHon0VDLqLzV0LGxMdUXPJ
	 S/UtqW17jjCKmup4guzjVSdQN75waH8aJgHotkdU55CVT0yRILoV3P12hQGyOvmsdu
	 5RhAWUjrAyyR2Ox1A1bt+fqJHb7OtWuiJeRvuMCO2Yfrbl8+hEBTa7O8PP2tS13Pb8
	 86zbdzfjkeOww==
Message-ID: <sashiko-outbox-265207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA
 reset timeout after safety error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
 <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] stmmac: qcom-ethqos misuses fix_soc_reset and internal
  stmmac_do_callback()
--

commit d337172e9daa426033673cdc74d549e8354838ac
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This commit registers a fix_soc_reset callback in dwmac-qcom-ethqos that
enables SGMII TX-to-RX loopback and the functional clock before invoking
the DMA soft reset.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..dbd3b53b31c88 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_pri=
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
> +	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
> +}

[Severity: Low]
As reported by Mohd Ayaan Anwar on v1 [1], should a glue driver override
plat_dat->fix_soc_reset and invoke the core-internal stmmac_do_callback()
macro here?

No other stmmac glue driver calls stmmac_do_callback() or reaches into
priv->hw->dma.  The existing fix_soc_reset users (imx_dwmac_mx93_reset()
and loongson_dwmac_fix_reset()) replace the DMA reset sequence itself for
custom delays or register writes, whereas qcom_ethqos_dma_reset() only runs
pre-reset helpers before delegating back to the default reset.

Instead of repurposing fix_soc_reset, could this use a dedicated pre-reset
hook in stmmac core or another agreed callback?  Note that moving loopback
setup strictly into qcom_ethqos_serdes_powerup() would miss paths like
stmmac_change_mtu() that call stmmac_reset() without serdes_powerup().

[1] https://lore.kernel.org/r/axcb+QdZaybgs5BP@oss.qualcomm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-safety_fix=
-v3-0-b083bfdba935@oss.qualcomm.com?part=3D1
