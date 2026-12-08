Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715972;
	b=Nw0lXmt2olhL5w+92SuebuxSg+g/sMDVMz8ZQWO0JZiY3YJ5yvPu/g/ha5k+WUCdDGbU
	 UtkGWHP9iyd+1Bofbhdw35hwH4vJ5UY+7RB0lr0vgTNWPMk1d2OhKed9AiAXG30sbYjGN
	 jQd+BJNlSjiG+E8g1jUPl5C+F7Gx0+/8eTA5TSPLWNhPuI2jDivGig9zSvMzseZqnTBUu
	 Q3D6KgTj7JTYE2Nm7oNCmfMY9CGQh4D4NB/4/pJyJRYr3MPtqVUdkWIeOpO+vAKPHiqla
	 0GaFqRiqLRdH7JiU7EedGaBYw4Xr8JMSXEZYUGy0LMUreFpZBZxGZLWIlF/RIblWeRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
	b=NCcV3kvMoqb04KkaJXaVOMVtAilbqNybRKwaTnb3/oSztHJx/t9swPsZ0AZJ19+f0vzO
	 b80dZIJ1F/2ibE831JxTwWGi0el3ebCftM5aORKEbYyEprCM3SvpERpdw+Aby6p52cnT9
	 OSE7ugBfMzbDQTxoE1n0QJZRY1Y+HBUNSX4cY1ZC3SmeSn9v5TzyG/xDOC14iCNAAjpQt
	 kfpaIQSwh1SyTM9Gwtc4R1KnUcUTo3sSGnJADEsKXqtWuofp51ZdGALSomac5tVW+2t0E
	 l/nYSb0ctEJa4u0Yg6ObxRCXR9d0GLygZFD/kqckU4s/KFb/gfi0u3+kGxPynlRB2dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=driCbrIW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C82606A32D
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 07:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=driCbrIW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86FIk71299506
	for <linux-rt-devel@lists.linux.dev>; Tue, 8 Dec 2026 07:46:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=; b=d289v3OpX+7Vwesb
	TDi1oY8GE3bGGKqJWSn0iukG7yRO7K3jjeJKSh0/GeoCLkS4QiDddkLBkKRZJTsV
	wdTNW6i6TwxznhFkM5fbaiVOO5docNuseAmkD0qeoVH8Zgf28hgmrF4YOpChHOwP
	YbenXhJAWeSh5m35xG2KT6HzNQq7YMSBk6loOA3TkapLZHUrRAPkxV/yQ8FKAdII
	xw1dQYEroVzp+GjRtmLc4AEVw4DuZ2SE8S3iVNoKKWMMZwRke57k38gJs6tkgwkE
	1ylsOA91dwerG8UwfsAtNRVwTKIJbxW2oM290D33AA4WjyoqwUrg2hPKoiuflNtt
	XrAxeg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewcqac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 07:46:10 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67ede27565fso6512968d50.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 23:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715970; cv=none;
        d=google.com; s=arc-20260327;
        b=jLSW9p7aZs4OERTeRVZJf1Hzak9Y5YDVEkY2E4nV02wUl0LEQ0IRgmPZiN/jxrO30X
         Rjl+CZ3lAlC/KlRbOQtvDSN0Alb5cP+VOorFtRrjbH8hELeYz2LbqVpxWDxL4jGkvgz8
         HcxanPNymUcmCQtsixHjwU5L8LfvyLZQ3QQySkKCoknjgKXldw19h0RfFd2MImIg+egh
         ZXvRJl3sRevdhZXLBPpa6Lz40oTsQ4j521IG5Tl67hVC21DVuccViic15XZxrOtCLveg
         3cLUF2DbIm2Z6j3wYWoa87S/Fe5RcRGdlmKfHVTnUp0Z+kz/deqtk5pLSplWxN19xGyD
         03lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        fh=AvyLEhslSKjq7VWG3ajI30rpvL5J2IRkhAJu7oINeTM=;
        b=phidQr8nA7oy4ifFB6vOUtXCgSWf2JsRL/wqsrfb208+eL2MfzbHIeH9Q5ZRCLX89Z
         afKyl+8vP4wzbvjImzNZRBt+rNVswO7LWShc6ZmFOMVZnAzaFQ+3HjK+NIwPKV5v1spL
         EOX8fQZ06Ho/TSshPblL4gU3+CEOQp+L4wFJFcWaLBcJr5evEcgEt5kIq+WqASL3JBwx
         1slMcTXLI8zShJ6dmR2+14YPLSVcbCBRd+wUma5wJ/X8zQjDhnGuwl6nlogrMkQdC/KY
         bYr4ES+KMyeDCy6LlJ36tLPvflIRaf3V++8E01KjMMadN0cuMtApKxO/6FUIiN3jZVKM
         FdYw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796715970; x=1797320770; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=driCbrIWYsnGZbS6Ainr/z476iPQL24SYfft60C3YqRs4QxNwPdFBYqv/vWy6e9zrq
         mdPhOMzlmu7dIt5pTELVLTrchiCha/E5aQsTXa9BCklEeq5VLFatI7KkhnkNWdOtSfO/
         KCWYHr96HkuxMB8QeMkcx21N4my8bPI0EZIdPVCF+pUsvdfSmmz4xvjzMSKS88crCFQB
         Nw+tbQkfnVs7RE0iDQXFr0DXrnluwNGUJr3HEcsJ/4RAKQUBj1ZoN2NzDGZxsYEpFhgn
         tuZsaGx44GAepaOCAT2SCIfL+r+Kdpl/Tmyc1mkFkIXUkzWlP8u1hHRZFGdBZmPNTxIj
         U/PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715970; x=1797320770;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=oIPWwDojKQhMlclJovOYuOAoTWSWQMEP0+RoDEJYiPrC+0/nVtPiPf5aK2DnvWH+JA
         YH+T1kY/cChC5f5NRBhFYkPyHqiZpEyRTWPNp6XKnH68G1aXYK6FBaGc5iQW/EzlVpJl
         +8qr1XbzdrHZ7zkzVa70gP+DXVLKn0BpECOI8FuUT6z2d1juF39RWaWhynzy5uqKwGr/
         EOQqkrp+kJ8vQ13qqNWtaHUAIvG+iUjbYXR8We9RYtOiDZ5zkKdWeaKPjFXPYuktVkZD
         OcHEKDiXFndPrK+6TdVFsf1rJ3ZezImoLwtO6CujKpXQSmAUyiw8JltXIuDEIx0JLMgj
         UHmA==
X-Forwarded-Encrypted: i=1; AL+hErEjxXFejZOX8yGiYZfgrLOG9mRobtZ9z9LBRC7NTpZo8ktDF/CavM7ktEztVnipBT9gTcnUC1H1CDtui6Wh2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSxqN4pHMIWZAr2IQYvNX1ylvvHSMWvubDu19xIN/oApt6+QNq
	/X/kKeaodev1/9a53H1F8uD5OMzZQH3EezFs7xoyBGInvDiKqyvHfMdLHpFkkQOARDxCloqFApN
	l7pzFACUMobG0CiBwCkPgYXr9cLMiDgVaNmJWAfBiHApvGlHSaJhKiL+IhY4EH9b35Jc7YwcV7T
	eVvbTHOrLnRVbXqfVGqaqLK0T4Oe7VydmEx8i1Z94UQpss
X-Gm-Gg: AZFdTZeOyrbVdXTSs0K647FEZfeRaaJQgcTrMO61LgWJz0a2TTO4vECHiIWuUbybL1f
	ycSfiVZIhjvucAR8aynYyJXIgOJVYjfNnvpmLADslatLhKltbIv4KP+msC4aGbx2SJK5hnkhwbE
	k3dJP1qf4CiLSxQCwpPyLggLQ2k7NldSIYZuzfyZEWhsw2HUPacLiXTzRWrQ==
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-67f6a3bd171mr4530503d50.5.1796715969971;
        Mon, 07 Dec 2026 23:46:09 -0800 (PST)
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id
 956f58d0204a3-67f6a3bd171mr4530469d50.5.1796715969034; Mon, 07 Dec 2026
 23:46:09 -0800 (PST)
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
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axcb+QdZaybgs5BP@oss.qualcomm.com>
In-Reply-To: <axcb+QdZaybgs5BP@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:45:57 +0800
X-Gm-Features: Aa3M54qsvUCmF8zCTUkPkqiTvfOIg5dn6z76rnZs8D16QVeExQaQ5koCCfUjAeg
Message-ID: <CAPTcHHStXDjXAWhd=ONMewLVN=0NAhuBKGfGD7FEwedkdXAUSQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX3YOyISnjCyzw
 iht3/2WrsXWzQ7GfxasQLgUXzvyhsA/WfDrDAQWXwEo4sbyKCiIOAzKfzsUDRoRLC9N7z77zznm
 TRlHHkXfwEpDKNlpb3d4oVdK0XkK0X1ewHBfDQvDCRGJZyFxGYQnojeZ7dwGJKUKAsIKcYAvBkC
 ztxZgZpFRDuPDr++fxffKVIBOHu1iBITa4EN2/BUirueoW9braCdyxH4aMNB6wXugUATPIlnsCU
 qXhPKD6ZMsBBJ4VdELrKgHR7ILfJALnZ6ryMeB1AlAIUxMJTem9qyPMOEi7vKNJY63dIwusEsR2
 CCoVSr+TwL1iAgryybm6GwpjBcKGooyEYldNbgxDOWBDdVYQBnqD8kmXgLKWPsiOmUGmIaw1c45
 oausokWl3jn6NWOSyWie3Z/U+DZNgqTDcsgSexc77jf+jWRU6l+TlL4+bM4DBktNf45T7x1ZaLD
 W1RC8LaA8ja/SR9BWYg==
X-Proofpoint-ORIG-GUID: XxhtgG-AorcxKqLIlmjessalH3iiuc5_
X-Proofpoint-GUID: XxhtgG-AorcxKqLIlmjessalH3iiuc5_
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b17b5c2 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX76LR38CY2+s4
 /vVJnD/PWns2nUWBKjiVyBAvLkEYdQQkQyGrsJgVnyHI7Uvx8ZRaIZ50C/DVMR8827lAGNONo7N
 spbBOZj098KlEiAFLrcYv6byNZ5adNY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080026

On Tue, Dec 8, 2026 at 4:50=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> Can this also be reproduced by a rapid administrative down/up of the
> interface, or is something specific to the safety error required?
>
Yes, extremely rapid ifconfig down/up also can trigger this issue theoretci=
ally.

> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> ethqos_fix_mac_speed() used to disable loopback, it's now done by
> ethqos_mac_finish_serdes() which is called by phylink before
> stmmac_mac_link_up/fix_mac_speed.
>
> Was this seen on the current net or net-next tree?
>
> The netdev bot already asked, but please share the tested kernel tree,
> device and steps to reproduce.
>
It is seen on current net tree. net-next tree should also have such issue.
device: Lemans 8255, Monaco 7255.
Reproduce step:
  Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
  Almost 100% reproduciable.

> > <...>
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
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
>
> Doing a DMA reset from the glue driver feels a bit hacky. I would like
> to get inputs from Maxime and other STMMAC reviewers. From what I
> understand, the fix_soc_reset hook is used by dwmac-loongson and
> dwmac-imx as they have specific delay/reprogramming requirements, which
> is not necessarily the case here.
>
> If the missing RX clock is specifically caused by a power cycle of the
> SerDes, could we just re-enable the loopback in
> qcom_ethqos_serdes_powerup()? That should remove the need to override
> DMA reset.
>
>         Ayaan
>
I think loopback enablement can not be put in
qcom_ethqos_serdes_powerup, because it is not the pre-requisite of
serdes powerup, instead, it is DMA reset pre-requisite,
so put it in DMA reset should be more proper.

Best Regards,
Hongmei Xu
