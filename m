Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972209;
	b=ycGtrYwS+e94pPcW0Ff0hgcHobYg1dNf4y+XurM/t6iVfTgIkSxwknYusAL59yiHJ5CN
	 gJQ8Ws09RHYP6hacTv3Cke7nkIwieJniR1TkJULQCypRf8LNBUK5XjMI3whtXD7s0m9RV
	 U8VEhsypMHpNQFH5ZCFXt6w+FOGL5S9L19qmLccKXazSr453Y4QcwgSROjAxKG/uXtJiL
	 Fldl2FdlnTZvdhG4ey5Cybk1SZC/L5JVcg3+M8kt7akbZIz+RlFmUN1htFiO0s2wA1ifN
	 qq+F+PxJtvjKMhB/IC6ey9+7jlCJVYpJZbDwLFr5WCFz9R0ywXBQe9iP9geEmNSOVfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Szy3RVEpNjSV7sSWPnHFziZknVYz8E0+TWO+tjkQUME=;
	b=apq5k9xA/MArXLtEEsvPev+GHpDmTawBE/FOwUW4gOV4k4fkTiWjIDS0ZUpsQ4dVLtXj
	 aqFN4/vblSznh8L8VjXCq83ECcWZgrm0Yq/YqOh8Lsw7DFkigBw1ofpKWac7A3pEbT7Ob
	 w6ksdTYulaxxmxIsF51MzUuVGmxVAYjek7QfiiiXlq0qY6jOVcBXY50DyQtoah2z92AJo
	 DCy0XNKFWllfnTZ11A0oRDK2p9fNfsv8qCWBmsUm4S8Ka7LQ4RxjVOHM9vTIVa3QKSCxu
	 neXj7WWAa+F/VfPT0FjNWsawayWS7bfUvDy8NPVkLcYWbR3/uBhTzzAcEC590903Tig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TY8PN5vi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWQVRek1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD96F606A31A
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 06:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD96F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TY8PN5vi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWQVRek1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uT352421559
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 06:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Szy3RVEpNjSV7sSWPnHFziZknVYz8E0+TWO+tjkQUME=; b=TY8PN5via7mLv5Y8
	m1oVpo4SzNIIOZ1IzkXde+QxWLt/ViiHR4600GgbbSJ8C3XuTVmGFGMyKK+1K5Iq
	VqBrqhyW7xqYbGXtqAK6T8UuB5F/UXk5nbb6LNX9ubsdMMdjRvHSUoxkjWDcTCWr
	pLfyhicxAPKXXpIlchyVEq9BT3kpxS1cnv9UQuVUcAf/SlLkrF9O500RQNXq6FTV
	rhtVKRU/x2b0HHLy40etioTR3zAgjkav3/iQUY7GJ30CnAWJ8S6zz/tYYTvkvS1H
	wboHM4dHtVdwVxCGdUueumnMI0AyaWOLq3ScfPAAdGDCS04dIY/Mjo0lnoqUOG9s
	pdMiZw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw1sxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 06:56:47 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7560321e0so3506767b3.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:56:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796972207; cv=none;
        d=google.com; s=arc-20260327;
        b=fhsbxGVrYaztoc/6PpP7+VNbMxC0jqkb6IMZ+EKXQ3bQ9PhSUIhfIfRQE31A4avWOs
         gPlr0abX9wDhXPnLcGEWh7prxyvCbzsaqtXfttgNu990sNcr1pI+LDkLJLzyuVK9+x0T
         xv5rCTr5ykL7edfxM73u9KGjQpf6p0p5oysz0oeE1ks+WmDp0vlTtQdWNKb9jixwzhAh
         ywAqsfPwJbStBCQ6igF3wQr5qAHrt5NOwtwWVkLhtqomz9NHbMRTXOLNoDONBgov25Wu
         EntrYgJYU7p+0sT0MbNmj6G+fAJtIB51zAAkS43Lz8dkip45auq9x1oRgd2Oo0rOH/GZ
         G1DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Szy3RVEpNjSV7sSWPnHFziZknVYz8E0+TWO+tjkQUME=;
        fh=RM+2Na6bE2lNaxQSxwoHa1+5UCkOsyAkDWoOLXWiJfA=;
        b=MsGApcgxFlUE9F1XNciSS06AjqBqoHzRf1lA17YHPafZ6XxuEKJ/BQeoulgGWbHl7x
         5CFyvdXT7yJzWrJli47Ga+TtekhDBNENmCXEzWQ3EWLCZsvIgi7J3HqdVKR6zk6mdCns
         cRl/Rfal0jxzIJKegaXwAN1m+boQvq1joG3aw+enkwIGcOLezwRzWSaBpn2iGrQNwwbc
         ePyCYLEddDT+1Jyj+mnQS/Yt448hFXl4Ru5/qgrXKr55oPWvY1iFuRrlawe2kKLF+hQ+
         98lIVMHVBnKMIqLr+eqTi5cZUDhvg91PjxJkTA6TUuY1zxkcKrmeosNvGnl9rTLlaOb4
         nh+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796972207; x=1797577007; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Szy3RVEpNjSV7sSWPnHFziZknVYz8E0+TWO+tjkQUME=;
        b=UWQVRek1zbheP/wkADBb2epHP60F6QuEIw67BE+9GNKS44pq48QwwHPfY/y6MEbHjb
         a3OvuGR4tup99fi5YNx+KWzXMYTYV75VSIxhLTSsGivDKCRGdFUQ9wRsYvUGAo/1ZkGL
         AJFZiHvOsLONTmclM6uLE3ew7vqmGMcEUas5t0rTtiuon01d2L37g+55oP8+Vjzg9KHf
         lsi9XNi/FaWnmK1xd2RuURZvd4qDRk5eTvgVsngiro5kyTIzXLWRuacLU6NmBGu9kN1c
         SJAK2EyWbsVqo4g6sY8Z9unk/DpQptGAQzCRBPaVMO8X+ehsI9EUunAoegoihFQrh9ia
         Tqbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972207; x=1797577007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Szy3RVEpNjSV7sSWPnHFziZknVYz8E0+TWO+tjkQUME=;
        b=zjIPwqbH6fK7/V5pM+ZRI+4Vritu+0YcJo4o+SU72nVu+UZ+BPP7ThPtHx+0BVUfy4
         JulbAFWLrefZOtaWSBRrTzGyq9hnilsXGoaP0j8LlvPzEY6zyFMX2GShP4V5B5IMxGP2
         7U7ukbMor1toLmDFohTa9p5opbxU4Rj5v0nOQBGvnvhGn3svbZC4F3tRbhJeNG0KuOM5
         UMTylltUXHsbnJ7jpfGZ1IOy0kj6izRJw8jWNZEDgGfZ2gQsCvCUcE+oMNiXVXaKCnaP
         SFFdBbfHpF4SQhImS9ytHBecuBLQDv/dtbPR9qN9BmCgYpRKW7q+7pkXlmo2P0tXRxgx
         hHfA==
X-Forwarded-Encrypted: i=1; AL+hErEsdWLdh51VTJD9ifcdBkNbLluqZNP57XTbS75Z4Kj3bf4MjVtjfAHCiKfDvIejubEnFEezf0ZB/h+nR1D6eQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/SOGw4xMZHbMKfeqGDDfF/HK4ueB1yDua7Zoh7DocA1/S2mfAI
	NT3SFndyAMEXZDdX/g/nFihegBG9HEUQNNqvyDhmfdbKQw9chNV47TLDx2lmAoxToL4P0Ln4uck
	4hxS/6h6pvXAfxpffjBt3a2iQtQGFMYX93uHiV8z67YSrH2h1xBcd+bl8VQjiFico4mTxcoTpfU
	VCNr65AUVTUrPRFuqx2xpgZdZeMqFN+aIMcDslTUYZuf7E
X-Gm-Gg: AZFdTZexYVk4ezOfjKudKPGiDRIsXbv/vRwVPi3FwE9JlNE5sAhgd0yGb/9OsDfjA9M
	GptSt8JsMOCpZS68ZG3TJ374IWGEEuxrZ9UWjYsBp9QrkOokCMCpZjKD0WHbkF+Pj+qs+dTFUSK
	zW4a2PWVSMTj8NPULm7oHo9rqjsyBepMihVkQqz2+9Db8aQxOi56Uc+YqTkA==
X-Received: by 2002:a05:690e:190d:b0:67d:ba3f:a9a6 with SMTP id 956f58d0204a3-680500dccbbmr1386882d50.21.1796972206856;
        Thu, 10 Dec 2026 22:56:46 -0800 (PST)
X-Received: by 2002:a05:690e:190d:b0:67d:ba3f:a9a6 with SMTP id
 956f58d0204a3-680500dccbbmr1386859d50.21.1796972206045; Thu, 10 Dec 2026
 22:56:46 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <179695879784.3148.8256999242980064659@kernel.org>
In-Reply-To: <179695879784.3148.8256999242980064659@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:56:34 +0800
X-Gm-Features: Aa3M54ozUGLxkpC99Mu-8wjGDp0xZ0Z_vOVGrlsuSUupB1AuB2MtnRbXXtlqWNc
Message-ID: <CAPTcHHTwnerx4TLdUwja309TD_mh19QnY0pz=PXC0zVo+ygzoA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, quic_jsuraj@quicinc.com,
        fancer.lancer@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
        rostedt@goodmis.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX/a1J7vrHUY7w
 1K+T/lL37k4rZu1DfGD46M0lQMeCO6csN+T7Sf1vI9nNl9Z0ZNpI4xerlxE+Ov4ltAfkX9R0Ji0
 q2b89hQ7L3yUdFO/40tFqwsoRNCvTsdeW9vFRciISOIJxvNzgc8Z6IqnR67AFJ3TxApGuB+6Onh
 MYwiHLkVCwz0hFQxOJiw+z6nQVsmTlMd7+v+4TWrXvTjeV34a9WSpzho8Tx5AlOYFAKoDBzBbzc
 uraJVkSbflbuIQTN5vfKMGHIa8YKF/sSeQo8gDnoGWa1Of3p1OzS1suHTuYKSdcTsYJ9FHIVVl/
 6wvDTccVq/hQ07Hu2xRb6uY4YBor6ZgaU1V/MhlySdVQQH9b0vpJl8RwGB84DCVIAG+zpxKJKyD
 clKw4Ey0nmnh7XMWnqqajspCCnoz7qOpwG2r3WMYp8+JSlMiFlS1/tlSW4DrwCjIJaOqserICbv
 VfMFsTdCtwuQEwm2L5w==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b9eaf cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=IElrDhPyys9sooOGvr0A:9
 a=mtVRIHhMMM7Nhjdz:21 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: xebhAt10cveQWaoWmXG0HWe1vh_NeIoN
X-Proofpoint-GUID: xebhAt10cveQWaoWmXG0HWe1vh_NeIoN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX5A47fCayOH8F
 f/T4VUyJikB8gNaiD8Den7HQtAsHZQ3vxUBKJuOEzVwKKl3ynFW34e5YF24H9kaJXzxQy7PhLlt
 joevpIqaU76oV6SarTo3afbszWPscpc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110027

On Fri, Dec 11, 2026 at 11:13=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 14 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 10 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] Attaching or detaching an XDP program on a running interface
>   leaves the safety IRQ masked permanently.
> - [High] The ordering the commit message relies on ('disable the fault HW
>   interrupt before registering the safety IRQ and enable it back after=E2=
=80=A6
> - [Medium] stmmac_safety_feat_configuration(priv, false) passes a zeroed,
>   non-NULL struct stmmac_safety_feature_cfg through the generic=E2=80=A6
> - [Medium] The commit message says the patch only 'masks all FuSa
>   interrupt enables'.
> - [Medium] The root cause given in the commit message does not match the
>   code.
> - [Medium] In single-IRQ mode, stmmac_request_irq_single() requests
>   priv->sfty_irq with IRQF_SHARED.
> - [Medium] stmmac_safety_feat_configuration() logs at netdev_info level
>   on every call, and it is now called from stmmac_mac_link_up() and=E2=80=
=A6
> - [Medium] dwxgmac3_safety_feat_config() has two asymmetries.
> - [Medium] stmmac_mac_link_up() returns early in the 'unsupported speed'
>   default case of the speed switch (line 1189), before the new=E2=80=A6
> - [Medium] The new drain step in dwxgmac3_safety_feat_config() only reads
>   XGMAC_MAC_DPP_FSM_INT_STATUS (line 873).
> - [Medium] Data-path parity (XGMAC_DPP_DISABLE) and FSM parity/timeout
>   (PRTYEN/TMOUTEN) are now switched off in every stmmac_mac_link_down()=
=E2=80=A6
> - [Medium] net: stmmac: request_irq() auto-enables safety MSI before
>   disable_irq()
> - [Low] dwxgmac3_safety_feat_config() includes safety_cfg->epsi in the
>   all-zero test that chooses between disable-only and enable, but the=E2=
=80=A6
> - [Low] Only the common priv->sfty_irq line gets the new 'disable right
>   after request, enable at link up' handling.
>
> --
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> With this patch, calling dwxgmac3_safety_feat_config() with a non-NULL,
> zeroed safety_cfg masks the FuSa interrupt enables and drains stale
> status. The disable path is called from stmmac_hw_setup() and
> stmmac_mac_link_down(), and safety features are re-enabled from
> stmmac_mac_link_up(). The dedicated safety IRQ is also disabled right
> after request_irq() and then toggled with enable_irq()/disable_irq() on
> link up and link down.
>
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
>
> [Severity: Medium]
> Is this the complete root cause? When the IRQ fires, stmmac_safety_interr=
upt()
> is already registered. Each dwxgmac3 handler reads its status register an=
d
> writes the value back:
>
> stmmac_safety_interrupt()
>   stmmac_safety_feat_interrupt()
>     dwxgmac3_safety_feat_irq_status()
>       dwxgmac3_handle_mac_err()
>       dwxgmac3_handle_mtl_err()
>       dwxgmac3_handle_dma_err()
>
> dwxgmac3_handle_mac_err() {
>         value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>         writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>         ...
> }
>
> The handler only skips clearing when STMMAC_DOWN is set. That flag is set
> in stmmac_reset_subtask(), not on a normal ifconfig up. So a single stale
> event should be handled once.
>
> A storm needs either a source the handler cannot clear or a condition tha=
t
> keeps re-asserting, for example an FSM timeout while the link is down. Th=
e
> commit message doesn't explain either one.
>
> If a source keeps re-asserting, could re-enabling everything at link up
> (now including RXFCEIE) bring the storm back? That would move it from ope=
n
> to link up instead of fixing it.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322e..38de6ff944397 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
>
> [ ... ]
>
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
>
> [Severity: Medium]
> The commit message says this path will "mask all FuSa interrupt enables".
> These two writes also turn off the protection features themselves.
> Setting XGMAC_DPP_DISABLE disables data path parity, and clearing
> XGMAC_PRTYEN | XGMAC_TMOUTEN disables FSM parity and timeout.
>
> This block now runs on every stmmac_mac_link_down(), and from
> stmmac_hw_setup() until the first link up. Protection that used to stay o=
n
> for the whole open session is now off whenever the link is down. Is that
> policy change intended? If so, could the commit message describe it?
>
> A few other statements in the message don't seem to match the code:
>
> "when called with a zeroed safety_cfg": the mask and drain run for any
> non-NULL safety_cfg, not only a zeroed one.
>
> "Add such a call at the end of stmmac_hw_setup() before request_irq()":
> the existing mid-function enable call was replaced, and enabling moved to
> stmmac_mac_link_up().
>
> The message also doesn't mention three behaviour changes:
> XGMAC_RXFCEIE is now enabled unconditionally, the XGMAC callback now
> honours the per-field safety_cfg gating, and the safety IRQ is now
> enabled and disabled with the link state.
>
> > +
> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> [Severity: Medium]
> Should this also write the value back? The other three status registers
> here are read and written back. dwxgmac3_handle_mac_err() clears this sam=
e
> register with readl() followed by writel(value, ...).
>
> If XGMAC_MAC_DPP_FSM_INT_STATUS is write-1-to-clear, as the handler
> suggests, then the stale MAC DPP/FSM fault status (the "MAC safety IRQ"
> named in the subject) is not drained. It could assert as soon as the
> sources are unmasked at link up. Clearing PRTYEN/TMOUTEN/DPP stops new
> detections, but it doesn't clear a bit that is already latched.
>
> The code alone can't tell whether the register is read-to-clear or W1C.
>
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
> [Severity: Low]
> epsi is part of this all-zero test, but nothing below reads
> safety_cfg->epsi. A cfg with only epsi set is treated as an enable
> request. It writes 0 to MTL_ECC_CONTROL, enables RXFCEIE and DCEIE, and
> never programs anything EPSI-related.
>
> dwmac5_safety_feat_config() maps epsi to EPSI in MTL_DPP_CONTROL. Should
> the XGMAC version either program it or drop it from this check?
>
> In-tree XGMAC users pass NULL today, so there is no visible effect yet.
>
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
>
> [ ... ]
>
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
>
> [Severity: Medium]
> XGMAC_RXFCEIE is enabled here with no cfg gate, so safety_cfg->mrxee has
> no effect on it. Status bit 16 in dwxgmac3_mtl_errors[] is still:
>
>         { false, "UNKNOWN", "Unknown Error" }, /* 16 */
>
> When this source fires, dwxgmac3_log_error() logs it as "UNKNOWN: Unknown
> Error". The counter it increments is hidden by dwxgmac3_safety_feat_dump(=
)
> because valid is false. Should the table entry be updated along with the
> new enable?
>
> The asp =3D=3D 0x4 case is also asymmetric. The disable block above alway=
s
> writes XGMAC_MAC_FSM_CONTROL and XGMAC_MTL_DPP_CONTROL. The enable path
> returns before steps 6 and 7 for that configuration:
>
>         if (asp =3D=3D 0x4)
>                 return 0;
>
> With asp =3D=3D 0x4, this path clears PRTYEN/TMOUTEN and sets
> XGMAC_DPP_DISABLE in registers the original code left alone, and nothing
> restores them. Is that intended?
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73f..86e022cdf6ecc 100644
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
>
> [Severity: Medium]
> In single IRQ mode, stmmac_request_irq_single() requests sfty_irq as a
> shared line:
>
>         ret =3D request_irq(priv->sfty_irq, stmmac_safety_interrupt,
>                           IRQF_SHARED, dev->name, dev);
>
> disable_irq() changes the irq_desc depth and masks the line for every
> sharer. While this port's link is down (cable unplugged, for example),
> would other devices on the line stop getting interrupts?
>
> Sharers also change each other's depth. With two stmmac instances A and
> B, the sequence "A disable, B disable, A link up" leaves the line masked.
>
> __stmmac_release() calls phylink_stop() (link_down, then disable_irq())
> before stmmac_free_irq(). If another sharer is still registered,
> __free_irq() doesn't reset the depth. The line stays masked after close,
> and the depth goes up again on reopen.
>
> The XGMAC disable path already masks at the device level by writing 0 to
> the ECC INT_ENABLE registers. Is the line-wide disable_irq() needed?
>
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
>
> [Severity: Medium]
> Does every safety_feat_config implementation treat a zeroed, non-NULL cfg
> as "disable"? Only dwxgmac3_safety_feat_config() was updated.
> dwmac510_ops uses dwmac5_safety_feat_config(). That function only
> substitutes all_safety_feats for a NULL cfg, and then enables the
> interrupt sources unconditionally:
>
> dwmac5_safety_feat_config() {
>         ...
>         if (!safety_feat_cfg)
>                 safety_feat_cfg =3D &all_safety_feats;
>
>         /* 1. Enable Safety Features */
>         value =3D readl(ioaddr + MTL_ECC_CONTROL);
>         value |=3D MEEAO; /* MTL ECC Error Addr Status Override */
>         ...
>         value =3D readl(ioaddr + MTL_ECC_INT_ENABLE);
>         value |=3D RPCEIE; /* RX Parser Memory Correctable Error */
>         value |=3D ECEIE; /* EST Memory Correctable Error */
>         value |=3D RXCEIE; /* RX Memory Correctable Error */
>         value |=3D TXCEIE; /* TX Memory Correctable Error */
>         writel(value, ioaddr + MTL_ECC_INT_ENABLE);
>         ...
>         value |=3D TCEIE; /* TSO Memory Correctable Error */
>         ...
> }
>
> On GMAC5 cores with asp set (dwmac-intel, dwmac-mediatek, stmmac_pci),
> this seems to have three effects:
>
> - The mask and drain in stmmac_hw_setup() before request_irq() does
>   neither. It unmasks the sources instead.
>
> - Each link down logs "Disabling Safety Features", but nothing is
>   disabled in hardware.
>
> - The protections configured in plat->safety_feat_cfg (TSOEE, MRXEE,
>   MTXEE, EDPP, PRTYEN, ...) are no longer programmed in stmmac_hw_setup()=
.
>   They are applied only at the first link up, after the MAC and DMA are
>   running, and never if the link doesn't come up.
>
> > +             }
> > +     } else {
> > +             netdev_info(priv->dev, "No Safety Features support found\=
n");
>
> [Severity: Medium]
> This is now called from stmmac_mac_link_up() and stmmac_mac_link_down().
> Won't every stmmac device without ASP print "No Safety Features support
> found" at info level on each link transition?
>
> Devices with ASP will print "Enabling/Disabling Safety Features" on every
> flap. Before this patch, the message was printed once per
> stmmac_hw_setup().
>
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
>
> [Severity: Medium]
> Is this disable_irq() always matched by an enable_irq() in
> stmmac_mac_link_up()? For an unsupported speed, link_up returns early,
> before the new enable at the end of the function:
>
>         default:
>                 netdev_err(priv->dev,
>                            "unsupported speed %s on %s, leaving the MAC d=
isabled\n",
>                            phy_speed_to_str(speed), phy_modes(interface))=
;
>                 return;
>
> phylink has still recorded the link as up. The next link drop calls
> stmmac_mac_link_down(), which does a disable_irq() with no matching
> enable. Later link ups at supported speeds only bring the depth back to
> 1, so sfty_irq stays masked until close/open.
>
> phylink's capability validation should normally keep such speeds from
> resolving, so this path may not be reachable in practice.
>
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
> > +     stmmac_safety_feat_configuration(priv, true);
>
> [Severity: High]
> Is the ordering "Disable the fault HW interrupt before registering the
> safety IRQ and enable it back after link UP" actually guaranteed? In
> __stmmac_open(), phylink_start() runs before the IRQs are requested:
>
> __stmmac_open() {
>         ...
>         phylink_start(priv->phylink);
>
>         stmmac_vlan_restore(priv);
>
>         ret =3D stmmac_request_irq(dev);
>         ...
> }
>
> phylink_start() queues the resolve work, and phylink_resolve() doesn't
> take RTNL. With a fixed link, or an in-band link that is already up,
> stmmac_mac_link_up() can run before stmmac_request_irq(). It can run on
> another CPU, or preempt the opener on PREEMPT_RT:
>
> CPU1                          CPU2
> __stmmac_open()
>   phylink_start()
>                               phylink_resolve()
>                                 phylink_link_up()
>                                   stmmac_mac_link_up()
>                                     enable_irq(sfty_irq)
>                                     stmmac_safety_feat_configuration()
>   stmmac_request_irq()
>     request_irq(sfty_irq)
>     disable_irq(sfty_irq)
>
> That enable_irq() runs with no action installed, and the XGMAC FuSa
> sources are re-enabled before the handler is registered. This is the
> situation the patch is meant to prevent.
>
> request_irq() then resets the depth to 0, and the new disable_irq() raise=
s
> it to 1. The link is up and the hardware sources are enabled, but the
> safety IRQ line is masked.
>
> Each later flap does one disable and one enable, so the line stays masked
> until close/open and safety faults are lost.
>
> [Severity: Medium]
> Data path parity and FSM parity/timeout are re-enabled here, after
> stmmac_mac_set(priv, priv->ioaddr, true) has already enabled MAC TX/RX.
> stmmac_mac_link_down() turns them off before stmmac_mac_set(..., false).
> The DMA engines started in stmmac_hw_setup() keep running across link
> flaps.
>
> Before this patch, these protections were set once in stmmac_hw_setup(),
> before stmmac_mac_set() and stmmac_start_all_dma().
>
> Is it safe to change parity generation and checking while data is in the
> MTL FIFOs or the DMA pipeline? If words written without parity are later
> checked with parity, that could show up as spurious uncorrectable DPP/FSM
> errors. Those go to stmmac_global_err() and a full adapter reset on link
> transitions.
>
> Whether this is a real hazard depends on the hardware databook.
>
> >  }
>
> [ ... ]
>
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
>
> [Severity: Medium]
> The comment says the IRQ is disabled at bootup, but the request_irq()
> just above is called with flags 0 on an exclusive MSI line. Without
> IRQF_NO_AUTOEN, __setup_irq() starts the interrupt before
> request_irq() returns:
>
>         if (!(new->flags & IRQF_NO_AUTOEN) &&
>             irq_settings_can_autoenable(desc)) {
>                 irq_startup(desc, IRQ_RESEND, IRQ_START_COND);
>
> That means sfty_irq is live from inside request_irq() until the
> disable_irq() here runs. Any fault that is asserted or latched at that
> point invokes stmmac_safety_interrupt() in the window this patch is
> trying to close.
>
> That window isn't necessarily quiet:
>
> - On GMAC5 cores, dwmac5_safety_feat_config() treats the zeroed
>   disable_cfg from stmmac_hw_setup() as an enable request. It unmasks
>   RPCEIE, ECEIE, RXCEIE, TXCEIE and TCEIE without clearing any status.
>
> - On XGMAC, stmmac_hw_setup() starts the MAC and DMA after the drain.
>   XGMAC_MAC_DPP_FSM_INT_STATUS is also only read there, never written
>   back.
>
> Could sfty_irq be requested with IRQF_NO_AUTOEN in
> stmmac_request_irq_multi_msi() and enabled from stmmac_mac_link_up(),
> instead of requesting it and then calling disable_irq()? That keeps
> the line masked from the start and drops a synchronize_irq() from the
> open path.
>
> That approach doesn't carry over to stmmac_request_irq_single(), where
> sfty_irq is requested with IRQF_SHARED. request_threaded_irq() rejects
> IRQF_SHARED combined with IRQF_NO_AUTOEN. Would device-level masking
> in the safety_feat_config callbacks be enough for the single IRQ case,
> so the line-level gating isn't needed there at all?
>
> [Severity: Low]
> Only priv->sfty_irq is disabled after request and enabled at link up.
> msi->sfty_ce_irq and msi->sfty_ue_irq are requested just below with the
> same stmmac_safety_interrupt handler. Neither
> stmmac_safety_irq_configuration() nor the link callbacks touch them.
> Should all three safety lines be gated the same way?
>
> The only in-tree user of sfty_ce/ue is dwmac-intel (GMAC5), and its
> behaviour is unchanged by this patch.
>
> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
>
> [Severity: High]
> Can this leave sfty_irq masked when no link up follows
> stmmac_request_irq()? stmmac_xdp_set_prog() does a release and open on a
> running interface:
>
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0)  /* no phylink_stop() */
>   stmmac_xdp_open()
>     stmmac_request_irq()
>       stmmac_request_irq_single() or stmmac_request_irq_multi_msi()
>         request_irq(sfty_irq)
>         disable_irq(sfty_irq)
>
> phylink's link state doesn't change, so stmmac_mac_link_up() isn't called
> and the matching enable_irq() never happens. stmmac_xdp_open() also skips
> stmmac_hw_setup(). The FuSa sources enabled at the last link up stay
> enabled while the line is masked.
>
> Would safety errors then be lost, including uncorrectable ones that
> should trigger stmmac_global_err()? Each later link flap does one disable
> and one enable, so the depth doesn't return to 0 until a full close/open.
>
> This happens whenever an XDP program is attached or detached while the
> link is up, on platforms with a separate sfty_irq. The identical call in
> stmmac_request_irq_multi_msi() has the same problem.
>
> >
> >       return 0;
>
Version 1 is supressed already, version 2 is under reiview now.

Best Regards,
Hongmei Xu
