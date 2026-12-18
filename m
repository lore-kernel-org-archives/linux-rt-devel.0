Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797575768;
	b=3pxJadd8T1dB7XKoMC4gQkATNaU7fapEQIqZQQ+qV76HUzllrgewSDCHqr1/kWxnYioM
	 v42bSgCc/6jXdpSTtdtdb26NrjdasE1n4jgXeih7KYarxzyNCaldvq6axibX3suaMmsTK
	 SXyGz74aC9GmFv4P0yqELWIL8V7Kwt74e8DiRPG6Wk4Qj5yoLS+2rsNYCKVhGyaHrjIX+
	 YcgGnao9T7az0Hj/XzWKASS/QcDhbEuExqKNjAjKT68goWfAXA6EyLSxnTYPYY0BQnP4g
	 QqKM7kcKQYQ+MPeDekXQpkw3mtnatVZ7nUXjg9SsHMphFYGaVUjAtthjvhc36YAWEBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
	b=AalLJgVtqWNHF0SQWvu8zNfDi85fGDyc61myFHxzwGZYncsmtzSp7PTuYMDl3gEJpFRn
	 nyROeK4B1wMPpIRW32svordQMbPVqO77YRfDPs+a8RMsk2dWHsIXhU/LTJ2r8mJn6UfNz
	 QnT4QHdrJg5iLCniqkXkTJyima/Fn1fenKq/A3RaODW7eL1E9R/eVYOunaHvBrZhddWuD
	 g8dLDsJeyJSGvOjHdZ80cy9yBuGPWYbP41aqwxYdUwW3OEdDhA2829XThsizYtkxIIyGA
	 3QgMnkIbBN0fWSSWdYHxIUtkGSUJbWz9TaN1jPQbyhzLsUb8Rzqx02hrw9ziC9OlBRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g07xEodb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q89jd5IB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22024606A331
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22024606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g07xEodb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q89jd5IB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KjJd1693206
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:36:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=; b=g07xEodb6912Iyfc
	lVUaQPNpE6yJZD7LCrTlTBpNtX9Pi77yQIigp82Wlhz0YsFi8LZ2tkarPxJMGsWD
	GYGE379jJvUIa84ZFXv551++Zn089IEMcDreNmK9JfvAhqTysq50Cz3xZbx+Jctj
	ntU/ShaKPu8eh/l271d5Q1DXi3yYF+V8MBuD1/9dhQrqpSVD2EvcjIyqrzews8jV
	JIKubgHizfB3bC8hIV3uUxYU5C5LxxjiGn14w0UV+sGutFMMTj2XmkVVMcnEk3dz
	82TzZxarjTQiHMRBUuuXNW2hUjzUBuemwXxb467BLEtzahM/0qm11RTljXyyqS0d
	ZvFF2Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp01rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:36:05 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4f7d6b98eso5471807b3.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 22:36:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797575765; cv=none;
        d=google.com; s=arc-20260327;
        b=rrOyXZJB0SYn2s+GtGDP+BVbzTUCAWmjNP+DFmZGpS+u89dyysrjjLOj1XNDkmlC5z
         Sf1x8t+lI0p6DRL9DfvDBrE6kx2J8qizu9H5K9GXkZWuYM9Qy/RYEDr2QLzUN/7fSKIg
         kw+Kr+nevqgx2YppismeefcImhQjsDZnbThMmB/Tv1DjC+zGeUimXB1vcp8GHzku9Xtn
         0whOK/J4G+7dMIlVIwUp8fbgJztqgsaDCrla1A2w4lA3DipdzCyyre0S7FBE5/YvBt/P
         cqvfTIT7dr047J+qiy43d7vni4fzhOsMCVDUwxKET7ZWSWuSOhGQ4pTQhS0ik+U7OeXG
         J+8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
        fh=dcwU9rPXR2jo3lKf/5dkek3Btot5OENxJH9KfQf2Oos=;
        b=WUfcNBXSdH/cISdVMGS3tSryr+hTAFWgeqxXweAG2Ebj3iqLtzZDLEiqwC8HFO1uUM
         6/2RSePETimWm+BhpcBagH8C3D9IqEAgpX5i+P6FkczbrqJ9dru2eJLaEQo7rxwlwv5q
         Rwd5n3z6aRB1eoHCfdbvcJbgcaKy65aZiwdK3DzjG26wqlTo/VU78cyl5VcTZmHi/IkH
         zFWj59m9sBHOFqaG5dO2qD14Mhba21xBO2ZEteei+06EXoZjXixopUaRflG5bU7OnzI1
         GITYDk4sd45k2JteiCo8ePrvOeIyH01v3RWkgMHe6LQQdEF2o6Q7dbz9O8zZVDbQCjTC
         HGDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797575765; x=1798180565; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
        b=Q89jd5IBlHlZGIFxTqW9NXPSHAvma+RWc7DG8T6py6F2mmZjty0IPHWi0CV7ddC/N5
         HE0/u9lny5cuIdg1/91xzXdu79FySbNkGrwuN1LUT1XSMJhvsZJvFI7FxC1bymTwAx3T
         ovCkTHEwaOh2y3LCh4hIOFMNiJfTo8J6iCnTGwTBraINYK82xHfXGThZxPVpuTz4krNS
         62OXvxEJh59Wl/xK+sTgF6Z6oB803KEeKAc5DHnq4cT4dfApwkyeVRAwyso8ijphN9LT
         jtI8YHgad1tWanqdqhuZeOr8WHo3sdK6Ooq2TXCUU7Q9MYZVAuuc7mUOdxwd1K4f9IKe
         9XwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575765; x=1798180565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
        b=P/saM4rcz6yzonc4vBTqGHXvzv+l8XRk5qtarsfXwZKM0eHdmIsX/1iwF3987iSzJ5
         d8rvojMks74veej7HIs/i6yIQ3qLHUS4i+e5PaShaVy99Mvw9MPDie9WEGBixt0nR1EL
         6IWV/XMJK/qAHEYMXb+PhzCpdtobqKUNUi42IIhzQqfifkzY67XAdkGZVh5X0xrDGS52
         VjzGExgCsjyYQKXHCR0yWBmQtfTOjy0cnXYGNZ3vGP4eMnOHcrzksZv4e/LdOFkQEnN6
         XgmFeoRCNAeFVq7ND6c7NTvW8Hl98f1D0HMRt+MKkIOAtLJzfxrcLnqiXdWcWksVdzVS
         Kw4Q==
X-Gm-Message-State: AB4q+uFWX+3WydHQRkhlsPnJfNnYqgtvydE89BuJPXmSWKuxdICNK8yQ
	GVZjCck8b9f8/rdEXk3J1lNlwysXCbhZmR/50BBV6mqfekqq6skwiRVXaMy44iyII7TNP8TbT9h
	et5JxTpX3yO9A7fv5zt286iyFDNoZvGAolc8Rop0hs15+PbAbASg//rxx2eCwPZcPHrs+Xntvpj
	mx99yRyt72HF4ydTVFHDHpzEbYsdynAGMXfhFmDI/zCIlN
X-Gm-Gg: AZFdTZdbP3IVqy4/1kNCDAOtekJHvtbaNdcuaZMHfjdDxSYqegi9bazWODQWpfx6l/N
	MMQ2jMW1cr/W4MoYGwOjUtwAEfbyJsgB1WOcTWav2AH2+K6Y9DmNlhGK1J8fohHN0hQoXjtAvuD
	6pnIpwSxc1oIsQ9C3478D8WvLeMVCTVzwI95eTYR1gXhm9bDlTGhtE6a6dcQuWi1vO+GrR
X-Received: by 2002:a05:690c:4804:b0:8b5:5f32:d40c with SMTP id 00721157ae682-8b7d89a7d88mr20160167b3.14.1797575765245;
        Thu, 17 Dec 2026 22:36:05 -0800 (PST)
X-Received: by 2002:a05:690c:4804:b0:8b5:5f32:d40c with SMTP id
 00721157ae682-8b7d89a7d88mr20160027b3.14.1797575764611; Thu, 17 Dec 2026
 22:36:04 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
 <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com> <sashiko-outbox-276754@kernel.org>
In-Reply-To: <sashiko-outbox-276754@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:35:52 +0800
X-Gm-Features: Aa3M54rh6qUJl_nSY2X952SY6n4H4gnU2Tb8m7OWUhxI-2J2pVnr21qsP56Uls0
Message-ID: <CAPTcHHTj01--r7Co=QTXFVuJ6KzynT-6_3+3CcHMxTZ2p0U6wg@mail.gmail.com>
Subject: Re: [PATCH v7 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: TLxhZQ0QXJH1wo36wFaMkTsNrwlPUOiE
X-Proofpoint-ORIG-GUID: TLxhZQ0QXJH1wo36wFaMkTsNrwlPUOiE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXxC/IEwLXOaa7
 JU7iX5FhhJFwOfPh2JZza3dSy9XDsyuWg62h54u1jqNYWd5OsLeVMUVviibiz4YFBZztmQIHolS
 kY6U/MFZM2LwQ5yeQda8g32pcxH0n4tj9YMxjfaj9Gasbj2OgWNVBapQsjqIVsHmE5lIUiDFjZm
 dHHAkk5mofHuF0TBB9PZWtDqKyXQv07hEeCNJnC1kOq/FsdsHw0A0MO3pLiY3WeO+M7vk3nuhe/
 BMRgQxNkx1+QUiJx9s3fV+czDvHGHbvnygDwgP53BbdWvaJfJSMhVPr2P479k9Aq8vEZsyA/jMs
 DAU/oKFJ9KZOuQ3TVYbLu2DMuJNs5iSoD5aEdgDjlt48wyx/oBLSZ5vmYfLhII0zGTPxaJikJ5k
 EFHHsyR48pR4ZjK9Ogu3wkMVEvKdM+U2BhZ/ezvSu9/e41SYFJ6mjVr4ifpWhKDWnBuf2Kxt695
 IFk+u0NeC7ER1kv74OQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX+ElJyAhfaqnQ
 dGPYq3HHjuPaRxaMXA7ox3i5bjCzJTGvPN+3II7bTSu4apWhLiAobbhUsS/kkLVbUib+VLLbzEz
 PjrdeXERK9pBDFG+t6cAQeu8fccXP5Q=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d456 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=OgMt65m4-KvkWVzNRrAA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

On Fri, Dec 18, 2026 at 1:13=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [Medium] net: stmmac: NULL safety_cfg skips draining status registers
>   on link up
> - [Medium] net: stmmac: XDP guard breaks safety feature lifecycle across
>   transitions
> - [Medium] net: stmmac: data race and TOCTOU on xdp_prog with
>   phylink_resolve()
> - [Medium] net: stmmac: unsynchronized safety register drain races with
>   safety ISR
> - [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
>   ECC disable mask
> - [Low] net: stmmac: stmmac_hw_setup() drains safety IRQs before MAC/DMA
>   start
> - [Low] net: stmmac: fragile zero sentinel and NULL drain in
>   safety_feat_config()
> - [Low] net: stmmac: Fixes-tagged patch bundles new features and ethtool
>   -S counters
> --
>
> commit 63dd30df4b3c378f433f0511435b736b1da88313
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit masks and drains MAC safety interrupts during stmmac_hw_setup=
()
> and stmmac_mac_link_down(), re-enables safety features in
> stmmac_mac_link_up(), and reorders phylink_start() after
> stmmac_request_irq() in __stmmac_open().  It also adds per-feature gating
> and new MTL ECC error entries for DWXGMAC3, and checks XGMAC_RCWE before
> writing back XGMAC_MAC_DPP_FSM_INT_STATUS.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7cd..36e1de772a1ac 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> [ ... ]
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Low]
> Can safety_feat_config() take an explicit enable flag or use a separate
> disable callback instead of overloading an all-zero struct as a sentinel?
>
> stmmac_safety_feat_configuration() already has a bool en parameter, yet i=
t
> passes an all-zero disable_cfg struct and forces both
> dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() to check 9 =
or
> 10 fields manually.  That check is fragile when new fields are added to
> struct stmmac_safety_feature_cfg, and branching on NULL versus non-NULL
> also creates asymmetric status-draining behavior across platforms.
>
This is answered before. Current design meets all current platforms'
usage and minimizes impact on existing platforms=E3=80=82
And safety_config API itself should contains the emanning of
enable/disable, it's the dedicate API for configuration. Would need
maintainers' comments if separate disable callback is really needed.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b9..c7bb4d3d215cb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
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
>
> [Severity: Medium]
> Does the disable mask in XGMAC_MTL_ECC_CONTROL omit BIT(5) for the DMA
> descriptor cache ECC checker?
>
> XGMAC_DMA_ECC_INT_ENABLE defines XGMAC_DCEIE right after XGMAC_TCEIE, and
> dwxgmac3_dma_errors[] defines DCES/DAMS/DUES right after TCES/TAMS/TUES.
> In dwxgmac3_safety_feat_config(), the disable path leaves BIT(5) at its
> reset value of 0 while writing 0 to XGMAC_DMA_ECC_INT_ENABLE only masks
> correctable errors, so an uncorrectable or address-mismatch descriptor
> cache error could still assert the safety IRQ before stmmac_request_irq()
> or while the link is down.
>
bit5 is not defined in databook. This patch doesn't change the
behavior of undefined bits.

> [ ... ]
>
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> >  #define XGMAC_TXCEIE                 BIT(0)
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?
>
> Every other enable bit in XGMAC_MTL_ECC_INT_ENABLE matches the 4-bit
> stride of XGMAC_MTL_ECC_INT_STATUS (TXCES at 0, RXCES at 4, ECES at 8,
> RPCES at 12), and dwxgmac3_mtl_errors[] maps bit 16 to SCES (MTL SGF GCL)
> and bit 20 to RXFCES (MAC RXF).  Writing BIT(16) when mrxfee is set
> enables SGF GCL correctable-error interrupts while leaving MAC RXF
> correctable-error interrupts masked.
>
This is explained in previously version, XGMAC_RXFCEIE is bit 16 in
MTL_ECC_INT_ENABLE per the databook. RXFCES at bit 20 is in
MTL_ECC_INT_STATUS, which uses a different bit layout for this field.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09c..cd19210258fb3 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> [ ... ]
> > @@ -837,26 +839,113 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> [ ... ]
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> [ ... ]
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> [ ... ]
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Does skipping the status drain when safety_cfg is NULL leave stale faults
> latched on link up for XGMAC and DT DWMAC5 platforms?
>
> All in-tree XGMAC and DT DWMAC5 platforms leave priv->plat->safety_feat_c=
fg
> as NULL, so stmmac_safety_feat_configuration(priv, true) enters the else
> branch in both dwxgmac3_safety_feat_config() and
> dwmac5_safety_feat_config() without draining the ECC, FSM, or DPP status
> registers.  Any fault latched after stmmac_hw_setup() starts MAC and DMA
> (or during an XDP-enabled link-down cycle where disable and drain were
> skipped) will immediately fire a safety interrupt on link up and can
> trigger a full adapter reset via stmmac_global_err().
>
This is also replied in previous version. No need to drain for enable
path. The drain happened in disable path already, no safety interrupt
can be accumulated in status register before enable.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..472858e3588e8 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> [ ... ]
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Does gating stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled(=
)
> break safety lifecycle symmetry across XDP attach, detach, and close?
>
This is also  replied in previous version.
This patch actually doesn't changes any behavior for xdp path, if
these issues are valid for xdp, then it is pre-existing issues which
is out of this patch's scope.
I would keep as it is, if any users suffers the same safety irq storm
issue in xdp path, they can raise a separate patch for it.

> stmmac_xdp_set_prog() cycles stmmac_xdp_release() and stmmac_xdp_open()
> without calling phylink_stop()/phylink_start() or touching safety
> registers.  If XDP is attached while the link is up, stmmac_xdp_release()
> frees IRQs and stmmac_xdp_open() re-registers them while safety interrupt=
s
> remain armed and undrained, re-exposing the IRQ storm window; a subsequen=
t
> close (__stmmac_release() -> phylink_stop() -> stmmac_mac_link_down())
> then skips disabling safety hardware before stmmac_free_irq().
>
> Conversely, if stmmac_hw_setup() runs while XDP is attached (such as on
> open, MTU change, resume, or reset), safety features are disabled and
> skipped on link up, and remain permanently disabled even after XDP is
> detached because stmmac_xdp_open() never re-enables them.
>
This is also  replied in previous version. This race requires XDP prog
load/unload to coincide exactly with a
link-up event, which is an uncommon operational scenario. This patch
series is fixing occurs during normal driver initialization without
any XDP involvement. Addressing this XDP+phylink interaction is a
separate concern and can be handled in a follow-up patch if needed.

> [ ... ]
>
> > @@ -1199,6 +1221,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can stmmac_xdp_is_enabled() in stmmac_mac_link_up() and
> stmmac_mac_link_down() race with stmmac_xdp_set_prog()?
>
> phylink_resolve() invokes the link callbacks from a workqueue without
> rtnl_lock(), while stmmac_xdp_set_prog() updates priv->xdp_prog via xchg(=
)
> under rtnl_lock() without stopping phylink.  Beyond the unmarked data rac=
e
> on priv->xdp_prog in stmmac_xdp_is_enabled(), there is a TOCTOU window
> where safety features are armed while IRQs are unregistered:
>
> CPU0                              CPU1
> stmmac_mac_link_up()              stmmac_xdp_set_prog(prog)
>   !stmmac_xdp_is_enabled() (true)   stmmac_xdp_release()
>                                       stmmac_free_irq()
>                                     xchg(&priv->xdp_prog, prog)
>   stmmac_safety_feat_configuration(priv, true)
>                                     stmmac_xdp_open()
>                                       stmmac_request_irq()  <-- armed IRQ
>
> The same window occurs on XDP detach between xchg(&priv->xdp_prog, NULL)
> and stmmac_xdp_open() calling stmmac_request_irq().
>
Same concern as above, runtime unload/load of xdp devices scenarios
are out of this patch scope.

> [ ... ]
>
> > @@ -3099,6 +3124,9 @@ static bool stmmac_safety_feat_interrupt(struct s=
tmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
>
> [Severity: Medium]
> Can draining safety status registers from stmmac_mac_link_down(),
> stmmac_mac_link_up(), or stmmac_resume() race with
> stmmac_safety_feat_interrupt() running in IRQ context?
>
> Those paths call stmmac_safety_feat_configuration() while safety IRQs are
> registered and active, with no IRQ-safe lock or synchronize_irq()
> serializing them against the safety ISR:
>
> CPU0 (phylink_resolve)            CPU1 (<hardirq>)
>                                   stmmac_safety_feat_interrupt()
>                                     readl(MTL_SAFETY_INT_STATUS) -> error
> stmmac_mac_link_down()
>   stmmac_safety_feat_configuration(..., false)
>     readl/writel(MTL_ECC_INT_STATUS)  <-- clears detail status
>                                     handle_mtl_err()
>                                       readl(MTL_ECC_INT_STATUS) -> 0
>                                     stmmac_global_err()  <-- reset, no lo=
g
>
> Conversely, CPU0 can drain a W1C status register before CPU1 reads the
> summary status, silently suppressing stmmac_global_err() recovery.  Witho=
ut
> synchronize_irq(), an in-flight safety ISR can also still run
> stmmac_global_err() after stmmac_mac_link_down() returns.
>
This is explained previously. It is a tradeoff thing. In previous
versions spinlock is used to fix such race but that brings mutex
acquire overhead especially for paltforms who doesn't have dedicate
safety_irq in high RX/TX loading scenarios which can produce overhead
DMA irqs, and in each DMA irq, the stmmac_safety_feat_interrupt willb
e checked.
Would need the maintainers' comments for such small possibility race.

> [ ... ]
>
> > @@ -3734,8 +3751,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
>
> [Severity: Low]
> The commit message states this call is added at the end of
> stmmac_hw_setup(), but it remains mid-function before stmmac_mac_set(...,
> true) and stmmac_start_all_dma().  Should it be moved to the end of
> stmmac_hw_setup() so any fault latched during MAC and DMA startup is also
> drained before stmmac_request_irq(), or should the commit message be
> updated to match?
>
no need to move end of the stmmac_hw_setup(), after hw safety is
disabled, no errors will be latched in status registers.
commit message can be updated if further version is needed after
maintainers's review.

> > diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> > index 528da651ed7f0..dda37b711eb21 100644
> > --- a/include/linux/stmmac.h
> > +++ b/include/linux/stmmac.h
> > @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
> >  };
> >
> >  struct stmmac_safety_feature_cfg {
> > -     u32 tsoee;
> > -     u32 mrxpee;
> > -     u32 mestee;
> > -     u32 mrxee;
> > -     u32 mtxee;
> > -     u32 epsi;
> > -     u32 edpp;
> > -     u32 prtyen;
> > -     u32 tmouten;
> > +     u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> > +     u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> > +     u32 tsoee;    /* enable TSO memory ECC */
>
> [Severity: Low]
> Because this commit carries Fixes: 5c2215167d12 ("net: stmmac: Add driver
> support for common safety IRQ") for stable backporting, should the
> unrelated changes be split out into separate patches?
>
> Adding mrxfee and hdmaee to struct stmmac_safety_feature_cfg (with no
> in-tree XGMAC callers), exposing six new ethtool -S counters in
> dwxgmac3_mtl_errors[], and fixing XGMAC_RCWE handling in
> dwxgmac3_handle_mac_err() are independent of the safety IRQ storm fix;
> the new fields and ethtool -S counters belong in net-next rather than a
> Fixes-tagged patch.
>
Would need maintainers' comment if those really need to split to
separate patch for net-next.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-stmmac-s=
afety-fixes-v7-0-389c805d33e1@oss.qualcomm.com?part=3D2

Best Regards,
Hongmei Xu
