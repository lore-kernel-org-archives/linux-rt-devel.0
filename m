Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500613;
	b=gvcxB0MRiU59fMfAPumje8BszJpY7ABzIvxtRoMaiP7uwa9gSxZsW06nbnlK3q6fnTp5
	 PRQXcFlE/s8tu802qnQ9ZpLThkT5aOWBZUE+EfsSBMY8ieZJT3ztqPzb8N/KSetjOlK0O
	 5MfA76xEUY+T67m4ST90+pq5xaoe6UOLXcAeOZwqLEghl7RrI+Q/yx4T9WJ0WR5ZfoJ53
	 uuR3psWsKQRsmFLPhpJbvbOE5eXHEm5WLn/WhuITepKIZwiB5qPO4s8HVgfqdN29dJffe
	 +4yxvaF3vPMw8coY/mNWOsapBgstUsycmegrhOy09uZ2DC+5K7nXr7fCTygrwIqKTEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
	b=1dH6SC8NYc5PsY3x+bwjUXyfYtxMvGqjdXjJxipLMu71TtC40BgGoKv1f+E3axUSJcE7
	 2lplmpdEB/qV0o3JhoekOoKhM+FZf79tPId3V8TpaiKJYmvTD9TkEktrEZD8RpsC47WIy
	 wag4wkHNmJ5Nl/YwzX7JMB4VcVblFuuoa7VxSxO4f6DMxw5PrmxVnDe1eSiDg9tugTn3K
	 JjU4zhrxqgvZIYYJnvF8oU7etZtZaxAg6K2KnAHBlo0D+2G7KXHR8HMQZUElCZPgfDNcK
	 7mJMnFNod2t3zMxh3oQ7cy+Rdz1yYRjjyeWqJeYPAnK5upVXFrVaj4pJuuHZKWNkhHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOfMsffd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtYWOQK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95149606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95149606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOfMsffd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtYWOQK2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bhiB2773847
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:43:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=; b=SOfMsffd4AkkcLza
	LRpAVaTHBiqtbUURo79mTotFJ+gSBIowRFSjw5DOq4TLrv+ySeD0C65E5j2iRKcq
	PoTdQJVXWOqSej6R92yj2i3YQmizrAbyl9Nxyvwi/3mzpOvO0F+XB0zD4c+ofdEe
	bWnrU/JD1r+h0pzUfAL+dF0GWSx14w4th3SC5yyRgEuu9/6waUWidicdA3xAdowM
	gGovG21JuGqeYTCX+A9BcgrHr6LIkwNH18F4e3RGx3G8DPTQrwPp3uoTTLAN0Z/a
	iskmF84nHUd9UxxTWkhMNSwE4E+pPUjG/wBtiTtosBwYZd9zg/d5IkC4zludiM2F
	DdXhcw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygjys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:43:31 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-86c3a053d9bso9122027b3.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 01:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500610; cv=none;
        d=google.com; s=arc-20260327;
        b=Luc/9mvdt3KjUMe68eVdscpo7UEGy3cOYxDmIRCwcOKAtrC2x6mWv1WrlwOaCgkL5J
         dKjb2WwbzRnNqN8l5WlvdsQMlzZgW0V/7j1M6Yw+a63Q0D28KI/weE1ss9e7uB3Lp/gH
         3pV58Ba8DRAvKcuxQvuSwMe2zK6DiYHpkiwuOxNgESYPNwWLcF4gwOu5otrZJBAfe3tI
         XVtxGmYQ31Q/90Fn6O+0p4sD+bD8ZiZGrvvg0jstQcYX5Pv+fDxPu9tJRZO/H/Z2c74X
         x4R5JDkubz8Turjq43jVlaB5Elj83AyaxpOEYc5lciSFTWJv/I43XQ7fcePdNECFGLIP
         uKVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
        fh=dcwU9rPXR2jo3lKf/5dkek3Btot5OENxJH9KfQf2Oos=;
        b=kupp8Pmfn2xAUStT88ndbXPibTfHxUfLFNVxxipjhw6VrsaHOnF72Qncqy/PTPzgkK
         f1msMByM8lPOEinD9nkA8FmhoASluTkRVqJvfRUbTU8Q9iRboXB9C9+3luAQtHnD0BNp
         GuBA/m6dZelUBUSAsWZ2vkRvXU1WCpMsQM7OA5aGtREOlH4cnwRrBOTokk2zc9LHkJYE
         BzPu0BxpuX3wJU0i6NfDWNz4EskqiTegvW1OXhhk6gnFr2v4l4ehhPfT5dAkT0a61jIE
         w2GJSvoM/wKBtFe5iSeVtR2zgGVsPMj47PnLkHAJAy/JE+lbJwYd2rNmDfeZg/RoMSgr
         mC3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500610; x=1798105410; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
        b=XtYWOQK2YEjVBmOPN2viiyTPHiPaklEsRtrXMIMUmYa5ZnIlbLFSdpFJiY8SmY0VaN
         eeTGOqG8gaMsNYzTOme7E4IrU3H6iX9EjReIYfJTZ4Fcn+qwj1pHBGZYnAEYNbiyuqfT
         Hwo+sDxMG8B7U5UtjOzOaDScY5PcbwU5jfLtnPaZrWjw6d3SPNbMghv9F9XsKCb2+OVl
         qAfKb2yndDwrQw61hvsNM4K0eHaauJ5L2xAbBYc2SRSGmFW77LikVQSwEWR1sDf2zBHx
         q2K2CGWfpGKWcXlPiXUlhtXC1U4oDPLJrPnkEH8luHe4lnZqQ6Hue3xkiD763JkWxFp2
         xpUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500610; x=1798105410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
        b=SEL8CRjXqMFgtOLCjtaAG10SQwGnxUwjkQSf7+UckRYveD/sgd4OCFaQM9YXdRPqHK
         MUKtH2d2NvD2vN+G0TLn321vaSOACpi1qJauK46ES1Rnw0iT7+OGx6PlOM0wy5R48HK6
         oIeZVWlkzGV0AluPGg6pnEB2hfylJmBCExuwuXSBGxGk/xfGdEOqv8++lzcu9wSsQ37W
         Q/5nx3+QImuh8I/pWC+9gPHulrFXCl5R4m3pVFRqvr03/pQhhIbgdcjZASE4tsSckC+H
         2K7JqhbBVhZ2+4UUx/wwDHeP545cMUbnvOaylwx8hQort3anCWgau648WeJD25vozl7R
         JjUg==
X-Gm-Message-State: AB4q+uGZTmBt/F4tm8ezG4hc2Sug9y0Gl82HWaPjxG72yOn/8rHPSJWt
	VHFaMmrQJnRAYDU4mFK5KQZOkDmuT4FKd8iV/W9JSmtS8H1UIpeXrYdtPDlBdbd5OSKzoqc0m2C
	KPzf81/mMYgF796ETdwE6x+A6HV+IQqto0x+bWXSK+LBETJxwjhTzr63SPdi0DpIjdN2PqTTEO6
	DnmIwrOi7RikTdNgeYG91dCxFAakHcZNCjkEERNIKyiDq+
X-Gm-Gg: AZFdTZcyN2D/nZKb5ccLgrH07tC2GSv/lgTLgHLTL3RxiG2v2NY2cKf48ejf/7n+jCh
	iHrKiFK52H5JxKLkkiJYvXv+loroMATgQZT8QKJ8jJvhxqrTMcYENbLPxo/8utqoIBqJesF8aCx
	9Z4ozykDejWcWnlGIjrKy8p73dy2BAaw429mrNn8ynLA4VQGFhhOKKcENKUCpKnR5wCyo9
X-Received: by 2002:a05:690c:c19a:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b7d8a2dda5mr3112567b3.68.1797500610151;
        Thu, 17 Dec 2026 01:43:30 -0800 (PST)
X-Received: by 2002:a05:690c:c19a:b0:8b3:35d2:c49e with SMTP id
 00721157ae682-8b7d8a2dda5mr3112477b3.68.1797500609426; Thu, 17 Dec 2026
 01:43:29 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
 <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com> <sashiko-outbox-274604@kernel.org>
In-Reply-To: <sashiko-outbox-274604@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:43:18 +0800
X-Gm-Features: Aa3M54pv1LUCAy98vcpDSg85eBxVLgo5srsgu-Twl379mvECZwSSxmWeS2d1MsE
Message-ID: <CAPTcHHT=A5dzgY+ByPj-DSkXfuY-sUyQnQgSBzE+TphyrF0M0g@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23aec3 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=2zTIS1P0IiWbpbn5bmEA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX4YwrVBR1dZS+
 IMqTqlPX4HpPuGk5aDZY2f8u6sa4X43dgRxbQeuxBFICE8DH3sERLooYurIcZuzoC1OdZ5V/6b5
 //xkOozqYEmi9cph3tZcO+6vm0tpkQ0=
X-Proofpoint-ORIG-GUID: BtvS5UbRWiTO8qpNL3Ogo-Mp1uu4yJ9e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX664HkS7AVFLk
 7IUzPD3Qu9aaPN/Kt3yFU9XUiWUfRSuAH4b+w5hDlTPzgqQKWlpyQnwF9PX0d/ALPSbyED8MJJj
 nr1WqrV81lwecDT9DBZSh0jlwPbs/+gAHRPkHKYVpimAn/dDC1JmrcQsDh0yVPy+bRpqUScqv3c
 ap7p75joymi9XlF/KJzTmWazdEU69iIClPlgo8Cf68+iLx3THIjGSe5jbd2S56H55ESivmIkypb
 xgEtGRM7985JBo+fSJp60HAwx7BMhVYeQ7Pi7sHlS6SX2vpFNYhGe6PqUdVUUtuYUMm+vVd3f3X
 kTc/SzQ25JEnszQH6l+aCL/+aAn+kMN+DHeV19YXAurvHI/gwYkdWnTkahZUpuVA6os7Lt1gpKm
 roB76GySCNkIznHcqX3bCs3lyipVMZYI88qmiqPa+k8t5YTjbUcSZ3pPMdmsNr8BPQZYrCfefcb
 LHmk9RPRKU1r4pUaASQ==
X-Proofpoint-GUID: BtvS5UbRWiTO8qpNL3Ogo-Mp1uu4yJ9e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On Thu, Dec 17, 2026 at 2:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
> - [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
> - [Medium] net: stmmac: non-RMW XGMAC_MTL_ECC_CONTROL write and ungated
>   DCEIE
> - [Medium] net: stmmac: safety_lock adds single-IRQ overhead and false
>   sharing
> - [Medium] net: stmmac: XDP guard breaks safety feature lifecycle across
>   transitions
> - [Medium] net: stmmac: data race and TOCTOU on xdp_prog with
>   phylink_resolve()
> - [Medium] net: stmmac: per-IRQ safety_lock overhead on single-IRQ hot
>   path
> - [Low] net: stmmac: commit message contradicts diff and omits ABI/XDP
>   changes
> --
>
> commit 6bc1c6332067614b52da9b48e9d4dd36208fa831
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> > net: stmmac: fix MAC safety IRQ storm before handler registration
> >
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> > mask all FuSa interrupt enables and drain stale status registers when
> > called with a zeroed safety_cfg. Add such a call in stmmac_hw_setup() t=
o
> > ensure HW safety interrupts are disabled before request_irq(). Called
> > with NULL still means enable all.
> >
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
> >
> > Several functional changes:
> > - dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_C=
TRL
> >   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
> > - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
> >   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_error=
s[]
> >   exposes a new RXFCES ethtool -S counter.
> > - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
> >   netdev_dbg() to avoid log spam on every link down/up cycle.
> > - to avoid race between safety status registers draining with the hardi=
rq
> >   safety reading, add an IRQ-safe spinlock to serialize these register
> >   accesses.
> > - reordering phylink_start() and stmmac_vlan_restore() after
> >   stmmac_request_irq() in __stmmac_open() and removing phylink_stop() f=
rom
> >   irq_error: (consequence of the reorder)
> > - early return in stmmac_safety_feat_interrupt() when !dma_cap.asp
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> [Severity: Low]
> Does the commit message accurately reflect the scope and ABI changes in
> the diff?
>
> The bullet about mrxfee and a new RXFCES ethtool -S counter misses hdmaee
> added to struct stmmac_safety_feature_cfg and five additional ethtool -S
> counters (SCES, SAMS, SUES, RXFAMS, RXFUES) exposed by dwxgmac3_mtl_error=
s[]
> through dwxgmac3_safety_feat_dump().  It also omits the
> !stmmac_xdp_is_enabled(priv) gate added to stmmac_mac_link_down() and
> stmmac_mac_link_up().
>
> In addition, dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config(=
)
> disable the ECC/FSM/DPP hardware checkers and drain status for any non-NU=
LL
> safety_cfg rather than only a zeroed one, and dwxgmac3_safety_feat_config=
()
> introduces per-field safety_cfg gating.
>
Will refine those information. Detailed changes doesn't have to log in
commit message one by one, high-level description for the chagne
should be enough.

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
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > +             value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> > +             writel(value, ioaddr + MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +                     writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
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
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Should the status-register drain also run when safety_feat_cfg is NULL?
>
> Both dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() only
> drain status registers inside the non-NULL branch, while all in-tree XGMA=
C
> platforms and DT-based DWMAC5 platforms leave priv->plat->safety_feat_cfg
> as NULL.  On link up, any fault latched after stmmac_hw_setup() starts
> MAC/DMA (or during an XDP-enabled link-down cycle) is left undrained and
> can immediately fire a safety interrupt and trigger stmmac_global_err().
>
> Substituting &all_safety_feats before the drain block would keep NULL
> consistent with passing a non-NULL config.
>
As previous already commented in v4[2]. No need to drain for enable
path. The drain happened in disable path already, no safety interrupt
can be accumulated in status register before enable.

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
> > +#define XGMAC_MAC_CSR_SW_CTRL                0x00000290
> > +#define XGMAC_RCWE                   BIT(0)
> >  #define XGMAC_MTL_SAFETY_INT_STATUS  0x000010c4
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?
>
No, I double checked, RXFCEIE in MTL_ECC_INTERRUPT_ENABLE register is
bit 16, while RXFCES in MTL_ECC_INTERRUPT_STATUS register is bit 20,
bit 16 is SCES.
The dwxgmac3_mtl_errors[] should map to MTL_ECC_INTERRUPT_STATUS bits.

> Every other correctable-error enable bit in XGMAC_MTL_ECC_INT_ENABLE
> matches its 4-bit-strided CES status bit in XGMAC_MTL_ECC_INT_STATUS
> (TXCEIE at bit 0, RXCEIE at bit 4, ECEIE at bit 8, RPCEIE at bit 12).  In
> dwxgmac3_mtl_errors[], bit 16 is SCES (MTL SGF GCL) while RXFCES (MAC RXF=
)
> is bit 20, so dwxgmac3_safety_feat_config() leaves MAC RXF correctable
> error interrupts masked and enables SGF GCL interrupts instead.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09c..845037d972493 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
>
> [ ... ]
>
> > @@ -837,26 +839,110 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
>
> [ ... ]
>
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTRO=
L_MRXED |
> > +                    XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTR=
OL_MRXPED |
> > +                    XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTRO=
L_HDMAED |
> > +                    XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_EC=
C_CONTROL);
>
> [ ... ]
>
> > +     /* 3. Enable ECC control based on safety_cfg */
> > +     value =3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRX=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXP=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAE=
D |
> > +             XGMAC_MTL_ECC_CONTROL_RXFED;
>
> [ ... ]
>
> > +     writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
>
> [ ... ]
>
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Does overwriting XGMAC_MTL_ECC_CONTROL directly with writel() leave
> unlisted ECC checkers active on the disable path and clobber unrelated
> control bits?
>
> The disable mask sets bits 0-4, 6, and 16, leaving bit 5 (between TSOED
> and HDMAED, alongside DMA descriptor cache errors DCES/DAMS/DUES) cleared
> to 0 (active).  Because XGMAC_MTL_ECC_INT_ENABLE and
> XGMAC_DMA_ECC_INT_ENABLE only mask correctable-error interrupts, an activ=
e
> checker can still raise uncorrectable or address-mismatch safety interrup=
ts
> before request_irq() or while the link is down.
>
Actually this is pre-existing issue, the XGMAC_MTL_ECC_CONTROL is
written to 0 entirely without reading firstly.
But it's better and no harm to read once before write.

> Separately, XGMAC_DCEIE is set unconditionally in XGMAC_DMA_ECC_INT_ENABL=
E
> for any non-all-zero safety_cfg rather than being gated by a safety_cfg
> field.  Using read-modify-write on XGMAC_MTL_ECC_CONTROL (and setting the
> descriptor cache disable bit if present) would avoid clobbering other
> control bits.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index f5c0ff3af1d25..fea735b0be32f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -359,6 +359,8 @@ struct stmmac_priv {
> >       unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> >       unsigned int num_svlans;
> >       int sfty_irq;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock ____cacheline_aligned_in_smp;
> >       struct stmmac_msi *msi;
> >
> >  #ifdef CONFIG_DEBUG_FS
>
> [Severity: Medium]
> Does putting ____cacheline_aligned_in_smp only on safety_lock still pack
> priv->state onto the same cacheline?
>
> ____cacheline_aligned_in_smp aligns the start of safety_lock without
> trailing padding, so msi, dbgfs_dir, and priv->state immediately follow i=
t
> in the same 64-byte cacheline.  When no dedicated sfty_irq is present,
> stmmac_interrupt() calls stmmac_safety_feat_interrupt() on every DMA
> interrupt and dirties safety_lock, causing cross-CPU cacheline bouncing
> with hot readers of priv->state in stmmac_xdp_xmit() and
> stmmac_xsk_wakeup().
>
> Aligning the field following safety_lock (or moving safety_lock to the en=
d
> of struct stmmac_priv) would isolate it.
>
As stated in below comment, safety_lock will be remvoed.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..6efbec85b8ed9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,11 +1085,39 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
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
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Can gating stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled()
> leave safety interrupts armed after stmmac_free_irq(), or permanently
> disabled after XDP detach?
>
> If the link comes up without XDP (enabling safety features) and an XDP
> program is attached on the running interface, stmmac_xdp_release() frees
> IRQs without disabling safety hardware.  A subsequent __stmmac_release()
> relies on phylink_stop() -> stmmac_mac_link_down() to disable safety
> features before stmmac_free_irq(), which is skipped while XDP is attached=
,
> leaving safety interrupts armed with no handler (and risking an unhandled
> IRQ storm on shared lines).
>
> Conversely, if XDP is attached before open (or across MTU change, resume,
> or reset), stmmac_hw_setup() disables safety features unconditionally and
> stmmac_mac_link_up() skips re-enabling them.  Detaching XDP later via
> stmmac_xdp_set_prog() -> stmmac_xdp_open() neither restarts phylink nor
> re-enables safety features, leaving FuSa disabled until a link flap or
> reopen.
>
This patch actually doesn't changes any behavior for xdp path, if
these issues are valid for xdp, then it is pre-existing issues which
is out of this patch's scope.
I would keep as it is, if any users suffers the same safety irq storm
issue in xdp path, they can raise a separate patch for it.

> > @@ -1199,6 +1227,9 @@ static void stmmac_mac_link_up(struct phylink_con=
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
> Can stmmac_xdp_is_enabled() race with stmmac_xdp_set_prog() here?
>
> stmmac_xdp_is_enabled() performs a plain unlocked load of priv->xdp_prog.
> phylink_resolve() calls stmmac_mac_link_up() and stmmac_mac_link_down()
> under pl->state_mutex without rtnl_lock(), whereas stmmac_xdp_set_prog()
> runs under rtnl_lock() and updates priv->xdp_prog via xchg() without
> stopping phylink:
>
> CPU0 (phylink_resolve)            CPU1 (stmmac_xdp_set_prog)
> stmmac_mac_link_up()
>   !stmmac_xdp_is_enabled(priv)
>   /* reads NULL */
>                                   stmmac_xdp_release()
>                                     stmmac_free_irq()
>                                   xchg(&priv->xdp_prog, prog)
>   stmmac_safety_feat_configuration(priv, true)  <-- arms safety IRQs
>                                   stmmac_xdp_open()
>                                     stmmac_request_irq()  <-- IRQ storm
>
> Besides the unmarked data race on priv->xdp_prog, this re-creates the
> safety IRQ storm window during stmmac_xdp_open().  On XDP detach,
> stmmac_mac_link_up() can similarly arm safety hardware after xchg() clear=
s
> priv->xdp_prog and before stmmac_xdp_open() re-registers IRQs.
>
This race requires XDP prog load/unload to coincide exactly with a
link-up event, which is an uncommon operational scenario. This patch
series is fixing occurs during normal driver initialization without
any XDP involvement. Addressing this XDP+phylink interaction is a
separate concern and can be handled in a follow-up patch if needed.

> > @@ -3099,8 +3130,13 @@ static bool stmmac_safety_feat_interrupt(struct =
stmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> > +     spin_lock(&priv->safety_lock);
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> > +     spin_unlock(&priv->safety_lock);
> >       if (ret && (ret !=3D -EINVAL)) {
> >               stmmac_global_err(priv);
> >               return true;
>
> [Severity: Medium]
> Does taking priv->safety_lock unconditionally here add lock overhead to
> every DMA interrupt in single-IRQ mode?
>
> When no dedicated sfty IRQ is present (priv->sfty_irq <=3D 0),
> stmmac_interrupt() invokes stmmac_safety_feat_interrupt() on every RX/TX
> interrupt before stmmac_dma_interrupt().  Acquiring priv->safety_lock on
> each interrupt puts an atomic lock/unlock (or rt_mutex acquire/release on
> PREEMPT_RT) onto the hot path and stalls concurrent DMA interrupt
> servicing on other CPUs while stmmac_safety_feat_configuration() holds th=
e
> lock across its MMIO sequence during link transitions.
>
This issue is true if no dedicated safety_irq is available
(priv->sfty_irq <=3D 0), means safety and DMA share common irq, RTX/RX
DMA interrupts can be extremely frequent in high loading scenario,
mutex aquire adding significant overhead to the system.
The lock is added for a previous comment that the
stmmac_safety_feat_configuration() drain can race with
stmmac_safety_feat_irq_status() reading, the safety status are drained
before stmmac_safety_feat_irq_status() read it, causing safety event
missing.
This becomes a tradeoff now, considering the drain/reading race is
just a small possibility event and doesn't harm the system only miss
one safety event, remove the spin_lock is a better choice and fix the
cacheline dirtying issue together.

> Checking the summary safety status registers before acquiring the lock, o=
r
> using synchronize_irq() on the cold disable path, would keep the lock off
> the normal DMA interrupt path.
>
Both the suggestions are not proper solution:
1. Checking the summary safety status registers before acquiring the
lock - re-invovle solve the drain/reading race
2. using synchronize_irq() on the cold disable path - disable/enable
irq maintainace requires more complex design, eaisly causing
un-balance issue.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-stmmac-s=
afety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
