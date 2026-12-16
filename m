Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418015;
	b=wUWYaqddksoQ5bX60ziDgDngJeFYE+FUJd8dk9hCWmrhlN3TSbJoLWYXTcLOwLuVecFw
	 +4r2t2kJZy8FdMQApzS4HR33cwi6rzKVO7VQovdCflP10YeW6VvZYybWJVV/83k+kgZL0
	 fxKqIHzvu90IPbWnfqsxsMtxGRHQH8iS3fsm/lVz/qehIW8dXfHYRoXcbkJzZIAgJUb5G
	 dy0q4//CIUJAOwHGqctPyCeanWQRv06FRVu2BMzkbzcXvO3Vo4FfQUbsIr7Nn8sVldaR+
	 MAoMIGs3y/+KR1lZ5kMLeMmUNkDQseqEb+dIAvPUxyost7eTbIvHbvFLx3SYJKgcoLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
	b=hj0A9lecY4evSmCgccMde+U3Sk95MnDamSy8XKMeGTZ9h/o4hrzA05VdO4TEiaJk5k2K
	 LvMMr4wtopcVhKS1ZEDGwQDPQE0F2p87aO6dTgQXYyJAygrZ7NBaY7E6fWNNek/aHqtF0
	 Y/mbxMZ9mQoYlDEzZn45v04f16mvXwzV9zHscc6QpJL1cO42kQgiLdTtBE/X/xgMOSVmc
	 R+B16RTvVnMB6q2dufecPK8mG8OLDkHAeu7YuV67pIbq0RvImQKnv/aIDwpNGfVFGw6xZ
	 6DmKHTq1gwQwwDNJTkQ0pSxqxqZRaLmnE3ifMcbuuOFwdufv8BocuDGwGCqD4w6xukQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+8B5MMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A91606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+8B5MMs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7t93805165
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=; b=JBzz3peeVxBSmT63
	YxaHDqCatCHEPJCM2aOiJ2y7UacZh01OuGkUej27DAajLSuCTwKXYzbIhrMYOWJe
	YgqhQbiL1/0nZAsEgQj4+92bYS4eIjwxiM3QCl/gK3LQAd/q09b6Dn3PPL4bEPAi
	HPU+2Lu4CVdBRCRAW3PaXdlw5pjfhEjWLoHmVb6i3IjT/cAJ8cVOrgmX4O5CCdYW
	QtWXRsTeEEOSAZ+MfPbBy8kL7Qn+TYCqq+a6oAQ6T3uTsgawCaHZR0whOZI12gxp
	OgMLzqAFnUOKVlJxPT9nGJ9rNQva0ZWLE1rxkeSt/zDqOqV8ZmbPq7rn+x5YZ07d
	wCzItw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs26yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:46:53 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0f1c06332so29542077b3.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 02:46:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418013; cv=none;
        d=google.com; s=arc-20260327;
        b=smj2vLrS3IUfwCcbvcUMYuGgTjVACdZoR2fPLuW+cG+pjcxRJeyMBA4GzHkifFIvJP
         5Qjo/y/nWl55w6kzZK+HJe6+WeItas9KIzE3gQl0FBcwBmRa+Y3aRzJQ+yXVJ/Ceubsp
         7JOKVOklcwfWWDHrQeSVzsZmgXzSSy6MaV6WJzucN0sRaEXSX7d6inYdzbE7izHB/1Ky
         XK8ogldN5K30LAFK5ioRN+Ow7GvPRfkf46ujuYCwQz8W+XmaoFE1HKg/tPi03+UQk1lD
         ZCpvu40vubpCOFzCn2eIud+1f9/A3GmEIJNN9Wqe9Dp/oiSzPid/PdZFTBv965gHlJXj
         OmNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        fh=OlTfyazjTAwgRw7+TDjPn1rdmZd+GoGKjaBsiZcB7Qs=;
        b=bmnEY/lSFVqGgKkEaWfpMWXcQokEGQvIGvL5/ySRRYdH55tV90F1ou48XZfJiFuxD3
         Rr5uVb3prk7Esey30MiP5y7v3pJjr+31G4OJzDoxk3KUmjJKttbUooqwrq9nVgbhsI9D
         ebethlDPja/5YNESYRZ/s1MfBHLY0ZxqV2uWe8KHySQY8Je/g9Qv7wFDQfzPIp79vVLe
         rHGn4LHZnri8PZTOO2Lsy6Aa5plQDqAAQNqo7gTEnZsMwXd8ATE4foe6JY9sSKXatG8r
         Uq2jJtzYye8Tqu1ma2OO7DhNuvraQ/UNn4j8gWCur/0o7VtZGbTRYjbAf/vnHOlTAIIz
         NcPg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418013; x=1798022813; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=W+8B5MMsYwj165wcMELd502hzMMZil/fCfHtVs3h9Qx+rFNbS3W79aEXsYirG/Rz28
         EFa6xlqNdxPf58x0QQvjVK9yxb5DN+aY6uk39txnRdmtalZDfgk+1FNrQoZAlimwncC7
         +6H0muI0dtuH7xevrPj1PeZHNQurMG0fU3q1X20UjpB0z1S6T3CGRaRK45A8C5QMVonL
         A1YrRarVCQgZmJuMzBaS8rY/SColf79huAzcebcLnNzt4hpev9z6S2a3yIbbMLzum47J
         Hh+zUubvf+6BfxEt8fOfHS9/zlnsBv2anPR2ChLPrKq0Hz/bVMmR7WLcsRF0PjLuToq5
         XTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418013; x=1798022813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=0PnEhY/c4+MerwCS1HUMHwJDSnmVZAt4ONFptN07RgHuKz8Wo7TFtDcvsjqotrL7pC
         35lREM4eFNeJlHc2EgYSjZk34Gbx76TfiPQIDOlm86Kf2mGr5vFqWC8tX2Gv/LyP0x0f
         ZBlqmVFERyuUdcoWJMt3EaV0B3G4Wmnd/JDoBPiK01W323TlpsPU+0rFhsPfrdqwj8FW
         P5B5GqQ9AkZnjT1JpFJqWzR2CFyDcA2oMuphjeH4qZx72E/8dFh/FPo7YCLfCKVeqPoc
         EVSwhh8lNt1c1cVZHtUdxIKycrZ+HcjVgkDzvCZ1yNB+JtLBVrVHTK3rGyCnIkNbnJBl
         eqYA==
X-Forwarded-Encrypted: i=1; AL+hErEV/9SF1EPM8HoDrx6nww/5MlOqsAAMndXxY4Oqe9ERSeYMABJ3QPs/wXro8neOHaX9plmCxAem3wP9DjSgKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXrTP/IwSvxVMDEtA4WPjdPwZ8PbAy2LVO7QEPgjZNXDo5Fn5A
	PbZNEVOnc0B5PcUIl3GPcRr/dAcfNypef7p0BNyANwx1/cpT5gooxHzsy7BrLVbG9B4VBYWEOEi
	zsjn06cHwM8wQ/NbIJfdB64dj60zfS0R9A73Kz82ZuOmQVOw03ZsnGldaWiPZF6LyYooZjdDz3+
	4259PvaaGP8drGYJU14gvlKGSlNABQQ7m77zR712gPEAoH
X-Gm-Gg: AZFdTZcug/8OyAOz0vpM7Zy6k/MXfKZvxMcvZAOwITUf6gCzzJXPivJiYIwfwHt4/zd
	JzPj2nK0d9kf4UoXLxktYLxAslcGa2KgUL57BGs/H1nGN2iAilcW2bnjXG5Lus3Ids9SM8u4VBd
	rVE4gnuWnu2W+vESXIs/8FPPjjn7klsrO0xHf1/tlMZf61uhnW05+dxltCeXID4X+VusQX
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id 00721157ae682-8b7c137081amr5361797b3.58.1797418013154;
        Wed, 16 Dec 2026 02:46:53 -0800 (PST)
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id
 00721157ae682-8b7c137081amr5361667b3.58.1797418012759; Wed, 16 Dec 2026
 02:46:52 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com> <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
In-Reply-To: <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:46:40 +0800
X-Gm-Features: Aa3M54rcp8RYeFU01JZAhR15i8PLiKoBO3WbGDl9g3KB6l6gvfH04D_zSzUpsvw
Message-ID: <CAPTcHHS8=+qfho+B++x8Y-kh=bPeT9c_4Yta_Lp=vVjhssYjeg@mail.gmail.com>
Subject: Re: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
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
        Russell King <linux@armlinux.org.uk>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b226c1d cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=SXL7rjNRmSH-GGjPDFMA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: skk9ApdQaXBunkryZsxqZHSdJxVEu-fQ
X-Proofpoint-GUID: skk9ApdQaXBunkryZsxqZHSdJxVEu-fQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX2e1q4dEcxNg5
 DboUGB+WXgBMngS72VCUwU8U25lOcEWvDocxL2abOVF2P9AQv9b6TGrCRlXt4/TAi3qxuRcMbu0
 fIda8dxXY0I9Y25CeEdPW+URTaLsFsY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX5fVejLKVFlAi
 C9GrRKUb8JjhWz+aJnEa9B9/Dz0Nn9MKudWIr5cErLkC20AmXdwVJu0a1HjDcTifx7RuETpQGOo
 xO3/8b2XQ3AOq9fcvP6pR70txXWITPqlv9Mc+vwgQF8Q+zIXpLHuvtu5BBz2vULkSqmVzgiCcGH
 kSEuGHNghVjow74rz1Y8p4bfxntBdWZprKgPT5M+ty3+mB+L1XdcZEsZWoBcEOS6eAHlBuYY1T9
 tSGhPUSb5VvzNPKKGazTCGgEINQZGRHpO31V3o0F7qxbL3peeKNEqLcakRg8cnOfnT6Y3IIJlvG
 N4ff7DDB2wRPD65Y+FbFGzj+GZtxnyEUnIVFnM/nfMHg9Rwsz8SngGZ4v3boPclWA9R7ufGGtwQ
 MmcU6kZCLX8F9oCQQ+KCLcTIg4eihEEXUWEXdERNBWQ/FXIH7SqFs9gPF6LgHDa8EQlLIBNu+uV
 oW8PjlWYhlrZexXuhaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042

On Wed, Dec 16, 2026 at 4:24=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Wed, Dec 16, 2026 at 02:38:12PM +0800, Hongmei Xu wrote:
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
> >
> > Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback d=
uring DMA reset on sa8775p-ride-r3")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
>
> I've given my R-b under v4[1]. Please carry over the tags even when
> using b4.
>
> Bart

Thanks Bartoz, I saw it, I was thinking the b4 would cover the tag
automatially when I sent new version, but it didn't.
I will add the tag in v6.

Best Regards,
Hongmei Xu
>
> [1] https://lore.kernel.org/all/cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5f=
p7rgyldyn@wss2madr4xrd/
