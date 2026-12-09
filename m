Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826114;
	b=Stm+fbcGMBFKh5sDbbbjRUMcbEg7NkWhAhbOQU0YY9CZecVPYEqtzc77LYG5oKdPlHfe
	 jSD5CLpr9aC2AxzCt1W7gJZdtt25/L54lNtuLJ+Ci9yopvvqguC23h/3j2iEjc5Y1Vek7
	 swp5CZ8JWxZrLuHwukVcz/BPEFbZ0nsgzdYGM2KaLazv8kHUFouLnms4O6JUQmzE4YuzZ
	 uRK+bLGPYKCTh1SR9XO8VP/3H1MYtwvmD3pjd6pskI4L79RV8RU4/n72grkLs6WCS4jH/
	 OZ/8MTIbE97+kSxnRgh/XJf/qfBKpDxK9FEaE9OyHNNtZT73/GE2G5QKI5JeR0uY6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=;
	b=xxatRZ940EbeSDrHGeNnoFsjGmU9ceuKJe34AAruhk3g/AMVsLVCypXwkplNFyE3eh4/
	 kLarknit6EqS8gY9TSwqwlQ8+FkIFRNIAbW1To211akSYke3IYJptPV+UAC319Xy6BGIn
	 i9UWGZgGNta85Wjmxuk5ZCBE9jKIhsPxtTx6DbbgBtbnigqjsUmn00gs28CYzrJT86y9R
	 KpzAIsU4/5lhr5BinhQWOb0qgMkfqQx5xbMvES6RBUr5cFUP1yYrBn27IRqB2hrGxk+3K
	 pL+hW+VzxoJxyrUhkz9KHuhg6yq4nFjMNQv9Qoz0Wqx/Q/amUifCRGSJljzEGJZwRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtCc+OdU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+gaMitO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC04606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 14:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtCc+OdU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+gaMitO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkoJ2234394
	for <linux-rt-devel@lists.linux.dev>; Wed, 9 Dec 2026 14:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=; b=NtCc+OdUT4g7QIQ/
	lV63TuV+amnfCuWtZ0VhMMg7/GugWhBepiICe6XOmKvmj91C3fTX4RlVd9YdOPB+
	1/9zOya/sgX0tDvWcRGNLTGdFjyUtDGCtDVKXFcTJHTG8su89e8NZljeJWjVmFBW
	XdJXXUq5QLzvdI3jB/MoGkOTjo0Nidr9PoTeDbfdrFu+jn128RkulJ88M/6gupec
	ZHB+enM7XKvFAxWBPUFi/tHBlSrpMbUGcqwxzYlfMx7+ihlruNzK1ipHxsDXcQm4
	B/70VjFtWZUHZjxqRTwVxgAmj9S1kme8wmE5cFDcsHPAtTAR/An5Fzg5pVigQ5MM
	9boJ7Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 14:21:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so16526141cf.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 06:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826112; x=1797430912; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=;
        b=M+gaMitO0BbDFaTgj58YCIkHE9Pc14uGrya8CXTa3pyx/RHMZSNWLHnooAfRZdjtIk
         Ig32/v3XQuuSBhBml4xRH2xGilTwDROThMr92+wb7VqNeJpPeVgzSaj/k5t9NCg3SxPP
         OQl4WAcQA7Ti1v2CcVzQkjQmbUbib1KTTTcVC/eVkocKdjwTyF25GzZSXsuA633o1ajQ
         E71FUmM61L9EVwf5i0LrLEZu3hIoiAJH7JRW6LWImhLLrdYvQMz0JWo7sQ7p8Dzczwf9
         PSAzBNeq12yG4JCOzLJdHlXoT8TXm6q68px+DYyYlz5cAIMrUmIMH6x5i4mdE81a4MC+
         wFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826112; x=1797430912;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=;
        b=2vKK7dPh0Wn+p77ycRsyZ3TIGtcl3q98xXuKN9Kg5O0hWZYNM6jJzvs75QhmRlIz4n
         t19yFFV+GYVpEIg45jaUhvYv82HOTSPVZw+cnJF7WIyQggNj2RrzgJdP6ojcDNKJ6obW
         xe9+OFVBfLCbrqYAHHbVUXxcmwfdjCdD9TptAFETLBZIc7752wmS7wRwQrYMTYRSA6Zz
         J/dLjkujobBkOzae1DTSlrtkNwKb58GGcg/efX5LsJXqib9ykeqszWii8BvfI6E4H95s
         GxhjcvUkZoJ+lC3tiMtJnJZZPFfHmQjO8J8OVhmdDdP+zzX2h80V50NDBP5n7m2gcb2U
         DjUQ==
X-Forwarded-Encrypted: i=1; AL+hErHnUic3r7gnn3zAiUlokq6wTLx/JGFbUxb/o6Ije2vF34bsoEJUOurhY8xpcBsN9j816eN/54kkLviHiiP1xA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+71i5e00MTkagtiTsFiTnD2AoAGmkWf/kuEVY4DHl6h2jW/n9q
	uTxKYOslCZ4xzm+QPpqJ7rVK4Za8c0PNsZeOfcVpsyXKIyxvyg5gch/SkcmU/VTBSyq1hG2kXAI
	qpj19Z3P1Tf6ag7I3ouUTS62f+05Vv6J9/vCCN/TmxgSZo/6ybGTrQunZImVXyhBk4Pwf7Q==
X-Gm-Gg: AZFdTZdLJ8hQuF9uKCrThcj5HWpSOr6Zi2JJBu92UwG+jphmixHH8IUgj5PCBXhPj3o
	IrdaOmgmBaeAs21MKmJOhTQiyVTmC/tKRyU6NM+4esuiEGIivWm0FhVUfvQBFrsJ+h3U3vWG7ga
	O7FJzWsCMyg0IMU8yMatubnNyUa/Zzwimm0FFLfDs3vUfbBiGi/nu1bJ7JazAXyw4rgDoBHbj5O
	lM/hXWuph1MZBd2EkbMRtq6yyYapo6W/R4gQlAZHxOB4Mw6MD8Brq8Edt/AHYqf17ZvsLKuhkqh
	k7Rbe9ud/CVhu9RyHJK7ur6R5cvxtVuFog82/QmJbhF/EKUZfmIQPq/V/tV4K2ehJ9T0jedvpG/
	5VatBn3V6uxuAqm6D+cEggqLCYdR2ay6bxYPJaO66aqlNtSvEJSWI0mJse8yegLmxGH08w7ChD4
	A+m4PR6wKY8kkjp+U379OSGu+N1ye7IxoJSdBUgOQ9iLw6+bV0ANCaZ9gHijgt+g==
X-Received: by 2002:a05:622a:2609:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e7da773c3mr38281861cf.67.1796826112119;
        Wed, 09 Dec 2026 06:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:2609:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e7da773c3mr38281221cf.67.1796826111487;
        Wed, 09 Dec 2026 06:21:51 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cf9aa0sm41396695e9.9.2026.12.09.06.21.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:21:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Gregory CLEMENT <gregory.clement@bootlin.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        Alexandre Courbot <acourbot@nvidia.com>, Andrew Lunn <andrew@lunn.ch>,
        Rob Herring <robh@kernel.org>,
        Thierry Reding <thierry.reding@gmail.com>,
        Ralph Sennhauser <ralph.sennhauser@gmail.com>,
        Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/5] gpio: mvebu: resume, PREEMPT_RT and PWM fixes
Date: Wed,  9 Dec 2026 15:21:48 +0100
Message-ID: <179682610624.61659.1558309805086265395.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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
X-Proofpoint-ORIG-GUID: o_4y_6BsUkDEys79OHM9pPuO5k5cZzzq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXw759Qs3IJTvx
 EAT8EqKiA8q6pjFHdyLoXAgUwA85iwDU8QHDU8jD8Lt9Lfs/d/FnieFj106EUHCb4yGpTmdFGzi
 2ECwOlx2or9dLGMGvJxbU9cFN9DuZ0g=
X-Proofpoint-GUID: o_4y_6BsUkDEys79OHM9pPuO5k5cZzzq
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196400 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_Xy0ymFTXIcjEFXr7KoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX0VxorNRnDo19
 y5QTcX5l+4CnMYGFWa4yELyRKthI0mCCDe9LN1yN4401OerS4Md2wRI4X99o41KkIgYYBxirNwH
 WkDYZvQFmBJ7EO9j5u5mDBQu3uAYKKFCt33SKL+//1kRSuzsy1MJTRqxNUakWbBpNzunyF4QYAm
 MB9U9W4B6dwt8V3InQ7jMXC6YNURHKHeb+znSvL0BKUInWdITH3UsqUN0VRJ9W/oLq50cpBeP2t
 jlcwMARRNwrA2R0BWhe6GeX9gc8W2D+BgICddP+M4JjkFk3/LFLELAc0U4yxHFIeIFgoIy/x1Ov
 wzKpeaa1NmuKsRULETdnRik+EEnTliI2Dlbhzb/pWhY1AFqBUGZZ18bWwjE7uUdLZgB7U0zVosP
 aX4LenAsl8Fn3gccr9bVvoY4x7Tx4Eif8rjLqGB2g1Dg381dY1p4yMg8Y+5cUdheaVbq0gMTaAh
 iVxm7F5Q6D7+5SWn1Cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1011 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054


On Sun, 06 Dec 2026 01:23:36 -0800, Rosen Penev wrote:
> Fixes for the irq mask restore on resume and for the PWM code.
> 
> Patch 1 extends commit
> 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()")
> to Armada 7K/8K. There the
> driver used the parent's syscon regmap, which has an ordinary spinlock,
> so the mask/unmask callbacks still slept under the raw gc->lock on
> PREEMPT_RT. The driver now maps the parent's range and uses its own
> raw-locked regmap.
> 
> [...]

Applied, thanks!

[1/5] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      https://git.kernel.org/brgl/c/8b666b6a7c6e70e22665ab082c5f7b1a15680def
[2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
      https://git.kernel.org/brgl/c/9615e6b160d0a9d9f826bb155795b101a4ebd897
[3/5] gpio: mvebu: don't re-mask irqs unmasked during early resume
      https://git.kernel.org/brgl/c/e0c5493e4b3963d56077859f1c3bfcf915a8f185
[4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
      https://git.kernel.org/brgl/c/5576f17a4cca87864ec975492e442e1636b7d743
[5/5] gpio: mvebu: report the PWM line's own enable bit
      https://git.kernel.org/brgl/c/7808026a0a3e5236f216e1cf41e665484632cf48

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
