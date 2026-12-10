Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906753;
	b=3CmHbR5zV6Ilg26RDdcOT/Iw//ZjC3DH68vt1aWjbN7187rhQu8LfTgFKl+F2yuoy8DA
	 F0WeKKWtiMki4cQAoYFI7VHo8xWtk3ZVp4Z1+vgTWgnu5pCqX/cWcB3tdqlXcbNB3MFux
	 r4ILYE+o1bN+zioUmdkEnDZvZqqTAmXtQZzsTz/skPPQ2uAz9eGsyjyQpKnvaFL5uCYtX
	 nwtssygDPzl2mtnitt8grJTvpqrC1Lxczi/9q7y+RYsEpO47kktiPubynJBsLWNX67LCs
	 0No7FdJZ0ksE9Jbm7qVG+ytnPb4ES4qewXG7Q4W5tHOWZGLUvRb+V+SHNvquXQA5BNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A9lHz+7iwZJhQLEy4om+k5/PVC4vJoAKfzuLfMqCIos=;
	b=1bWi2rqrxv94S3WbYnSIxGVBPQqhSBeuaUHKkOyjPJm34Eq1dw8ip6YO8tOeuemfSun8
	 WYBBV7U0uX1OZrRqF8206LjGw8huBGBMrR65TyJ0TmVAhn3OvFNtNTz3Xa9R8OwlrgBrJ
	 4wUW85jT35MqAjShuYh8pyq5LcvgwVwwY6GHlzMKW4DdphywCipGekw2vcgdoXo2XI6cs
	 yCOeFGPbkKdpr02+xWFjddznMWDnGe1AupDxl/AHzVAZ+eye11xwsDeIZ/asUwBVgy0cU
	 Sca5Jr9hTcEVsnAc30hhM6AQUxAXrC8szRPvIuPKVzguXngURAgA68C79Umvt/bHzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSAVCrbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81200606A31A;
	Thu, 10 Dec 2026 12:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSAVCrbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFBF91F00936;
	Thu, 10 Dec 2026 12:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906753;
	bh=A9lHz+7iwZJhQLEy4om+k5/PVC4vJoAKfzuLfMqCIos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TSAVCrbxmlC9fNZwnfEF/9WaRjhIukwlAE1SCEGoL9NleqBXk7I6UbAP7Rw7Nu1ly
	 VU3KLUugDNqIdajcEVyhy4S1VOq68QrU2ht3pS/Hfc9KAnRyL6fK1sdj/c8G+Vx/jQ
	 TZTNxmSG7Z7AgM3Metfw+rcksauvUSBMKOiF+cPh3WeZtmrYwHqtITQrZBuerrmHaV
	 z1Uqypljxl0v+Q0IuIiO0DwaEmJQjnyi4tyBosDHzXk28mjDINxIsUu3saA11ihzuL
	 D+SwfZoe3svm8wAJMYe23+9td++DB/1yj0xaUweG46ajiVMaZHSESyU65Au2T9oXa9
	 C73lCdcRiudAg==
Message-ID: <sashiko-outbox-261077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA
 reset timeout after safety error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com>
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
 <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 12:45:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: stmmac: qcom-ethqos: commit message misstates loopback
  clear timing
- [Low] stmmac: qcom-ethqos misuses fix_soc_reset and internal
  stmmac_do_callback()
--

commit 29c5589d286d9ce3e4e070846a01e99257de8cb5
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This commit registers a fix_soc_reset callback in dwmac-qcom-ethqos that
enables SGMII TX-to-RX loopback and the functional clock before invoking the
DMA reset callback.

> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
> via the mac_finish callback on subsequent link-up.

[Severity: Low]
As reported by Mohd Ayaan Anwar on v1 [1], is the commit message accurate
about when SGMII loopback is cleared?

phylink invokes mac_finish() from phylink_major_config() during
phylink_start() while the link is still down, not on link-up. On the
dev_open() recovery path, __stmmac_open() calls phylink_start() right after
stmmac_hw_setup(), clearing loopback before the link comes up.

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
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *pri=
v)
>  {
>  	struct qcom_ethqos *ethqos =3D priv;
> @@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device *=
pdev)
>  		plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerdown;
>  	}
> +	plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> =20
>  	/* Enable TSO on queue0 and enable TBS on rest of the queues */
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)

[Severity: Low]
As reported by Mohd Ayaan Anwar on v1 [1], should a glue driver override
fix_soc_reset and call the internal stmmac_do_callback() macro here?

Existing fix_soc_reset users (imx_dwmac_mx93_reset() and
loongson_dwmac_fix_reset()) replace the DMA reset sequence itself, whereas
qcom_ethqos_dma_reset() only runs wrapper helpers before delegating back to
stmmac_do_callback(priv, dma, reset, priv->ioaddr).

Moving loopback setup to qcom_ethqos_serdes_powerup() as suggested on v1
would still miss paths like stmmac_change_mtu(), which calls __stmmac_open()
without serdes_powerup(), so coordinating a clean pre-reset hook with the
stmmac maintainers may be preferable to reusing fix_soc_reset.

[1] https://lore.kernel.org/r/axcb+QdZaybgs5BP@oss.qualcomm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-safety_fix=
-v2-0-4412819ed6ef@oss.qualcomm.com?part=3D1
