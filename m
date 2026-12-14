Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218058;
	b=H/NUP2PQ67mqN6YuqgdqxEoXZESPKvqSa45hDZuoGhcxQ4pdfF1Rs3Ecr5cyVG+zU4sY
	 lfvWV5x2JUWVT+3b2O8448hXMHJej3oTIP9lqDh1G25DJUSjUuQZgVLBZReJC/Iea1VKT
	 5MqgJaFE6BWGtGWR/NoQRTB4ABnyz1eyFVybyW1z+/H68xwtOuMAsPRaPsCxi38AbTJsn
	 ZgdvEuJZjJt4Bbhmcej1N2BgRhTco5quJdNLuwgtXd9eHZFMo711JZkb240qlHaXqvfaq
	 L1X+iKmGNYqD+dbzq4rtTIbkKgM8qisDu5h4oE2sLCWteKeOtbL9GTvt0Cy+tGEBn7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
	b=rabdQGEn4vaJkRNFlvP9iYPfLxurIvD6C/wV/iy80bG+z4JP83pIZnq6HIM1lk5BfpFI
	 JSnFaIScHI9NheszF1ds5YvmbOZiPK7hobI0TIB02Fcg8kynxlKRfZ+ZVddkyB5riS+dN
	 IQYTKK4w+VlUg9nsCTWKzn1Qlp/g4Myc6h479R9iYQvMUvFdRFVv5GbypLWrbd4R/7svP
	 aX+UnAc0y6lPk0n6LXWyLBJp1pp4h/6rK02AmDHRNURMR0lFnDlBPUVIAHCOscvSsiZwb
	 mqPDYCKefY7sUjtIHe995uc4rh3r/bw/rW4yr+6ySMC4rKzgO9wpLPAdGa1xHS9CKwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1rm9Obf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LieyvfyD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182E7606A327
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 03:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1rm9Obf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LieyvfyD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE01O9f1853404
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 03:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=; b=l1rm9Obf6nhPmkkb
	cw9hriSnzhpQCNtBv74bVSrXKkYA1qUel5DfmXDCosj0oV0AvAMBZIDtCG5Xu7WG
	FnDSHSgOCZcyW4SeVr5ghR1n0kZ66ikIaug+k3CQ2ddQaMurYMlEGDl7gi8zpyxy
	BQMoizbP9EkF/fCayLxjuQAmYdFuG6oGSjm0dcdbB0abOAMsdwv3q7sFNCp1HMN8
	b24jmQIMNjQ6sjGPSeBkMlq+a7qVSajBBzYiBu0t1g//sSom5QcsoXm5k7ezuDRd
	G61e3phqZ7i7v+5CW6gkxung5ztvx7tBFrehkISpntz0m26slSTjqoa4ea1Zhw5F
	GH8/Sg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrm60h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 03:14:15 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso4917355d50.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218055; cv=none;
        d=google.com; s=arc-20260327;
        b=k5g95SbJEt+l0bBVjQJQqa7/guEd1y5BMalYPpPOZziQqbwVYcAZCz20d8fiUUhw62
         uWyOVACz3nYw6mLKs6brWkHConGYEZSvr2tsspncXKUBORPH2AWCBTtqjs54r5TG4e25
         z6hiwtence31Xp7s/Icho7BNylY2mB2i9WkYvShUIk5nSY2CfQ6/HueR5H0dYlugETPZ
         wLE1/9S7WkeyqG9XANuLVyN8guKzEpClvkdKEApxM6RkGmEk56b3yAxqE6EdPgYyoM/V
         r1r8Ow8ebKQrguPfnKmOchSs2xblJFVmYk42st/YFRmIFesohCZuxLqq4ZTtTFrHF/Z6
         mcYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=bY4EOhxAycpn5PDjz1MNacrFpHAgIeFhL2a2wIiinnM6Cdqs7WHSW9QWlj1SXhhu8I
         JZ+jBiTC76v7iP8LR+mjtvrRv7H7Ro+/x8qQyuE4+L0swWr4myd5V7R1MAN4GXx/1RuD
         amNWQQc56FHPMWGj/L8WIagurWt0iHXJn08WSUylLKYLyiKH3UL8V5Pxl196f3HdGOp1
         uUzvUXFA5wae2H0x25w9aECl6FTV3r8hb9d+HLK9RjJOJlp28+5A/m3kKj73TiQ3jS+b
         fudxpxyMm+xrkJiejwvebcR8hFMKW4sOB48O2FIb/Sb0PCnrNnyWxnRW+MDtllBwgtVe
         QY0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797218055; x=1797822855; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
        b=LieyvfyDbiTa+HPUqZbxxcdWrp1zMd6812vvoj42A3V7F95GkwPctv/jwslZyXwbB0
         KVFNBMziWc/G2Pf7cttJqD8MAh/Q1EhPjtZupoRjk+uY0L2eQ/h69RtXoC8Ik/i90rqJ
         exTn+XFzxAb+nk050WXJjprByF0PAwOia4/JBrbNaOXDbnb0ki+hxOpjMCy/jrTE4Wos
         3bPOtOkg8h7Lp7Hz796zTqlDHDRMqnyoWeezhKdIDMtn+nC9c5GwQnzoSiPmyoyL97mJ
         EQdQ+20hEQdam0EKph0higbWjOPI7vPijaUjQzJAifRmoi6faR6ccTefB1SK8OAZkUZL
         1E3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218055; x=1797822855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
        b=pqvR61mnXvF9+yoHtgs7+cBH6631+nCGFYi5zJFTR2juvP8QcY7UgsjiEe07WFV5QN
         FOuxmxyfgEpCR+WI1pJJEomqkJVWBpcLXCwf3utthdnkgPo58nIJ90BRNt42zXNSUsRA
         7i+1VMI7OLainngxUsEh3RD8HGznFSvcWT0sOty7rt85RoKmahx4ZxISXD+0NpgLkqTp
         mmssLPUZiqMJOSCg02Eyrl2RnJrgUxiwRGMyG1VlEVzTKu+TTLG2hPhK2zS4btn+aXmK
         OwD9avz7pNNI04ps0zE5l+gTxkFiJzD2bYTevWy075xYqU9IQWOHFvt6Q5GhSKgLZfiq
         XcRA==
X-Gm-Message-State: AB4q+uF2Rjt/YSDVbZp3bnZwCdmjJwqNYSObNK2Yez/xKrkyW5W+Vpqf
	I49LuNf33n9ro5edS2r1SDZ3jbf/TuHSPx/DKA3Om3HSN3Gs7juHuDrWNQFD2lNF2SkiDUn5KEx
	c5ANfN43u3oqbLscGV0kmjWexa9u/Hg7d4C6mHh88e0zBReWsTi7NM6oZAcs+DoIPwVaUXn/CKB
	DeizDRfeDm/8Nn5idq+AOHmg3K97wdWv3lwSnHjkSENhVY
X-Gm-Gg: AZFdTZcP4X8g7vs9daHQQoDKwbXLzNagZO9cog5jjUBIKWnFMvFpnQYvufT2eddeGJD
	cW/gu+D6oOmdcQN5IC2blB69YHS5yxYKvGpCd3maKi+RiKLnNy3ruNRnEy3TMhatN8nlkTW3LNe
	c08tTSDii2YsDL0uZ5Vd5isldn2r7esTkV45zJUlRQXV//rMgAoJv5vxR5nQ==
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id 956f58d0204a3-68067dc8439mr2129258d50.22.1797218055241;
        Sun, 13 Dec 2026 19:14:15 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id
 956f58d0204a3-68067dc8439mr2129242d50.22.1797218054555; Sun, 13 Dec 2026
 19:14:14 -0800 (PST)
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
 <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com> <sashiko-outbox-265207@kernel.org>
In-Reply-To: <sashiko-outbox-265207@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:14:03 +0800
X-Gm-Features: Aa3M54ro8H2zQdydLgiuvcPOSCiwViaWZYHYQtiqJUvjiVqYBftcLoB6mG2F774
Message-ID: <CAPTcHHQN6JGqsBzUo+WTsCCTBDQY4FnkQJmePpCHnu6+uX8JUw@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxMSBTYWx0ZWRfX9xReaJyucTVp
 WLfHjtLuHGxhy6yWT/XUEC9n1w62IJzfvH9aMpY8O6irpvZzPggK9OkCnd9/Ocy4+F16MVildAE
 azuKnzCfqzjDGKJYj67tYBKA8Nk0J4qoXkvefe708JTbRt4HXPE4JAWKOdbcE6q+lqiHQDOukSb
 Kx0Nt2u/zU1idyevdVwLFTjUI/1QW68d2dM+LSbU072mDotS/ommgjLbeezsVJ51e4ePU7gsRbf
 7fqnF0361Hk9nP55/ubnfpeLGDu/9mmIBxeSaB4yBrXDE6JzDgkZpnWLNq6eK9pwh76i10WQ7Zd
 VoOLh3zaKVUHPLifc8QbWWaPF4dzXDu5GDQqLncv3W3p66aJELl1LX10k8vdDkvszsNxgVpXnxY
 Cx1SiJsfQ7ZFg6CO6ayYADo6KUnrfZ2dC5yR8L1koKxSMSZ7P6kOFSrYOtx10V+W5CgLQXDxjDv
 v8muHVxs1wjyKnRoZnQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f5f07 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bAGYG0Omf3XJt7FE5RYA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-GUID: 31lYYbbXS4j8rN75iFfXnqrifAKOoxbj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxMSBTYWx0ZWRfXxkkx2P9Yi4Wq
 KF4fTIrkS9vj+Sli4OBGNQyik5RV/zC63cVK6PkM/J4itc32IWC2A9ocGPThOBAd8ul6/C1efWO
 g4ls+/Y/9Owni+MdFaTPW6rdFJT89V0=
X-Proofpoint-ORIG-GUID: 31lYYbbXS4j8rN75iFfXnqrifAKOoxbj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-13_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140011

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] stmmac: qcom-ethqos misuses fix_soc_reset and internal
>   stmmac_do_callback()
> --
>
> commit d337172e9daa426033673cdc74d549e8354838ac
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This commit registers a fix_soc_reset callback in dwmac-qcom-ethqos that
> enables SGMII TX-to-RX loopback and the functional clock before invoking
> the DMA soft reset.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..dbd3b53b31c88 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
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
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
> > +}
>
> [Severity: Low]
> As reported by Mohd Ayaan Anwar on v1 [1], should a glue driver override
> plat_dat->fix_soc_reset and invoke the core-internal stmmac_do_callback()
> macro here?
>
> No other stmmac glue driver calls stmmac_do_callback() or reaches into
> priv->hw->dma.  The existing fix_soc_reset users (imx_dwmac_mx93_reset()
> and loongson_dwmac_fix_reset()) replace the DMA reset sequence itself for
> custom delays or register writes, whereas qcom_ethqos_dma_reset() only ru=
ns
> pre-reset helpers before delegating back to the default reset.
>
> Instead of repurposing fix_soc_reset, could this use a dedicated pre-rese=
t
> hook in stmmac core or another agreed callback?  Note that moving loopbac=
k
> setup strictly into qcom_ethqos_serdes_powerup() would miss paths like
> stmmac_change_mtu() that call stmmac_reset() without serdes_powerup().
>
Previously I replied in version 2: the fix_soc_reset is aimed to be
used when SoC has its specific dma reset sequence, same for qcom
DWMAC4 SoC, this can be considered as the specific DMA reset sequenc
as well, so reusing fix_soc_reset is reasonable as well per my
understanding.
Here I have a double think for this comment, this suggestion is also
fine, define a pre-reset hook in plat_stmmacenet_data struct, and
assign a callback in glue driver (based on needs), then in
stmmac_reset(), check and call this pre-reset before doing
fix_soc_reset or dma_reset(). This avoids reusing the fix_soc_reset()
hook which is defined dedicated for replace the DMA reset sequence
itself for custom delays or register writes.

pw-bot: cr

Best Regards,
Hongmei Xu
