Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797905988;
	b=E17hSBm4EzZBnhezkY5x4G58HZ/0BZNdGB/F7kojwLpAHeUvavSJL/hRSU6sK1nq2ES1
	 +zdKuJkX8+FhTfGb+uLPnsgbZOlueORYeZx1OtsKVAm+GhL5S9FcY2TkXUMuwjq5Qo1Ds
	 O+cO4oHie/hSGRp1NspSASA8HBmlfKQZioZ7IIHtxTvExK1WAISJEn1QAFqK1NGloXhu8
	 /Q8KwtYX+xp23cG3rg1rTxC/8XZhKufV4A7TVcCwyb8RRyj5NzfhrCGj9TvPOXxoFFL1F
	 x7b9jese1w2NPSZ0adbG33h8uKLDyS65ESId00wlnwOvVa49a69JMBa8nBfvx/jgm9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
	b=oGW2tPU+AFL8N09vJMvvPizeFidMECvfo7J5QWugqIgbmNaOke7w4NPdMhZf1LrDI9mR
	 kIVM4TXxFGNKwjRxQ1kcCj/RaTg+9//Vni63Y4AER+0EkxcOuDe8gP2IxgIoImQTFEOoA
	 mMJMCnAVvU0fOL0RFmjtPpj69CuoyZBVR64Q4V/UodWW01GsTCWGVcDrCBhgKVkFAtB5Q
	 WQ6B2chrMNwHVR7MoxgrCXP7aU0l4h7WXk+wKtQfHh1iNG+aXfl/EPAa5dpOnFXsX/9nG
	 awclTev8WEcRd++OpE47cLIuYjlulDZ4iVm7eeNfCIsMgHEGE9sdW97Wj4d1zlU59cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AKe0mq3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E689606A31A
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 02:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E689606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AKe0mq3a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k11S3065778
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 02:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=; b=c3v1NuN0WVO1qT7J
	3eEO7Q6cLJSo4bBgWtFBq9Art4t9OFLJLiBSItPOQkh7BK2r1SOkkbw6wVK9DPd3
	jCJsfP98ZQkEZs9qo63rskGpQ74YON6D/6JjPjmUMsD09KMpzImLFG/WxGKN8woG
	x4vcq9Pa/aVDApmDOccWbAJcH4UIwVHElMSP2dFT7Wrpa4d3lYXYBvGJyfk5Ny0U
	mDyRGbi1zi8YR0EGWtW5cIHJiGa1FDzYYssmBsm1KhG7LZE+y8/gIkzwRgXvitpr
	unHpxLXjtEbawCGD1Byyeg6IH1KBzW5gYwyDDwwsyMg1qK/nvufauoOxigvZxO4b
	76JE4Q==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pj9qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 02:19:47 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7d9ca16f8so5708377b3.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 18:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905986; cv=none;
        d=google.com; s=arc-20260327;
        b=r0QVfbHlDpMoMqC3kCQR8TL520uoqW3i+CSstC2sKvRjgDX9tq6PVQny0fWGOsYBIX
         yDsOQyax6iVzL74FG+jsHmSqeBfbqcAkkp6mZXWQaiV8dkhgPGLVlLSOlAJxwhtJF/fa
         EwFT6zV/gE/OpyP1UWerMmFEhKhKuWiZrfKc0Zuq67Ey4OzvGn0VqFk5UYiXa7n0agOR
         brEAutpyONIHGIQuT3xPLxsxTI6HS3NBtuVj/v1IdhwQG3Cmag/2pi1Umx1cvX0Yn0gQ
         R5urVxcNs0yB8uQYsmZWGPMPL0/gTzutiKyXRVDxzAcwu1Q0HsLK6biHKtOQ/8l2xUtJ
         sqRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        fh=orQUJZdSrapPEkQCQlknmewfKqIt/zUhgPvaBSLLiRo=;
        b=oRN9W02Z2PyJQuJvHEDqFlUSucHl0c85DUCYtAes9MCSqnejcuyF5pn1gGNJIlvtXg
         hohBJTp+bMK5zYgJeRMalrowG8SiumYpbevFA7+W9QermAWMionms4lkcG+CXuxW8BeX
         Qf4Z2SB9rLDXLjvWOKI88yYFVUcEoFL2SkUogFYnSwiPN2nftryDzdWUOfuVQ8BF3w7+
         7BYludmw9UbGueuW7StlXNG7iopLntX+gQxlLWIG328+txWr+YsMKh9Efd9gws9XbEBf
         qWNW3vqRlYpzS4GmAhXSux+sHae84HqP4Q/YeeOJvlOSjiKMxy9nvtJ8KHLbR0mo75/K
         Qrcg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797905986; x=1798510786; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=AKe0mq3aLAhJmcvqEWYs+yBztwL+Rr5movppxvDrdpyr3QlLQ9JNP3Km2UjKB5I7jh
         rdfQGjs4QMmaVzPdsfXOmT8ZoSdos9A7HRZjxP3K40xla8y4vGngD5+bVBvpbCMLO1TZ
         5X02NCubPumb7C26Ns+NteiEeLc1a6atRmgzHvaYz6MD5gQ+7Shc/Y/8+vHBiO1hVUNP
         0MPszk09iP9VOq3FvQdSn2VQwoJ824IfxOD+M1alP5wIfIHsrxeGgF9kxl5kd7oJu0Jk
         KAgqmMHBe4YYtDvVujujLAjsD9WpmCS3Uz0NrPaCgSyNi1n0tlPTCmHtWkUbxjkd45X9
         sH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905986; x=1798510786;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=0teWeUFmVgW0YcsTAiPhlRnwuznsXE0UbOgJ4h1RFXX+q2RDeO7Qafyu7KSBy3C9bC
         U7vxAuMUVwWfYoiiYmfLaU/jbHiIgWytXQsFCQWzddqjvago0FapuHIlUfPlFPw+tQh7
         fFkAA5U2GrnzR2p0P7dTEYIjiNw4v8PjPzJz/xtgdfwg4hTZohBaJ9mqtxLju4vuBqro
         pJv7lZGlrRPo0g2jXCTDeeeQ+HNMoPrF1c+AdfOpoCNdHw8g2iYEJ8PAXAuccPTWUkgI
         aoPgS5g9WCjX5dxRozGEoFnuJue+ssNINf1zLO5yx4GLL5tFmV+qDRuSJ1hrm7Q+9Qf4
         r93w==
X-Forwarded-Encrypted: i=1; AL+hErECF/KgTrirWxn9F2V++Bdb9M5x3X+2qyq4guAqb5C0eC8ugHFv2zizEx/fd+np9kSQgzqe8T3KtPp4RcRGsA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFizrlExuAm3eVScI8SRFdbJF4rdsJ2RhOGkgvg6ERfXjXME+nL
	3V9m+/5qpi2dQ9ulVM7b4nU66ANWaI425uja9rjaBwx6tp/WMbYwEVxacyNuAFDZW/HydN2xVci
	ZCYtLsqV4j5K5GWNadKHCZmxjpYZczMk6UP+y8XeQiSaWbmd8LqgR8sktyiYCVWU1P8TpZxqEHg
	o8sGtLJFl/6TMESjbB0efHBVlSV9gdtJ8mSfUERaeukKag
X-Gm-Gg: AZFdTZdijfS10WC0rKnL6G/JSpDng8zoa07CZuJ97rCyJHEvHjEKX0lpiBPD3ANKPPq
	blRRdL4wK+5NgHTU7rsCnhwGMowtICzpopOvd2ia976B0vxock78U23sZjVSZAg8pUfEvnkDYAJ
	CttOwnbHPfdk+Fahu3aomZKK+FlIiOKIiFt3Jf2l3tV6MD7T4YnFCaEWxd4y0qwQ2jK+WY
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b919297dfbmr2126157b3.43.1797905986142;
        Mon, 21 Dec 2026 18:19:46 -0800 (PST)
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id
 00721157ae682-8b919297dfbmr2125807b3.43.1797905985477; Mon, 21 Dec 2026
 18:19:45 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com> <179783995732.3147.10385315819650287785@kernel.org>
In-Reply-To: <179783995732.3147.10385315819650287785@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:19:33 +0800
X-Gm-Features: Aa3M54qS9KOAah4WwcPXRw5QmMy2LNqxttzD8oEP3_uG-xE0kvigEVY6vqh5X-w
Message-ID: <CAPTcHHSn6=VsbS-ehWKfw_VJmjfo+UguxEfQyVdSi6D9xuyY+w@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b29de43 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=0wrxjEsnTtJ4lXzq7f4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX/sEXefawV7Bw
 YEe28MAgfoRAwPfGTsfDmr/SbSBBwyWOtIRudqo1GEw28htXtvEnKwjz7ZoL4pmMHuDr8uI59Et
 mFTdZ3hF8fExaa7m6BUV3fsupwEpMBo=
X-Proofpoint-GUID: 6ud0vw-pYj9oPmRZYycoPFm1nJ3dkW9U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX28D5SqKb4Qw7
 iZDPTadXzBGWWrHHJw8Pap1b490EMn0iuOBHkXLMhexHTgogCj83Dv8+17tdd+vI/q01oQ9s43z
 BlhOzEt+oCipI7r8UGurCdgmHiuToXp7c2KDKtNX4xvQIzp0qZteNa6TxkehHhnySlkO3dtz0Bm
 jqyljWNrZK5lq72Z2jh1zvFW73ePZB+piA/mvVjleFLtT7MBw5ZwJxfNA6MQMuQHfEHDqBxM+Uh
 2iQQPCEcbNq/Wp1Z8SJ4G5SG9XgvztYJuo7qaGFewqINWm3J5rWb+hhzi2uki4hSMDBJWERW/aE
 51D/6EeQZKjAZHupcWARlgstHToN/2QzWxudJZCsuuN0q+HqndzZP9Jbf59eAkcwzaOv/McY+Un
 IgpgN/7BfR143CQlvSR0QIvaH72rvkbzSuO0S10quRGr/yEPoeIe8BeD7kwwc7arcV5LYtYazoS
 uxMoWpd2Cu0IZ5EnO+w==
X-Proofpoint-ORIG-GUID: 6ud0vw-pYj9oPmRZYycoPFm1nJ3dkW9U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220006

On Mon, Dec 21, 2026 at 3:59=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message understates where the fix applies and
>   misdescribes what the code does.
> - [Low] After this patch, the comment in ethqos_scmi_setup() (dwmac-qcom-
>   ethqos.c lines 848-859) no longer explains why the code is there.
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This patch adds a pre_reset hook to plat_stmmacenet_data, and
> stmmac_reset() calls it before the DMA reset. The Qualcomm ETHQOS glue
> uses the hook to turn on SGMII TX-to-RX loopback and the functional
> clock. Without this, the DMA soft reset can time out when the SerDes has
> just been powered back up after a safety error triggered
> dev_close()/dev_open().
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
>
> [Severity: Low]
> Is the safety error path the only way to reach this timeout? Two
> userspace paths do the same release/open back to back:
> stmmac_reinit_ringparam() (ethtool -G) and stmmac_reinit_queues()
> (ethtool -L).
>
> stmmac_reinit_ringparam()
>     if (netif_running(dev))
>         stmmac_release(dev);
>     ...
>     if (netif_running(dev))
>         ret =3D stmmac_open(dev);
>
> Both paths run the same sequence: serdes_powerdown(), serdes_powerup(),
> then stmmac_reset(). By then ethqos_mac_finish_serdes() has already
> cleared the SGMII loopback.
>
> stmmac_release() drops its runtime PM reference with the asynchronous
> pm_runtime_put(). stmmac_open() takes it back right away with
> pm_runtime_resume_and_get(). So ethqos_clks_config(true) never runs in
> between.
>
> The new hook in stmmac_reset() covers these paths too. The only caller
> of stmmac_reset() is stmmac_init_dma_engine(), so the hook runs before
> every DMA reset on every ETHQOS variant. That includes RGMII-only parts,
> where qcom_ethqos_set_sgmii_loopback() returns early and only
> RGMII_CONFIG_FUNC_CLK_EN gets set.
>
> Could the commit message mention these other paths? Someone bisecting an
> ethtool -G or -L "Failed to reset the dma" failure could then find this
> fix.
>
> Also, plat->pre_reset() returns void and only writes two wrapper
> registers. Would "pre-reset setup" be more accurate than "performing
> the pre-reset check"?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..6596b5b9d74ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [Severity: Low]
> This isn't a bug, but should the comment in ethqos_scmi_setup() be
> updated? It still says the explicit ethqos_clks_config() call is what
> sets up the wrapper before the first DMA reset:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_scmi_setup=
() {
>     ...
>          * whether the device has already gone through one real suspend/r=
esume
>          * cycle in the meantime. Call it here explicitly so the wrapper =
is
>          * always configured before the first DMA reset regardless of tha=
t
>          * timing.
>          */
>         plat_dat->clks_config =3D ethqos_clks_config;
>
>         ret =3D ethqos_clks_config(ethqos, true);
>     ...
> }
>
> With this patch, stmmac_reset() sets the SGMII loopback and FUNC_CLK_EN
> bits through pre_reset before every DMA reset. That guarantee now comes
> from the hook. The rgmii_base mapping and the link_clk handling in
> clks_config are still needed.
>
> Neither comment mentions the other mechanism. Could the ethqos_scmi_setup=
()
> comment point to pre_reset, or the new comment mention the older path?
>
> [ ... ]
>
Will update these commit message and API comment together with patch 2
code change.

pw-bot: cr

Best Regards,
Hongmei Xu
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com
