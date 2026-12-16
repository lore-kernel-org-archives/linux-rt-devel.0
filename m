Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416563;
	b=dbLbMHvpQqoahCvPLpxn7fa3Cuw9xu/ajCkSrBvjnBl7vs5TVMd4d+kJuWdBhUNrhj1L
	 EnsyBnU9jnRBvV5QRRPvf9pt/+4UD8B+4sR3HGGh6qlHhmEXMPrtW3lH9i8kWN1j36yj1
	 aE8quoKixQrh03OjMVntM3p9ne4ZgdDJCUvPvl/1bqa1PW0Y6T2JpEzNvzJhj8MbKw9Kb
	 OsegT1isoLD3OSf7vj62HTZJCGqhoEA0BDjeWhzBJPgyK0NmSwd1BvjI64y+b3/ii2IAm
	 lwwVdBsGpFXdR5HtvHVjnxEjCY8dhLoyyqqueJC+hsRsYlG0JlM4m7+x9W65Z/K/8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
	b=lcYS8e2YUkddjvZrN6tC7RMzCph4q227VZysYL8h+MQmlW8rK8Vp2BmiBqgzac2uCr9O
	 tROXZNrmuqcikF5H7Skiw0aoN3RyyN5HoObVEM27EhHMcdbNn6thcUs5OyxDZ2KZuW7gt
	 Xjq4KW78yIutSVhyA0vuJ07o5L2tEPSFWKrTe+OXQkTCGRFKDiQLnFWQisEpCbZBAwRu9
	 Ydmn92mFhlZP5e4iMwye8MigtFRpw/KPeWVHP8QjvlrX10bhTbmfCjT6TXKWLBtVswouO
	 0myCLqfQF7cjYve+jU4x3IDkrvF87D92DPUxnNsdOICrpHxDbYEMfdbypakz+8iBvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=du68WH5A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91197606A6A4
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91197606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=du68WH5A
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BE7j1559072
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:22:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=; b=nRRaVz4SYdQq519n
	obuc32avrjscL5B9Tny3vBA/8s6GaIYCgG12gguZqbx9mlOjAOoydPxYCLrNs9Sm
	EhLw+lHNywv8j6dgRRaWxYLqgT9eR3Dl3ETmsG1/kp2PkKs2eyof7y+a2gxqkAxe
	pzgK/f2fYOuRAy/opmghRzJXqhEjvM52NPASaEPx4g+2zDb/wnB3uFfZu/QNFrM5
	fykbhcfX2+VHbWUMxJJYo/q6LsB8eoaJkoVoCjQx30JURG28Sb+0Tviof6fsBT0i
	0mZhnABO+rpCC2p1v1GS5NoZcWoN6/eTpkB9GxWDr54CciobFp9AHqhARF3yOZ6r
	Vi5fRQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhwa2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921de0e4f44so4192746d6.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 02:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416561; x=1798021361; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=du68WH5ArvzdW/ADI9FFZrKBqAah8MnfIFLZf2SAL5AlKjLKLBZqdZ90s5K2imsuBi
         z3E/JttMTiaIXEDQCC+RQfvNgQ/+FzLhN/THuziCuI77UHHua8AsXm60N14tH77yFnmD
         b05i+4WIZ4qOcNNRQmoDlKz4/VtibOxZupe9YmJOcBt78EBdfmIAoGWymdtQlTVzYoo7
         2SHXsWzjQU5SEK9wa+FfPidhE7Pr0BXlhMz2V7D+b2NzO6aB2ClFJ0eXWnYyfGgw9Fw4
         YPQQTUTIw8x8P1qoTNqwGEIL1ah7Vj6pyxSNZs3K7sWzgJeNSJeRPKKvDGljtdNwALjk
         dKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416561; x=1798021361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=Um2ZAioaz20YUSvP9uAQXbOGoaccZ9DZ0EvmlCrn2MFLE3HpQ08GmbxVPx6KQGg1xM
         r8Jf7yasmVnFn29Gmaks8ZCpNHnPr6UGH8OIwk7oWbpqyPqmu9OG2DFzHoW5yI4h5L1U
         EYAdwI+658LNGlMld6KIIMNt9mVEvK9hX37bo9vdqsxtiv8uaYlOdLxMbAwxRoMY9+Ss
         o3xeueC5oo2fttimFFcJGLiQ72p6mOhVobNu+sH/NorH+PUphKZuE/hob7sD74oBjsqI
         lrWTHH7vlE9uHzpAmeiKxBTMh3FD2tf7/WLKy+h6yo9xdhNmZ9cGNs61HsI9Dn8RrfAg
         IdKw==
X-Forwarded-Encrypted: i=1; AL+hErHkiba7crkHEqDQjwD6xEUa2sg38M6KQHwquDRrBAGm5LdnOVOSiEOmI09FfILMht981S1RFE23hug4LSfh/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHBSKdq9kTbyVa+82vdw1/n5N3RCM+KB+iLUibu1FwG44C+4vLz
	dKvN/7Sv0RamN9o+DFduqNGH+1G86OB0pV8dTs3vI9kfgI9EorY25xI06ZRUx7wJSOoO/zrn6V9
	mLzinxuQp8JqOVvEFdcWK20Mj73Zh/TcIkg/Pzf2geMB5ZcbtKTjtNR8nk+bLiUyYSk3Baw==
X-Gm-Gg: AZFdTZdzhCTs+L5RY/AsddcTj68lrLBmXQhAM+UsnXCIac7Qbvmh10TirrcSSUUiigI
	y7TjCTrYeDIWE6TZNMLVW2DfWcxjlSZwC2B6y5dFb6ls1t/OaZhPh6P49wl3Henw1KsF8qU+aGE
	vmAh3EMRhU1PNHszsqOzHCQcqavwgl26kEfd7oBhIaCMIPZfumJ9ZNjHR61LnkNEKavke2+hACb
	UIa9fEQgoghFf1Loj2iwfseGIAuqzvkMcOHPgZzjptUCaqdG5qTew9xBxMidJ1hAtCW7xBd3Bxw
	OZEBLDa4RyExuJ2DuVMzV4noaDABhTO//gEEtE+vvKJGhscktmK0dDhuG77xTxiTi7KSAKmNETG
	TmUyefw7Xc7KGaoTwiQCJKz9prV/vfFTM7OAJcXBsM4+hvzXA+qz+MVuzcG5XjT+5mal3H5OdjZ
	OodH8Maw==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52675101cf.2.1797416560591;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674691cf.2.1797416560117;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm65043966b.56.2026.12.16.02.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:22:39 -0800 (PST)
Message-ID: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:22:35 +0100
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 377ASZQpRRHhQ_K1kLt9-6ncVtvv_zmn
X-Proofpoint-ORIG-GUID: 377ASZQpRRHhQ_K1kLt9-6ncVtvv_zmn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+Ih6UJ4Qv/ex
 GpfZ5Kh5Rg8Rb+oIQp7ZrcIISdrcdGNEVb82FBPJwN8wa94uFxrLhxiAZ5uCygmXKqlkPwAGcYF
 IJqR+iPbOprFkA/0DelV7E6+5gScBgs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX1dQdAnAEarrp
 CsBMSM9AvPxLOCOT/H+uWfKX9niQU3ex+6w8ABw36YuRq7qJvptvksUctB5SQ6TweAQmxRZwSvc
 sGi9HUxDE8KrMkq+BRMFR2hJPmoXe/sqv7ZjUuYUaEaAwbYZ4tfuVhfDQxppnp1tPdoQGUT2IZ8
 P9fYZHrgLLQXC2xcdJ8xtc5yKdSnx1Vn46uQYsbJPUTrZtWIyDhXsOHrQWRl5B8+azcanv3KFxI
 omWG538WQ7en/Ev8O8yH2WHKsQLGKHhHxcHXMdjX2fGgHkZpOCosDImuxHUAA4yis822FYB9/EX
 PvFUscs1JZDab4zPoEj9yMOG6/38P4NzaL+nIIoF4l90e23sEsRxx8QGf/38pYw5LZ0b47eGd7L
 85E9m4cNA14+i6Xq3ZHTc1HMV4MqWar3HTCEcOl+puzOfzNTW3C8DO/lm2dr5U+gtYgFwPDrbkW
 6gCP9hHRV5G0UoBJp1g==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b226671 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/13/26 8:14 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA interrupt, clocks, interconnects, and the
> four AP BAM pipes, plus the IPA BAM DMA controller node.
> 
> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
> vendor DT does for the BAM within the IPA block.  Because bam_dma
> holds the clock prepare across runtime suspend (clk_disable is a
> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
> driver is probed; this is a power tradeoff of the two-driver split
> and does not affect IPA runtime-suspend correctness.
> 
> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
> files do; boards that use IPA enable them.
> 
> The IPA node declares a memory-region pointing at a reserved-memory
> node with an iommu-addresses property.  This reserves the IOVA range
> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
> DMA allocator: the driver maps the window directly at that IOVA, and
> without the reservation the allocator could hand out an overlapping
> IOVA and the mapping would fail.

What's the reason for this?

Overall, the patch still has the general 'midway through LLM
development' smell, please keep all of the notes and comments in
your fork


[...]

> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
> +			interconnect-names = "memory", "imem", "config";

In general, one item a line please

Konrad
