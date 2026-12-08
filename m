Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697174;
	b=PKTChYPYea2hXRklEfIwVsjOsFZHAvbH7BE2QiakToY5QjMct1nxD9TapLizZpRFgWpA
	 sxc6i697V5OR9Zg8jrxgbUzWRmclnpM5Cc/o8W1K1yurN7U6kQcCiBGqw82sU1oZ2cgeA
	 qCITWRxpIJe0rK1Slrw3nhFASK7zDEbgcV8I2749XYHVlPSVDPWTp9Y9Tf+vLO5Q+PK40
	 zXOgVux0AcdaxG1qHVKdBuxrJ5iPYBrh1fgbtTldc3cQ4w6moTR288WffbBvS3dylAYI9
	 kvzC4tBQ+NL4sR65B5zfvEcOaHrdL/o4LD4IcZ/jxhuODmC33Kthsg49QqM3yN+X9Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
	b=gfs1IUz72MC4SWzo3MqKXrN1T9LanE0yLV42GnR3WlmPI2eWHopoAJCLtS/NHYfwWeDj
	 Y3YyXWavgaFyMflB9mSTMEotfl1870/cr/kCz3/jqQJiHwHC8YHQh8kgdlnlO6sSc9tCO
	 GO6uAVwO/2GI03i/9xxe2Q4C1Ia7DqlWfXHFbpngYJtTvlwTwaFiiLeCEnC6qBKD5gEbs
	 ZG+T9YVqcWWlWX0XucOfQYgtX6uH/JLdjK0wFcOx49QVN/yLW1txpuWeccwMm8p/gmo6m
	 lYiQpg44CP9c7I2LGb2cBO6BxvSIm4lyz/6xbU60Vyo5g8tnq98b0kX/SCCCq3sD0Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5bKliIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D329606A689
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 02:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D329606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5bKliIB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWIJ956413
	for <linux-rt-devel@lists.linux.dev>; Tue, 8 Dec 2026 02:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=; b=ICeEwAlSBo0x1UMM
	7YuOZK/C6exXsPcNU99y3xz5eeTFHyHBrVTA3YKnKhw9LqLggBgomj4aY8Iq7H0C
	4qTInf+AuicPLrJNLdKMkw7n70BigDnqeXdnZ0cVau0P0LUFtghjeG3ISDrxqNYk
	i8sHxcfKatVWBCQNYs5s8C3XPuEHExYFOZ39TiyOPmXjee6le1vQqVRfkQzAI0b+
	Odi/ciRQw6Ju52p5dUI79aD2T3Cwjv4oF5EFb7B/r+3jDKgfDzgC/Sa1uTYSTFo7
	faJkAqI4/Ozf4pNBA78dSQYst6v2AnnHG6MquoDRLEqUOaoF9LIYSv502Z/NQbz8
	szoosA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcrxfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 02:32:52 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67bec5d62ebso6673960d50.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 18:32:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796697172; cv=none;
        d=google.com; s=arc-20260327;
        b=F11jUooYeQLKlc4wDXHccz7K47qQn5FXmgOKPryrLcL6WoaCDXBhVF/y0ovhG4oSpn
         olHl95f11R9yoBHD/eBVZ7tePYkIWmTZKhomc6VDr+Q8V1P4+NQITP8smOjwWD8cGpK1
         6RM5x1wbB6KSJzi3NusJzoJz90xapbeajr8+Ewd9/+9IO0iHViNAvikVO1+6ldfda5Ab
         iwNfWQEN5q95Jyd+rDfwTp77mDWyZ7S4JYx4CuJwYvZuYhifBIC/O17/nhvSyqXW/qRg
         XHpIFOSwBep6iR5Et5oxOmsfdJyb8tTLIKylUKalGG8EKRNLsCm+TqkRaBnytQ5crIEA
         pwBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        fh=qrTWsiGXzqGsk/luOedk1R6ypSCQoBeDzcE7/xTBqLs=;
        b=BTk1ruIBdACGSTfbqBGzgCH90o9+innjaLo65ZhfisQtp80qEjASzd98fXiAdabm3z
         FYGLAqEPrp2aq3+JN6rOJkLhoeyi3R1TnKjkxpJrgoH+/BM3rcHiTjjPUtBV53bdPQ8h
         3abGEIpMPlHSpgJeeTfqsXozt3i+NWT9faQVV5MIJ2vpW0ZTZSoLw2xJgFY601s6LpVa
         v0S1YUmEwz/iss2usoxm2V1ydrflvJnTnyNHbo/eTbXS6mfI2vtQZbt0NyZAKKJw5HgV
         oBJBGCHmCXcI5adnFVwyMoSTNEv96yN9m68o6+FSRhuP++cE1LlYNA6JTBtDLuByseRs
         +6RA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796697172; x=1797301972; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=A5bKliIBInqCStBhKyE+nFPtxZW7/oBSty/y+rcUYNQ+JKmuCl/o0xF2yBonVQz9zm
         gh5z7GMcFCXHj+tkleY0yjCPpYoHB+zj/MG+6EhJAjkIp1KdqGnY745vhZLHhHx6KCq+
         7rmAP3BXJyHEp0ojYeKdagcEOXjoQ+QBi3auugs1eQiEX+lTzmuvRZ1G48zm/z9ypOnw
         LuxamwSDDdMicfCcOc2clcYBtTe/tYt1YkAk84d3pNVXA+udlJqogH8sUKO4UBGobZFs
         jhQUrWVsLj5xHuVkA7ZDK9scfD2hsUYaoZDc+7bFW9vBUF9C6DbKT5EI4euJnqXmwbYC
         Vrjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697172; x=1797301972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=WTXAqszk6vax82SalR4fmNfJBeU9Iimho6WUhYLdK5PkWAf/CBgbgE6LfexRjZLqRv
         zHT12hUNP626zB8e0CPjLgTes7vpp0gM1Cs2g+3UVJxkpIULKqWlM3s0314FRQik1Hr9
         ZiXNRKEtK9zzekEqgcX3vIVSC9ZbrNDwr8CmWue05hCYq46E5IPk19hL+z28hHTnRtYg
         OSqcPH/CDbabLTMrdTHpY3i+j3vnKciylVwZQNjpiEjzEbAgFp11xk16Rdlv2GQFPRw+
         n0zxTGhaz2Dmym04wmXQ9xYHfQVx5D0S7oyEKpoJ+3VKU3sEHkSsyLd3y8iTC0q9IAt0
         kywg==
X-Forwarded-Encrypted: i=1; AL+hErHALb+GUTBdxp/ktflWOhaIeCGBld5+UMUBlIqBcUVnpTy+F/TNg1mwNvIbSzZc+77lXon/Vfe0ZRsyTGix0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF45ui/apKQnxwj6DgLGqAdEkS+OGwZ1xBoaQitOufPKRShfK6W
	fN8THsTj3V+ZaLxq59vBrB/e5gwbIHmFg9A693wqTAQLQQ8sIoVewmtjWd4O4AKeLp24yDD8nSI
	szDpo719aufxcI1kmbshcAbWoVpNENpmOIx0tr7G9o7DmBOc1ZsF3SCP4zxSNnKNez2HZsbvYFA
	b3EFOkF5pwdCTXyXF3+4j50sKmMJHCyLG3kL45cCTVfEkZ
X-Gm-Gg: AZFdTZcOhK++wGAHTeAeSHplw3xaioQ1PjZio3oPNsXCyirCzg/xlKPgH2h3uIqz43s
	p8E/lE44I1dzQeAmPkdS8ukyUdgkn1Yfvmyhd6hmHEqf2/iFnZhIH2dhdb0LP+s3Fvi7NXmifiz
	I0/AixuW56AB/tmxZ1DLLhpNgNiitHFJmhGT8ZVZix3mSVt5J56wdGzc+HXg==
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id 956f58d0204a3-67f7244c606mr4174079d50.93.1796697171965;
        Mon, 07 Dec 2026 18:32:51 -0800 (PST)
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id
 956f58d0204a3-67f7244c606mr4174068d50.93.1796697171507; Mon, 07 Dec 2026
 18:32:51 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com> <179664591192.3307.9932457537290365759@kernel.org>
In-Reply-To: <179664591192.3307.9932457537290365759@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 10:32:40 +0800
X-Gm-Features: Aa3M54o7-9odkulgQrKmR8C4bFcB42ajkxj267otww2p6vl2XPAup_63B87eITw
Message-ID: <CAPTcHHScMvdevHmj0iRavm3Fs754HLcd41oEJ7rhNJ9EyEtszw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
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
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b176c54 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=5gh2P14Abs8el6nbJ3QA:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: ikkyaJnXuLA8tvg-iB-y9NybV8P7XVOw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX2evB/AMBgd/M
 I/rJKWv7Yy54BTi/cUlZzCLYQEGKGBNXnNU87LScEh79Z387U4YYysJAJCH4725zJrDgq6il0pH
 4I4eY7yiMGzobRHn1GaRMFUzOOAKzV1Emul0JXMX74DF9OOipjzETv1/dzrmUST/OilkczlNLb+
 e+CfxyCuTYRkvxA5hDLWuqZpTtzcAPaapiI7NPgS1Oif7y63HRdW8xDeRHouMPgqJwqiAPXVqeb
 PE7eBn7YXQWKEc+GQjX7DDo6r2IIDGCmQdAw2Skr2srZnE606dhFbZ5Bt6FBy7YPnI6fAXaxZBm
 IN38AUj6XPUlO36PU7d+rzAPTMvmdla6x4+Ybj6qyKK9rkpR+vG3DCKstj9lVUkAKFJ+64u7mFo
 PxLVFvVReFOA7rNGek5lO4HZ033IIkaMasG2U46cnnygXK4F1oZZMFav/kkfcT4qdjp5FELqjUi
 V+e9wbxLu1OxuHt+Dgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX9nMz7cKEXuSA
 AEkQICzmu463CQovosjjDK0cgpuoFV8cIW9NFB6atMKkq56FhC4wgOzWdun+FYVJgp+qJZJVo3z
 edYQRiT0tTUBsyUeYjI51Kloy8O1SOQ=
X-Proofpoint-GUID: ikkyaJnXuLA8tvg-iB-y9NybV8P7XVOw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080009

On Mon, Dec 7, 2026 at 8:18=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

This change was tested on qualcomm SA8797 soc, the issue is a random
issue, it can be reproduced in 1 out of 500 power cycle loop.
With this fix, 1000 loops passed.

Best Regards,
Hongmei Xu
