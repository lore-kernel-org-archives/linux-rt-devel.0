Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874021;
	b=EgmAXfXqWv9AKucNz9kdej/M3SqTH+ByIZi4Ofbgz/4vv22nQEfzzdnSye0jPV/NCw0Z
	 Lka4CQxJGZ5CDIjE58SOxUQor9cPnVxiq0rf5xEygFAyZbGntv+Zf2f/Rw3M90lN04T8n
	 enRwgviisufnpJGvQJbR8ecjjxN8Csm89Mi/Imtt3y4qrLRyCbkyVeoSgNUZVJJVSBZUG
	 ALsnw7Z+LGunXhEu+4maINz7FuNl+6wdGKScuXhVRLaUb1PDw52RjEgwbdlcL5XI6RYI8
	 A+A8nkMd0cHP48WxcHiXrQAO2JwTTdPG3YGcKCMxiO3/o5RsX+j1XLGPC4TbyIbkLdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
	b=ie8GX6VBTCkf8QO23fn0i4oXVYJoMErdy4WbCRnJ8Bb9UxXZvUPlRHCWHZcCgdQNh1+v
	 WQ5jkQ8lLv17SrY1gnaE+zp6tuNmsuZ0AZW7m/3kyZhZLZsVbTCy2DqtRRyLSGNNp9gJA
	 m1nbtMB3qNfM6aTLVuDpmNEfMKW9yKyJB2u+55e/Z/FTh7DZST0JgvoFQwUjdnGDK9N0S
	 8VC6l3RYwQye4Zos8IeAJ96as33mdW2+3KhFHweG34KeC8OBNMIlbPgmKEUA1zu8yhOiZ
	 YlAzseGstV3msNpE23sqN6bBB5UU8r/mnGvMLNPxJpC7TXAzkFyvs9JOVseOewJHJAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dQoG7ha8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B00606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dQoG7ha8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2DTj0513244
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:40:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=; b=mc6Welzba5jnEQwa
	m2SZbnzqHfdjkTM6lXG2jEipw/vs6fUNyEHR3kLncgQ//Mtngz6z39jmRo5rORlQ
	Sns4Kz2Pyfkaf8qTerOjkz6TAcfa2IW8Uh3w93qSZwakH155W9xdew1euf+CYkaG
	TjquxQUu00SH2VO54tQ4s/Yo78VStkVyHykDSI4iEMTX5yltdonXK8dY6i4xKneu
	h1z3EC8FMV4OxrLboUDZ6yTMj+PsFIGICM/Gnov2SYon84upOyjLSNIO2UEe81Fg
	9UiQCLcisZxTx9I5qu1yB2qK4+cArDEh/sQnAORR8TUJgo8U7KPR8sYQ6LS4fDqj
	RYGGRQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k1vms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:40:19 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6804505ebe2so16815d50.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 19:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796874019; cv=none;
        d=google.com; s=arc-20260327;
        b=sus7NfBz5cXLYMWUBH5U+NsuPZId0KgrAvqehFVRnf9rCNkLygVkUNTGZG78n9RJHT
         DNsfxiTbXsd1w4FXIVO0Gb0Xgc+jXOPnpPkpwXRS37PtRgfMEIug3wTrl5U4l5cle9mK
         i1ANUz0yVSxkQkmH61WimyDCTZAbIu9JYhOMkY3MOoFrMloB3HHSWm8qMkzv1j+9cLDw
         jd/xwuOyq+fbAggjs8ePsEfzWxD4UnHvzBMar6duneaL94bBTX5tTTWNgzlgBW2l/DeX
         kLMGqyHQXaShmxjsgEXipUq9mMDLMUFvBgli/6JNuD0t32HEGXXu382YH7wsCaPTXF8K
         liXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        fh=ix4SEsQv/Qt6deuDXCleCDjvxDtN08VxSUy0UEVBxO0=;
        b=VkBg/C9m43EYZDsGRTZ7zzQunMNHWBxWZEDpb7JuEIEjnYiqfXfSWJGhIcvxcKyhGT
         r0tB2/8PybsRLIMZxCfpqg8/Icpftkr6I+cnwaSPZHgOmGFPNmyw3NW2e4hNqoQQiW5S
         DUOBzp6IAmWOc1tkmEhuTC1jfAObX6e2Vk0Xo55sNMvMVwaQSv+R+NALXxPoMwYmyFMP
         HVcFLOdklQWfDcQyuNqxXXpiOlGcdy9SdxzmdziABzvV+46VBNxYAoP5UtI8H3whnd3g
         jGUAs2uXUBMjFO/Y165IhyJqg6nJRK6FCF2OdbSOdw5/unLdyWU45Y1mezV0VRvC6f8D
         ipJQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874019; x=1797478819; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=dQoG7ha8sKH5fh+ESNiX/g+OeIT3gjN4wab8EajAlAKvXsO+hAYYXlPLvgulxiD0R/
         FS2/ychBe6btWj30thu16lysMr0OT4KLD+nmU1HMCJ7QZm2u48dRUqHTfX1uSEcfWlJg
         JKtEvD2q5whMol61hzjG4v4EqkX+ELkSSy5o7KqACnvTLVbE1lr0wapG54IESipprEv9
         ncIkCkTTklkttT5tGh/ZnoJATfyP76BjQHBkWaelPMmse84jfmNln17buMugWRRuNxOx
         mdDowHRzMUP1tzHbOkm6MkWcFr25lFHjeaB4MTyFToYf9+hMATZ5YJhEMiM9e68qiFjb
         a9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874019; x=1797478819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=Lbp5lg1gvnMOAXv+/W+UCcHtDBE4Y5M/zr7OMSF/sjgAxMknm3O1hsE0na04Qe32Yb
         Awi6YYFCD1+AtuQoDBEQ3m6MFdfN3ezv36YhClEKyXFJTl1wQ+aCoVmYY1G+oILBXj3U
         YF8ai9YDkRiCdADM1icq8b9hBFnAbJCG3MqHv38rqArybSUzydY6X7LRiPvAdO/IYfwp
         ZX0rhhBGr2wuMnCNjZwSOctB3e/1m+RShHG6w+rPmFmCVEn3mqokjgzPAcT/YE20nqFo
         3BYUIDYw5oJ8Fx6YEnXRNg88J9sSgbAGnx5R3IEaQ0Pml93MYEreCfC8sMJaX0U1yrDn
         2HFg==
X-Forwarded-Encrypted: i=1; AL+hErEe68H/5O9qzfKkXL2GtcWiPqSJkQAlX7PpKFmS1NW4RGBMr43/wMvPvBl5Y0IByYVWml27Ua2BCbh8eq5wnA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8PIdV/Pvpf0Kuuz5IizYGYXpkxoFjbmrEqzQYSHPLQtSYjUrUL
	IYxAfEESXY50q7icZnsKJRpIFAOlh13kfSvbQHwCWstckCJRj3ws2Nrd5AXweZg0sDx493iwBHr
	OmCObjmksNQEPabLSF5yv5Jwe98cDvWHBmXHTUR9knHrz2VBnlktz3QCdd/xRATSER9wOp18lGM
	EgkBrICTwUxNUqPhzZ4u+OyksLwsCrdlRypLGngOIOCaBV
X-Gm-Gg: AZFdTZcxyU1tUMwmQC8tRbClQyw5rqs2b4cZql+PrGWywkSz/ngDkhu/qEfbv6tuXi9
	kFMOcMksJnHAl+owYUo7oshg5HFFURsQ/mbiGlX8051/YqcKLA/RiW6VIZf1PLyBpOkeYqyxdyD
	AxIK/Wzho2cKfaQ0Tf/UW0AAoRrlOOu17ZMEfTnTGY8K+HdatH8BkSvrop5Q==
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id 956f58d0204a3-6803cbcdb8cmr788924d50.16.1796874019130;
        Wed, 09 Dec 2026 19:40:19 -0800 (PST)
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id
 956f58d0204a3-6803cbcdb8cmr788902d50.16.1796874018728; Wed, 09 Dec 2026
 19:40:18 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com> <179682044002.3307.1803714194895910268@kernel.org>
In-Reply-To: <179682044002.3307.1803714194895910268@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:40:07 +0800
X-Gm-Features: Aa3M54po6J1xjKtDHal5a_9xWw27t_vyjjnkYZPtiJrOi-4m3D_hDGY_SQRWX4k
Message-ID: <CAPTcHHR7HD6MtxYezKkM4ck5P=yOiobezYPi-ppxkDODEA74-w@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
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
X-Proofpoint-GUID: 1B5S8dWAUY4KxET0688GeyMgHoPn6aLl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfXyXU6S32bsopg
 92LmUo32bkyFxeGXPS0PaZHze08UDixw80J6gywl1WfBFUi70WY2YF7AWku/5W0nWsHZKlxJCh8
 TQZoKOkA9+xuybFtS87qghRtYawOpPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX+Iikakm8HV1W
 1oxAqc7cFMH5dnWjL5NZs0BgXjit7Z3tWFBKsXgmp9R/CD2rHkH5u763azmAlnp7BzZ3dFYjjWs
 QkAy5JpH7+a/6ogf+JWg8ZlgtaVBKR9WZ/LjybW0ZpMbbQpxgWiOjH9eg+q2dlaKbI+CDUcPOXh
 NFa5xzByKiXLMNZfTTJiEKGPJ4nv8ksu2mW2rwZ9pkHWfo+Pn4T5F+asq7HsKzbnWkkpZp80vUs
 1xzLj8ARsG9gHBrsIbVeFRpAWUIJBYoKfPR1Pn16JHUvciI2SMxmXdeeXPooZqkkwj4O84KCQgk
 OQX/kjuAy39N1XqxEMPFiAgtEXzcAuJOhaeU+/ZdW9198pEULBJmjd45Sw2xBiscHudANj43Adu
 xtBirP000b69TuEiEVzdxpG6AYsRo6EgfrOmzAL1JGA4IksEf3ohukyN/yuZogWCdj+27saYLVl
 lnc8h61ojRbPeK3OVGQ==
X-Proofpoint-ORIG-GUID: 1B5S8dWAUY4KxET0688GeyMgHoPn6aLl
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a1f23 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100014

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
The DMA reset issue:
   Hardware: Lemans 8255, Monaco 7255.
   Reproduce step: Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
The safety irq storm issue:
   Hardware: Nord 8797
   Reproduce step: Loop reboot device 1000 times, device crash (caused
by safety irq storm) during boot randomly happened.

Best Regards,
Hongmei Xu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
