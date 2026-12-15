Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334499;
	b=t1E5f9CQqFUMJMFa8Dj2mS6vuvODYl/867OWBxQitNbcthm53iKybxH5kMKZ9ZclC9jr
	 tU1Upj+tqcxIHK7uFcH2ehX1Wk0/kQBDAByc2K9HjN5jdRT5TxgTiAaL9QsO8SMr2Aq9z
	 EANILiwgWCDPVDlFIOxY80NvcYoDx/Iwqz2FoKBM1E4tiBtdHr6V3rOYn/5yVP82vDRB9
	 V2Tdj6xqADrqrxY7i8diNVGSLA50QoVT2uerV8S2WWRgQ6gpIjEgXBvfGh76T+ME96W93
	 GAMGoNKboroGyv1AVur3Z5P8pT6PP8YxhIXM7q8LLPmYkpkrTX+cjEL2bueegFgYEiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
	b=RR3mhgLK2b6qQ8pq50dy9L+JjzgHkdjQyMCfZ5U+5HMFjOJEkhHUD2XRo7PSN5pVq2F0
	 JpUM8iyqeZVfl8MJgQDMUwWvZALDzdSne3stxvUZSnxX9h3DD0pc8jo98Q5cv/3JwkxrE
	 R6ad4WVQ4VCvFHSha7HUZsHa9+2gab/xRNLf9w9TbWUnUL2se5EZVfY94h8fkkTB6BREG
	 dPieL2DGm5dqcayllsGkUolRQxHMRIYzOZVNdM67Fd9t+exgRj4Xwp4U0wMr7nj1WP24o
	 XLPYB/7q75dQALufHkKxYx5o5IHcyTGdh5t4XdnYQLdbWkDnL89Z/s7xU1Tj8bCY+tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oClaohA1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bakXeABj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0CF606A31F
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 11:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oClaohA1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bakXeABj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U3r12434000
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 11:34:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=; b=oClaohA1+vM2jgxF
	keoPB2PdXyuF8YnMQVK0Dp5rall9m3Ir0NLqpfNs1ke6s8TW7ZYL0obmSHttBHKW
	sxu/Ss8QM4qlxOMwzgUcCkE9nJmWyHFjTa107AcFuBLOnho2kl1OSXqoUs56W1T4
	60i+Ilt/QVPBkeikf1PxvS8WYr/b8cwyIU+Ge/CL2j9+wYrLgS+OoXxjiEGibx4d
	N0xoYxMlZkECrX/CKTZXejcbjHaoVAW4gumLvd6E4iPggcplXP0ETpPXBelHrceD
	yPVOlCMXJ2Go5DraC0vifYoIJlb2yrksuIJv7DOf1BVvX7QnAfZ8cfMpsBMeHYCg
	JedLQg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e13tg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 11:34:58 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-869553205a7so9988957b3.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 03:34:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797334497; cv=none;
        d=google.com; s=arc-20260327;
        b=CcNCPdcDNfmfAiTd78J9Dp2XOc+aDwG7DfXbQL+lUKEGjIuHCuchAJPTWVqiUORwOu
         c0tXd08Ll3KFvVRfCAO8HMkd+1AA6V0JXKy86DBbwlTLcLgZKi+CN9jFM9d5tNIZB0tS
         NExEeQExM+QRQf/Yl0zjBs0VauxQYNMkPdtLXmN65GCi13ke4/SvTPpGRq6E7u2G6DTf
         5sacNTc2+4cJUIyv/l99906xJ6FwEby6+n+kzgGDOQt04OEK6cLHaGN4SzPSeAfs72iH
         Qsl4454Q2hrN769rhiRr2AWnHSGxIB/+9sM66Xkm4uZJDxnlXKczNOoNI6zbRrAjXPPG
         rXVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=WwRiQMuwIj9bBj6/i+7X965mNJ92CXIxJxHsEjbqPrMcT7vb1UYRytjhdjPZqYcdyl
         8EhV1nosPZCulTp2GykSXZpX0iSGkacI7r+UlTpSyxbUq1fx7VB/Va/g9XfCgSc7PWaU
         xkBi+plNrZ+9/+pHnnM2xRNEssnSCnOYFHDosLe6ZIgGnosmdbeDvI3yyr/MQEboZs7M
         Wr+n6/bfK5DwmYqVNN2pP++wuMofsCSSj3kTAUPFnpSjuPqh1HbBXkedgfQJyBejzPER
         dPi/L01yJ+aV4ci9b5FEst4W9n+MgmcYDE2RK1Z1flfSWdB0rjUZmKyzaMt4UxTGEALv
         2u0g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334497; x=1797939297; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
        b=bakXeABjoafUmJltKfxRHDrZTW1z9m+0VmJMWYBHL6P6/48l89qu13PV6M4+Nsf0YN
         2RzkYcCZ8ZZPA25quvgS+eu/CoDDKdoEjZrUsQbI4tNRzJ6sKPIw+SSUZ660DDmr02xn
         5CxvfL4/Fb0xVYNhq6ul1tE1geT4z3+jhZhY7UkL2ahrl/NoOS/zA5KVod/U2GKuwx+T
         TCa5vgNwQ2hJgTCYsJwDWm9clThD2RJwoDZLp2OrkxHKdjV37iZPrCSKnFqPCzbCddNX
         3AG+2t3JIypV20yDOGwrI7KMBD0/zYhlpjfkGyB91mui+wKOjCHMAncg/Q+b9oZ22ZGu
         5rsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334497; x=1797939297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
        b=OChPIw9jwnV7WbWLxejNiyGFmnJ7CttpMSYmEKzjaV+bjmySFfe/dJ6LWIeceMNBxy
         uxlV8JPNXu6bBTOyyXgFzO8xx+x1HgXFbyouPCAxFtOR/yJ45Ua7eYKbSVEDws9qmTd7
         kUG1ri/AB4J5qq7exVNYc5JR2yNhxGBbQj8wc9COUnL4U5A/WdPixqniX7hU7qhLFmyY
         iA4BLWedMcpa8MOp3xbcfKe4kHYvCvmMdsFkj+ow59ei5DvMQ8qzOYmMyNL4OHJplafc
         zkp8kvf+CBrR+/ECYM3+1PkPIYLn4VU8/PecIB6BtpSiDlpGU9Hu4/Z37yZt79VpIlKx
         fssg==
X-Gm-Message-State: AB4q+uFwipmYca78QVMwJTcnw8WOcF2JgNRFSc/nrEikGLANDtjRPbaU
	K2e8hLJ9elUJ2X7DgbFk8Ua4I7cPznqp4tMui1WSTW7f21cwmIThGYNuwFtHTioPHZsQSYUagNq
	1BJaD6LXTEGzhEiUKoSiyx5w71zn6OGMYnqJfpDKR0xev1r/zuSH4Nfq6ky8hr9XRR/694UyQHD
	sCtTvziEDlfH//MOJU5TzChEw4TNqxBfew0qvwikGsBBYB
X-Gm-Gg: AZFdTZehHTzOZyBmeBs7SwVEjKEazTWO0NmknDNY5J/pdmNUebF05c8MG7NPrCypN0G
	woWI7SnFHe54GqKenrhatnY2bOp9ephAVNIFsid3t+zob5iBe2Lm0xDWo23INMBumvhfvXsUwG5
	FUhUVuDh2Uhjozbyvg5gHv6Q/yFkMqoX6WTY1fubaYIrjhV4IQzS/MCVaEgfHBWD+pa4jj
X-Received: by 2002:a05:690c:c512:b0:873:5c0f:27c with SMTP id 00721157ae682-8b777535ce8mr45326757b3.38.1797334497052;
        Tue, 15 Dec 2026 03:34:57 -0800 (PST)
X-Received: by 2002:a05:690c:c512:b0:873:5c0f:27c with SMTP id
 00721157ae682-8b777535ce8mr45326577b3.38.1797334496323; Tue, 15 Dec 2026
 03:34:56 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
 <20261214-safety_fix-v4-2-46e0555123c9@oss.qualcomm.com> <sashiko-outbox-270022@kernel.org>
In-Reply-To: <sashiko-outbox-270022@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:34:44 +0800
X-Gm-Features: Aa3M54r0VS5mU3E4uHZCXM0mG4HZGX7FWQbjlyiGWhGG0XRUUDzzcELi0xy1o2A
Message-ID: <CAPTcHHRKthcBpa3jUSiB4rzUNgu2T5fMjyMd=O6BYLJwndw7Rw@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfXyvxOQr4b9llE
 3L+u3JITWuaIRoSFH2vzMYuGBYcRQ+gclFuWH/N6yqLDEEilq2S4GUM8Ai0yTCgrffRguRST32N
 aFiXLY2M5r5gVPJD1hVAybzRX5cqHBw=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2125e2 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=umtsTKy_9RqrvnhtzXAA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: tldhQ6a8VZab-ayBFnkK32dXoOwdwbUa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6xcShKPup5cl
 npJOIx3kjUY5sw7UTcakC84CzaZaVHCoMv9tEkDwec/17+ArtebUVgttB20W4Ekug8kRxZSwuUb
 Qayg82SzmEtG1XNje48iHnOPfnF8aY6T4j/LQaM+1I1sxXstmDZtg/773TwPE2KvG1ITEy2G8Ox
 D6nxEa3ermbG/bIqjmfH9I0WAgBNVo8ry9HHLAVOavgVsKQ0c5bHWRYcMuzMAlVq9fHwEN8avt7
 qKVIPv5B3rVIM/qqkgDhK5IPkDbknO0UDMat7tXC3moSjwkgJ3mlGHzI95gW9tfdXyWb0e9rnQC
 6ynAiXZtAfx3gkg8rAxmWAzYlXVdwB0lmzb7r2AFhXj0isE37ToAOwP0bj/dgZx3Dq35CmGrLRF
 CDaj0LflaajBus7dct+J+QyrrucO+g==
X-Proofpoint-GUID: tldhQ6a8VZab-ayBFnkK32dXoOwdwbUa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150045

sashiko-reviews@lists.linux.dev, linux-rt-devel@lists.linux.dev,
linux-kernel@vger.kernel.org

On Tue, Dec 15, 2026 at 1:42=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: XDP reopen leaves safety IRQs armed and races
>   with link-up
> - [Medium] net: stmmac: NULL safety_cfg skips drain and XGMAC gating is
>   inconsistent
> - [Medium] net: stmmac: safety_lock adds per-IRQ overhead and false
>   sharing with state
> - [Low] net: stmmac: missing RXF AMS/UES entries in
>   dwxgmac3_mtl_errors[]
> --
>
> commit 38e1b9f8e39567868082f15974896227c8e33315
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains MAC safety interrupts during
> stmmac_hw_setup() before IRQ registration, toggles safety features on
> link up and link down, and adds safety_lock to serialize safety register
> accesses with the interrupt handler.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..0c363fff4f0ab 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
>
> [ ... ]
>
> > @@ -713,7 +715,7 @@ static const struct dwxgmac3_error_desc dwxgmac3_mt=
l_errors[32]=3D {
> >       { true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
> >       { true, "RPUES", "MTL RX Parser Memory Error" },
> >       { false, "UNKNOWN", "Unknown Error" }, /* 15 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 16 */
> > +     { true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 16 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 17 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 18 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 19 */
>
> [Severity: Low]
> Should bits 17 and 18 also be populated for MAC RXF address-mismatch
> and uncorrectable errors (RXFAMS and RXFUES)?  Every other MTL memory
> in dwxgmac3_mtl_errors[] defines the full 3-bit CES/AMS/UES triplet,
> and leaving bits 17 and 18 as invalid UNKNOWN entries causes
> dwxgmac3_handle_mtl_err() to log "UNKNOWN: Unknown Error" and omits
> them from ethtool -S.
>
Yes, agree, all of those RXF errors should be updated in
dwxgmac3_mtl_errors as RXFE (MAC RXF Memory ECC Checker Disable, bit
16 in MTL_ECC_CONTROL register) now is enabled.
But RXFCES is not bit16 in fact, and bits 17 and 18 also not MAC RXF
address-mismatch. The correct error-bit mapping is:
bit 16: SCES - MTL SGF GCL memory Correctable Error Status
bit17: SAMS-MTL SGF GCL memory Address Mismatch Status
bit18: SUES - MTL SGF GCL memory Uncorrectable Error Status
bit20: RXFCES - MAC RXF Memory Correctable Error Status
bit 21: RXFAMS - MAC RXF Memory Address Mismatch Status
bit22: RXFUES - MAC RXF Memory Uncorrectable Error Status

Need to update all of these errors to dwxgmac3_mtl_errors[].

> [ ... ]
>
> > @@ -841,26 +843,107 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg,
> >                           unsigned int csr_clk_mhz)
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
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
>
> [ ... ]
>
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->mrxfee && !safety_cfg->tsoee &&
> > +                 !safety_cfg->mrxpee && !safety_cfg->mestee &&
> > +                 !safety_cfg->mrxee && !safety_cfg->mtxee &&
> > +                 !safety_cfg->prtyen && !safety_cfg->tmouten &&
> > +                 !safety_cfg->edpp && !safety_cfg->epsi)
> > +                     return 0;
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 3. Enable ECC control based on safety_cfg */
> > +     value =3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRX=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXP=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_RXFED=
;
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
> [ ... ]
>
> > @@ -869,10 +952,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
>
> [Severity: Medium]
> Should the status-register drain also run when safety_cfg is NULL?
> All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
> priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() skips
> draining stale status registers before enabling safety interrupts in
> both dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config().
> Any fault latched during MAC or clock setup will then immediately fire
> a safety interrupt and trigger stmmac_global_err() on link up.
>
I think no, the drain happened in disable path already, no safety
interrupt can be accumulated in status register before enable.

> There are also a few gating inconsistencies in
> dwxgmac3_safety_feat_config() for non-NULL partial configs:
>
> - The enable path overwrites XGMAC_MTL_ECC_CONTROL without
>   XGMAC_MTL_ECC_CONTROL_HDMAED and unconditionally sets XGMAC_DCEIE in
>   XGMAC_DMA_ECC_INT_ENABLE, enabling HDMA and descriptor-cache ECC on
>   any non-zero safety_cfg.
XGMAC_MTL_ECC_CONTROL_HDMAED should be added to the guard, but
XGMAC_DCEIE unconditionally set is a pre-existing design, will keep it
unchanged in the patch.

> - XGMAC_MAC_FSM_ACT_TIMER is programmed whenever csr_clk_mhz is
>   non-zero without checking safety_cfg->tmouten, unlike
>   dwmac5_safety_feat_config().
Yes, this need to be fixed, this is a fix for a recent commit:
ed3135d0881a ("net: stmmac: program the FSM timeout timer")

> - The all-zero guard checks !safety_cfg->epsi even though epsi is
>   unused in this function, so a config with only epsi set bypasses the
>   disable-only return.
!safety_cfg->epsi should be removed directly.

> - Adding mrxfee to struct stmmac_safety_feature_cfg leaves it zero in
>   callers that only populate the existing fields, disabling MAC RXF ECC
>   via XGMAC_MTL_ECC_CONTROL_RXFED.
>
There are no XGMAC callers with non-NULL safety_feat_cfg currently.
Will add description for each parameters in struct
stmmac_safety_feature_cfg so in the future if any XGMAC callers pass a
non-NULL safety_feat_cfg, they should take care of all features.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..8ee35a3b0c7aa 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> > @@ -1200,6 +1232,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can XDP reconfiguration on a running interface leave safety interrupts
> armed across stmmac_request_irq() and race with stmmac_mac_link_up()?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> under rtnl_lock without stopping phylink or calling stmmac_hw_setup().
> stmmac_xdp_release() frees IRQs and halts DMA/MAC without calling
> stmmac_safety_feat_configuration(priv, false), and stmmac_xdp_open()
> calls stmmac_request_irq() without draining safety status first (and
> leaves safety hardware armed on error paths).
>
> Because phylink stays active and phylink_resolve() does not hold
> rtnl_lock, link-up can also re-enable safety hardware during the XDP
> reopen window:
>
> CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq()
>     stmmac_stop_all_dma()
>     stmmac_mac_set(..., false)
>                                   stmmac_mac_link_up()
>                                     stmmac_safety_feat_configuration(
>                                       priv, true)
>   stmmac_xdp_open()
>     stmmac_request_irq()          <-- safety IRQ armed and undrained
>
> If a safety status bit latches during teardown or concurrent link-up,
> stmmac_request_irq() in stmmac_xdp_open() triggers the same safety IRQ
> storm (and RCU stall on PREEMPT_RT) fixed for __stmmac_open().
>
Yes, this is regression for xdp path, so should guard the safety
configuration in mac_link_down and mac_link_up for stmmac only,
stmmac_xdp should skip the setting.
As xdp never configures safety, so should keep the same behavior here.

> [ ... ]
>
> > @@ -3152,8 +3186,13 @@ static bool stmmac_safety_feat_interrupt(struct =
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
> Does taking safety_lock here add per-IRQ overhead and cacheline false
> sharing on the datapath in single-IRQ mode?
>
> When no dedicated sfty IRQ is configured (priv->sfty_irq <=3D 0),
> stmmac_interrupt() calls stmmac_safety_feat_interrupt() on every
> RX/TX/DMA interrupt, executing a spin_lock()/spin_unlock() cycle (or
> rt_mutex acquire/release on PREEMPT_RT) around the MMIO reads.  In
> struct stmmac_priv, safety_lock sits on the same cacheline as
> read-mostly sfty_irq and state, so dirtying safety_lock on every
> interrupt causes cross-CPU cacheline bouncing with stmmac_xdp_xmit()
> and stmmac_xsk_wakeup() reading priv->state.
>
> Serializing the cold stmmac_safety_feat_configuration() transitions
> with disable_irq()/synchronize_irq(), or moving safety_lock to its own
> cacheline, would avoid the datapath regression.
>
Yes, will move safety_lock to  its own cacheline by adding
____cacheline_aligned_in_smp define.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-safety_f=
ix-v4-0-46e0555123c9@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
