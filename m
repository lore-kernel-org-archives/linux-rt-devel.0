Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419325;
	b=1/ETTnRxnkeRVPEWESjuJA5dC2p4+kt/JUFkEgcsQlYHVQxY99ikCoL8yBuzA8gJOp/I
	 QQ4bxDPt7V2fGHKcNNoLDVblNCai7y9w6lTd2qKOkvKDHLxSfGxHfivuhXCFLewWh+rRk
	 9tEmuoVo0R4VHCB3eti/NRlDwWVpdxd6E45DKokq/f2lSzH+zYUMvUtptAZz2XYsp9xWv
	 6Ps+9VXj+GvMzPSfcLY0v+ikRlGUxn0NcOcVKH1bNwJYPN4L69epgFBDkHUUMh1iHX5zm
	 wGmMlE5B/4g5YwoX2IUvoTnZxbb+X+AAa0s9/Zn65lOnpBlMNFZYIMgFuF5UI2vLXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
	b=Uk88IAbkcLD3c3jUs4MuvrR/II/nSk58hdFmCFMS8J35yA/M38FFPJgnaQOuf1Kxk9nW
	 bOp5ovinCs1CqJjoXnBbZjIMZF21fO/uttFrjTD6NrGcb+TIXejTGKW46XUpQIzqhlmY4
	 onODfQTV24W7eaRa/qcBmUxXEUxbMucuW2sS6zz4JAt7v1Gioz7lqDWC1y4X60q0khz1C
	 AemlVDP/ZcJY+jePc+j3x17KiW+gki3HGjf+0liC45/R/Wh6gwgLVV52ifTScQAbE0YuQ
	 whJESLIlhDI7rJ89APPVfmveml6XS5BdtYIx4gNH1/TXX6cz13uP02iutYIFOLxgOAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1PpLTWK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVi13k7a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E31606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1PpLTWK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVi13k7a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7UB1859975
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:08:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=; b=K1PpLTWKZBf5qlei
	9g1q0HndPl7WGsXh9ySVgz0tD8AnbfT0T2qUxzTQtgibxTgxtmuZ8hJkHnSDihi3
	l3Is2ehhWlroLNasVIaaMSrvwKjj/M6XzpmaHL/dgfx5evefaVEvryDzOQFzKz2/
	Gw+lUoE/S3HQTXvI6LbHC5yZ40aYHXDVebhqfeQ7Q6Jv8nfmhlr4Q+L0ivbYJZYR
	8JoMvMcvm45XXauhlxy3If+3HY6U9jZzTcukL2I4YVGMq2fcf6mV8yV7ThoDly9Y
	Hv432QIgKf9qflYTLYZxYqHLOB8+5na5qdCQPFN424Dpx/nvGYPu85APMxD8OoSH
	utMOyA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53etw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:08:43 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a182a840abso29713241.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 03:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419323; x=1798024123; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
        b=SVi13k7ajWS6C8ug67XRt/8Bkjkx38uFhmgOFUWoc55glipyt4xu9C1m8CGmwv3p6p
         CjMy+r9V6pQtQhVBl0+dgiZsIKHK2qt/O1Cvp4Rjn/GCpD5YUTCPu9V1b1Quj2iK1+6Q
         3f8wC9EZKJWsNQjlBxltsbVJcbKNGlClpRmPJotYvLU973VdNfbRiAhiWH6ji7hzwrne
         JLI/c2q8R+mRMdK2nUzTZJSOsBPE6fpOgK+6jAI5qiHxrIsx+smprZms/kSkWJRERO1s
         4pWVDD/G8lgQq4Y8byr6cd7sEuZRA+UmAPYL8GESbCo79zPG+D4CSqIng0x9ts2wnGlU
         J9Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419323; x=1798024123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
        b=zf1K0q/fmxnM7VQXrs82+eRmsFrpGz27W6FXlCbqKeUb8JJTrrJX8Cz2kljkuV1zqq
         21ZSPgsWx69+hJyTZLQYiCOispJc8tw77zs/h7kKTx9AmvUO2+UGpKmjBUFayLC5JA8o
         cPeF1i84VgnEfQuj19ZbqWYuo8IFVEZqbrjn8RGmp6alDP1H2mcp2RZ4VhkPnfrhDUoL
         TLV+eRTtAigGFVmw4e7RfQjRzzEfrtxQhnilql3/lcbiKkpvFyTNUejOZsnsnlpvCE2m
         zO2/e4C3j9R5nv0AAlO8h/zS5tjKChYW0CKg8hV2wMAdTdUleouh7YjkVIeJeehTu6w7
         GQnQ==
X-Forwarded-Encrypted: i=1; AL+hErG7Qfo1U6Js1gHc19Fg6Cl/i/ZShLj9jxdMHLxhLb+Ix+tq53+SmmlDT5WhfJT6GPbyVO9KGXwWmez70r6MfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFhQHUdOMQ8CYR04I1wxPho58GFuuXfOwR4fJNBII5lL+rCplmq
	9rzXj+U0N661jmF20sm2Cj8h5XjSb+Li3rqjZ7CAajT61ccUGNTNWvgZFUHcsxkrUEYOMINw3FO
	8SC1MJ47iubmN8SqyhsWJiTTEMhloiz985JzT3gYGiBdzjvpWvcQLIuS1dMkzmMgb1iAHgg==
X-Gm-Gg: AZFdTZcsyHq7UXCMlp6ki/h98RiDI46PIb5R5YE1y798BJZxpYGq4BI7D3mxyWZA6kd
	B3tCOtkH+/nTRU3eMw0jl+z/gSTyRokz+N1cjsEG8+cZ+h2A+HuoM1e9MMkGR5rpKhEE0Ev3PME
	Dy7y/xHFLd3kpldgEdAFV8simAIkC8vGvDos1fheY3gBwFtckxOA1c7vlvmSXviV1rWYQ4YAWmy
	d08AbcedD+cG4B5cAJrMCIZ1BwuW2lY+XfVUt0RPnNJx8wKghiKi+MmKl/hSaSW40aB4yeUxNOn
	xExJ2Qo2dS7DD6L5XU6EfKtyFZTaBSNL1JYgNV+E7F013HvtajNR62xM4OYJnRKJCx3eI6JhpcV
	BWeFWkY99x7fmaPRkaradnyxHDYgdj3/CFI1zmelhStGVMfPBsBmFeDV015+oGQ543wef4nDaL6
	5l5nJh3ZGNWnc=
X-Received: by 2002:a05:6102:160f:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7dbd251f3femr497706137.9.1797419322830;
        Wed, 16 Dec 2026 03:08:42 -0800 (PST)
X-Received: by 2002:a05:6102:160f:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7dbd251f3femr497705137.9.1797419322341;
        Wed, 16 Dec 2026 03:08:42 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm4895535f8f.33.2026.12.16.03.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:08:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
        Masami Hiramatsu <mhiramat@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masahiro Yamada <yamada.masahiro@socionext.com>,
        linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Date: Wed, 16 Dec 2026 12:08:39 +0100
Message-ID: <179741931722.16139.8228337106984083079.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com> <20261216064457.101474-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Gek30WNXFCZ2Fpk_Pu75UiOshjxlmXyD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX+Tc+NFogfnbm
 DZ1LL2jl1D7PnLMDiD4vlLH8CeDDgyHFhBpMP5kq0i8fgobTgJQRAxvraki/i04E2jwlTlGAZ8H
 XvXydncFnOzBmdaUAYjOxSMm1lIrJc8=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22713b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6vTdB_si73LppL2W0vMA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX9sGSHFZHQlu2
 k47NY/8XLnamfeJUI026daqvB+GwkmInSYHlNVlqSw281hxLPLGWjPGOPQPeS/MocxXi/BbUjEi
 VAqpBJmEX3WMhMNoArGJG3OvTB7VvDE8kIWph6W/bDCO27Wtijxj692v+uKhfEVplXn+Svwst03
 5TRvz91pR52/W2uEcxshg0TFIwve8d0ScHyT/q12ki5hpbb1eoULro+wi7zWXOi8v+nbq1C7Jb9
 fSMvU/9S+n2sRI0FYwfHshDh/BVbv/7eCELSp67GJ6ai6q3n+ZHUyOxO8bInIEkfRfm5czvSlbW
 vU1fCaZIZ5dSfyag8yxCwRbSy69CvD0DNEDly+aCxbxM0pfIokLiIQ/YzJ6FUdT9XiNcQxDRTxp
 l4T/HZt7IWE2wDsL5lqOUXrQefELUher/vVHkOcCw7wPr2m654MzJtuJUZx/GdvfnfTLRmHwq4v
 /O3CdcxNCfNZcSkaigQ==
X-Proofpoint-ORIG-GUID: Gek30WNXFCZ2Fpk_Pu75UiOshjxlmXyD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044


On Wed, 16 Dec 2026 14:44:57 +0800, ShanShanZhang wrote:
> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
> 
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
> 
> [...]

Applied, thanks!

[1/1] gpio: uniphier: Use raw spinlock for register updates
      https://git.kernel.org/brgl/c/27791b886049fc664dc2cb1cd517807f0895450b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
