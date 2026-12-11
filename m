Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978496;
	b=tX2niuJJPga3whmyTFXotbMoBddJgjylZT6fv2wGCJXxEnqjwSEp4y07rnoRbrSOuA0d
	 x15KIQk2Av118UnVgAVh7cZIxdYpy1QiEKV84GtenAliU4piX/Er/tMb2t/utPxU9JS+u
	 MN9ABs/Vdom2gJXfWSCvF2gkf+uY6my6XjSsA+TYk3gpGVX+buDloYKBWPLHm/L8E2/Yw
	 +QLougzdw7wQqZhqHA1qHuaIRhfiKaRHhrFcJIbl1MZhZKb4g2wIhlIVc7mBjVoe5Y/rR
	 4B+BPUm8d8ijJBQhCG1Urcm9sOwvRmrJwPNLNBAky4M5jDMkVqHZENcmsLfp1zLMy3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
	b=3FSdPbaq3pJxJWCi2QcD9/IZ5CCDmgUVhMVH/Lhrbrp9Ddx48bdSx4PX9yUAE6FL6wym
	 je94jMT99n0InDGlwGjKBztxXjx2rvUf77QsVS/1oQG8GwAcJ+GyRYjysKz2/mBG0u/WB
	 UjJYD2AfF91TE/4jr+O2MOpZ3ty6jFI0pehvIt745GUO9+235414hBJOx9Cyyc61d96bE
	 Q+PmLeeelZGXoJ7/eEr7JHjFigv6WcWEI+RBxmmTpm0QjC25iN1T0RwvK3XyXeLeMXKDp
	 YAq9bjQYuX7kCRCrBV7K8DULLuTHchRpcUsn5uPhWBFalJpTEhaFA8dr3MAaAQKoSvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ha1m81e0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzwlF9dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA98606A6AC
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA98606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ha1m81e0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzwlF9dO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6KAp11135127
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=; b=Ha1m81e0Eaz/6piu
	CM0kyjNOJPHEhsC0KDvAMQcfAIv943sfuUbaMsznc86rh00xNDhneQdlr5dBHkDY
	dPoIkM012O86z23z9bR1OqYQmvPJ9E/8YPbu2EAMQWUirwnOqxavHmnLBW8Twz6i
	wJGuRcMVDzJfvxfoLFSK8cG8DRQCXAzA8g7UCHS8ve6JDyr0KpHxMRPgbH8O61+T
	4XDYwdFaNSyCiObTvRwi/djebmez96f6++HWOmAzAqKvTjxVnrJAp6TEfuhk/Re0
	daJZAOypqilQp8f+9uS8HBNdzQPpXoEHyr0antGfjOFMxtxI1GLbDr5i2E0eWcFB
	9FUgPA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0fw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:41:34 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67c1c64551bso757222d50.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 00:41:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978494; cv=none;
        d=google.com; s=arc-20260327;
        b=HImFU/qasJWTvBGoqiZzCb1fIXXXgeO62mxCGrIH/svvkexsqR5enhNX9Oj9o9ypvk
         Nd3OCscMQTt25f3XuRxWB9sJyxQtf36XWUWP46rBcfl7uSuao5kem2vtdxIGvJoCz16C
         AkC8dlZh7vyWkukzQANELsbWL2kDF6H0CFlKhteQsGRiwQ0D6G/GxRvbY5FpSYgmAKIb
         0mogX3rfwRBWJR7W8OPdAYyTXcQ9W99f3ZHdFex/2CGmVntG1PeoI0r2EyrLNTwdnMyK
         6+re01xSkV+kKvqUg/h/TgNzgYZKPhTW5+4NyARMPZSyXgw+kJO98iACEDl3pHSzUGKm
         54iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        fh=wQJXRVrS7B8hMfodfOC3ZjpB2577tjsh+N7QoGe+W8I=;
        b=SpjVm0Gmi8NUzTQu6XyT1h7SXBiN1VNr7pMl2rFKL25KqKqqqrjUFUWVp44be9nD9F
         KHS5CQ+jf2RTHa8KLYoCjTziz0iii1ugTIudNM3BudXrItWurOWHpVA3xgWwnJ06Ikru
         8Swxenji58CZXNy13JEd3b23eibTQdQociqMDrxfh3JkmcKTLDlgCKUKgQHR9t4InSSp
         L1j2V4Px6UpX+FsvlnvlP1u/YsmgcqVbgdbUjQJRcgh4V5o6ydh7K4wlhWgoJjEAeNA2
         DiM9O6dqTxF7VoA8o7Wch1Y8W1vb9b6OZDF+VFPd1C7kzaxtWoDI3YNigkGnvHM1ZrlS
         IwZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978494; x=1797583294; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        b=bzwlF9dOzpUzSxrJjuZqpbgERG1jyBNJpZ2fbC7nafr8kArv8PrQbdmGsNsfW51NmO
         LvXbEIJ+1bxKunD463k9KqEziSh3EKWXanJc0IJjbsoJbES03HWBXRkNStYppq8M39Wl
         +W105/j1LuHxUlDzGFPNkvBeFGD/bttc5fAfxf2utmwZjVDG8nWqI4pJ8Ap8+iRK30fd
         3Cc2oo0wUPgOtD5oJhz0RMouNTWJ8n7c4Jz1L+kJp31ZXYIWZNlgYd2gjnIv9GECzbOv
         BTBcouesVeh0dvlfq+VnN1y+NuhOi19ilQWaFLoGSP80oYv1L9lAXRFHYXfhaZiDn+HR
         9Riw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978494; x=1797583294;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        b=xtTaA5UyNe9yjYbaqzpwz67NFAa+QrtAe+PnYqV2aPe2dlLHDVk63Qoju2bZ1KgBUH
         tGqunsk1MpI/xhCDKrJRyfJ6x17ibBKrBTg0JHzgkDQi1/uGvXhwpYr3EaEb6kdWjQR9
         lQEYfYUvpNAB5LUW39TwXJWi1eYsEay4LdOrnswh9/sK1D91OG4Z6gMtXpiyRNbADlbF
         8eztBwpxUEbdLJi0Vi2bOZlQHW357/jwLPWCLBW0DwIkvAKAJXom8NdvO/hC8I9Up1LE
         hW70l57W5RzOeLyl0ar6KESw8Co/oxSumIxAA6vcZPf7RsrAp0lESB1PjhXzpUW9WkWy
         qHXA==
X-Forwarded-Encrypted: i=1; AL+hErGD6tb3XJ3rhi46IQHL6poF03wrgmQRfDvCd58+DFfzuYy6SggSsKhEYX+x8w6DMOv5zedprkYbyr1ZUHUNsg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9oFpizKk+/Wv4sSmV1KM+wfjUp3tkRILEb8qVHT2f4mpaMquWV
	to92/ozsGNfJlL5Y6ALZ2/zkN5zAypQliq0/TtAjjYkvrFTTHgmQavNoZ9zqmztfWgfa5rvKNkY
	l9vhqX6ba8x9/BGwbuhz9lsxynO5VsyBEIdXyl+zLIOi8PVf/MEcshOwkCcz2QcuFo8iRktYd9k
	Dw69k18g1O1bnupq7tVBz7wzjPBOXFDH6S33Jvdgm8JyGe
X-Gm-Gg: AZFdTZdxj3bx3g1L8Abc2cBJSxbszLkhfUM42fqZN9OJ2Pj7iVKJuBG3y9boP3EA0qC
	fWrruvXXbzTCmbXeNBBP1jFOJwvosK2MOO/e2ppxZLfACRr4Z7ewdFzHuho+UfZtbN+qfbxMXDY
	pZvJwcmCu0OOiXHSRjvo9UAxFOXWrxayM9ljVF1Yfeah74GtdTq4MpoTLTeA==
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id 956f58d0204a3-680500aa1a8mr1715155d50.32.1796978493975;
        Fri, 11 Dec 2026 00:41:33 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id
 956f58d0204a3-680500aa1a8mr1715130d50.32.1796978493560; Fri, 11 Dec 2026
 00:41:33 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com> <179697770123.3307.10182967903138075081@kernel.org>
In-Reply-To: <179697770123.3307.10182967903138075081@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:41:21 +0800
X-Gm-Features: Aa3M54qBWefj3LX4HJLu_NRW9a4SrATDj1SR1_DhMJOZ93yxeit_XtN8mWCXWiQ
Message-ID: <CAPTcHHSQYNhu8Jgku4_qT+8A16udvx1dQLxiw-GQs+hsETGPGQ@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfXyp0ZOV0Ikuze
 wBqGnD3jRvvaCkNElB/PVDUk8Uu5wKCZRJ80TfzesxA0KdKXWg+Czk99R66hHr2dR3Nbmk/xM+5
 w6GELDmN1MuRM+kX24BKFwVhksIqKNM=
X-Proofpoint-ORIG-GUID: 20oHP-mKvhU3KR2au-b-Nub1FmWOmZ0i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX3QS8KdTML+Vb
 WHU+5CnRwrz6XObSNGgAO3ZtmnYm7iZFGoLhbccFkL40Xar+DwrmWMI/nDzARWy9+WkIZ0ROTDt
 1HhJ82Q4cSbCdmOwNIWyq9lODGiRssOZXfm2xQ6NbhWmBhhQZCUIPo/E3EuKPyRXm0uM8NAep8H
 LJokRLyfO7ykmLoIKPvI5QHcP6QnMzz4QXKX4la88LtBkfIuo5/8ftqNGAEqT+JCnEGcaFR+jwY
 ZyupVtnxP/Hzj8siP8WtE+/RWHksaWpKPo/KNYp/Xw1RnyqC4GfQ1qZSjN7Hk/xmaWsnHpeLxyC
 Mg3+A8tZj4apyH99hNy7DEJVLg74CHkPtTKpQZgYxVYyyRtKt81z/E6kiuo5kemP0YPXvtLzbMb
 cCAhDUrFc5E2+F9IKPP4a0hhY/z8Ma+MCQ15ZThBX08diQMuDDHF0xU+5M5bVbR9qUb/t5BSkye
 H0vZjiDSlC2pJit+b5g==
X-Proofpoint-GUID: 20oHP-mKvhU3KR2au-b-Nub1FmWOmZ0i
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bb73e cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034

On Fri, Dec 11, 2026 at 4:28=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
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
   Hardware: Qualcomm Nord 8797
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
