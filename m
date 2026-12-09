Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796813967;
	b=t90PUX8LcLr4Iolx8Gpx/v/C5O6AVEXR7y4NVTzy0g1rkYxvvDy9N8/Y47+Mky9qiKwd
	 O157m9/V+LCnsvdA+JBTuTNBttolN5hxAfXW5XnR3Z2Ck8MIWNAfvJ3nLYBwwUqDz+4sr
	 AtlIdzw69hvn+a5MLsLamUR5/+BPgk+xdjFwLOw9J6Ko8zd+u8KqG3RDgThV25M5wG/3C
	 BKgneLqMFlx9AsIH65Gy41VVJbwv0cJ6tOhnKr3i0wVNpq6v6JOdMn6liRv5TRPqht3kR
	 oU/eMwJ8L/vjAwpDQisq4smdiyVm2/mrZibKnyTNKwlpWscqNxxZR1NAdVR6lE5EwVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
	b=fwaHSf1+DOS5gVSmxN6fgAC+LICEa3HZg3VZhE0sXT4PYmAoYIlHg401/BuSbpWjxAXp
	 +RmxS8FVIot8VXWhe2eu4wwZUmd1lESPxKJLiIbbK4oMkZ7HVyceYXa8Ei9ucxRSAh8F7
	 xbXH+Zyb1hh05bnyMe1ac5CkykbhiKc93BqAZBqDSym8O1pKpScXtAEGRjoOomtCxWPs1
	 ESzxJUMBlkkzy0yoclSWEA4fJbLSRlp2gHxD53mVTbhXdzxzhqi6alGBj1TcdkdjBskYM
	 QPKn2MMgO0OJO+5Nfx4sLpWRjwIsWKbqKzOAam9VMqZv2aXH8T6QixNQe4l4L5NnGtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPmYoxG+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c5O2gN1c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2062606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 10:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2062606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPmYoxG+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c5O2gN1c
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkqI3088412
	for <linux-rt-devel@lists.linux.dev>; Wed, 9 Dec 2026 10:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=; b=OPmYoxG+Nq/8n6E5
	wE3LNiDoEid15M7pzgbT60PezyGQRsRFAqD+buztoqg1QYEg0Qw7K3ytr9YzaI2J
	0y1cRnMt3Z4lkgl6fcjwjDuf1wRNAIgmzvGm7pFuq+kli8SG34TI46p6qoXAKWAP
	MwgVRTGUUxTwkIHLOPwwnpvVTOLeFDqpzbDRvQJVf0s0TfsiHMwg/M/J3iere3c5
	pz9exPBb6YUOMEnNdi/QmhvCfxsrgrycFojY6hCKa/rnA0ER5LNLSh3ikbqgATXR
	103r2O91a9s70rseFZexG5gbvk1OxjKgfL5se/kAHRjfdmU33V/jdr4FFcUg/ZQW
	50SHnQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173s3ww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 10:59:25 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-677c4ca22c5so1369024d50.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 02:59:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796813965; cv=none;
        d=google.com; s=arc-20260327;
        b=hebqvwJglhCo/7zy+Sxeg6Xa6pWKKLRMGI8h+MCBTp49FN15bdeiFTGvWHNz5y/rcc
         UiCdo9ku6U9whjRUt4IvJmwG7Dgf4baAg6SLhLTwpSkLQKQW9fK26ONjv96Dru6FiOiq
         PP9+KqHhWojrvOiq74ApDHwMCo6lkBubFOVsiEFiufrKBrheRl1C3PlecmUEZ4lyRDrb
         py+9djMtWp7YqjPFwAmFHIptNO2AjUkU4v0akr0G21RM3o4GUDwpHexcv+1WdprAtLKf
         CRpOhbYWLF4Or2LwMdwMeO5UVBkPsSdkqDfuoqmzk91B1LU6be5Jv+8f705ZIDpRa5IK
         9Sew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=QNUjAPjQpiF17k2qHKuYBHMr2kOxF5ZOZ6cdVlwDHgsPrwRkTkKYXPIa+sKZqKjXcD
         bkzm47tXPMXL92tRkJAHfToHBWExQzRAOHvDEDnJxv8cUo1nrbTmuw/9VXES0+pQ3uNH
         FJrj6Nk39AdtSNrbZhtgS9WAF3cAwRNtkPO+Lqvu7j4zHCqOLQw+ENXrEpaf79zZK5zY
         EO2Sq0BwRi5a1fnP1qvtVByDq9WZgDT8+i5DAXXEHfFOHxdNS/qRoLYnPOZJAP9llCXa
         jFqEKlXgTPTm92p3kcAoIj4HUvJ+tNZpY5KbK3g9ysOoPT9+OMTXuHLLTnIJNLn32tHD
         vCyQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813965; x=1797418765; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
        b=c5O2gN1cETyC8qIx9YTGuZK0iZaGLPMth89vkfffqmBUfeP5m3fXMUqxhof06YCEVo
         iRLmhbvUUU8upFQY61s3qaxzra22oXxHIdUOqj9faHzM+SCKy4/Hw8bY9/Y5X5/JfP9x
         ztJGPmxUnFt6VIeLDwoX4m/LD6Gisne1EOw8mP0DbjYuR6xzRM7yhRF46axaQ/dYrLnv
         Lh68oIWR4tXd+ltg5Y30VL/4VBHnxDMzAiSBcCN7dGKiOHqhby4Mmrf5lpErkiQQWKYW
         TKVVvT/rqHVMhmXMd0Jp/UHrzgZY2GG4QY5InRv8X2sd9ZsAlXbZwdfMAmfPvSC1Ys5L
         aTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813965; x=1797418765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
        b=Eff+3GwbWQwP0T3kgLwz+vRobOOy7YNWwt/+wLR1gZdH4ZB3oTUS6GpVFW72o+6bGK
         izvWBSr1xEPW4AXCUyHz+NU74h2rSYckIvfcIQooDw7LPjP+egHLmhb3dA/7X2hlR8rI
         n8N7+9YqFGjrlFlzkV9m+WENgKQY/RnKhR1vI/VUuxHTYciXgxjeov0WQxz5HRUxnIRo
         AJwP0uUvnRa2aupjj3P85YVPFxuy70oCzVaZp6DMywatatCxq2MoLD90Q+w8Ft3TzyCv
         zUd3d0BXLPrJ7IFDxVdgMwWJrnTKFQzBTLogvl97wgIiLhWMtRcVZq8Nfv/apLYFQtrW
         zPqQ==
X-Gm-Message-State: APuU4Z+RuOWmpBTjW4VcR1TquQj/uKKZEmHNWavapZAQpmbVxcqwsC4R
	wqaw3035aX8RciyFWnfmC5eonMyvJcWWvH7xT1DMOS4byha7pwrTVcnZt42v0VQqRwiVor3e5N2
	CxqcTIQOPXztEYNirrbI+a0YqTJWMETLbDk/56AVD9vHUgQYJ3zn7YObxQRdSYDKtJUFE5bV/Yp
	F3wkAfNDnhWO+qCghQIpgY4uIQZoVANJuM5JuN2dFfqcmi
X-Gm-Gg: AZFdTZcpnawqyqhHV1iZ4iGRjOdjvM9eK551b9YHoVMhrHvAMUV/E4kG6Ox3n2jjzQZ
	lnw59neQFRnpLUKuNO5/g9PWi99MJa2TZz2miMTUqP03oIRHPWZmkaYl3spwCJNJ0JfnDDnkY1O
	KVcfKraxwLUsK3/I3/GUT0VDk11IKOZlhype8xmI+83PUWSiuDiyF0/m14MA==
X-Received: by 2002:a05:690e:1348:b0:67c:1ebe:3850 with SMTP id 956f58d0204a3-6802d92730amr1105316d50.12.1796813965037;
        Wed, 09 Dec 2026 02:59:25 -0800 (PST)
X-Received: by 2002:a05:690e:1348:b0:67c:1ebe:3850 with SMTP id
 956f58d0204a3-6802d92730amr1105300d50.12.1796813964007; Wed, 09 Dec 2026
 02:59:24 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <sashiko-outbox-256424@kernel.org>
In-Reply-To: <sashiko-outbox-256424@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 18:59:12 +0800
X-Gm-Features: Aa3M54rhjTU4b_EACo8ptYvGCIO6QZnuX0nVngjsPxTEfOETcm8Ghye2LAeUrZQ
Message-ID: <CAPTcHHR0XUYgfMZbRy8UhPwS1zy9s3xYerH-v34UgMsjjbAhLA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: k_MTTEcx1eaXRfQLp_shyoL2K4elFuox
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19348d cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=HzlU-vHkgEsbT0y-KmYA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX615MYidJr7fV
 fMAtRh3XhFXnFHheDoQprVSIFCI9kZl32XlvvEdGKiZOBRcS71c+IM7A9QM9cABf1D0HM4D+eyP
 x3Kao6K7NzCOChH02mGlN2RyFEQzlQ0=
X-Proofpoint-ORIG-GUID: k_MTTEcx1eaXRfQLp_shyoL2K4elFuox
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfXwWUMjwfE3yBU
 QpOydfW9Q5j0tgM/a6ckV8fXcV0w8p8vCXXNZxYA1zEwlMjjYB80Kjt65xtMXxDISNsrslzckpT
 epw3V3rodIo5TMnMNUO/2i+0eGCVQlZykWusaZtZoR1wNokKyrbzjDbuP1YIUwlNvugNqOUtz+a
 rPtBBNA0QGGCH3gtiv+/DvFn2dIInqD4Cz+j0ur7yOIFWhwmFDCvjKS7mZEC22IddeaLvCRHMHp
 28ZyohPoUWwDysZk6gAXXVJXRoK+v1CGTS3ev96UmRGGLciagjMEehEE55Xe9hRRSvFDl9J1zXV
 s5vf+qxTOj4gj5B29xPUmAw0xHfkTuRj8Nn4ZY6t3pQ/uw9dulxDmPVMXai/R3VT9xl1kLsGvaf
 GhLzoxuSOTQkmDT1F6lU1qoj4UN20omFxH8yncXB+q430C9YQ8eD65baUYvpoSpxaXTWM+dSAMG
 rBQTMcfDZr4Hcxmnidw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090040

On Tue, Dec 8, 2026 at 8:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] net: stmmac: phylink_start() races ahead of
>   stmmac_request_irq() on sfty_irq
> - [High] net: stmmac: stmmac_xdp_open() leaves sfty_irq disabled and
>   unbalanced
> - [High] net: stmmac: disable_irq() on IRQF_SHARED sfty_irq breaks
>   co-sharers
> - [High] net: stmmac: dwmac5_safety_feat_config() enables IRQs on
>   disable path
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits W1C clear on
>   MAC status
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() touches FSM/DPP
>   when asp =3D=3D 4
> - [Medium] net: stmmac: XGMAC_RXFCEIE enabled unconditionally without
>   error entry
> - [Medium] net: stmmac: request_irq() auto-enables safety MSI before
>   disable_irq()
> - [Medium] net: stmmac: inverted safety IRQ enable/disable order and ISR
>   race
> - [Medium] net: stmmac: incomplete FuSa drain on NULL safety_cfg and
>   hw_setup()
> - [Medium] net: stmmac: unbalanced disable_irq() on stmmac_mac_link_up()
>   early return
> - [Low] net: stmmac: link-event netdev_info() spam and commit message
>   mismatch
> --
>
> commit 534ec35a2461c456f3fe679dc97d786d53fd2c50
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit updates dwxgmac3_safety_feat_config() to mask safety interrup=
ts
> and drain stale status registers when given a zeroed safety_cfg, disables
> safety features during stmmac_hw_setup() and disables priv->sfty_irq afte=
r
> request_irq(), and toggles safety features and priv->sfty_irq on link up
> and link down.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322e..38de6ff944397 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
>
> [ ... ]
>
> > +     if (safety_cfg) {
> > +             /* 1. Mask all safety interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +             value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +             writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +             value |=3D XGMAC_DPP_DISABLE;
> > +             writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
>
> [Severity: Medium]
> Should the FSM and DPP register accesses here (and the
> XGMAC_MAC_DPP_FSM_INT_STATUS and XGMAC_DMA_DPP_INT_STATUS reads/writes
> below) be skipped when asp =3D=3D 0x4?
>
> The enable path later in dwxgmac3_safety_feat_config() returns early when
> asp =3D=3D 0x4 because those cores only implement ECC protection for exte=
rnal
> memory without on-chip FSM or data-path parity blocks.  Running this path
> unconditionally reads and writes unimplemented registers on asp =3D=3D 0x=
4
> hardware during stmmac_hw_setup() and stmmac_mac_link_down().
>
This need to be fixed, need to add asp check in disable path as well.

> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> [Severity: Medium]
> Does this need to write the read value back to
> XGMAC_MAC_DPP_FSM_INT_STATUS?
>
> dwxgmac3_handle_mac_err() clears this register with a read followed by a
> writel() of the same value.  A bare readl() leaves write-1-to-clear MAC
> DPP/FSM fault bits latched, which can keep the safety interrupt line
> asserted across request_irq().
>
In fact, the XGMAC_MAC_DPP_FSM_INT_STATUS clear way is determined by
RCWE, ROC for RCWE=3D0 and W1C for RCWE=3D1. So instead blindly ROC or
W1C, we should check the RCWE and do the clear accordingly.

> [ ... ]
>
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp &&
> > +                 !safety_cfg->epsi)
> > +                     return 0;
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> When safety_cfg is NULL, which is the default on Device Tree platforms,
> this else branch skips draining stale safety status registers before
> re-enabling safety features on link up.
>
Clear is only needed before disable, because the error can only be
accumulate if the previous status is enable. If the previous status is
disable, you don't need to do drain before enable.

> In addition, stmmac_hw_setup() calls stmmac_safety_feat_configuration(pri=
v,
> false) before stmmac_mac_set() and stmmac_start_all_dma(), and the disabl=
e
> path only clears correctable ECC interrupt enables without touching
> XGMAC_MTL_ECC_CONTROL.  Any uncorrectable or newly latched fault after MA=
C
> and DMA start therefore stays pending until link up and can immediately
> trigger a safety interrupt and interface reset.
>
Yes, MTL_ECC_CONTROL also need to be disabled.

> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> >
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     value |=3D XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable E=
rror */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Why is XGMAC_RXFCEIE (BIT(16)) added and unconditionally enabled here
> without being mentioned in the commit message or wired into
> dwxgmac3_mtl_errors[]?
>
> dwxgmac3_mtl_errors[16] is still { false, "UNKNOWN", "Unknown Error" }, s=
o
> an RXF correctable error logs as UNKNOWN and dwxgmac3_safety_feat_dump()
> skips index 16.  Neither XGMAC_RXFCEIE nor XGMAC_DCEIE is gated by
> safety_cfg either, so a caller enabling only a subset of features still
> enables both interrupts.
>
RXFCEIE is new, need to define a new type in stmmac_safety_feature_cfg
strruct, and update dwxgmac3_mtl_errors accordingly.
XGMAC_DCEIE is not a valid error type, need to delete it.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73f..86e022cdf6ecc 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, =
bool en)
> > +{
> > +     if (priv->sfty_irq > 0 && priv->sfty_irq !=3D priv->dev->irq) {
> > +             if (en)
> > +                     enable_irq(priv->sfty_irq);
> > +             else
> > +                     disable_irq(priv->sfty_irq);
> > +     }
> > +}
> > +
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_info(priv->dev, "Enabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     netdev_info(priv->dev, "Disabling Safety Features=
\n");
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > +     }
> > +}
>
> [Severity: High]
> Does passing an all-zero disable_cfg break DWMAC5/GMAC4 platforms that us=
e
> dwmac5_safety_feat_config()?
>
> Only dwxgmac3_safety_feat_config() was updated to treat an all-zero
> safety_cfg as a disable-and-drain request.  When dwmac5_safety_feat_confi=
g()
> receives disable_cfg =3D {}, it never clears previously enabled bits or d=
rains
> status registers and still unconditionally sets RPCEIE, ECEIE, RXCEIE,
> TXCEIE, and TCEIE, so stmmac_hw_setup() actively enables MTL and DMA ECC
> interrupts before request_irq() and stmmac_mac_link_down() leaves them
> enabled.
>
This concern makes sense. dwmac5_safety_feat_config also need to be
re-arched to the same as dwxgmac3_safety_feat_config because such
interrupt storm issue also exist in GWMAC4 platforms theoretically.

> [Severity: Low]
> Because stmmac_safety_feat_configuration() is now called on every link up
> and link down, these netdev_info() calls will log on every link transitio=
n,
> including "No Safety Features support found" on all hardware without ASP
> support.
>
link down/up doesn't happen frequently in real world, keep it should be fin=
e.

> Separately, the commit message does not match the diff: it states the
> disable call is at the end of stmmac_hw_setup() and refers to an existing
> re-enable call after request_irq(), while omitting both
> stmmac_safety_irq_configuration() and the new XGMAC_RXFCEIE bit.
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +     stmmac_safety_irq_configuration(priv, false);
> > +
>
stmmac_safety_irq_configuration will be removed, new XGMAC_RXFCEIE
will be guarded by safety_cfg setting.

> [Severity: Medium]
> Is the ordering of safety feature configuration and IRQ enable/disable
> inverted in stmmac_mac_link_down() and stmmac_mac_link_up()?
>
enable irq in link up and disable irq in link down will be removed. So
there are no such concerns after the fix.

> CPU0 (phylink_resolve)               CPU1 (<hardirq>)
> stmmac_mac_link_down()
>   stmmac_safety_feat_configuration(priv, false)
>     dwxgmac3_safety_feat_config()
>       readl/writel(STATUS)           stmmac_safety_interrupt()
>                                        dwxgmac3_safety_feat_irq_status()
>                                          readl/writel(STATUS)  <-- data r=
ace
>   stmmac_safety_irq_configuration(priv, false)
>     disable_irq(priv->sfty_irq)
>
> On link down, hardware registers are modified and drained before
> disable_irq() synchronizes in-flight ISRs; on link up, enable_irq() unmas=
ks
> the line before stmmac_safety_feat_configuration(priv, true) runs, lettin=
g
> stale faults fire immediately.  Even with the order swapped, there is no
> lock serializing stmmac_safety_feat_configuration() against hardirq handl=
ers
> on shared dev->irq, multi-MSI sfty_ce_irq/sfty_ue_irq, or WoL
> stmmac_resume() where priv->sfty_irq remains enabled until phylink_resume=
().
>
As for the fty_ce_irq/sfty_ue_irq, or WoL, these are out of this patch
scope, need to review further and raise in separate patch if needed.

> [ ... ]
>
> > @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_irq_configuration(priv, true);
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: High]
> Can phylink_start() in __stmmac_open() race ahead of stmmac_request_irq()
> and call stmmac_mac_link_up() before priv->sfty_irq is requested and
> disabled?
>
> __stmmac_open() calls phylink_start(priv->phylink) before
> stmmac_request_irq(dev), and phylink_resolve() runs asynchronously withou=
t
> rtnl_lock():
>
> CPU0 (__stmmac_open)                 CPU1 (phylink_resolve)
> phylink_start(priv->phylink)
>                                      stmmac_mac_link_up()
>                                        enable_irq(priv->sfty_irq) <-- WAR=
N
>                                        stmmac_safety_feat_configuration(t=
rue)
> stmmac_request_irq(dev)
>   request_irq(priv->sfty_irq, ...)
>   disable_irq(priv->sfty_irq)        <-- depth =3D 1 while link is UP
>
> On fixed-link, in-band PCS, or already-linked PHY setups, this triggers
> unbalanced enable_irq() warnings, re-enables FuSa interrupts before
> request_irq(), and leaves desc->depth at 1 while the link is up so the ne=
xt
> link down pushes depth to 2 and permanently disables priv->sfty_irq.  In
> addition, if stmmac_request_irq() fails and jumps to irq_error,
> phylink_stop() can invoke stmmac_mac_link_down() and call
> disable_irq(priv->sfty_irq) on an unrequested or already-freed IRQ.
>
> [Severity: Medium]
> What happens if stmmac_mac_link_up() hits the unsupported-speed early
> return before reaching stmmac_safety_irq_configuration(priv, true)?
>
> For example, genphy_read_status() can leave phydev->speed as SPEED_UNKNOW=
N
> while phydev->link is set, causing stmmac_mac_link_up() to return early
> without calling enable_irq(priv->sfty_irq) while phylink_link_up() still
> marks the link up.  On the next link down, stmmac_mac_link_down() calls
> disable_irq(priv->sfty_irq) a second time, bumping irq_desc->depth from 1
> to 2 so later valid link-up events only decrement depth to 1 and leave
> safety interrupts silently masked.
>
stmmac_safety_irq_configuration will be removed, so all of those
concerns will not exist anymore.

> [ ... ]
>
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
>
> [Severity: Medium]
> Does calling request_irq() with flags 0 here auto-enable priv->sfty_irq
> before stmmac_safety_irq_configuration(priv, false) disables it?
>
Yes.

> Without IRQF_NO_AUTOEN, __setup_irq() immediately starts and unmasks the
> exclusive MSI line before request_irq() returns, leaving a window where a=
n
> already-asserted safety fault can fire and storm before disable_irq() run=
s.
>
This is exactly what this patch intend to fix, mask and drain the HW
safety interrupts before request irq so that no stale errors
accumulated inthe safety status registers when request irq.

> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
>
> [Severity: High]
> Can disable_irq(priv->sfty_irq) break other devices sharing this
> IRQF_SHARED interrupt line?
>
> Calling disable_irq() masks the entire line at the interrupt controller,
> starving co-sharing devices whenever the Ethernet link is down.  Worse,
> when __stmmac_release() closes the device while desc->depth is 1,
> stmmac_free_irq() calls free_irq(priv->sfty_irq, dev) without balancing t=
he
> disable; because another action remains on the shared IRQ, __free_irq()
> does not reset desc->depth and the shared line stays disabled permanently=
.
> Masking should be done in the MAC hardware registers before request_irq()
> rather than toggling the Linux IRQ line.
>
> [Severity: High]
> Does stmmac_xdp_open() leave priv->sfty_irq disabled and unbalanced when =
an
> XDP program is attached or detached on a running interface?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> without stopping or restarting phylink.  stmmac_xdp_open() calls
> stmmac_request_irq(), which disables priv->sfty_irq (desc->depth =3D 1), =
and
> because phylink already considers the link up, stmmac_mac_link_up() never
> runs to re-enable it; the next link down or close then calls disable_irq(=
)
> again and pushes desc->depth to 2, permanently disabling safety interrupt=
s
> on subsequent link-up events.
>
stmmac_safety_irq_configuration will be removed (mask HW safety makes
sure no stale errors accumulated before request irq), so no such
potential issues anymore.

pw-bot: cr

Best Regards,
Hongmei Xu
