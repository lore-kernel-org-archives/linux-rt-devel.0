Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652226;
	b=lCfnK2G4G15hWxSyLe+rHGhq3oX6qsIaY7FIXVgWDidEUbn3t3NS95hSXHT7/hSmqjAM
	 k4Dh8EA/dSr0dR5pWPscOx71nWBadmsNbPGKeZ/6RNIqa3zX/+VC8Odl6tADYpct7LMFj
	 CuByZPVvBNM+5VcQ1UwmiqU9Jr3RpAgzqqp/QSx8CE8DdDQe32/HG4nEWTjtJebbcCyDh
	 1YvgdyX0fl0NSacGx6obk1UTbjDQA7igNhqIpnm76UADWKF17Sl95rlGfzqnQCgiWtuvt
	 NGe1tqKDmTmkfjlp5eMNdmCKTghjHA1jzppkX5Iu9Y2+KucHIWAlOmmwX15wxWd/FXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g4yWaryid5MU96LYq8tGmge3KRqffXr6Ay1u1uXCDGQ=;
	b=LK6ZEDnMJD8PZw15+nKk7UKbuhIQZ011Shz4KY+2TntOKIlpzI908ffl4pMStvcgP3YV
	 gPpryAmdJLhAroPQvpwrlCgC2dXApmDsa6hO3HsQxhzPyoOnegKQD7sSr+z39g8GWyZza
	 +x2lz5HWGq6lwmtCgEY87L9s/Q98Ekte8EudRnJWVFy/gN5k2UET1NtkKLT2dCxu1qAWJ
	 i7HdChxBBnuptBxv8Z6sYNEa4Y/VuBIn2FQCx/AF3/ugVwl5MIC1ycLMx7nZ7tps+BeY6
	 TlGi6KuzDAGUtyfjuZ+QsrRNnLROtbgdCUGMNj7tML5H5RLp/0rM575Dplf0nwrjXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NttTHDU6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akf1bPqe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108EA606A333
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108EA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NttTHDU6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akf1bPqe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsRLo2889646
	for <linux-rt-devel@lists.linux.dev>; Mon, 7 Dec 2026 14:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=g4yWaryid5MU96LYq8tGmge3
	KRqffXr6Ay1u1uXCDGQ=; b=NttTHDU6xN+vaMHbgu1jrn6zg2uK+H+Q5QFSK1Eb
	wla81sFOYahTWnB3tRYBiGUC62eWuCg6rLKigs4veMDSRhThLoUrn0WJ/r/ClmkL
	4TdYA2qmPMKgLBuxOMT6CR+XrqNrHYkwRaYI77rgTR9+7iZBWQHxPO7jwH253gxZ
	JHJBpMJnqb2De5DFkrAUwbx0Is/8VYWsH4sNDMJ/G6rgGG7tXfJck5D6Fel8TliM
	EuwTmY9LdoqEMfGZS/uLoA4kBdvL06aRNtQEJ3ch/3EDwbT75TksV86wkQ5LtFpa
	j/on19doY/+ckYrDM0pIxjsax5doJg/CjNHL2eDXIlhyMg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40nd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:03:44 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67bda487981so4001255d50.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796652224; x=1797257024; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g4yWaryid5MU96LYq8tGmge3KRqffXr6Ay1u1uXCDGQ=;
        b=akf1bPqe19A46z7i1bvDvlxnzUx+0XIErggbAJVHoDOTF0nYJzAAUP3rzPHpJbfnF0
         urCjPxbmcPeIvZ5a/cNTDlwQuX8cx7RK9ViF4jQWHt464tlZVJtCZNhUU+7vzmyX8PcD
         tc2GJgf+LPwe8NGpiWeh2cErlwE/N1yp2NF7+cOgEvrFQrGZ87ch5lFWvZ2iK+8pucIb
         0nrdwoyfVDkpNjsqZFOoMNfYZ2oFXhR54hhXzdDpCDpLl3g8hlaLD0x43UQ7M9M9RZUK
         mXGA9o6smTE9sHBxhKYVBRQHNL9sdgiXIT1DhL7U+7kOFrGUloz99uv8cP0DYmx7y7HV
         6nxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652224; x=1797257024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4yWaryid5MU96LYq8tGmge3KRqffXr6Ay1u1uXCDGQ=;
        b=PLzGUJJWUx727V+FlMmKbcR/NK8P1zIYFz7g6pw2tevQa3GMc3ETkoB9YzrwAgQbmX
         j5DyNOEHkzbevVqNJUmJlWCqHn+bwW1Y7Fb9/0ZpoFJ7Ao8D0ugzHS6g7/M+coyDFhHL
         ezEENEukYzRYUSk5+Uog5w4eekz3a4Iud0P5t/mR+cUtkCw5KESoH38sqsNVJ5vUEZg8
         Ni/sVeDTFxHqkCoVtwO3RX4MfaYarimFeVonQKZlSpQ7kE4TR+sZbKWfzpf7cYACNkHR
         vcblpIFvVyT4NR/aGbp072+LVOSWryYnfWMpCVOTH5mw6tlejSAbB+haGAAMY2CIC/Gw
         63zw==
X-Forwarded-Encrypted: i=1; AL+hErGCPdx+SLxL0xMh7aY//lPqBEou3/K73gIljZHYx5Kn337WIurOTFmyUAv89ImX0BL5r09yJA6Gf2idq4uJxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHt1rJG/yC8PIoQ0gshezWoUIZ07C5hX0Cez2gvH7nfJcpMELSu
	odhWSu+h2NFZHz7hYaMGA93xB1evu+zriIboKFul9N1Z23xN8ueihKPpmGyKo5keqL2i8oE9W4O
	RVDNn2jOqVC5JtmpkWLu/dCnykb09L1ht85xdcnn4OwJDyEF+spXXDVvEKD0rLlm9lvZFug==
X-Gm-Gg: AZFdTZcZNJ4aQQqg7b+TNKmVUvSrfZguCfgRqS83dnqSWqVnCkcPfdGnY6aoTiKaS8D
	TtHLfoFXW4YUNXW5RjLFM778PefMOEowJE3bzszYUelwdd4gp3Km22lEqK+t8KBfaqbDNp2me49
	qQOzcG/og2HjsbEOIAFQfx38S2489RwvXKpSg7RwEKd9MLo9oS2ER/CEOQJ7UOx9aRzcuYvlEEP
	bcfXZpXs0SPnsNlZdYPQbj3s4DCMbSeDj9RsypdvqtmK+B1OG2tI1sFXc+f1x6wpkF5NqT4UIG3
	xee5G7YEvLbtnT5R4eH6KWi0Tcd9ofGkEqEWjQ7vzLCtpmmKvPZx2Cl0cy872QKMkNBmP45fYcD
	8KF0O3uso1875fBuF+AKuyL2XFoZDKavFSnC1TGiY4qZlbv0IEfXfrnvJRw2Wkw==
X-Received: by 2002:a05:690e:4001:b0:67e:5eb:5ce1 with SMTP id 956f58d0204a3-67f72ca462bmr3456443d50.145.1796652223812;
        Mon, 07 Dec 2026 06:03:43 -0800 (PST)
X-Received: by 2002:a05:690e:4001:b0:67e:5eb:5ce1 with SMTP id 956f58d0204a3-67f72ca462bmr3456421d50.145.1796652223199;
        Mon, 07 Dec 2026 06:03:43 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm416747595e9.9.2026.12.07.06.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:03:42 -0800 (PST)
Date: Mon, 7 Dec 2026 15:03:40 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <axa8vGuT8jK6PY9o@lore-desk>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="65Vi43IGEoZUOZ/x"
Content-Disposition: inline
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 4ktQNtdheQF0sK-nUNiSEWgt6q9gDOsp
X-Proofpoint-GUID: 4ktQNtdheQF0sK-nUNiSEWgt6q9gDOsp
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16bcc1 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=NBAs2Bx4kJm7rhc7XBAA:9 a=CjuIK1q_8ugA:10 a=X3RxwKm03zLQAAoOXFkA:9
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX1jgDdx5XGYOK
 AGVzgs+lFysIyFTlULaev9G/02epT0jpzB+Shrts1lveCCtbmRqkuct1PZXLR8gggM6/UIpKEbh
 c4y/UNocQqSCbSFONpjdfPGRnfNgf1E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfXwUYABIJJqwlQ
 h6RS3JJ51UjOOkHk4cTELjkymqfdOXV6S2XM4V+mMS5rtW3G977gngm5eLX1gWiokkAJt+9G8i6
 85+Lng9KybOCasYL1eWGxjjs+rPMsr/XdIwvpM2uiwkHah7lVD4LQgQNkvGj3kUIkyLMaNcFRY/
 TOGxt1Vhi7xcTAFSxd2o4lFULyCw0c2xF0lnBP917WGVaaFFIItKmYYJCONg5Fjjh1vOBtzQqTa
 D+KPet58qK+OgcBLEpyeMYvm3mxdHGvXzsxmjDBuvZ3nUz+dNybRIbI6nOBL7kwidc3aarfPW1R
 oqCD3+wMmDXy+asLBmJQxSFMKL7UBzC/33fIYCOn+NBNPWFdSxVZ/IjiWEyeVn6QSV/FHwAdBFx
 j2HqjUhffL5bKAk3izIaEu/FmF2I6iIShqTfdB9RY5njlICGrTfnn90JlFquU8YgelzuZPS4pMR
 tL/xtloiELmQh4oLK4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070045

--65Vi43IGEoZUOZ/x
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>=20
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.
>=20
> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety I=
RQ")
> Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++++=
++++++
>  1 file changed, 21 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7..e1c8451d5371 100644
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

should we disable sgmii_loopback at the end of this routine?
qcom_ethqos_set_sgmii_loopback() is disabled just in ethqos_mac_finish_serd=
es()
but any failure between fix_soc_reset() and mac_finish() leaves it enabled.

> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *pri=
v)
>  {
>  	struct qcom_ethqos *ethqos =3D priv;
> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *=
pdev)
>  		plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)

I think it is always true, core_type is set to DWMAC_CORE_GMAC4 few lines
above, right?

Regards,
Lorenzo

> +		plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> =20
>  	/* Enable TSO on queue0 and enable TBS on rest of the queues */
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>=20
> --=20
> 2.34.1
>=20
>=20

--65Vi43IGEoZUOZ/x
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxa8vAAKCRA6cBh0uS2t
rJ1PAP48m4524TqK+yYsBmoO9u/GH99IfVfrt+0UmxmJgGj3jwEAjOoSDN0qwvhJ
JWlRuBmOzmH6u+j4Su0GzM42xI3oNgY=
=t/Nv
-----END PGP SIGNATURE-----

--65Vi43IGEoZUOZ/x--
