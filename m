Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403113;
	b=0b0/HZtKO52CToDoaPKy2NlTLAEiE9gHxxR+Qrzne6qlDDPck7o3lM1wOKEMGNv7u2WP
	 8yU8jejkEGEU0iJ1WboxaYs5yXiSPDhw/WiHWwRajvf9F20sBNbK4Tzi6qCP7AmdtBzpF
	 MvPzJwXVIglV5yAuPWnOS9h0fSrC2z6UIafm7H4Q/9Z7G0Ahsms1Vjkhug4XEIaNIxAp6
	 +VtZaYqpXjM1ajIcEx3Hdv9j6Ces6H45a3GZyg2l5P30pxq434YdxG1fTVQjMhx3CW4dt
	 h7UL+klXQ4n0r3wyl+07A6aRvRgMDZ5jmNcdq3esueHwdEQGX4zoodezumcWd/YcHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
	b=kkgkYOsmrXA8XRAziTyoPtQU/m9ObtvZjoWStUMg9ZtIvyQaMPUZLp50u7hNL2ORcFTW
	 0bZMtPqzN3X0hDmHy7C2m6fAARoFA0Jg6lvhwJ5vxs2NXkyd0bVLKkSirCF69+Ly9xtWU
	 GPCFfOhh7QkrSPUhWgIxG8+nXyJ36pFFC0cNOTVVNhye0Mm0PuzAbn1IonwoCq6465tV8
	 3bP0CuSB4vw0VL+PeJhi26+YMITm9PHuD8X0l2BkvUrWJ0sfJxXpI6HuHlNTSmRKyHuSo
	 g44GUyWV/H6gkp+kl+MRPN3dLfbQEjT3vH3u/DebMIqZv5vLnDkXehRj9A140csYjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMJZ5y32;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTmGHJ7H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8158C606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8158C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMJZ5y32;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTmGHJ7H
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23wrx732647
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=; b=JMJZ5y32cmJN2IDR
	5qnrzK1QYIg/WrCT7Jj4KvypNXnHO206bHJGNfYt/TaZ+jc700071Zz+mDchTkFE
	iwSodvx+2QzwtPrwEpJwHJlW9TIHpGJQkgGOJZH/pBHesszdGrfZskGPzLn4jOth
	JDGTS66b1j73qvPiuLQmHMZakrxRg3ZSY7sdrOjBURPUM7yeyN5Q9MiE9T6+GvYZ
	MjrsiOV8pZICctWKMu5CMINqRvDMfz+Dq2FcP1MIhJMlGZ2A7H2Km+DK0MLyJeWR
	NoQsQupLsVoMd8WXG2/q5oNFoXqtE7sdaMY5gVBuDLn3gctneBT7nwCv+LXO667f
	e/2Kcw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjgwnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:38:32 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f033dc37cfso17929585ad.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 22:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403112; x=1798007912; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=KTmGHJ7HCc1Ggw0n0CeMCKCdClltzrYKpwxaJcTULGl+0fwvjSgLfihpF5udxSOZGH
         g335NBV3tqxoDgrmkq50M/IH3b5a6HybEfigvon8B5nfJgiqM7AtPhcaK0MeIrEtCCPm
         cmqbV8GsssiJNQjkVUwn/Au3yQhslzEmmnRCpzqTYLP3LsqnUGThKqsrjnI90XgA9eJU
         Qz3pO+Dr6AmAvOiae3jU4FodOmSX4t4b4MmMbVlLgtlt+Lza5rEwpEzD8mqmp2pRzsOJ
         kmiF++EqWHbkhOwDpLNXLE/hpDQnSubb7ZZ/GwyfoCcniPJfVyY2fcn8PeCMEcjQ3WZR
         gchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403112; x=1798007912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=bSAbCZt6k34ZCnGwl17SPGZ5bbZVL/56mg8AxFSmw6y+qx8FHscpnkEIXGjGYPQWG/
         fYQTEjGzyyi3Jb558sQF6II1yX0FdnMjki0KuIvTkOBxp5plRfxPwuvkAawbdz+dSoe/
         RLNd+4FtPe9X1L9cOGQoHSfZqKZm2Kj77YYfOQD2ElNH+6cF+AktOe3Cjam28cao8YS3
         2OsKgVJ1dCJKffBXKFwWtTeJnQkDbxOMw1ObjDJRwTKENkaz4MfIYYcYlGJPF0eKKJ1K
         Yum5bJSICjTUnl8Xnbbrns5sUU9HaME+9Zs5HsxRsKyX/C3VHXVERlG544xAeM7FVIbJ
         KyTg==
X-Forwarded-Encrypted: i=1; AL+hErEs2OfAjdCPg5z4/hwHKHgjCrRdfRKemHfK38sEJgwSzKanHzrM/t9ZFPLmG2UaHAz8slAJZwsTvWzYGrwu0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNcwmUiErcW3zOa1m2cTOnTuToINpWJL07z8YZZvTSRTruv1wT
	seEvrXYZd5Z5hvuutUYmRfvCl3o1lpBvxg3IRBuRPvz6ANURREvNeIW8eQA8NhoL40zC/x5MdHC
	xD8cR1EcKWQD1LcXRRpq3LIkdSBTRd0g9GtHQONNSnWoFpQTEoovp2m2j71P3Bjv32WxHmw==
X-Gm-Gg: AZFdTZfO3CyGhS3mJpxlAnAUu+qr1Pigrv9gShFWvV9kvc5nAz+7Lif4ZEzPEeXJono
	QA50VGjlCYaIVc0RbamHOYr9LUbQ3ZXPrtvQ0oHDSbVgxI+MD+bB/KS0ljrvRbPD/v+XnxWmlNK
	2BdS+U1TM0AL73Jm76b+08Bh0ObkjdkMjc0FmCTRAf0FtdjoewXbt/syzrpYiUbcEXzCo3ADvet
	YcejL0LJYZaTcl2uiKbZfoo4DJ711vYdLgORrouIgf/+elbg3K6TwMOc6d4Se41hJe3kW2Nxexq
	ugeP+6DZ56WTLqPkExMyowRq+BwVT3SvqLGtz+K4+62m5bv7y4++OAg2W9bFlnbMcuQUMnSaXfP
	pwPQjQzcc+RYqO4KM8HlL1YQtptcZrtj0froKTvsD7+qcfAMRqv9pt873ORWXld+K0a7GFfNQ3V
	4awDRwqPM1bMnQ1pS6
X-Received: by 2002:a17:902:e84a:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f529b3ca3bmr7263645ad.33.1797403111892;
        Tue, 15 Dec 2026 22:38:31 -0800 (PST)
X-Received: by 2002:a17:902:e84a:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f529b3ca3bmr7263475ad.33.1797403111369;
        Tue, 15 Dec 2026 22:38:31 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm14776425ad.76.2026.12.15.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:38:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:38:12 +0800
Subject: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com>
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
In-Reply-To: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797403098; l=3834;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=IuxVrmxI/ceeJ8ebk6BRLyjvJOT2eiPljxwiGILZyxU=;
 b=3ukMbRZImWCkoMKgBNt0PkE5Svi+Iz5bKR9ib63IMbFW0zronByfx5RQAHGRFNBSMaXXlpec0
 pgtioYoL2CBDI5M+f/UvJ2RD2QVJhmZtJh5wM6DIcXx26HgkAQg5lxb
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: d9I9dyMK9IHOmn1D3tR0trY2-dLH_Hks
X-Proofpoint-ORIG-GUID: d9I9dyMK9IHOmn1D3tR0trY2-dLH_Hks
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX7m3G59+yJOEH
 1lHnxp1ZCxvzoWR35hWcWF6mvzFYCz49oSK1DZOaea3f3zitOL9kkkdPqliLBVVGKLXGZ8DhPwg
 t8iuj+daDgoV5YTEJZI/ajzjr/tSBwM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX150abD6DGroM
 tkN0Y7/YfvPMMVQMhgjU00OJ/92Sc6KlBZwFqtmDiHOn2NPpBGrq0wsAmfIk1ZLZY5+e0b1wbI3
 Zvatjf9WQBAfZHNmro/MokP6TSqxyqD3dp+JzOPg8w46k/jOPCABR7SpI/wE79haMov2OywkliF
 zjDyI3qnHwIMdu9yrYENIpjuKaOL50Td0K7TPlBkF9PMtsASlKa75FJiJKyMiOnhQ5GrvUbin7j
 R9FfKTb5fpdVhRioOIqvEjtCFta6NengemeHqFWnxOtlLX87BtP/Sgt4OdxK7fdJRom/2Jwc3G1
 xLhzShSST94cJuttQwPRpN+kYPweb/EVzp8G6sgAAAU4W/3dycDpXuasp8rOchFQeWRNoHCEGnw
 cX3QqhqLWUh/1KLNTcuL1wWXoE1aHZIbYBodZhODurNJ1KTCCZnnBx7Y3TeGK9gDerGh4fA2fvt
 qKB4rx7559ED+E3PwpQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2231e8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160026

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d01ab35bc712 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

