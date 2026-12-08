Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703066;
	b=Z7SLjLtBG31N8cMsQ/KzME2jyovax8fnZIxPrzMSq7R0sfefnyL17tKDsVs/mp3sRirI
	 QsXfvkXNCFrNEQ+A3PA/xJImPiq48CRU42pJVFbXvIP7nM2OjKwTpsrO99lJq7LSsprGX
	 DOuNMJvs7+EEFqVyfbrGx9zuY+xAIcUN4NZDXhzpQVpuf8oYuhpwUMhh/e6C5o7X3DRmz
	 B/Ab6i4oFh8AX7qIlta7E7eBoQBmztePP1xysNmqjHe0FHysGmHj3Sz0yMXOgiOFdJe0F
	 nYfwzmhRwwfh6Uqf+0AraSWSEBzyC/Bdi5N/BeJyYLoYrYn3+9JpDjsp4q0G0z9WPQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
	b=YAZXBMVo7Z9wcz6f3RLYYuWvf4gP4KmMbaif7LHpRcFjU6POQRZnSYyYXp1smmIHEGpQ
	 4Kh7jDsXMXwiF5Mdk597+zVhk8zRgNMpPmanEQmCjJ8AYs3uS4Ox5VHjGsty+BSOVT78B
	 VtbtAAK792HHqPhxLXzugi5WkoVfcoes5BJaLS0jCTMfSwvW0r07Saux4gfgriHQeCUAd
	 e6lgcDnF+WD7/JoTlSERmYqInEyUBl+3mns/f5jH3JAtUAHm73hn1NvL8pdgMG6RvXqdK
	 0u/RZQdpv4WtiLKcF+Wu0A9xnP0I/W7290AJj41foNmyfTO94VaHey5Q7ko3aysPZqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d5PG3/mc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC954606A32D
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 04:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC954606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5PG3/mc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQat1685004
	for <linux-rt-devel@lists.linux.dev>; Tue, 8 Dec 2026 04:11:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=; b=LzW8YqOEEHYASRbK
	uX3hG0hbOBXL3fPtDHw3vqVVGTRiSVEQoKWGF47b9tPK7CUmS5Kd9oSwD1hNIdl3
	FXJJlku/2FeA4Dl3h7xY7yvFcfQQw6hsxhm9WYUdfGkgVdI647cmEKXSP4Tk1leZ
	bl1/j6MSoFuFfT9faU2l6xfOypQsrvWdkFdupEjVJt0jPW2A02o4GgivzkOCw7Kf
	nsAY8WufTTg1IwUgJAju7Z+0tD6017FAI2l7GMJJgLqSRqBY1X+tvYR8c2LAXXBu
	U03hYzF0onXjclztYpf0IcADahdhnrrf/+erans6ScbZg2GreDFmz44SoTqHeG1G
	pKBbaA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt46cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 04:11:04 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b155f4eb8eso55042627b3.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 20:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703064; cv=none;
        d=google.com; s=arc-20260327;
        b=rPl4Mrrb4N/oX8rMuIjGNCSx72Yn1GmLFWh9xjfzabs3ntW1r3Nk6VQ9zDP0YYeWjH
         JouqR1H61Zc4te3xAAzkIpH1z2TvQPfXyMajz5/KtLr1UD86mxLjw8xoCdwVOR9+QdFq
         4SfWUendnceEhbTyb4Tyj73MYV5XuXfVrgqCABpeMf2kzYhsJJhj2hLwy+TrtEDp4QNL
         Xbr/VBl0peFgwAXeLcnyxmm1B1P4ae7EwqNjAAlRdCG2sqqyXrDvNtCvZk4LCZa8yWvn
         VAlMi9UIXEF0+jbfFWWcaNda5dtAlYXPOqpzkN1a2vVJh7G9BGlbuQ9VmTcv7zKE0xuR
         sxRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        fh=ZAx0uLdgxTLKDMxScQVRgIa8PdQE1dmW4/gYImockmk=;
        b=FB/+bBlaN90gwFd+cG7F0rzbfO8kTUIfw/DPjs8FGtx5cf8o0idTfzNhSL4vl5QLoh
         tb+ewlkevg+lwUsNrCkgXFx90hAFK24GF5oyJk2vL4n7qcmrZ3jZCDMFJ5AZCMwYisU5
         wQ9X+IvadzSrRGEzwIwXlkahAPB/tLtuTPlqO+pS/acluHiiQeQQXJ1bdZA+0deJay92
         thZc4qbeO31rEDBVBlvTU3qCYUFR9+7QnG2g2hU/LCkGAeerzH9IVmMV+RjJqSevI6fK
         vPAMRUh1W+62v99CNmiIpu2smcRWjaQrfWiv0elpocUplFjrIUuYALbZkwZGTIYSa7E/
         WOug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703064; x=1797307864; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=d5PG3/mc0dBneyDwdYV2ZeQ/slKT34jGC1ur8CkTN8HlR8+f9rJsHYST5NL39JClAU
         /6qGwfX3LvPQct4THwtxc3cqsERARvLfXPdooXuzo/h2b9Um1h7GQ9gtzaC+LoxfYydF
         iYKrPNeGfgd7HYJtrXgzKM0BnMSB5BR76gPmBIhPHSWeTGFODBxE7v0sL+4mD0R++sXf
         YKJy0XgyGFre13NA3fvMJrkw1P+x9jbIaDYGB6V4BBzlrEveEbdUG5qXmvdh4iJp8QG5
         RWSSQ5A8MGWLktfy/6ZMiYIir/Fi6vuoexuoiVnz/HXFBMH6iG546M/nsbGSWgDg/Y1G
         JPGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703064; x=1797307864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=E6IinCcGN2rMNAo3w5wbeAm7Z3J845rVxfEGQmmPgmdM++kJICVPWzxLcX1eGmDWWi
         n2j80zfik1Nh6upjAOjphGN8defZV9ZOhNXLEpxptUGf5r8FT1Xn02Bn+fe8OFJVfVRa
         WAPetPil32OO87BElqT79Ol8HqtOa3bvefmiZFkNEbXSeflipN1bzWke0c7byXgXXtdR
         C2RoU563ecAhQpU90yaTVILfH45nW99qZGvRGKSQSLhIBurPgK0m3t8PKHth9/wXazkC
         YWZ0go3V4rrJcyFk+DFoT+1pCAiy1fjee8kszNXYltqIvV1cuSqMhfodGIziywUKfT6W
         ShAA==
X-Forwarded-Encrypted: i=1; AL+hErEbmuPArRF0DR3lcEI/gam5Q+kg9hgPbmot1ptKpH+K1LrRErylXX2iDJL3sKCV/y6Yv3ScckmuFAW2vPpaGQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+1/SRH1IlbpT162psTcQUb++3W3cf4CyEsb7jrZptzkTk4P3p
	B35OLObUPvtsD9aFykrz8tcXk+nKnipoP3dyySgGoHB4nYDpRtSAac4VbbaXrK8CQGqXD7FEgmr
	FjGI3zOsiwF7uuOZjyjrRP4aJufTYleuA1DkDiLsUPkDHi4CUZbDzKkQBECIrzsnoSIG3oKguey
	n98iVkMVMUFhtHteAt6AcCuMkkxFL1e7o9qtpIfjEYpDHY
X-Gm-Gg: AZFdTZfo10z9p0B0yrvVFEgJp70B3TAesySUqSjHKO01Cxv5+FV6OtTbNICjBYJjUh9
	a4JXbjtCX4dXT3jHC939dH8B7MYsWVuribT2xylZaIJBJKbFN4/rjKIQSowr9EqrT8U+TC/YUx/
	D4d6sIHp+2jAW4wqPeRYZNAEfZVuCPjNnopzgzwqD8sPyjkG+sz+zrDYHT6w==
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67f7949c843mr5140052d50.150.1796703063858;
        Mon, 07 Dec 2026 20:11:03 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-67f7949c843mr5140023d50.150.1796703063313; Mon, 07 Dec 2026
 20:11:03 -0800 (PST)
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
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <axbD9gec_j6knHb_@lore-desk>
In-Reply-To: <axbD9gec_j6knHb_@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:10:51 +0800
X-Gm-Features: Aa3M54oyOQJDyHXbshPF9Wdmc_ud-3ipAzXqR019CAb6g7YEXxNT5xN06gA5R6w
Message-ID: <CAPTcHHTfjiNx=x-Hn5hXbXFW=zuxSO7MFWvL43EtKfds-F5Jgg@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfXxeeJvYyGVCZB
 vXt1/8r2dVBpB2YmztEBixO3P4lW+53bGS5R6i1/UhjA8rBU45wJJW5HFHxXxDK6eVsF5K5+cRJ
 mKmbc1GQajg40DsbBO4NThz+peO2Rms=
X-Proofpoint-GUID: KYwZcUpxMI_rOPM3cVywKEYpDhz1rW92
X-Proofpoint-ORIG-GUID: KYwZcUpxMI_rOPM3cVywKEYpDhz1rW92
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfXw0ufzD2Ofx1t
 7TUaPeHIMjxdXxk2e8kzOvezw7nOXcw35JH1dNl6EHShtd94nbZUY78l/ipgcPIelaXVkydd9FK
 3JrbUK3LaiyRaVRqvPvfE32ssgVJCz6CcRjKqXR4SULiwsX21+1Vi7JXMN0mshHMVzuL7i80pux
 mhu0JZZNsePLf/SNFVOCEOGQARvulRfsr2PXhLJWM6VQY9V7P/2vBz8Oophx5ZOs2+BiHPWSEEx
 7lX189+mahbILE5fvl9r9KQ95u4HzAvJ80+q6hKHcm7lx6fMSlNk0ovpwuHJAllX/e8yZ0d99Md
 mb7+nK62GjAbpRFA8Z+fd8muQgQJITaTDxEgfadc/mXfBLoV6b6cBWPvXLl1t2YNsSeNY61nCvR
 iL2m8DM6B7+EXUJQ0LmgycW+LTkMLfvomKaFkjRqhcNZ6zpA2yExCBrnDUvbxc7dYBKn5cTJV9S
 1QQI1PO1gvljwSng7mQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b178358 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=YAqFtbywuRMMUFZUByIA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080016

On Mon, Dec 7, 2026 at 10:34=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
> > enables and drain stale status registers when called with a zeroed
> > safety_cfg. Add such a call at the end of stmmac_hw_setup() before
> > request_irq(). When called with NULL (existing call in
> > stmmac_safety_feat_configuration() after request_irq), skip
> > disable/drain and re-enable all features directly.
> >
> > Rework stmmac_safety_feat_configuration() to support both HW fault
> > interrupt enable and disable. Disable the fault HW interrupt before
> > registering the safety IRQ and enable it back after link UP.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++=
++++----
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
> >  3 files changed, 115 insertions(+), 28 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b..b9c185c3bbbf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -278,6 +278,7 @@
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322..38de6ff94439 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> > +     /* all_safety_feats is used when safety_cfg is NULL (enable every=
thing) */
> > +     struct stmmac_safety_feature_cfg all_safety_feats =3D {
> > +             .tsoee =3D 1,
> > +             .mrxpee =3D 1,
> > +             .mestee =3D 1,
> > +             .mrxee =3D 1,
> > +             .mtxee =3D 1,
> > +             .epsi =3D 1,
> > +             .edpp =3D 1,
> > +             .prtyen =3D 1,
> > +             .tmouten =3D 1,
> > +     };
> >       u32 value;
> >
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     /* 1. Enable Safety Features */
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
> > +
> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> in dwxgmac3_handle_mac_err(), in order to clear XGMAC_MAC_DPP_FSM_INT_STA=
TUS,
> we do read() and then write the reg. Is it necessary even here?
>
For Nord, no need to write, MAC_DPP_FSM_INT_STATUS is Clear on Read.
But actually this is determined by MAC_CSR_SW_CTRL:RCWE(Register Clear
on Write 1 Enable)
RCWE is 0 for Nord. I think the more proper way is to check the RCWE
and do the clear accordingly rather than blindly choose one regardless
of the RCWE, how do you think?

> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp &&
> > +                 !safety_cfg->epsi)
> > +                     return 0;
>
> should we add this kind of check even for GMAC4/DWMAC5?
I think it is fine to add, but not mandotary, because in
GMAC4/DWMAC5(dwmac5_safety_feat_config), in case of the  input
parameter safety_feat_cfg is not NULL, it will check each config and
set the enabled ones only to the safety control related registers:
MTL_ECC_CONTROL
MAC_FSM_CONTROL
MTL_DPP_CONTROL

The benefit of adding this kind of check is you can return early if
you pass non-empty safety_feat_cfg but without set any error check
config intentially.
As this fix is just for XGMAC, I prefer not to touch GMAC4/DWMAC5 logic.

>
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> > +
> > +     /* 3. Enable ECC control */
> >       writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> >
> > -     /* 2. Enable MTL Safety Interrupts */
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
> >
> >       /* 0x4: Only ECC Protection for External Memory feature is
> > @@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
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
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 7. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > -     /* already enabled by default, explicit enable it again */
> > -     value &=3D ~XGMAC_DPP_DISABLE;
> > +     if (safety_cfg->edpp)
> > +             value &=3D ~XGMAC_DPP_DISABLE;
> >       writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> >
> >       return 0;
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73..86e022cdf6ec 100644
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
> > +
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
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_irq_configuration(priv, true);
>
> I guess this can run concurrently (without RTNL) with __stmmac_open() and=
 we can call
> enable_irq() before running request_irq(). Agree?
>
> Regards,
> Lorenzo
Actually this race also reported by patchwise, just from code point of
view, if mac_link_up is been called before stmmac_open firstly called,
enable before request will happen, but from actually ethernet boot
sequence, this is not possible, the mac_link_up can only be fired
after phylink_start, the first phylink_start is called in stmmac_open
after request_irq. So enable_irq() in mac_link_up() can't race with
request_irq().

Best Regards,
Hongmei Xu

>
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
> >
> >  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> > @@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmm=
ac_priv *priv)
> >               stmmac_mac_config_rss(priv);
> >  }
> >
> > -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> > -{
> > -     if (priv->dma_cap.asp) {
> > -             netdev_info(priv->dev, "Enabling Safety Features\n");
> > -             stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_c=
ap.asp,
> > -                                       priv->plat->safety_feat_cfg);
> > -     } else {
> > -             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > -     }
> > -}
> > -
> >  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based schedulin=
g for
> >   * channels on which the TSO feature is enabled." If we have a skb for=
 a
> >   * channel which has TBS enabled, fall back to software GSO.
> > @@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *de=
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
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (!ret) {
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       /* Request the Safety Feature Correctible Error line in
> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       return 0;
> >
> > --
> > 2.34.1
> >
> >
