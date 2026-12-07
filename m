Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654076;
	b=rse11da47RWqrgjSygq//tvartr/vIdXdNLxXjCGdTq/iqfhrCY4aSa5uudyf9M8qoF4
	 N+34GI/sSWl1MZFOi1QJRSUdniD0HXEkfyO1gLIHemB9rIc1j375QY08C5R8V19b/+335
	 rgKOQnMWtH+qx8avZRJIpLk3EExiJxfPQn7vuvt2TNZ7cakkKTUQ5IAMpc74Pp4n16U2d
	 RO0k8uzFuAuvnDZyqWaVSYKtseyiHJVhJQt4SNAa3vC2J2WDEWptpt1GlZ5uVOTyAfY8f
	 UFkSziRrzQNamu9M+pPoqtJCxXKxNo27IXMWLWiFF1/duZ+KZvo+mr368iIvSTg9p2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nWq6CjKt4vmp0a5i6kKeTYTiXvHdyK+s083eYzFQJe4=;
	b=OPNBADqgqBiJ8T3JmNAEJkAgl8gWdHLH3Nm21POEvj7wCrmYZyT78k+Nb/cZ8tZf326L
	 AmcoKaAQUsoWHTCQw7ZUC7J03jmAcVTiqwgg1XyHPQ0Vhfl/9zpICIdXQoONKMfpyFKRf
	 ogmwyjREWS4XZGxx7B531zh2f7nds85Nm2vSHQ8jzXSuPIFtwMIMudgifJ67u4e/prWjJ
	 Gkp0+SI1sBTaneBZKaisbPow7oHiEiMSaziwukm4W5uI8tOXQ7u8bPKi82YXOK5D4R/mP
	 XiOzDzEzahGmxYSEl8hYd8NTG6WCOt+ic5Vr7mXFDsYn3CrINCZZ7FQKrOPIaeKeBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G65AF8CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd9Ux7HL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0D2606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G65AF8CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd9Ux7HL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsEgq2889259
	for <linux-rt-devel@lists.linux.dev>; Mon, 7 Dec 2026 14:34:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nWq6CjKt4vmp0a5i6kKeTYTi
	XvHdyK+s083eYzFQJe4=; b=G65AF8CTaAJGtnraXJE2IBZQTOqO8r+Pv+rSyvwx
	oktzO385Z3aPOyHUWbjXUkPwiG9/pHgZcivyej64kGc6nSKGTd3Ogeyon99QP5fa
	+BfQBFsYUQShkBf7//9XjlBk+mY6u9TiUNwKkhAgsYt3ar3EyVaUGlvUaNKWCTlq
	Nr1KHoWdWKeppQOwO8KhsgohFvXLzlvwyXXNyhHRvUC7O+mPDVYdx3mgtlByOMVa
	BqHgc68W8pYyBDux7cwLiRWkDyYSVamQ1pIdV5L4frkRMczPSaDXcrmZ0waJg8n3
	INe5hOGEk6cR1XX3HB/dAJ6ol/DEhVM91lJ5U9+3ub+llA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40s4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:34:34 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9907539aff7so2584088241.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654073; x=1797258873; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nWq6CjKt4vmp0a5i6kKeTYTiXvHdyK+s083eYzFQJe4=;
        b=bd9Ux7HLqg397nbud4+k3dTsQ0lkL1PoADBPOdoVTQstMWPSIEsu+eO10iehI9KyFy
         iUhJuGauKZnenBbBOXtap6BMJ/i5jq4wf4kIUUmPoOQLkGFImOxYSNJFErivZdCrGOpC
         PhkJyeHDpGQgjL60CVAmmQW+ob7wixnYM0C9MENN8pK90H4qZVUaFv7vi0N9BUIKSOeD
         PUZ1MHkWPVSF4bsTMILVUTLZCvqMIrCbKPWGoDTmBFBSJQeBjOHVA2/yPSPAgcWVckgI
         8dDzY/BgPHAHdiH74YlzjFbLQJ3oNyZbDd71cC4M4ICv98mlFaAMlRwd5n0oOKYi6ybv
         pkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654073; x=1797258873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWq6CjKt4vmp0a5i6kKeTYTiXvHdyK+s083eYzFQJe4=;
        b=bROPhVfrVKgxJCeZaUQXCkF7obvQeF4eb4FfM57DyqddrY8EYdRM+zaBHTZPtjD8tl
         fqCDi5UxxpR1WlABnoIJT07KA4CtPUNKoVwrr5sKKTeX3/U65eAqmDgOu33ppCnD1Fb6
         4iUC8y5lnVsnkMQbyECL0SD3JTWQsG8+fqGoVa9w/3zx/rG2Z7xOVPr2d4seKcTK4Zvw
         UZPtDDdWf5ji5JVXz7NXfL9bVpcxEkVHNPozO65iBLI3kdoojXCtbMfnTDfEaqPxz5bn
         w2sQRFSXOrtsYDd+yywFYUjroeHQC+cH8hoECr3FvrLaNM5elmmTgJ6cUEuRfS5NZAXT
         v/Ww==
X-Forwarded-Encrypted: i=1; AL+hErGUvDJuAW8K3xZedu7Co2GCeIkWvlZXx8N2IycQUo+Ib6J963v/tEmXWeXwQDhqyqgyun/BoLXNKgL7xwlKcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHB1QR+uLcDDrQBtoVmBCPrSRy5zGFMLOGPN7V9vSEOllkML4Fp
	R1kL+YeWMY+9WmFDbxTF7irI17sCoNMHFUbnJNwX39reoo7e4dPrSBbXYb4z5x4eu5afFT304Jq
	wbKBZNDfNUvQCvbFUlgSExr4LgtsWOOMMRqG7l6+B+roC1xL/7E63MHDhdxIxFiFT91GUxg==
X-Gm-Gg: AZFdTZdmzdDUW/jMxRWOgY/T8upnM1NUbp8aOPV7o3VxctI303md+512okhesX0v88X
	jWlvSEYvrZIoiKHq8+RwDeJBC28P1JYlX5gaGK6lTJrd2JxaCxVB/mMQdVnZe07PWHvDSajMyMc
	mc8ZkTOgUhoFol+A/SsIvR+BiMWZ2aHbHWaXDSs8gYhyw4KOREB/47zEGkPRUbfwlmG99EpK8m/
	WpNavfYMWKm/P5gWNGYA779B7TnYXbkBj7Zi6kkMxsTSi6kZlNNynjZAimngUMcqI9V8B4SVrK/
	1EFaAYcMlSwhuS4QPaNyCPRk+1av+ePE5v6fCm2OUhnK0MOm1niStqmVxOf3Nr4X16bPvrC8ruc
	/f/t9892ezE1oyyf3W/Lwx7rWPvgeEX9oamyGq0iDzTGekrcBCGbPnzqN6XI/pQ==
X-Received: by 2002:a05:6102:8098:b0:7d2:b348:6355 with SMTP id ada2fe7eead31-7daec806b1emr9726841137.23.1796654073322;
        Mon, 07 Dec 2026 06:34:33 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7d2:b348:6355 with SMTP id ada2fe7eead31-7daec806b1emr9726809137.23.1796654072511;
        Mon, 07 Dec 2026 06:34:32 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm25173155f8f.56.2026.12.07.06.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:34:31 -0800 (PST)
Date: Mon, 7 Dec 2026 15:34:30 +0100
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
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Message-ID: <axbD9gec_j6knHb_@lore-desk>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="fDpvxXPVbycEq1M9"
Content-Disposition: inline
In-Reply-To: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: C_Em0gfjTWVBLUO7UQamjTGLO9D0dHX_
X-Proofpoint-GUID: C_Em0gfjTWVBLUO7UQamjTGLO9D0dHX_
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16c3fa cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=sGVZy9uve_VbvAK9J9IA:9 a=CjuIK1q_8ugA:10 a=zrttui6e-pzIgLd-qFgA:9
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NyBTYWx0ZWRfX70/ZNAnkMYqM
 yqMC3Gg91w5n9sd2v6hCBxdYaHrq6noSBMIy/C6UgLObEAxmo7FG9L46wf2nQdYUYQ9IygaRPw1
 DysiJwxsOp3y21AVl7oJjet4NJOM800=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NyBTYWx0ZWRfXzhKxT6GtZKVY
 MaDmb3S06dJzJ7oKKocZZyJ08nDM/ZznbjsycrbJcOk1Ul19GNIim+g0+4BcA/xMXPFQl5rpOOY
 pnS9TVQI36ch7qdoiRFWFd6PsPT6Hpi9UKoIN7QGK7KKFKebwXpe8jIHI4OzR7I7EZTjE1Aps3r
 txgmaeX9jGSrqYdURQWyX8PRmqab12/Y3UZ6jJaYqJFZUz+crrojDjzRJpdZSIieInOMgf1FzNx
 NO6yPjIxz6gTtVbaWJsGv+CUlt07nziyi/SWmXw7j/5T0hmnrtxq7uJoxWi9ZAUZkWQKZFdLAJn
 QFe7Zu7adU2RVIE3F7EjdLe7FZCseuGjN+c+gZkY8+C0WofeVXAy+Kx32khPZMMv+e5YGGQBrqB
 Iyr9GVWlF6peX94m5eb1PgCL2jMufDyxCG1jWtsVVvNDru0ixRYLpkAXkbAtqdZulN4MsEJvDr9
 s42NuORCh/NYd23jk/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070047

--fDpvxXPVbycEq1M9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.
>=20
> Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
> enables and drain stale status registers when called with a zeroed
> safety_cfg. Add such a call at the end of stmmac_hw_setup() before
> request_irq(). When called with NULL (existing call in
> stmmac_safety_feat_configuration() after request_irq), skip
> disable/drain and re-enable all features directly.
>=20
> Rework stmmac_safety_feat_configuration() to support both HW fault
> interrupt enable and disable. Disable the fault HW interrupt before
> registering the safety IRQ and enable it back after link UP.
>=20
> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety I=
RQ")
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++=
++----
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
>  3 files changed, 115 insertions(+), 28 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b..b9c185c3bbbf 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -278,6 +278,7 @@
>  #define XGMAC_MEUIS			BIT(1)
>  #define XGMAC_MECIS			BIT(0)
>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 09194b9d8322..38de6ff94439 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -839,26 +839,80 @@ static int
>  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg)
>  {
> +	/* all_safety_feats is used when safety_cfg is NULL (enable everything)=
 */
> +	struct stmmac_safety_feature_cfg all_safety_feats =3D {
> +		.tsoee =3D 1,
> +		.mrxpee =3D 1,
> +		.mestee =3D 1,
> +		.mrxee =3D 1,
> +		.mtxee =3D 1,
> +		.epsi =3D 1,
> +		.edpp =3D 1,
> +		.prtyen =3D 1,
> +		.tmouten =3D 1,
> +	};
>  	u32 value;
> =20
>  	if (!asp)
>  		return -EINVAL;
> =20
> -	/* 1. Enable Safety Features */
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
> +
> +		/* 2. Drain stale status registers */
> +		readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);

in dwxgmac3_handle_mac_err(), in order to clear XGMAC_MAC_DPP_FSM_INT_STATU=
S,
we do read() and then write the reg. Is it necessary even here?

> +
> +		value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +
> +		value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +
> +		value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +
> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> +		    !safety_cfg->mestee && !safety_cfg->mrxee &&
> +		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
> +		    !safety_cfg->tmouten && !safety_cfg->edpp &&
> +		    !safety_cfg->epsi)
> +			return 0;

should we add this kind of check even for GMAC4/DWMAC5?

> +	} else {
> +		safety_cfg =3D &all_safety_feats;
> +	}
> +
> +	/* 3. Enable ECC control */
>  	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> =20
> -	/* 2. Enable MTL Safety Interrupts */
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
> =20
>  	/* 0x4: Only ECC Protection for External Memory feature is
> @@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, u=
nsigned int asp,
>  	if (asp =3D=3D 0x4)
>  		return 0;
> =20
> -	/* 4. Enable Parity and Timeout for FSM */
> +	/* 6. Enable Parity and Timeout for FSM */
>  	value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> -	value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> -	value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> +	if (safety_cfg->prtyen)
> +		value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> +	if (safety_cfg->tmouten)
> +		value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
>  	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> =20
> -	/* 5. Enable Data Path Parity Protection */
> +	/* 7. Enable Data Path Parity Protection */
>  	value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> -	/* already enabled by default, explicit enable it again */
> -	value &=3D ~XGMAC_DPP_DISABLE;
> +	if (safety_cfg->edpp)
> +		value &=3D ~XGMAC_DPP_DISABLE;
>  	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> =20
>  	return 0;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index ca4c7fb11b73..86e022cdf6ec 100644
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
> +
>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
> +	stmmac_safety_feat_configuration(priv, false);
> +	stmmac_safety_irq_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
> @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_irq_configuration(priv, true);

I guess this can run concurrently (without RTNL) with __stmmac_open() and w=
e can call
enable_irq() before running request_irq(). Agree?

Regards,
Lorenzo

> +	stmmac_safety_feat_configuration(priv, true);
>  }
> =20
>  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> @@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmmac=
_priv *priv)
>  		stmmac_mac_config_rss(priv);
>  }
> =20
> -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> -{
> -	if (priv->dma_cap.asp) {
> -		netdev_info(priv->dev, "Enabling Safety Features\n");
> -		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> -					  priv->plat->safety_feat_cfg);
> -	} else {
> -		netdev_info(priv->dev, "No Safety Features support found\n");
> -	}
> -}
> -
>  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling =
for
>   * channels on which the TSO feature is enabled." If we have a skb for a
>   * channel which has TBS enabled, fall back to software GSO.
> @@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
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
>  	if (!ret) {
> @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct net_=
device *dev)
>  			irq_err =3D REQ_IRQ_ERR_SFTY;
>  			goto irq_error;
>  		}
> +		/* disable the irq at bootup and only enable at link up */
> +		stmmac_safety_irq_configuration(priv, false);
>  	}
> =20
>  	/* Request the Safety Feature Correctible Error line in
> @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_dev=
ice *dev)
>  			irq_err =3D REQ_IRQ_ERR_SFTY;
>  			goto irq_error;
>  		}
> +		/* disable the irq at bootup and only enable at link up */
> +		stmmac_safety_irq_configuration(priv, false);
>  	}
> =20
>  	return 0;
>=20
> --=20
> 2.34.1
>=20
>=20

--fDpvxXPVbycEq1M9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxbD9gAKCRA6cBh0uS2t
rGkMAP0c1NO9WNlgu3mqkwyn+CiOEJTF6oLSVHTPosTA7wjQBgEA9wXy4QM6rhyi
qMRimkvO0w14tMdD32Ht89VTgA6uKQg=
=Eci/
-----END PGP SIGNATURE-----

--fDpvxXPVbycEq1M9--
