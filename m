Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798618348;
	b=tmZyy3SkbwA1V6ptsPrcxcVyMwv+xfLgVo1dz1bODok7dZoFo6MeIxUwqDkvc8eettGX
	 vX2ByHza4g3wPon6OYtQZ9zDXBNHCNUmES/5gxoxrG0zH0rGNVTpHIgaRzkvRGqkAoEwy
	 s8hPjXR1bzCLXGp3CzWAcGd3ABp4av1PvS4W96B4ySC4Hzsv8p+986QI+U3XbgZtf/JVB
	 cLtoom1fCdhra0SFILMb6yJkUNbskiOmDFy59PhS0H+ttp2n9QKeMM0Tl82Bj/0ql1ACi
	 S5sk5NWM1yB49AFKx0nLwFlF7qvLDozgy1/piXSm4cpG9O1mJKAD59K1k4zT7aDysTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
	b=MVxa927INma1ZpYvCcGK/Fy7y8Q13sw1YvhOsWhjsX0UmGS8l5SXeyuXQwGccK1vwfAR
	 Ax2QzHjxu03hJkBnvi209LKQZnTKnSNV9NMdnILKb1Z2Fud8GeyOlt3bMQ1bLrcsIvY7p
	 dB291gfr/LUr9DQdlZRprYSBUfVCxeJt8gtEPphdN7/ge8EN9niTlVzY8ldf2ezgbLkz/
	 C2Yi7xEOypsh8AaPrfryMm6f/rfMhoC4y4ODpLRiO5V1S131GeU7D03ODEOfJZyxZgi7O
	 GhhROvasc9Wgo+m/DWN0ZdC9/aAxLK8BuMlPsK1Rxp7pgn0O0oLllQD5/JWBDW6lJnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AahIgLFq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JXVz/eHd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA162606A698
	for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 08:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA162606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AahIgLFq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXVz/eHd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aDNN2475535
	for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 08:12:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=; b=AahIgLFqH7jiv1Xn
	J4NXOy0WR9V5wt8lGEzmE50wvvi6gjmncCzPCSkjnlMEr3XBvT38ZLKUjguwUVHS
	v81KuZjakYSj9fkibOg8/oNub8yOIV56RmJNti/ED8tzx3FoYBk6rfK0LFZFYEd1
	JzjA+rSKPu/On0mby1dJIw0I+ZcgMengoEOv4Mtjf6/ft3PxZOM5bHvWcT6GschY
	AZwJ9VducLJjC+TP5DwvqNntDUt/XziF9/qWgxkMQ6ixvrnMMOSrJ9eyddFY4gAc
	gpBSetLkPOhuv3HslXl+cObMZX6WVlmvbY/KSpOWJwzs7fJjBOIXdolPM3p0aTwp
	Z6jEtg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne203y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 08:12:26 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b90fb352c4so69289967b3.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 00:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798618346; cv=none;
        d=google.com; s=arc-20260327;
        b=O/P3KSv9pwIpfEvJFZ46azLxgM6VdwUyu48hiCNbvGAi6myEcjwsVf4itKf3vvM2w4
         47KwdbrhrrqNTLYw/eS5jCZFtJmDFX5odAWzbGaSFpuOyWHokWtWIx5edlN2ro4G4Inv
         FRsT4vW/YDKKcBFWd7MDaoyXchhcLp56MFkA7+iTKg31WEgqpBAmqATOEz5IGPSSfxyM
         x+Y03GGYEeX0lXWmJXFxCNkwSujstH4CLQTgp+OA5AUDy3TCVnfwCQAmEtPyDw+Xl/HF
         S2SnOQwrCMDPxp0jaTdf6/GkxxJQ1G6YuTsHNSBqQHKrw9ic6MEdDyiYorfeVWC1Is1H
         0qUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
        fh=8GqXlyQlsNJyGn6YYf1J6Lz6dzDi4y+Z3P6SZqOjkqY=;
        b=mNvGLsZxFKQnDaBL/arnM5YP8VnAD+mDkGvQPgNa5rWXgTdfIiPA3tIa5o6djte0KA
         yAGaSw3Pxi3fjOB+ucxywJ/aEaA1OVTexStTY3RLEYWK4ITdiN2fXJFEPsWFZCoX4uFX
         lf2fL5crehKFqWqUiMJ3+Ac/cTmtO17IgRlm1j9KGdSGOcbeblvr7cq6VAKRGL217bi+
         tHsOQWlxWKeIaYR3JE71IJG2DVOpWs/k12rV6xD/bHR6oVcBtHJMThCk+AybXrxAP3EO
         3ltopZBK8Fqv0vsaOuIxbDhrRJc/0/dz2GpEfkppbrsadjA76wgowdsu2tvrK/ulhwDD
         Zwew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798618346; x=1799223146; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
        b=JXVz/eHdUCC4lErlJWFUB8Kw/xRcSV+88tx42N2Vkhab9Ks0YGQbhV5JYQa74XQQLj
         2kyQpPS7bO4XrjL1zBArZe+LUgnR/rB4Fz+lruWkLh1HHA7UXl3fvEK9UjQX00krD2bO
         1eTL5IYSaj6ii41ZOzSjQythjQ31TxhXOUiyY2YEMoWmZ2kjDeuV6Y/CGO7BG4E7+Z0f
         nuV4sWwx7DcPytC232+4B7IhtpCk+wWXbqmqSRUvblmKl0e9aC3PAlfBj53Ye8GTaibc
         +mxOMq+QWmz7tcb4LDjSWjOEhEPqpb9yxRCNaaACdJHMVSEJSWDwC6oI1CZSaFpVGpAA
         d4ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618346; x=1799223146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
        b=EbqixH15LnA/mfv7bSjtA3nqke83IfgDhNNRAeryHmikYA1YhQx6zLwqYXKUSaCtEH
         fFYhCNjvrod0rAWs6RrlEHVkFyG3aXsdIBwOawpubE/+aS4Cdxd0t9w+bESxnUsSccWH
         8xxmH2PQMEUF9M8dt1heyak8MTjM/Fi26oChLznyIU7iKrFKpSHj7aDjp6Tp/xHXxJsN
         7lRM7Y5IS+Cfwq51CM7aZEp3LFU+3M2FDoXsymxV+VvTdny+x/fmET3TGmDZwH/sQcHk
         N0wlfQ2JfzvkiY08jJN2d4R84tPPCmRlNBzaN/bKTQpb+++z2SOok1C5wXJHKIOEgISP
         PSMg==
X-Forwarded-Encrypted: i=1; AL+hErE8U+7Wt4Uy4mpO067XBFg3eXSseMKvqoEIYCCnGCVbVwm2lGTzWSlecd+JJv36Oi8ORMMkkGV3OJjxGSFjqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG8DFOMCwWLLGpPWe+aFoFX1fYcU8j8RVv98vYnFvnew27oWCoL
	61HfIH42YmgscEXRojEfXp8Z3d2BCKyNWHLzcpu2vFoqdYsLjSvjRme3p3L65xkw+AwnOy9PZRG
	ovMOnXKZ/HRee0PLK1ufFSPYh2MSqNWkM+gIM97JmQvF/h+HzpZObKxIu4NqWtrx7WiKzqu5tGl
	udCseRPr0ZAzaS50m6HjNCuzaZ9hEWUSk3PXxnbGU7fiIP
X-Gm-Gg: AZFdTZdVD86KGYhTpA0ruF423m8jgWdWEQIzlKSGBnIXx3umiS+7rigwINlAdZ1wPrz
	r2lW15+yDQkGeZaq78JSfNamjf9MiCIUZZHvuV4OtoSW+FK/JMZxdCUTqTocBX7cFSrNXKxMtYV
	nXzJqXuXcPCN9klCKBUXVUFJtTavAerUf8BmE8SmuHrjvx0ypZ+P/915h0eOKECVkHMqGE
X-Received: by 2002:a05:690c:60c5:b0:8b9:74c8:e23d with SMTP id 00721157ae682-8b974c8e8b7mr22944567b3.55.1798618345805;
        Wed, 30 Dec 2026 00:12:25 -0800 (PST)
X-Received: by 2002:a05:690c:60c5:b0:8b9:74c8:e23d with SMTP id
 00721157ae682-8b974c8e8b7mr22944517b3.55.1798618345351; Wed, 30 Dec 2026
 00:12:25 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
 <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com> <sashiko-outbox-292441@kernel.org>
In-Reply-To: <sashiko-outbox-292441@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 16:12:14 +0800
X-Gm-Features: Aa3M54ogOBR3-xLF3RRTK6DILClrCPyc-jVPiX_bdmEvVVVWvHlRD0IRe1wHmX0
Message-ID: <CAPTcHHT3D+s0QMSSuCNL4J9UwgM+BvQJxWxX6ETSsDv1Qs8bzw@mail.gmail.com>
Subject: Re: [PATCH net v10 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Ih1bOpUW7GpglkJnJ8l800A0T6w1sst6
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34bcea cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=JHbkI3Peu2K3y8TmYeMA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMCBTYWx0ZWRfX/Zyoz3FCNuAe
 nuhZwpFgi3IfeV8QIyJlqu6g0aNCCxdn+LPOPdC4K5yeS6tHeVF8Sh7Ypkg8FMhD3Vg2UE6g+E1
 4vv/i7e/5qJzduDbxdGQsCt3M1ApOOE=
X-Proofpoint-ORIG-GUID: Ih1bOpUW7GpglkJnJ8l800A0T6w1sst6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMCBTYWx0ZWRfX4VOb/TMLsWN7
 ln/55a26sos7SE5AZQtH7j7w9uWpf6554+k9nQzHtzqk4cl7Hll7uNJq6yPMQLmXEmcKhtaGbzw
 RPll9P8tKObxtfZZsAo1ebaB/g5OxJFrszCab3lZy/2Q2a1tPy2nokoS7O8AcR9OwOZSXHVDEYH
 fY1969FK1ewMjIOGyIfTm09QzTE4+aVGFmTg8aoZrMIymuSQy9qol4PZCphQ5WWEpFIXmkmnt8P
 jPKyoGPKKvXBGdgIU+PYa2BJypQgdlXpSZbVpur1mQaYL/W8ttPizVZD0rjALN/d2DmxBLb6jO2
 AC8tByV19jY9eX9MdwBckdhv6foJL2MMxJSi1YPkEwsgfpRY/+R7Q1dkhBP7EZMELdHvK7euzeZ
 vGdflDT7nNdy88poInYUbqj9bbpwTO/JXNcuDjMHkzgaNVZ0nhMU01Nwka+lcueDjByGpEFq6uV
 VGbIpqayQMKbLDtah2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300030

On Wed, Dec 30, 2026 at 3:42=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: XDP reload cycles safety IRQs and races with
>   mac_link_up()
> - [Medium] net: stmmac: unsynchronized safety status drain races with
>   safety ISR
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
>   ECC disable mask
> - [Medium] net: stmmac: __stmmac_open() runs phylink_start() before
>   enabling NAPI/DMA IRQ
> --
>
> commit f4bddc2b5935222930d31a1a0995db1f950bdaa9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains the FuSa safety checkers during
> stmmac_hw_setup() and stmmac_mac_link_down(), re-enables them in
> stmmac_mac_link_up(), and moves phylink_start() after
> stmmac_request_irq() in __stmmac_open().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index 0107c15e1d390..331f5eb92ed4c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -279,6 +279,13 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
> >  #define XGMAC_MTL_SAFETY_INT_STATUS  0x000010c4
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
>
> [Severity: Medium]
> Should BIT(5) of XGMAC_MTL_ECC_CONTROL also be set on the disable path
> in dwxgmac3_safety_feat_config() to disable the DMA Descriptor Cache
> ECC checker?
>
BIT(5) of MTL_ECC_CONTROL is reserved in the XGMAC databook, and there
is no descriptor cache ECC checker disable bit in this register. I'll
add a comment next to the defines in v11.

> dwxgmac3_safety_feat_config() enables XGMAC_DCEIE right after
> XGMAC_TCEIE, and dwxgmac3_dma_errors[] handles DCES/DAMS/DUES right
> after the TSO errors, which mirrors the BIT(5) gap between TSOED and
> HDMAED.  If BIT(5) controls DCACHE ECC on XGMAC3 cores synthesized with
> it, leaving it cleared keeps that checker active during
> stmmac_hw_setup() and stmmac_mac_link_down(), so an uncorrectable
> DCACHE error can still assert the safety IRQ before stmmac_request_irq()
> or while the link is down.
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 725479c0fdc67..77468002d6e05 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> > +
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
>
> [Severity: Medium]
> Can the write-1-to-clear status drain in dwmac5_safety_feat_config() and
> dwxgmac3_safety_feat_config() race with the safety ISR while IRQs are
> still registered?
>
> CPU0 (kworker / close)            CPU1 (<hardirq>)
> stmmac_mac_link_down()            stmmac_safety_interrupt()
>   stmmac_safety_feat_...()          stmmac_safety_feat_irq_status()
>                                       readl(MTL_SAFETY_INT_STATUS)
>     writel(v, MTL_ECC_INT_STATUS)       /* uncorrectable bit set */
>                                       handle_mtl_err()
>                                         readl(MTL_ECC_INT_STATUS) =3D=3D =
0
>                                       return ret |=3D !corr
>                                     stmmac_global_err()  <-- reset
>
> When this happens during __stmmac_release() -> phylink_stop() ->
> stmmac_mac_link_down() (before stmmac_free_irq()), stmmac_global_err()
> schedules stmmac_reset_subtask(), which unconditionally calls
> dev_close() and dev_open() after rtnl_unlock() and reopens a closed
> interface with no error logs or priv->sstats counters.
>
> In the reverse ordering, draining a latched uncorrectable fault before
> the ISR reads the summary register silently drops the error without
> logging or recovery.  Also, returning from stmmac_mac_link_down()
> without synchronize_irq() lets an in-flight safety ISR keep accessing
> safety MMIO registers after stmmac_suspend() gates clocks.
>
> Serializing the status drain against the safety ISR with an IRQ-safe
> spinlock and calling synchronize_irq() after disabling would close
> these races.
>
The race window is at the point where the checkers are being turned
off for link down; the worst case is one lost event, or one extra
reset. An IRQ-safe lock for this was present up to v6 and removed in v7
on purpose, since it adds overhead to every TX/RX interrupt in
single-IRQ mode for this narrow case.

The reopen of a closed interface comes from stmmac_reset_subtask() not
rechecking netif_running() after rtnl_lock(). That is pre-existing:
any uncorrectable error raised during close behaves the same without
this patch. Likewise, stmmac_suspend() does not synchronize any of the
stmmac IRQs, not only the safety one. Both can be fixed separately.

> > @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >                                  phy_modes(interface), speed, ERR_PTR(r=
et));
> >       }
> >
> > +     stmmac_safety_feat_configuration(priv, true);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, true);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, true);
>
> [Severity: Medium]
> Can stmmac_mac_link_up() race with stmmac_xdp_set_prog() and re-arm the
> safety checkers while no safety IRQ handler is registered?
>
> phylink_resolve() invokes stmmac_mac_link_up() without holding
> rtnl_lock(), whereas stmmac_xdp_set_prog() cycles stmmac_xdp_release()
> and stmmac_xdp_open() under rtnl_lock() without stopping phylink:
>
> CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq(...)
>                                   stmmac_mac_link_up()
>                                     stmmac_safety_feat_configuration(true=
)
>                                       <-- armed with no IRQ handler
>   stmmac_xdp_open()
>     stmmac_request_irq()
>
> Even if the link was down before XDP reconfiguration started, a link-up
> in that window enables the safety checkers while the safety IRQ is
> unregistered, and stmmac_xdp_open() then calls stmmac_request_irq()
> without masking or draining safety status first.
>
Before this patch the checkers were always enabled across
stmmac_xdp_release()/stmmac_xdp_open(), so an error latched while the
handler is not registered could already fire on request_irq(); this
race does not make that worse. The XDP reopen path can be fixed as a
whole in a separate patch.

> [ ... ]
>
> > @@ -4301,14 +4316,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
>
> [Severity: Medium]
> Can moving stmmac_request_irq() ahead of phylink_start() and
> stmmac_vlan_restore() lose RX interrupts on legacy GMAC, MAC100,
> Loongson, and sun8i controllers in single-IRQ mode?
>
> phylink_start() and stmmac_vlan_restore() perform sleeping MDIO
> operations and enable integrated PCS interrupts while NAPI and DMA
> interrupts are still disabled.  If any interrupt fires on dev->irq
> during that window (from a shared IRQ, integrated PCS, or EEE LPI),
> stmmac_interrupt() invokes dwmac_dma_interrupt() (or the Loongson/sun8i
> equivalent), which unconditionally clears DMA_STATUS_RI even when
> DMA_INTR_ENA_RIE or NAPI is disabled.  If incoming traffic fills the RX
> ring during this window, RX reception can wedge permanently as
> described in 087a7b944c5d ("net: stmmac: only enable DMA interrupts
> when ready").
>
> Calling stmmac_vlan_restore() before stmmac_request_irq() and moving
> phylink_start() after stmmac_enable_all_dma_irq() (matching
> stmmac_resume()) keeps phylink_start() after stmmac_request_irq()
> without widening this window.
>
Agreed, thanks. v11 will keep stmmac_vlan_restore() before
stmmac_request_irq() as upstream and call phylink_start() after
stmmac_enable_all_dma_irq(), matching stmmac_resume().

pw-bot: cr

Thanks,
Hongmei
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-stmmac-s=
afety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com?part=3D2
