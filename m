Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225515;
	b=MZGuEPIq63zsWUZLk784nwZfop0f6f6uNOiHLO9A5QVkJqvhlxIG8OenXvuOZEFq7REv
	 z2YOO7Rrsnr+jLFu2t4wyL+ClduxmXYYMltI5ej5ft9KwlcoEHhSV0X+MW+OpS1+IUllb
	 GKG7tkLS8/SMRGvTXFg+aJoeLjCvpyfRWI7ROxWQTiBm9WQmvWlExDtJupYwV/l1mAQ1h
	 9othDg7j+jDzi02ijLycaMpNCiHNwX83SVuWd8MN6TDPMuup6R9vn6+zzzaxryXFAOzCP
	 6f8fwAo6ip97zdG5+xxhi/0m57XkMB50ndUTxMpUsQq9uLxYpl0y3ibrDSA3s3j42AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
	b=MYG+1vYrqSOGCXs13LtjsB239IlX0wRLbNcOcWvz5Ugb2IlvTH27XmSAGtPAWZoHVBGz
	 fHBf6q/8pP/MpPvU0h+gjuF+CPKWlVfwDpc3d+1htpfy76ZGRiJA/YhwoIxxGKk4gECKC
	 ph7SLRtg5FYdCsMPBQKVnhDFUTnlg4UF+XMZLLGcMbJHxVXLAccJa5XrqWEVQl/wVYp83
	 xySXsoiufmR6mBwfWdyXwZOUxor/myeEvKN014CzjvNQzY3/m9QxVbEAwnN4p6oJn00XA
	 17UGHE/R9MJuAwIrlFrxijRdISGSj5v3BDUtXvHcctVTaTGZRImfF/yyL8OCquYzr2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HRD4/p4f";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXEcl4ok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C89606A327
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C89606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRD4/p4f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXEcl4ok
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fC7m052928
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=; b=HRD4/p4f9kU46PGm
	TK+lGsH+tohJoQgvwWcnk4CzQk3bXLOrug06lV01wB4f7UIVZ5TBtdac+ErtwE/q
	ZxI7RKvy+3sPcoeex91qVIxKBbP9B+qKKZFJP2qRUA29UTBe85VGG3wUIuxPcQue
	HDO2Z6LyqYCInp1hvZDGkis7stcYHaPtnB3yV3aKxB7BCPXBd2saDXQSS21hH9Gu
	QVpYVUD8H/vQqyxJCvwXglWYj0Ij7a+V3gw3CYeU6eWFLW0g0qgukO+5nF0vxKhj
	JlHATDT5xkj2+hH//Q9jfKnb87eC4ijCOxq7UbFvZdPUZMN/JSYSVVganvY5xrG8
	Qxtdpw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj34ehh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:18:34 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6798fd97f3aso5330096d50.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 21:18:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225514; cv=none;
        d=google.com; s=arc-20260327;
        b=DiyShSpx4oczM/6+Aas0uLBW27LxSzjllmRWUyzyG+3Hbsr0+kZ8aGC1dmWd95a6Vh
         VlYpNPHaBxqU6XyH8Q/UkxoG+dizaaB+kfWrUELGhYfIbf4tKlrLiQZVl+TLf01Fd8f8
         Gq4AiGux/HsZpyX5ECeQUdmaeMIwcAMUIdsI7tIpwJiOKfUXvkUpYJRqSXJG+WLSUJUw
         7ux5xb84aoroqP+9+svIppft7ze2EDP45WJi/1aTmJj6ELhw+GqjwSeV2RstvjauHraE
         LEs4FIa9lZc6aFo0PbeNjrzkC6AATse+beGQAHcu7tFsSWL6kfatO+rkWGqw3CbvB7Mf
         8Phw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=cVhLLvno2US9Rt4d0JqELulwWhfgR5z26DDHHof+qkXjHqDfBNiON84J418M8fCyKA
         9QwNRILfHSe9FI/5LL1ktvnWaNGFF7TmhXXU0Ya6FY12/U9jasv2RPQ92miYx2wMZwJH
         fvrZ7mUjHmQkGqovqcVbLP9jKKxI8QVt5JEZ5/iM/0SRchLwv+TAW+U1tPK6cuLr0251
         uu1sxnd8wrVbWH5T/9uKKtRMzN8OyIqx1AMKBwGHzLHBZ6x6+ijAxIXhngmA0ThntOkM
         LTniDRRgUdAacRdzfZoVvL+KvGxEJIa5Mh+YG1taiOjZAQRp3+cZlk2QfYU4WfcGy5SF
         M/zA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225514; x=1797830314; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        b=LXEcl4okCNJjrHyuppW3bxPFT9laRzf7PVkbPj+XLaO+9AMa1nj165LYAuJ32ro1pB
         r19895l95lZ482PXd4PdK3xqvdc5hXRN5UktG6iO2ZS+C5ilOChZ2ym7NzLrmiLerx53
         IClD1ByZMhQGzQ+vvsD2xisXkf8hv6x1RDba8kXakdkxp/GKYfqAYGusTtCXiN1Ag1Ko
         DGlr/K+Nf94tRaSi23AZHz6UbSNrVbX3/4N12VHVz/U34dcDJS9R8WraVykXQD8UU2wo
         SABzAyple5Yj+fnXXCcY7qg0U+a5578Bk4OViooXUGB/yGKnzxZQSSJOhleU9zFVTtct
         4PSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225514; x=1797830314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        b=tUykdohFhUk2Vr8QvvQzYUWUtK/2Cb7YDglh9KwgEA9ht8f5fj4FjoTasQxrBGgrII
         Sxu4krsyRpPDI21LkrZxk9TYAp+3TwtPKvUx14Pvo6usX53BKJwjeNOYAJRU9wbOLtS2
         8SkczdFCv3wF2lIpb2LkLoDO1u8KSoYWXAqBGtp5C/Fn20I5w1K77CV/tQWgYVeHi7V0
         31FEUij4VIevkMS2zXsUBWk5IoLD8iimXywENKoo7VPU/woCguTK2E+XlPh2nZZdfmYT
         l/qET2b1FHjC0MWrWFEiZaExMvf0OYkzdRukacBZCIn2xHx2nQRht2j/Lbg9M2WqctbH
         fVQA==
X-Gm-Message-State: AB4q+uFk9AMTAc2a4aeHi0GcaApCAZntcH0DC+goic1QwKcsSOtbViyY
	n1pLJ8c0dEUQ0DrPqchELtzbJ0GcwBjPsT+XZ9G+ObcU9SeFqkz+fco9Rw5HMVek+P6hnAax21k
	RX5R2z8CCpghr1E7lcFqYUgMZsPZZevTNugtiD23lzk99Bxac/9nVAkh7NkozU2D5MeWZzlTbnv
	XGO70xjaMGlbphHptedzRyNGRv23h5bAAHuhqkmKLm96xb
X-Gm-Gg: AZFdTZfMO2O8XsHnIe2LugMnO7pvaXXwYfcvTA2LG8oRoY9AqhuhqeimIiDb5hCX1dO
	w+fqOb+BXMGS8BBXNjWdM21fxyMroGLmRhX5+nuhwmEDF9Oli0Pg3SIAO7CweTzo7wR4pDLZWTx
	DOJBcCTJ+H4bm4Fn6UJ2P2qbOraHIWIGVzsVgsck/mR+Bqkwy+PW7D7/DshA==
X-Received: by 2002:a05:690e:14c8:b0:680:67bd:e0ae with SMTP id 956f58d0204a3-68067bded69mr1983751d50.161.1797225513528;
        Sun, 13 Dec 2026 21:18:33 -0800 (PST)
X-Received: by 2002:a05:690e:14c8:b0:680:67bd:e0ae with SMTP id
 956f58d0204a3-68067bded69mr1983743d50.161.1797225512824; Sun, 13 Dec 2026
 21:18:32 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
 <20261211-safety_fix-v3-2-b083bfdba935@oss.qualcomm.com> <sashiko-outbox-265208@kernel.org>
In-Reply-To: <sashiko-outbox-265208@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:18:21 +0800
X-Gm-Features: Aa3M54oMwdeR9z6IyvmZ7NVLAppcKmnOUfgBFDUQYf5dh1VLwJsa_QKf2PNCQ-o
Message-ID: <CAPTcHHQNuQPBm+2cXmkRFgcXHVw1eoyqYDn29-w_363FyUJaYg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Ve1Po4r1PxB9mqLNbokc9VZ0LUHdS5I7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX3SM2KlMS3gnf
 H1h/2LkolcfdBG+2DokXeuB+MB5Q2t+I99eAfkxr/cdZu+mDAU072OJcjrqJ99y3P77cg2iGkee
 V+0B5mFlN93l5cHNnmLRSPkZKRn/kFM1Fg05Y/80F2oa6XFuwfgrz6X5DsY4XkhOniNNHEavi3L
 x6FA8uGd6EEy5kdnqQl4UmSv/18Mm7uQcv9EjaG8vICPKoe/jinFAlGRiEpsVAsFZEFKVlD6q6q
 4OmGA/9rB8u62Lfb7N/Ew8Db1bko7Xzvqql6Iy6d2d61QwAmngxXhs9UnT8fzLibiuC9JPKsk7k
 K8sdP9fid5p6hik01ALjm37Wj9PWdNDTW5U4Gxq2penHRCvR7q+e47d1rQw9xhNJjXnnai5t1aQ
 kCwSgL+DOWARFIMufy/Lv2N7jLwRPbFhtJI0g0Lkxgb0GvXzBgqt3noNbbIGK84xQRb5z7oLviP
 2v3EWD/rTotCnL3lNng==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f7c2a cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=gD_wtAUZ5gtBTBxIBoQA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX1C2aw3Q8ax4c
 otz12W6OOizNIXQL/Adn2DH239bKM0aHiCQvR/CVak21+kfB/MBSV6duSt8Y5UpdHxWWKvBDaRD
 Mp0N83IhUYnuIKcqmA8JB2jTottniR4=
X-Proofpoint-ORIG-GUID: Ve1Po4r1PxB9mqLNbokc9VZ0LUHdS5I7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140020

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: unbalanced phylink_stop() on irq_error in
>   __stmmac_open()
> - [Medium] net: stmmac: dwmac5_safety_feat_config() fails to drain
>   MAC_DPP_FSM_INT_STATUS
> - [Medium] net: stmmac: safety_lock shares cacheline with hot priv->plat
>   pointer
> - [Medium] net: stmmac: unconditional safety_lock in
>   stmmac_safety_feat_interrupt()
> --
>
> commit 7f00a2fd5d71b8fd778769a100157864974e443f
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit reworks DWMAC5 and DWXGMAC3 safety feature configuration to
> disable and drain safety interrupt sources before IRQ registration,
> re-enabling them on link up and suppressing them on link down.  It also
> adds a spinlock to serialize safety register accesses with the interrupt
> handler.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 37e70b82c8b56..3804ce4a624da 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,42 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
>
> [ ... ]
>
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +             }
> > +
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
>
> [Severity: Medium]
> Should this also drain MAC_DPP_FSM_INT_STATUS when asp > 0x1, as
> dwxgmac3_safety_feat_config() does for XGMAC_MAC_DPP_FSM_INT_STATUS?
>
> Without reading and writing back MAC_DPP_FSM_INT_STATUS (as
> dwmac5_handle_mac_err() does), any MAC DPP or FSM fault latched at boot
> or during link down keeps MCSIS asserted in MTL_SAFETY_INT_STATUS and
> DMA_SAFETY_INT_STATUS when stmmac_request_irq() runs, causing an
> immediate uncorrectable safety IRQ and stmmac_global_err() reset.
>
Yes, this is needed.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index fcc395321816f..ab593d251a23c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -300,6 +300,8 @@ struct stmmac_priv {
> >
> >       struct stmmac_extra_stats xstats ____cacheline_aligned_in_smp;
> >       struct stmmac_safety_stats sstats;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock;
> >       struct plat_stmmacenet_data *plat;
>
> [Severity: Medium]
> Does placing safety_lock directly before plat introduce cacheline false
> sharing with the hot read-mostly priv->plat pointer?
>
> xstats is ____cacheline_aligned_in_smp and sstats is an exact cacheline
> multiple (four unsigned long[32] arrays), so safety_lock and plat land on
> the same cacheline.  In single-IRQ mode (priv->sfty_irq <=3D 0),
> stmmac_interrupt() takes priv->safety_lock on every RX/TX interrupt,
> dirtying that line against CPUs dereferencing priv->plat in stmmac_xmit()
> and NAPI paths.  Moving safety_lock to a cold area of struct stmmac_priv
> (for example next to sfty_irq) would avoid this.
>
Ok, will move next to sfty_irq.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..ea09994084ace 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> > @@ -3152,8 +3186,10 @@ static bool stmmac_safety_feat_interrupt(struct =
stmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     spin_lock(&priv->safety_lock);
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> > +     spin_unlock(&priv->safety_lock);
> >       if (ret && (ret !=3D -EINVAL)) {
> >               stmmac_global_err(priv);
> >               return true;
>
> [Severity: Medium]
> Can stmmac_safety_feat_interrupt() return false early when
> !priv->dma_cap.asp instead of taking safety_lock unconditionally?
>
> In single-IRQ mode (priv->sfty_irq <=3D 0), stmmac_interrupt() calls this
> helper on every RX/TX/MAC interrupt.  Because
> stmmac_safety_feat_configuration() skips safety_lock when
> !priv->dma_cap.asp, devices without FuSa support now pay an unnecessary
> atomic spinlock (or rt_mutex on PREEMPT_RT) on every packet interrupt.
>
Make sense, should return early when !priv->dma_cap.asp.

> [ ... ]
>
> > @@ -4288,14 +4309,14 @@ static int __stmmac_open(struct net_device *dev=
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
> Will the irq_error path now call phylink_stop() without a matching
> phylink_start()?
>
> If stmmac_request_irq() fails during stmmac_open(), the irq_error label
> still calls phylink_stop(priv->phylink) -> phy_stop() while the PHY is in
> PHY_READY, triggering WARN(1) in phy_stop() and unbalanced
> sfp_upstream_stop() / phylink_pcs_disable() calls.  Since nothing after
> stmmac_request_irq() jumps to irq_error, phylink_stop() can be removed
> from that cleanup path.
>
This is a regression of moving stmmac_request_irq() ahead of
phylink_start(), need to fix.

> Also, the commit message does not mention reordering phylink_start() and
> stmmac_vlan_restore() after stmmac_request_irq().
>
Will add this information to commit message as well.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-safety_f=
ix-v3-0-b083bfdba935@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
