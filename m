Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703757;
	b=oeAI5Yv8cW6lX7V58lD1qYD7bGbts9kvXAmCBdn/7SkEwCJ9krFGIV+utwC2TdqnhAkE
	 P35dLOGPBG9C2bmNqDYN6Zvc8ZoFBZbfLqRhtrTeARS7Pd/+LAuIkF4pl01ddVaQgdW7B
	 Cl1OmXfLjUnTTicK9i8vHtbm1EcKcVNzcAQuaJ9N8vHPZ0B3JVP0Req9TFPZL7pP6TMxJ
	 sS9U9NvEvpkqQGjvhqCgyA5TEyRkKJkhDHjfIDp9OztaHz20HAdiFwNj+lTb0fqVv6Ewv
	 0Gt1ZDtTwZJVdu34jXEFbqXqzEKnMmvRtgQbyoB6OZU4JspLwY048jqhJdVvbCs31tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
	b=EOd7quEVOyvy1vTHrqklCoJk1BARrxs38n+DzXp1+MYEjN7d9cB1YPOrgK89o9XoSZ3Z
	 jCyUTlfUfq+skdrmV7YDKa8vifbCKBmE2RvdaokERE1GqpUx0hxnlkRJEzk+yjzbwBNg1
	 MZ0d9W0IoFKXz7NNdlgZZWGzTy9qFBBtTndU3ycYx1NJRJXp4nHYGILAB8eW+uVA12yu2
	 Xs0VNdxEnWyVfzW4UJOp42y+mKPsjlBSMIqYEiCkwSYNaa5QUI8uj1lQ7Ikcdeb6fhTq1
	 v0q61sLatBNeUfhHzskwxJcKnUCYfNjb8XrpFpbhoEmYGGpDLZv9h+R9NbjxFlVhPkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7SNZobQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91547606A32F
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 04:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91547606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7SNZobQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLXw4098356
	for <linux-rt-devel@lists.linux.dev>; Tue, 8 Dec 2026 04:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=; b=bcGWqEqh7ldK91FJ
	nWeerhN2mjisnuQKzWyE+P9mN7hWTxrWwiq4OLAsr37erH8fyAZ1rDQ+OetrmGW8
	DPWhvoeTATk7u66DoVF0ba9cON8Y69b0cciDmCosZ62O+XXBMA5a4IEc+E3WUt+L
	E4QMftXEzsFN7Ds0dnRBpYwLcCfMWtPNjhwpygVxU0mHlJuugSiQuwQDvERBdzZE
	OfzEelamdZHH1o16DA5EMLnuRJeGPiQDzfG1uDPSolnbenesoc05mEFoKOMv5O/e
	eNul3W7PYEuSRg7/Yw5f0KB6xsZluIzcfddbolb34461zrtg0q2cgzb1bLsm7GKq
	4tn9tg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh5g9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 04:22:35 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67906c453b8so1075209d50.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 20:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703755; cv=none;
        d=google.com; s=arc-20260327;
        b=L/gH8vE3rDXtX4y8DqfRlFyiXepb+UiIRfPYZnF77N6uZGdtw773kIDxRwgW0H32mp
         NGG+GKkgqmb3G0WraEouragDfn9gc7ri9b1kr/YuOULis8QA0gJ54Iiz2nLSGTN80bRG
         FkHDGBYIeXychEtMgODpsgHEMB1Vguk5sdVTa2rSJ5cT13P7j9CHVzjgwIZ76PAxKQKL
         1hG8y6pokxypcqlq6DOWbPe/kmTa9VOTg3W/NWZrP/Pu/Ogm+5TcmCUxlMDsdFOle/SV
         3wZjmy9QnJ+RwkkHrBcoG7nKFmCxWp1bB2ZQKI3WmVhjuZILhwAs+vibJJImJHNVI4tT
         GgMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        fh=kZ0i0co28afzjGPJB95iWwly8P93+MOobYIS23TceH4=;
        b=pbH10LUPAkXKpYlONLRnKemMQuVcKAfj1z9ZxAFz8EcV0VYJDqKO6PmSFBZsbbz/EE
         qoTMxMngUpy7EyG0/i6XbkPvVcPJ88zLpj8SU56a1YNUgLfStjh1ZXXei1I48PsarOlW
         6soJuVHzFyPB9CfZgSyzjPqEZSWMfYd5zVjGuhX2c2ajwH2fptVdt8bTzMbPfOOuceNB
         kC6lvjbPF169Intj4HPUGMuu/q930MJw3sJ+q0bnvNksF7S4VyTFmIc/Amvdm/Z/7mCy
         uO/QWXFDKnrotAWhqFJQ+0fYk3F4P3eFCBq49WKM+qElAst8QDStTHAMia7D6bomi3nT
         Rmrg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703755; x=1797308555; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=h7SNZobQ038z5jglMBhv4A+SIP6kvAzbX6uOpimDUAgKrQEQ4l8Ar52EKcIGAeodeu
         5q1n5dDjc8QGyMmUhm3Gl+sscvHQ69iAG+ZQCO+lgyjj1VMKz9JCZUi77Bhg8YP8CKL9
         px+cWCWak3syZnYcMop7WWVpVOywdMMsvn+YFFyXKqSHW4rga7C8g9XauZK+8lUnWQ30
         JTKPbcKUlSdWun873dm47rSegFzRx11EHPCRU3kw7HOWdRNmDUci0BCVyuh4fECEoOBa
         j3eU/RdF4u/y+ubDJB9sBp5ApD3X8F5mYQEuIE/dTUURloDHo3tiVOQ/lBhGNIFKmOAz
         w/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703755; x=1797308555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=ZRhv0q/kug1kv4UKB2Sp0Oio7unZXlGFFDEoh+B1uIvr7uYdiwWQvEWNfM6ivft8A2
         KAuRmUfF5shWnO2UEfyUYPLKF0vlHxi2LzguQ60St4SAR/e+JX1i1Be3ScIwRMncjTue
         MlHfNxXSmW46fIG9jpvrP8elzulS0hgRW/0fd/tRhoA0UJvPPzhq5r0w8UOhgXvikmkJ
         yC4YEMd7AQu4CQBidpTwX1yiFIhz0c7EDSqfwmmc76MaUtVOVw7grybOl9SrmufQKAc+
         wxTJDCr1OrqVCZW9+gJV5ni94hB//FX9b7cn5dd21uS3i2F9WhBcsohM20PAFKIs/bEN
         NfTA==
X-Forwarded-Encrypted: i=1; AL+hErGO75sP2otBeiKhcBMGSnZtDxyoEsVFFADe7aMehB+4o06YeaFAs3G6VVUmOw/NsMZampe0RtpL9zbN2Dl6pA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdh/1xr6ZjwuqPoWulOvbsb32G5ky1TvDkQPz99QXTnWYlIpZo
	6i3c+1w6LLuSYv5SYbjXUDnexR/H8yKDSP2rZp547EOrYEgwukhCmlXBaUZnfTtH3YD8FnrngBP
	Xd+aFtTSdUbGgX4XykbxnX2PSn37KMTPQWDQp/Hfrvq3Q+FDNa5H2889NmWQ9ZAUc7fKtPLtS69
	U5XHMD3qTzIu8g51qj+h4tWDZybl+CAEPPctcaE3w503B9
X-Gm-Gg: AZFdTZcRM/RiU3/y9t5J58y8nsRiM82XT0pbxepDFYtabKyl3iu6xecCkr0KsHME8b0
	bekiVYd0NaSEVPoWATMVa3ht92/f/lR3y3COt9YN+zkg2av13wt8X04FvidxJqPoet7TsPJNbTb
	Olyyh7ht7iuh8gAG+UiTxcT4cYTb5zZ0oN2lz/RF+uJK8ApqpCT/yvabFxmA==
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id 956f58d0204a3-6801839954cmr1014628d50.24.1796703754787;
        Mon, 07 Dec 2026 20:22:34 -0800 (PST)
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id
 956f58d0204a3-6801839954cmr1014596d50.24.1796703754334; Mon, 07 Dec 2026
 20:22:34 -0800 (PST)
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
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axa8vGuT8jK6PY9o@lore-desk>
In-Reply-To: <axa8vGuT8jK6PY9o@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:22:22 +0800
X-Gm-Features: Aa3M54qMqRd-aODn7MyfFqPeMtMmBS_MmjlRU0OHCfTC5FlproyVnr-a8P6Z9sU
Message-ID: <CAPTcHHTTgTfh-rMZD0CUaiUmYJGyDaEb+NrC6n--WoYPb2qw5A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: _Dxpm2GxNctsN-GyXi5a8OHsss_frQu3
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17860b cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfX3bI8PFmocKnK
 pRqn8DDyLym2ic0unkwU2vXqReYFMKYbIAw2t30y3vvIcBJCA7ahWaYmKAZeUfh8JO5NkZ1MAgi
 S4ZbIeIgYaJVKmUUbnkbfhbZ1jBpvtE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfX+HU58sEmzJGn
 cHOLGKftSuTat1N+41L4tysIx6Ujhq9GcZV1yM0lxT5sK3oK7mkE5yD6eUNdlkj6kF8PWZqpO4U
 Y30oxEPgaFF0b19QEfqc/ZUd76iPGutI3FX3pr5HwBPebzcJvHKODlYoouLExsyfPUZN2urnSUd
 zfu+WfMhPCu80sRmUqRbb5Xj9XtLB1t0w2b9ZLANNpcwmDBvh2/9tyk9UAR5CvQgpHFuEVuwCKm
 20XumiRn91grgsLLRZOCR3A667EEKBjRPumnIlCjuz5t/IzpEBCWRBnpH2HnmF3Mrw5l3F/O1s9
 wCg8K098ch4Pax/ZLyLK8lwXKzZ9zBn7H+/O9LrSVqNorTSD+tp1xIdvj+HZf54CdNo6o5qhecq
 1X2SCVYsyHs0HuGe6lDxUcEK1BLvOeMIKvpfxduPHCI3QUEBW2Ik83hqNHHMh80mVALf0lpq628
 oJJ6JSjj112hKTkYxoQ==
X-Proofpoint-ORIG-GUID: _Dxpm2GxNctsN-GyXi5a8OHsss_frQu3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080017

On Mon, Dec 7, 2026 at 10:03=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++=
++++++++
> >  1 file changed, 21 insertions(+)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7..e1c8451d5371 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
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
>
> should we disable sgmii_loopback at the end of this routine?
> qcom_ethqos_set_sgmii_loopback() is disabled just in ethqos_mac_finish_se=
rdes()
> but any failure between fix_soc_reset() and mac_finish() leaves it enable=
d.
>
Agree, it becomes a pair, enable/disable.

> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
>
> I think it is always true, core_type is set to DWMAC_CORE_GMAC4 few lines
> above, right?
>
> Regards,
> Lorenzo
I also see and considered this, currently in upstream code the
plat_dat->core_type is fixed to DWMAC_CORE_GMAC4, but later we have
huge changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type will be set based on the configuration in
stmmac_hw.
This is why I added the check here. If you think this is a concern, I
can remove this check as of now, leave it to the later patch for XGMAC
changes.

Best Regards,
Hongmei Xu

>
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
> >
> > --
> > 2.34.1
> >
> >
