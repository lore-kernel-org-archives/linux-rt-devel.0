Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676615;
	b=afKkOrQ3V2tq7VrqUcofG9rXuv4lx4wcw4e5mbuVYwHT2mC1hFSufUDAZDfoD6ToyoMq
	 CpGBFOZMJuwz8BPvnQrRgqhMjUajN3BrFxQCN9ubWrEo1pVEVhpeUKlcF4JjNA3Pdee2l
	 IJ8++BdbjL/kOtP7CLZaeOpve1Wj22cktLnUIUdqX17qkSa8RWdYXoB7gMfK8QQMC74RI
	 e2dm8NQBthYF4HBO9IJFTCFXnhtDOu8AcyLM8DP9pes8YkqAwExAuk3M9oOMp/gAcp2Ey
	 R/jYHwSIewH2d8BhQBedVNSgruuFq50ReQCPzIGWcBBaS0v4LFMAvXCcRZTwF78aMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
	b=D+vIgsfL4X0I7VHK/jgSVGT+ijqb5wFy2f5Eq2aicWG/tsZ1xcnCCTsSukEAPseIAYBo
	 bVuL/A2ZHP1b/5l7D4Wehbq1rLp2OnhpUtWYayjBhEYFnLfoiKVZXfJFlJfMCt2WbCGye
	 1Kq4F7Twp0NtcmgI7mh0UNApLr6yNWyOBdz57dYOFxuzSazc0hq+5iMoquVvnocCqC/Qi
	 hGwoT4+BexdZ25rFI9KhLkWd8J1U4N4ESVWtrpVau55exu2rgSCO8wIwU6JZeU3L5dlbX
	 84U/fcu9ScdAYobNBZGSCveGJu8uUEM2irUcvqcCj2VYkAuG2OP0AQz0SLZmJQ+FAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1TvX3AT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB34606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 20:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1TvX3AT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVH3e811263
	for <linux-rt-devel@lists.linux.dev>; Mon, 7 Dec 2026 20:50:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=i5BsNHWQKd4qxCM3tuZupsRr
	fun+0dMyjRJSlt3ocwc=; b=IOuALWquEQJrQxhNCF/hmp/XaUFWojksAquPb4nH
	N1g4ztmzTzxsSlb+V+A+FDCbqk0avi+70O103KqwOxV9GF9bBG8bqo4ssTJZIxxf
	TV0WB1yR45m78fQaqa1I971+HlNMOWKiLnZAKNxPbR3am7wHOx01wnRLRGoIkVRL
	OfCDA7kjrcEg1zWFFS/ZUz8ILOkrzfUALrB8fUTKz068CJ9GQr0LVsjc2v2YxeSs
	5MbRleHDi0397+EFdgok7iF6r3p3VqZs5qISXx0Zs+8E9gZAvCjfbvc0wO259wxk
	JhL88ZwHm33yDH/loHHeWHJhUK9FTFY9EjoPx5dU0gKgWQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewahsm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 20:50:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso446289785a.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 12:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676613; x=1797281413; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=L1TvX3ATH6SdVt6X6qCTrsfIuoxSKyUi95vJCNhlY3orSDPY6l5dmrevQOSgaNyJNO
         HkTM6qPNvyCNIFajYiPZ84B2X78dnQkrV3qp1XD6PmMy30r50HKQLb1qox9T/1btUpwc
         nN/NrQgM78th9UXmCdkr4e6O8O74jpeMgLnoqpUx8vhA+lKlt4x58Segt8A1GVfVWhq1
         8/bEY2AHRkYLwapMopTQX3jH2Au6uMgP4r4WGT+DGgYOl1PD38O3OF/R+T7ikMc/9GDI
         w+UMZNK39KX8tZ9LEEi+laqExDA4xmuoQVMt7cy/Yvc6pWk7pvp03cdfsfmWWku4u6ne
         QGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676613; x=1797281413;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=0+m9sH+zhBp5hct6j2FBAkQeXrah0+wv6TTroHJY1P+TsxJXsTL2/SVBwecHSCk9NU
         Lg5+7y24fMsD4FeP9m8H6ZF8x78mVMLW0Gk0oVMVwroIPZ6LLRiGbadey/4JZWQQCXNy
         yzcsgBMabBaOYjq0Lcly0Zj3HGfq2Tk9c2rWe02vnj/qkn96QoXjEzNSniOP8d46oFDB
         iG25zRVEeb/Joq4P5vi9LcpT2AH3AgBjKNTdgASgMILjRAKuZJY5fvPNE/JLt3tMWPXc
         hRyZNqNK9ZRsg928kWkBKeubuMoRppOruHwUNCujpy6SpOphZ/0bU5F6SYM4hQAp3//X
         N+nA==
X-Forwarded-Encrypted: i=1; AL+hErE0B7eqdMwlTDRzPY8k4V2g5otd+tnLmM//rNfDdGtwWi34RQNkdnT5GqqkUugC4yG10kWmDgLS3HSxrTTJXg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8CS/runXQswZtdLKkRvyqY5cPf6EKgCUAcDDnZnsdU8KjywVu9
	DlPkkg1G5iYXusGymu01JSG2KYWohx2qKYBYC44QIVbwMebpepMe5iOmy4LgtvoPt7lAW6A530m
	cSET/2DB7ebYwn/QppcRMBaskbrHQE1N72HQSVm2uQihQ04Tk1Ys1OcOP1A3xtNEyUb042Q==
X-Gm-Gg: AZFdTZcVqD/d5xZVX6O9ISs1yfLXeAIGnvpL0zzQJts19XJ3bWGniSRJ3S8TEHSLZrE
	ypeJHgTz6ZuFPocac/KvmgLxzTRywJtKWoGB9uSkG++RWUQbRADl4zpPjx7E9iPxt8mdMN8gwZG
	BdTPfXshYHdNASmwLoPodUE20vW4A8bVQSrv0/39PsH/AlMjHxf6pu6f9wWcF46uasSXsgGnCbL
	ABajg8rF9MugQs/Ya/2XRuI/TJPxz+NH+10c0gRljNqpztmujVTuCyi2JSAsc37h4LeotPKnt0X
	RwjKwu573Hu5QX5mS1cvnDUWVhoTZH+xV8sHVugtEgpoUwl41xQl7ncUwuSGXUOrEqYFD5z8rSv
	Pe8Bma5FMMRhkaSqT1hZ9t33JTegAL67GEToiYAZX+VmbhBTfYTS/jYn0ZcJ9
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530299085a.58.1796676613016;
        Mon, 07 Dec 2026 12:50:13 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530293585a.58.1796676612371;
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f52187esm1009251585a.41.2026.12.07.12.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Date: Tue, 8 Dec 2026 02:20:02 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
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
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <axcb+QdZaybgs5BP@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX0IEVfeSpMptm
 zg1QyeQDnI4ZAvicGL32qKa3XyYr5RLcWjz16v7lMTWnfIGvqmVCcPM8UQq0KcD/loqNzCMdBYm
 xouqo1/UbQ/Ki1jTRj+/v/sGcNThdczltddoGoh9LGsgDOhhIMFh94mrzu8l+B3fLLApv5kack9
 RVv1mjjfcUDUYB58j4Nn9SXsKz1+Ux1Mxrhxp4CsSBWNocUSvkdRC3SqsfD4zs3c81eZdeNNpZ9
 xmoS04zTuaGy8BR8LR0Br7kIkN6Z7LL5FCHUPVd3UFwO5ZxytWq6xi0FVTNAvuePe9SFm4KNaBg
 SNJapUpLHc2lRcHDBnj0XGMkbiqCkwJ84ITxaJspUSTHqKm82nRDXkBSlzDvX56Pd2B3gjCZxvs
 6k/pFH1Qe5V4r6PZZN3EraCMx+d5681ebyxC9Zf58f9g10XXYfMbiqgtndCjT8GqhjDM0dfiDaa
 3vi6mfxy9NW9IuZua3g==
X-Proofpoint-ORIG-GUID: LbpH5fyylOqoHJv6nwBMpls-tWeeAzoO
X-Proofpoint-GUID: LbpH5fyylOqoHJv6nwBMpls-tWeeAzoO
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b171c06 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=erMLwNnyjgJoOvcj8G8A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfXxNdREJtyogZb
 f01W2mTfDeY7iP/UcVFLTpYnLWm4o/JrmoGXEIsktJmUIFIRoathqyGZvIZjE+YOcnAGKolkQNn
 den12VqJisl2oWOWFeNS4Jba/O/Zyvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1011 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070072

On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Can this also be reproduced by a rapid administrative down/up of the
interface, or is something specific to the safety error required?

> 
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.

ethqos_fix_mac_speed() used to disable loopback, it's now done by
ethqos_mac_finish_serdes() which is called by phylink before
stmmac_mac_link_up/fix_mac_speed.

Was this seen on the current net or net-next tree?

The netdev bot already asked, but please share the tested kernel tree,
device and steps to reproduce.

> <...>
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
>  {
>  	struct qcom_ethqos *ethqos = priv;
> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
> +		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
>  

Doing a DMA reset from the glue driver feels a bit hacky. I would like
to get inputs from Maxime and other STMMAC reviewers. From what I
understand, the fix_soc_reset hook is used by dwmac-loongson and
dwmac-imx as they have specific delay/reprogramming requirements, which
is not necessarily the case here.

If the missing RX clock is specifically caused by a power cycle of the
SerDes, could we just re-enable the loopback in
qcom_ethqos_serdes_powerup()? That should remove the need to override
DMA reset.

	Ayaan

