Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797995001;
	b=ybqwNjPasFeG1jTTerRaGUqMo128rbBmgdbSzW4Ba2mwELE5w2MwLXkCRfzj5pWMKfbp
	 iZmqMmPbdnlnOmC0UR2nplUU/3JeL2upKNTSJzpaV6Gm8tK7HElTn99thB4e4VCF9AAe0
	 cetiF/6YBbYtQk8salYdyjZYDup1cvzQB75Wt8x3M9T/l3mqQcaBchG/g55xvJBay5hoG
	 bsot90wp4ssEGt63JHQTmFYgPmW/xMbVdniu6NAMd/v2EAyUjqGdD6ZQDwpt09MOnLHAP
	 kRla9T4lHqql5+nD8LtcLM3ZaBkGejq0fzc7nbabtv9A3tLzy3fT9PWaCV+Dth+evaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
	b=Dgy3N2P55NX+Dy/ws4AdOtytanVWCdoRwN9OKRu3QBDFSTIJbgu1f0j+xlsRJ1Rb5KvD
	 Fh+kqVh93yyiDbJ44/gELV2LWDB+Fr66lQXo6wiXP5HGMwUn23zK18WLqizZLUnhRdWmy
	 dCAbGNVulCfgH1t8YxMoGLVLjnCkGtgZDsJpDTN+WmEH8q0xf4oRppR0PJleDw7GKnUAu
	 CFB419Bb2lk1DcPJsEKJgCAcQGHb8W7686YVGdYTF9LZxZLOqk4aHZXXggarObW2VvHiY
	 gGlD5bpX1/IH+HZlzc7rm+LM4dv1dY4w8yd2Wef3PIG709Or5auKthFt+vU5yatkCig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fX6L8cz1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5IbM4mu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CBC606A33A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 03:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CBC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fX6L8cz1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5IbM4mu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0k1Z22685488
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 03:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=; b=fX6L8cz15sVy6LJE
	0TSi+TWY4JrqIoslk06hC+3Eg+zpgWVg1fzGjNCSYuUh1i7M4Skmdrnuk22V19ug
	5Sv8i09adNdRF8SeXS131rvDHbwmSrjJ74XX5r4EXLccUIIlY05oXwR+fdj2N/Ae
	YmPo6ariZ6gawBO8ELTJ2q+Er1PEX/HRa9F//vFlAdcVfEJZOPkYqGArETfd68ba
	lic8RDIFh3bFTxxVfU2g09qgBPGIhFReIzeyJVyO4QNdCQWij0puxxIGg1M4gyRn
	+nHsq1Zf6ACP9PNH5TzDjg/nsmuHnjEWLHW2tXbWP/OdUrQxBZxs1XOdV7xyypyd
	N2hqNw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp0fuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 03:03:13 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7ce30b338so7265727b3.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 19:03:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797994993; cv=none;
        d=google.com; s=arc-20260327;
        b=si/4gBgX3Gc8JSJRIRYKhjZ9DtwBdMHaej3tUSwwQ4aY3jYta6e3tATX36TATio8XO
         7N2u1q8JpdbrLuD2ylRy67K6G1tbx9K7/FP5fL0+JJUtMfheu6OILjvot/UWps/f4X57
         gfbXy7z3vHGVgT7pmnLOwwlmyENIn6enrs3sMVC0mQoQ+1UuFXSUMYir9bjT7fvb9Fy1
         nH0VAIGBXH6BBUL+/nTW8MyWK3kiJor0dvO7uvVOSZ7W+IO17STk9rhVSoE5Fsk2Pusq
         OL5WGh2hriZe/MFnZ/+J2jt73QwDz5gmFUMN0Kj1lJq4rD7ulp7UIYCmUUfRigsPWCs5
         sCNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
        fh=8dXpod9+Dia9308nDP/8Ti/mA47zbdMnDGAkJZtZAbw=;
        b=ssrC7Okr2Qi1hypNd6t2akFEbLsmzZoUCQOm+omhCcX1DHesHHag3d2y2N4vERqcUz
         +TuEyTP5iobsjBx+Phlwo+yyFilamJ0mA3HhztrcBADxNno4OT7Lw+79pIXIKRLbCruB
         Xz5fYCOwLhf3OrDopHkp1VenCLuF0SXjXUwW696OM+ikd/8+N8w/8UHelReHKNy1dw5Y
         6tbsc74yjB2gBNbhQbCIFkjhMVpFkpjqyS0fCLAFpU1rx8IOM/CSh61SIduyPca8IJ7I
         hHaJ/j94RKiToh3dbNK0QO8+iZ2gu3E+n+NtuA09kFIrivVID/0zmOboDIuApFPwoA8V
         vJog==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797994993; x=1798599793; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
        b=S5IbM4muziOgWLyMs5+H3aDy7KuaCJLaaWXg54B/aHOgLm+xKAW5+GkKZtOInv34pg
         48LaDrtgc2cDdJIVXyCwHt2Z/EUdCXBztEiK3zB30SN/KKIrolsCjClQB+RIF4XLPXk4
         a1cmYxc3Me++3L/+Ew9SZOkgFLYMgD1xjI+b5A+yD64P6bYpT5xg56bMvdR1ZA9ubhAw
         Sr7yTY2y5X8DRy99HrOLKkgD1aVoAnUU8KdKaMIgsrtt90h1JBdXVmN5HqEE5QmiaNbh
         Ig3ZhRdacjczPUHp8kLE6a0sqX+2Df6OkjG8VLIHW55Jw/B2WnI54F130CwAqJzsjCyT
         sM5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994993; x=1798599793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tBkqI6yIfgYdaKmXyg91RLDrgiyXf5kvFdZBrwoKcI=;
        b=q4yfCCVFuKSD+NuWoGvAkfef0l96PGlorEOZYE+4chjqSVKt5pGJFSJWjt141vlqlJ
         ByQ/yIBD4Z8GfhZbt5H/GnZwr6NmQN1K4LMBSagWmUEXhLfovkkG7PwhLUKyoY/3gFpk
         RilplHh69IGiJxixGcmLVr2vW3OWgbyjPm0RqnDppdFUsIYgm2xrHP9Ew1CQC+cdfcaQ
         +OArA4YjGEjSi30QCtvHT0n0ZLD5b1B5UUhV0T0MCYaeNetsl820QUg27b7b9STYIVk4
         T7acHhEm4J6CzNMIi+6xH+pDNsmrskrTCfUQEfHIXLR34NRRPe6qN5Z/6gvAvVyTZjoo
         rP0g==
X-Forwarded-Encrypted: i=1; AL+hErFwa8M8F/74PBwBdEpeEha9ncwLNXOrQAQCugXwCftAWISPBmKwbOzgB9q3PqjKlBuywfBlM4zkziSqXOSaAg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGrvKclR1qUCIbS7HRcqIXKU1XBQ5Lmky7VyBg2swbJPegp3nE9
	Qs7DmGgW4ebHTj6POC3fUii6oEChncnii2U7yDIKjbNEocQ6hOpzuhZAFuzX/1q7YUw5J2n6ZNI
	Sf/lS4K1bXTLrXZJdIqVKwVywVnTJfLbUlOV/xt6/Fmk2v0Jo79Vf4ap4JTAFF1zfiL831Bw5bX
	nGg1E/v7sSbLBvTrmpNJqvFKy00moqbJoxcStYrV+NmJu3
X-Gm-Gg: AZFdTZdIk13EGAqrWu5Sg99bwxxLenRUM8Tfi4awA+RZw90xKvrhX2uovUIU6zTHFzI
	BqRfNz+/6Q8E2EadAj6c3P5bDYWiTPXwji4zLFhmKgnJij41QusghHXV/M0LfvK9ZYlW5qyshwM
	6Xn+VP/thKFCyFSB/A/NiGBUg16PLDmHXjKDa5sBu2BwpYFdFp+drgJdOfcuDHVEo3IiT4
X-Received: by 2002:a05:690c:282:b0:8b7:71ac:d634 with SMTP id 00721157ae682-8b91928452amr11742247b3.38.1797994992442;
        Tue, 22 Dec 2026 19:03:12 -0800 (PST)
X-Received: by 2002:a05:690c:282:b0:8b7:71ac:d634 with SMTP id
 00721157ae682-8b91928452amr11742047b3.38.1797994991858; Tue, 22 Dec 2026
 19:03:11 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
 <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com> <00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootlin.com>
In-Reply-To: <00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootlin.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:02:59 +0800
X-Gm-Features: Aa3M54r4tx6rlp45U6dF5dWVgfK663jbi_pjy5zCXdY9jfwEd2HJ7b0d76wrAzw
Message-ID: <CAPTcHHQ3vCF+S2xPZ-bA_MrykDWQCkTZAg8PJXmEHBde99PgXg@mail.gmail.com>
Subject: Re: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b39f1 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8
 a=SdzzH2xUKxNHZzUG3pEA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: gsyQClBWMYUc5y-g6SahIhwF7-aU2E7R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwOSBTYWx0ZWRfXxNDaUlShokq8
 975nzb70SrHLB6GgHPQn7ZKArsBlfeKsHdAJEAfZlLbcVdwqS+am7cJFihgjxBbHZosUAlc65KD
 xTnmWA2o5DdE8Cz/80lsySYkEbV2FgU=
X-Proofpoint-ORIG-GUID: gsyQClBWMYUc5y-g6SahIhwF7-aU2E7R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwOSBTYWx0ZWRfX7yUz/r1NcOY7
 WWtpf9Ajo91v7pug/1BhlpN1rHYmbfPT9sBsiV3YKsEbY/Sp5LhkMqsx06UYj/qvAz0bcJY4VyG
 X2/iSssCiP+Jjz+DxDxQ/nkZWCpcCFtKMml1R8WoOmhgTwfAFsbgxCOHY/Ip3xiIeM3FbTkvGcV
 6SrQmFI1tA0MvgFtpuFTUNn5Vj++Bet9T81xWBrtzV8ct77fKWOkq8rE0b3QuavvpiyKYd71i9z
 lmG3j/lNPTfFBZ/IUGQVJY+JtaRsvHLyrqDNulPyH0Ensd4dmTwkrki/LnjW6eOHNzd2a3JfIQA
 Q3ZJcV/sjp/w1oIq1v8o+z9IXgcmW8eJJWVwaKNPWnM9xw48UUTXwxEdZkum1YmR4eR9koTLC8n
 rfJ1jI+HviD7acVTmFwb3UrYV1WpFZoAAZYU+d3mQlknbIi5ZeaOB5dReq2S5h9tAa0OskFkMM7
 cAlEhDuc+3X/1JVeRzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230009

On Tue, Dec 22, 2026 at 5:09=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/22/26 05:27, Hongmei Xu wrote:
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> > mask all FuSa interrupt enables and drain stale status registers when
> > called with any non-NULL safety_cfg. dwxgmac3_safety_feat_config() also
> > introduces per-field gating based on safety_cfg flags. Add such a call
> > in stmmac_hw_setup() before request_irq(). When called with NULL, skip
> > disable/drain and re-enable all features directly (the platform provide=
s
> > no per-feature config).
> >
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
>
> It doesn't seem to apply, it depends on commits that are in net-next
>
> > Additional changes:
> > - dwxgmac3_handle_mac_err() checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
> >   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
> > - struct stmmac_safety_feature_cfg gains mrxfee and hdmaee fields;
> >   dwxgmac2.h adds XGMAC_MTL_ECC_CONTROL bits and XGMAC_RXFCEIE;
>
> >   dwxgmac3_mtl_errors[] exposes new ethtool -S counters: RXFCES, SCES,
> >   SAMS, SUES, RXFAMS, RXFUES
>
> This should definitely go to net-next after it re-opens.
>
> > - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
> >   netdev_dbg() to avoid log spam on every link down/up cycle
> > - reorder phylink_start() and stmmac_vlan_restore() after
> >   stmmac_request_irq() in __stmmac_open(); remove phylink_stop() from
> >   irq_error: label as a consequence of the reorder
> > - early return in stmmac_safety_feat_interrupt() when !dma_cap.asp
>
> Can you split this up a bit ? Focus on the error you need fixing, the res=
t
> can wait for net-next :)
>
> Maxime

Thanks for the review. OK, I will split these new fileds to separate
patch for net-next, only keep changes for the storm issue for net
tree.

Regards,
Hongmei Xu
>
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
> >  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++=
++++----
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
> >  include/linux/stmmac.h                             |  20 +--
> >  5 files changed, 206 insertions(+), 51 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7c..36e1de772a1a 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > +             value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> > +             writel(value, ioaddr + MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +                     writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
> >
> >       /* 1. Enable Safety Features */
> >       value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b..c7bb4d3d215c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
> > +#define XGMAC_MAC_CSR_SW_CTRL                0x00000290
> > +#define XGMAC_RCWE                   BIT(0)
> >  #define XGMAC_MTL_SAFETY_INT_STATUS  0x000010c4
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09..cd19210258fb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_de=
vice *ndev,
> >                                   void __iomem *ioaddr, bool correctabl=
e,
> >                                   struct stmmac_safety_stats *stats)
> >  {
> > +     bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCW=
E);
> >       u32 value;
> >
> >       value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> > -     writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> > +     if (w1c)
> > +             writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> >
> >       dwxgmac3_log_error(ndev, value, correctable, "MAC",
> >                          dwxgmac3_mac_errors, STAT_OFF(mac_errors), sta=
ts);
> > @@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_=
mtl_errors[32]=3D {
> >       { true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
> >       { true, "RPUES", "MTL RX Parser Memory Error" },
> >       { false, "UNKNOWN", "Unknown Error" }, /* 15 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 16 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 17 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 18 */
> > +     { true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 *=
/
> > +     { true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /*=
 17 */
> > +     { true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18=
 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 19 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 20 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 21 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 22 */
> > +     { true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
> > +     { true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 2=
1 */
> > +     { true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 *=
/
> >       { false, "UNKNOWN", "Unknown Error" }, /* 23 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 24 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 25 */
> > @@ -837,26 +839,113 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> > +     /* all_safety_feats is used when safety_cfg is NULL (enable every=
thing) */
> > +     struct stmmac_safety_feature_cfg all_safety_feats =3D {
> > +             .mrxfee =3D 1,
> > +             .hdmaee =3D 1,
> > +             .tsoee =3D 1,
> > +             .mrxpee =3D 1,
> > +             .mestee =3D 1,
> > +             .mrxee =3D 1,
> > +             .mtxee =3D 1,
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
> > -     writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +             value |=3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CO=
NTROL_MRXED |
> > +                      XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CON=
TROL_MRXPED |
> > +                      XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONT=
ROL_HDMAED |
> > +                      XGMAC_MTL_ECC_CONTROL_RXFED;
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable and drain FSM/DPP interrupt sources */
> > +             if (asp !=3D 0x4) {
> > +                     bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_C=
TRL) & XGMAC_RCWE);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +                     value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +                     writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +                     value |=3D XGMAC_DPP_DISABLE;
> > +                     writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_ST=
ATUS);
> > +                     if (w1c)
> > +                             writel(value, ioaddr + XGMAC_MAC_DPP_FSM_=
INT_STATUS);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS=
);
> > +                     writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
> > +                 !safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp)
> > +                     return 0;
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 3. Enable ECC control based on safety_cfg */
> > +     value =3D readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +     value |=3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MR=
XED |
> > +              XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRX=
PED |
> > +              XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMA=
ED |
> > +              XGMAC_MTL_ECC_CONTROL_RXFED;
> > +     if (safety_cfg->mtxee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MTXED;
> > +     if (safety_cfg->mrxee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MRXED;
> > +     if (safety_cfg->mestee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MGCLED;
> > +     if (safety_cfg->mrxpee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_MRXPED;
> > +     if (safety_cfg->tsoee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_TSOED;
> > +     if (safety_cfg->hdmaee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_HDMAED;
> > +     if (safety_cfg->mrxfee)
> > +             value &=3D ~XGMAC_MTL_ECC_CONTROL_RXFED;
> > +     writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
> > +
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     if (safety_cfg->mrxfee)
> > +             value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error=
 */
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
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >
> >       /* 0x4: Only ECC Protection for External Memory feature is
> > @@ -865,16 +954,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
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
> > index 39a65e9753ab..74f8eafc035b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_dbg(priv->dev, "Enabling Safety Features\n=
");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     netdev_dbg(priv->dev, "Disabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_dbg(priv->dev, "No Safety Features support found\n=
");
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
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
> >
> >  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> > @@ -3099,6 +3122,9 @@ static bool stmmac_safety_feat_interrupt(struct s=
tmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> >       if (ret && (ret !=3D -EINVAL)) {
> > @@ -3652,17 +3678,6 @@ static void stmmac_mtl_configuration(struct stmm=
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
> > @@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *de=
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
> > @@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
> > @@ -4241,8 +4258,6 @@ static int __stmmac_open(struct net_device *dev,
> >       return 0;
> >
> >  irq_error:
> > -     phylink_stop(priv->phylink);
> > -
> >       stmmac_stop_all_dma(priv);
> >
> >       for (chan =3D 0; chan < priv->plat->tx_queues_to_use; chan++)
> > diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> > index 528da651ed7f..dda37b711eb2 100644
> > --- a/include/linux/stmmac.h
> > +++ b/include/linux/stmmac.h
> > @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
> >  };
> >
> >  struct stmmac_safety_feature_cfg {
> > -     u32 tsoee;
> > -     u32 mrxpee;
> > -     u32 mestee;
> > -     u32 mrxee;
> > -     u32 mtxee;
> > -     u32 epsi;
> > -     u32 edpp;
> > -     u32 prtyen;
> > -     u32 tmouten;
> > +     u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> > +     u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> > +     u32 tsoee;    /* enable TSO memory ECC */
> > +     u32 mrxpee;   /* enable MTL RX parser memory ECC */
> > +     u32 mestee;   /* enable MTL EST (GCL) memory ECC */
> > +     u32 mrxee;    /* enable MTL RX FIFO memory ECC */
> > +     u32 mtxee;    /* enable MTL TX FIFO memory ECC */
> > +     u32 epsi;     /* GMAC4: enable parity port for external interface=
 */
> > +     u32 edpp;     /* enable data path parity protection */
> > +     u32 prtyen;   /* enable FSM parity checking */
> > +     u32 tmouten;  /* enable FSM timeout feature */
> >  };
> >
> >  /* Addresses that may be customized by a platform */
> >
>
