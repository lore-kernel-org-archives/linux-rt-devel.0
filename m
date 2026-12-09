Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785476;
	b=oMtN8YgBq3BMw9RagiJrEzzCpOQSy2527jeXjizz3Gq0kNy0rE885RtflJ8QwA0hP7F/
	 o1VioYHtCH+q1TMSwSmh1C6bANgKiCgwdOwHCYeR4wLndaOcibY6JvUjKWelWHYI4uUcV
	 uF5TL2+cpcnzEKrcuznB2kE+blNG+5jo1gp8qEsrPA+YVzJ3mdeTdDEz+d4kFZgF/40li
	 j/5uw5On1IdkevTXexU4OaEo2gI8dXAwoeuM63wlkWDRGHvTVLz7wyb39FUFDJaTU/ja7
	 J6xOZU1zGzX4gOGfuf3YjTjkLr7LVwA2lYRTBx36MHs5k/NUbXOTT8AKH9HCDkZjlpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
	b=DwprTPciGbWabnwcNyQUSrPXOrywCArixGMgjxQrxlJn7NDzEQFfFn0Bh80z8Ry3BxJS
	 FsHGRtpZSlj88XaEMma7je0k3nUnxbC6Lftrxd+ouK0iVhWnOyCLc3qlw/0Te4Zb1in3D
	 0+V+6UvEjlR2IiY6N0TJT7Vy//pfRT8yZLEZ+LY/IQjsg8HSKeKiMDr1LABpKWHOwiCZW
	 OtViBWMR8iK8wO5QPN6AzMpzzLMC8LDIii6aWs0BLTYP4mCjvxlcYBzbyMB9ndUsWT/st
	 PXJWNVgIpwxqGignrY1yY2EqOAS9SnuUWQPHjr3Uno30bqw6ZpKIspgcnoVe5pr+4Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYnHlFoW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Esp1nL92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F95D606A320
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 03:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F95D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYnHlFoW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Esp1nL92
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kkj0x1910757
	for <linux-rt-devel@lists.linux.dev>; Wed, 9 Dec 2026 03:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=; b=mYnHlFoWYJMAFEpM
	lvtivqHx4gXA/Im0JFjPoRKq4APvkt/FLocsWPCbOboyUmU1MY47NvSn4k9/5hdY
	/U4ESkU7glRQu9t5K6lFOa20BgBfBgqSPDng0o1BO2TwXmr/hUxSfqbD6yG5aVwU
	TrdbsEd6t2cANBI5xpQ3Ej+reKTILEhGTZHF6DDrod6hALqL9U1jtgF8ujcZg6J1
	e/yXqguW/t3OZK1Lh95AoztuYOOvGoMJKUkzVpXsBLiUE8feQXnaWQlTcoVXaAIM
	PhepVTRgPadLvapRvkCZ1zZzKqb+M4DRVxyetdC0O8x9xhMC4l0Len1Bqb8ePH4r
	57LVrA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf21bqw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 03:04:33 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67be24704b9so883321d50.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 19:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785473; cv=none;
        d=google.com; s=arc-20260327;
        b=jkoRrawAeHXMF/tR3/uekFbVz/PM0ioZcRgHW+B6S/J/N3xrbk+Qljq/JMdSR+mg8B
         ifgHHAqsiAL6nb/q45CrZ0GAu7pq0aLJBVJ7QJXTPf9Wj2D4YI4gw/jRU2Ps4orOAp1v
         GRD72t6YpaGEkhkwgD3fM5Uus7JNcC2DfXbeFVeLguRVpLRN5QVi0I2CFXyO/tUcgCw2
         BTavl8jQag8IbKMArxt06pg5FM6a13dCa7Wms3jFkrC1LYjHTKBkLI+ulwAVLQK2p7Lp
         76sdrzNv2GMtlbMGWGnXCVl18eWP0OxSHxAVpU6QlrwazQUenewA/tb3WTMccV6y/2Kw
         t0QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=bWpJ8VYJGs8XZJmUr840pjV/RNWY6eL46khLVX25dFGaClksk3XV2ryFvAjZrup/kr
         YQ1NNs1+IrOY9CdB4rxX4AYsZMwI5njo3jQfca8SKH44TBPzqM4QCV6Br308qX44iQq7
         ddZf70qK12jgimrXb/wRR5CD0eEgxJ7MyM3BWTCdPXKzcYcEiKU1ghphq7nM7nXphP2R
         8p2+eEyUGiJpe2tNN08m+MLgjOfyg7XqOnBo3Us2QxL+ut/Oktzvi3ZfUz0oxLvn7pxb
         TgnB/JRAstP8OVUEjLK97Q5NvA0Hx56RkQ1DKrjAuYRf0EpQq7u3CBRlCFLenYEpx/qi
         xUmw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796785473; x=1797390273; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        b=Esp1nL92l1OtP8vPvxoo0coRMY8B7Tm4QtjimiPBrX2l7kHRmmiSjxsBlZrDSBlq5n
         Z4EKTRw9WwnQE+TKDp8OCXJyumV2+zb5jrkpqCotf+xO8EOtBXZbw0/AmefYjYyz0S3R
         3RkOHTvAxDDCNJb3zXYwucb4ULV1GpXAkny/fVCrXA9tRJkzjVoQOoZWZIwgHfy0Q1Um
         eRqnJk4PGHlt48nLwjY0SoIxYYRLij7z2Y2FMtAxKbuYgxyqxcLpH6L9pQOn1bMMKmwB
         e2V7g3YKTFMI+cDA6OrTTJTor6otG5SoX3MM/iiRgCJlbp1ubOpuTcb/IqpY8YeEHxsF
         2EKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785473; x=1797390273;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        b=o7ae4WB3Fu+A/qFQVKNAuFKa435ASZZR45UxmAhYc9ound8oYXozVMSWY8WzgooyU/
         1SeIQwNmyz1dq9bJlA/hAFoXjNhhAicoLFAHpeHnOHLqjXr2vlgfjo8TM/KLiB5Jnhqv
         5giNC7pSPiFg85lEyPhWrPAnbYuGoRvOd3GB3kIHFjEk3y52VwunoYRJ4v5Vxbb2SA+q
         nI9Q8XdNnA/Tm9cNKaL+4e/nK0+wzzQkrIXLLIa7Bdh7HizOnZp9uCITvCCPaaM2Oh/o
         L2E91XAGf8ORA2qG7M85GPsG5NWxUl3hoxN/WB6ocWbKq7gG4HV9zgEiK6MTeOlyKebD
         ub/g==
X-Gm-Message-State: AB4q+uHZgBGItncQKe2xLLIluFjqtf3p/vMDDx+XIYAXqUR9Nkcqj2dJ
	lGIIEN/AbiPfFKcjlLdVOYX+n40I8zgLradRo99fW5c6LJ97QzmFrnMO/gwK7iHyuJSLHqiZXSm
	lAv0dhSn3f3H5fC39GQRmta9MOzLTd0y718m5XSAnjtIl8jmQ59ITsHZ3cBe+g39rw+dEeRO/vG
	B6J5uxxIA4jS4cJdwn8hDaq/WxKfeB/QFndaAezEuulg5K
X-Gm-Gg: AZFdTZeqnfNwESzjL1CYnGXwGaB2PbxOrMChHcVuTsVkPKBjRxqo+ai8CSdx/sstDl9
	+sXQ20YiN3vGkocuFeC7FXicqlIfjxCMF0UYAg3AmPuewNF48+rjd9ILmvQUWktOmEeiFAXh/we
	SES3aiGvO+9BiIesUbQGn0jAAyB63hcm9Tk9RauN6B0dPUwh5OPk+ZRV94qw==
X-Received: by 2002:a05:690e:4891:10b0:67d:f3b7:4af1 with SMTP id 956f58d0204a3-6802daded0bmr238889d50.87.1796785472969;
        Tue, 08 Dec 2026 19:04:32 -0800 (PST)
X-Received: by 2002:a05:690e:4891:10b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-6802daded0bmr238884d50.87.1796785472522; Tue, 08 Dec 2026
 19:04:32 -0800 (PST)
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
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <sashiko-outbox-256423@kernel.org>
In-Reply-To: <sashiko-outbox-256423@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:04:21 +0800
X-Gm-Features: Aa3M54pAiMD6iKKVJA5Ls4MCzI6j7flB27PQmLNRCPo0f2FBqHehLWaiC4AiM-o
Message-ID: <CAPTcHHS7adzbmHY5KZV5nn6UC29xseOoHniHHFf8vN1pHk_vng@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: oS-XY0Jw7Re0znGz4It0xSw9rBSGIrH0
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18c542 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=M6qmq5F0La7KW_WvLhQA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: oS-XY0Jw7Re0znGz4It0xSw9rBSGIrH0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfXxdcCfT2QfVAh
 VjgM5HlQ/16KWTgdzmam/ZQhBeombZrVSwegBeEMvRb7WVGsL9NEIVECx36M8Ih7AWd2NMgqmyF
 csScf561G8LNsXRQ3gFV0r3SN1XqqxnAQNuW3tL1GIRK1c2g/uBwmWf+i0PgOutkW2SV8qX9Ofk
 moyeihT77OdnV+4f85EBtR17UPzSpPWTvLxbC3DkhK+4o5cQZEpuyaWzCj0fStCJ38pk4pYZKNj
 Jras0O+8mDP6Qjs3CSUWVFACLGzwdAxieveTsObBKGTWeidlLXPNUbbcSp8gh2WCoAfkn8lfhtR
 0N+zqAKSgItSmWabqOdqgKj0KqZg8j4MUsS78AU5P4uUbO8PjZNuoYT9k76OgKhHBY6w9NxXcxM
 j3LjDcgZmIC3av0kWkjKrPN5JeSEa0KovUayDWQqD18w286KHWoVq5FjKRK/pcMKC2j6ymtixmT
 xI+6AmsL16+GWs3Je/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX0jhxDfZU/xLy
 ZzjID1/SvUFZIepHib7/OBUS/i5p1L/RIV0PaVIEdP3U4W6FEJl1aK3PkIoaEkW0ywECnQr7zhu
 oeYs5YfPMux7ktzZdCxjGV6c/WbrK4M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090008

On Tue, Dec 8, 2026 at 8:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] net: stmmac: qcom-ethqos: Fixes tag cites wrong commit
>   5c2215167d12
> - [Low] net: stmmac: qcom-ethqos: commit message cites wrong loopback
>   clear path
> - [Low] net: stmmac: qcom-ethqos: redundant core_type check in
>   qcom_ethqos_probe()
> - [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
>   qcom_ethqos_dma_reset()
> --
>
> commit 41f78021eb0a32b97cfebfe0f7e09c485a4969d9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> > net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety erro=
r
> >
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
>
> [Severity: Low]
> Is this description of how loopback is cleared still accurate?
>
> ethqos_fix_mac_speed() no longer exists, and neither
> ethqos_fix_mac_speed_rgmii() nor ethqos_fix_mac_speed_sgmii() touches SGM=
II
> loopback.  Since 834c72ca306c ("net: stmmac: qcom-ethqos: move loopback
> disable to .mac_finish()"), loopback is cleared in ethqos_mac_finish_serd=
es()
> via plat_dat->mac_finish rather than on link-up.
>
Agree, the description should be updated based on the latest upstream code.

> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> [Severity: Low]
> Does the Fixes tag cite the right commit?  5c2215167d12 ("net: stmmac: Ad=
d
> driver support for common safety IRQ") only added common safety IRQ handl=
ing
> without touching dwmac-qcom-ethqos.c, and qcom_ethqos_set_sgmii_loopback(=
)
> did not exist there, which would break automated stable backports.
>
> Should this cite 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII
> loopback during DMA reset on sa8775p-ride-r3") instead?
>
Correct, should update to 3c466d6537b9 to avoid backports failures.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..e1c8451d5371d 100644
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
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
>
> [Severity: Low]
> Can this use stmmac_do_callback(priv, dma, reset, priv->ioaddr) instead o=
f
> dereferencing priv->hw->dma->reset directly?  That matches stmmac_reset()=
 in
> hwif.c and also checks priv->hw->dma for NULL.
>
Agree, this is more safe.

> [ ... ]
>
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
>
> [Severity: Low]
> Is this core_type check needed?  qcom_ethqos_probe() unconditionally sets
> plat_dat->core_type =3D DWMAC_CORE_GMAC4 earlier in the same function, so
> plat_dat->fix_soc_reset can be assigned unconditionally.
>
Actually this is based on the considration that later we will have
changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type can have different value based on the
configuration, so this check(plat_dat->core_type =3D DWMAC_CORE_GMAC4)
will be needed.
But it's fine to remove this check from this patch and leave it to the
later patch.

pw-bot: cr

Best Regards,
Hongmei Xu
