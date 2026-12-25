Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186506;
	b=3lncBaMdttlNvZ1bHOLuGGOGzy9qly4u7MtyFNoeUpCm6QFGgtZMlhVl7KQ2FB9d76zd
	 N/Pm3NsuNAmD8N9DZy6N5s/oR9SwdLV3X5JP0iuLpyADu+KZPCx+pUcsD90GxHGg4Rac5
	 pQFIhUdcACgwG92DeOZPt2DYWREznJU/kyJ0J5PCzEe5suXL1JA8IHtugj5fYP+gTV5FF
	 7jZpAwFmtiLbDQJldXGBDwYjRgWfUri7MRDYH/k5JGz6Ogi14iD/1hCvGarhATsIv/lYL
	 bWXoXzdiHg2HU9fxkBsPONZjoKAL+ExAuNS5oJbbNQ2lkticrgyOSaEZUdnbqvDW2dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
	b=jYEuzngrqHr9M0lD+fYRBBC7D1oE3vJUuGQmFKIJREkMlBMfODjwe6Geq+Eb4YEh5Ccz
	 7M8Aqck2WYL2MzFD9KG3wetYcWfwoHXd5Y8kjpFxgRvU9v9d2Fe/mZ+QyDFMjh+o9grXJ
	 Se9+RtVRL/TXRSx08DjW/Uga+Fip+nAKZlVxB76j+Rh4Z6927BY3p5U/aUnq5pqdRVfDp
	 ocgH45BzebG8Ti6R5Uj7waMk2rdL6bHxk5uxMW1PEqGYEbww4QB72lDxT6FOr+ldu+6/I
	 xHZ4non+t3inGbV3w6EdCgYW+QPaspoX13XEKlFLQ45Y355SBbEEPSQcbv/tExoELfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtA29ORt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D7F606A336
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 08:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D7F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtA29ORt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP865rb731728
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 08:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=; b=QUrdAD97pni5DNQg
	MiHnp7pk4jaRl9nxfsXVP1q7aS7rN2f0gA7qOLRG2IbXk1I7ET/KDT414O8HCYCL
	/vS+vJXpu1MtROIgMDfVHyE/JtlbFnH0301fuzdW/YzJ84cBTM5rH3tNfd4Mo2ex
	a62XtfqRxO3ljSvAScCf/76P2CnnJocBtgMwZ5ZAc1yA6txV5JPsz3vmo3Utf+3G
	D1iUi/eIp8xd7rJvyzHSCI4v7LzmnxDR2U5h4bxxXK8z6XzwSFrE5PZnDiXLdB0W
	zMtji9jYCFyhbxqhiYB9j8zH8f57WbrCobVZOuYXiya0WhU5YGtaKhtHYQkypC1p
	b/dMVA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wg8ep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 08:15:03 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b9384b4076so20294257b3.3
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 00:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186502; cv=none;
        d=google.com; s=arc-20260327;
        b=KWzsUXhuh19Jw2sWKxKveD44kVNHZQ94JRT7YIkIDrOgdrzhcbs0U191RTsPgkP+di
         sG9bR03kEl7strzj/OdFZEXskNBjBhMW2zwvKtuwoPbUoUjaTgCVD0In18QWY2DxfNgw
         FMO7lc2vZo7/LEbzQ22ir7wzKKpPQaeu/I6nWq3xCypnghEn+i2tbQTysKxl/2V4C9Qc
         Ou2eA6rSupA+vDhPXR2OzqadEF7VeGqtLUBg/Y/D0/r1j2reQgv9WRE/QOdt4/kqgBZH
         nhQxNYOAc5euE9MUu5FpbuFHacDUlQsD1lcr1TRYfLsGr44J33WxpQPZUZo7yGRCdqLl
         Hj7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        fh=Xj3Fm2u2KhHKt2Gm5pa5fZI2G5Xm0+oO9/s2R5ubI9E=;
        b=snrWug/mEy/JTGzt3SqjXQPPJo92nO4EENN+ECCYaSVbMdgYurZBBK7rOg6vhNkKJe
         9Dhto67aM1W1hsK3pdjT80qMA6iH1WC1hKVqpSs5WCeC0lAMfKkY7g81lAAMUz21hkM6
         gQVh790SY4qfq5GETlF4nYpbqFjENcIYAJSu+ZR+WuWna7Dp3ZcHbQUPHmD79xL2p0I4
         dDQY2/BnFkIxopi1FYSXyl9S4hEQbDO4/sD33z5UK0dmuoB4Ka3IiUbriHB+bX+o2/AF
         opIkWoNinEwfHDskOPPwRdbBvw8EhMYbSQardjju4Mvg8NjSnA/3y2A3iBatHz3sDIQV
         exfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798186502; x=1798791302; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=EtA29ORtPf1n6EOMp3Ju3avaz+LKmNQ2woI/w/JllQmyWgqKejg3YgE4/DurE2+N8q
         ihE4IqnqVXUjQpithlq04pOauZh7LiCScuBriqvnJrIyAXWq6sZ20oyI0EG9OVQ8NZr3
         N70qU3Lj9L+eEAX1QMkPbiLhVexoTkSa4md4zwquEcBft3jg/stphRqTReN4bb6ppOvw
         mYEu7CA8XbQT/3HBNoRUMnHB+b3nBZ7ywUcTnwxlFVlDaaNr0ETNAQ4PNlD4/GGzF0sP
         pwalfNpru1gHpCl+0i5fWzcU0H2EfYRbsaVZWwoxbfOMOAsAaOo2OjPY/PotwXM/HxWQ
         fxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186502; x=1798791302;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=OyQuaG+jjqW9boD2NJbhdm1uAFnpiJHt7QlrtXzhhl4gxsgEVhRtGFUuu57V+8zIKB
         2eZtaDvRWlA6GfeP/mJ/D1RyoPiie0XdgZsI5RsPHWz4QIO4duCVxm2PMEDj23l4+OSB
         o4J3ALofUUyNMvNMd0JyRPkRpHeThAICLtzuQsopfPRb6kKgs8iBgerWERj0orYOrr5T
         mTtPhwpGskC9nKQMUu9Gu79FvAEFfnhAt9DWbH41bqpVOe+PmwRXSEsopVFdJ+qlF2qK
         zBRx9TNLTNqGm+kMqj7GzUDYnWOrndGMFNjaqC/QdMWl2A+OdPTH9JpM1ZUAYMhxfusl
         5suw==
X-Forwarded-Encrypted: i=1; AL+hErFF8bLglmtHuSKFOZG+XBJpwjFOfWmHbqy4NnZ14OykwTBe/pzhj60cqW0WdZ8tTCw7sDjnNVlFA6rH0Ozihg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3HGwMGmFtVjvS9zO4xN7UZFbHpYYmMaaXCRx3VEA2dtv1m0SV
	cu9VBmb10YCjawZLfh/SpbPt4wnt5i+ZLZ12rjtJVebF+7mCLq5WX6r3A2ejxVP6IIYf3xpfzOL
	WpxQf9A4Q82e/2W556Qpy7giG7zgRvZZrlEaSmN5sARf9lRD+jy+PzWET/J4psnXPK+5WDRrtqS
	Vu72Tsvmys5MjnzEZs/mMcyilMerkYUtbRR0LTEc91EKOo
X-Gm-Gg: AZFdTZd9vGtLDwNg9EU5Q6XTIC8CRR5VZcZGqHYlXgZVs1tudCb10J/uUv6eZtk2L/l
	kZbD4CAo9w0P08wC1OXpE1aBMVPh0gOJY4kQaEJ/AV1zBVJqjOX0QfjB6aX9RWrqUn8ZbABVEb+
	WGl6IkHN0KCJbPZ1K7sa2jGsw3PDF0VG1IqF6+VPBnghg3F7sPrhHrbyct5vWKRm7pxX0W
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b91931f10emr33956277b3.29.1798186502310;
        Fri, 25 Dec 2026 00:15:02 -0800 (PST)
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id
 00721157ae682-8b91931f10emr33955987b3.29.1798186501823; Fri, 25 Dec 2026
 00:15:01 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com> <179803881974.179043.3418396988199386561@kernel.org>
In-Reply-To: <179803881974.179043.3418396988199386561@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:14:50 +0800
X-Gm-Features: Aa3M54oga-IFQ5uef-Z-Rpg64J4RKkfoYAupNmUV7hecpnlELQzb8m0_nFiswLU
Message-ID: <CAPTcHHTyMK84OGaetPKjZepuqc4KiMu_1AaNTXk=0u4iKRW79Q@mail.gmail.com>
Subject: Re: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
X-Proofpoint-GUID: lsEIIEewTVuarM6uubpyp6nXNJEPiaNy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfX7ZX4lBH5bJBB
 rsrJZ+i+OZNxteOXl1zFdQTAxL/JE0Sf5Z48yTQoPyZvzUZYfHIglo9YTFkefPFFgVxIPpfpbIM
 i6ilBsNfOb64D1l/fkDjLajztFzJMdPJA/g1CmtRr81jk2oZNbldgbrs6yuWtCWtmGbDSjL4Y69
 Kbg1OJZKGUc5cGJSNgqcIImPeFcfpj56UQlYkE1WT2JSdgwG2CZ9DLbAv70QuGW2At31kPmlSES
 WXAV6DC6V9Y6w6dZ4YvmEGtKVy1W/HfaFjNjwttZjqZIMkYZwtwEOA7QVmbYg2xxc9BHHlbBRR3
 qsgNY+gcKUiCyzEmarSYTW8NZNIfoKqygE9bkewpUo0drtfzK4zsvfVRU44vslBH4ZrtNVgWoiF
 vQO61y+5GZj2NEMsU7vkeD1Kwkjxu2VDiFhjtN9823vREsOgZ72F582HkJ88AC2sLzXNIpE1uQv
 olVN8YqVHm7MGu9TShQ==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e2607 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=0wrxjEsnTtJ4lXzq7f4A:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: lsEIIEewTVuarM6uubpyp6nXNJEPiaNy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfX+KdVwrG079Pr
 IBvmkO/yhgD+L3BFYP43wxX8ZJifZm/oKhinLpZHPNYDKw/V6Ann+tHoE4yC0DLzNeUls2yThEM
 xjw0Erho73eFT8BnnwnH5VzdW/DaN+c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250032

On Wed, Dec 23, 2026 at 11:13=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message does not explain the real precondition for the
>   failure, and part of its wording is wrong.
> - [Low] The comment added above qcom_ethqos_dma_pre_reset() (dwmac-qcom-
>   ethqos.c:635-639) says that "QCOM GMAC4 DMA soft reset requires an=E2=
=80=A6
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This adds a pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls
> it before the DMA soft reset. The Qualcomm ETHQOS glue uses the hook to
> enable SGMII TX-to-RX loopback and the functional clock, so the DMA reset
> no longer times out after safety error recovery does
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
> Does this description leave out the real precondition for the timeout?
>
> ethqos_mac_finish_serdes() turns the loopback off on every phylink major
> config:
>
> ethqos_mac_finish_serdes() {
>     ...
>         qcom_ethqos_set_sgmii_loopback(ethqos, false);
>     ...
> }
>
> Before this patch, the only runtime path that turned it back on was
> ethqos_clks_config(true). That function is only reached through
> stmmac_runtime_resume()->stmmac_bus_clks_config().
>
> stmmac_release() drops its reference with the asynchronous
> pm_runtime_put(). stmmac_reset_subtask() then calls dev_open() right afte=
r
> dev_close():
>
>         dev_close(priv->dev);
>         dev_open(priv->dev, NULL);
>
> The device usually never runtime suspends in between, so no resume runs.
> This path then runs with the loopback still off from the last mac_finish:
>
> stmmac_open()->__stmmac_open()->stmmac_hw_setup()->
>     stmmac_init_dma_engine()->stmmac_reset()
>
> Could the commit message mention this runtime PM dependence? It could
> also say what was incomplete in the Fixes: target 3c466d6537b9, rather
> than only the PHY CDR lock.
>
> The subject and body also tie the problem to TXUES safety errors. The hoo=
k
> is called from the generic stmmac_reset(), though, so it runs on every DM=
A
> reset. That includes any quick close/open, stmmac_resume(), and possibly
> stmmac_change_mtu() via __stmmac_release()/__stmmac_open(). Should the
> description reflect this wider scope?
>
> The phrase "performing the pre-reset check in stmmac_reset()" also seems
> off. plat->pre_reset() only writes registers and doesn't check anything.
>
> Finally, the hook is installed for RGMII-only compatibles too, where it
> only sets RGMII_CONFIG_FUNC_CLK_EN again. That looks harmless, since the
> bit is already set after the POR writes and nothing clears it. Could the
> commit message say so?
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
>
> [Severity: Low]
> This isn't a bug, but this comment reads as if all QCOM GMAC4 hardware
> needs the loopback.
>
> qcom_ethqos_probe() installs qcom_ethqos_dma_pre_reset() for every
> compatible. However, qcom_ethqos_set_sgmii_loopback() returns early unles=
s
> needs_sgmii_loopback is set:
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> Only emac_v4_0_0_data (sa8775p) and emac_v4_0_0_scmi_data (sa8255p) set
> that flag. On other GMAC4 variants such as emac_v3_0_0_data (sc8280xp),
> the hook only sets RGMII_CONFIG_FUNC_CLK_EN.
>
> Commit 3c466d6537b9 limited the loopback to sa8775p-ride-r3 on purpose,
> because its AQR115C PHY gives no RX clock at reset time. Could the commen=
t
> say that only platforms with needs_sgmii_loopback need the loopback?
>
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [ ... ]
>
Will refine commit message accordingly

pw-bot: cr

Best Regards,
Hongmei Xu
