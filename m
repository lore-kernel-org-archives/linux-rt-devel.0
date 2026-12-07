Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645586;
	b=ZybnmWSwG1AV+6vjhmaYb5CJ+zKU/D6wpna32H/zlInYdHLBolpij94cpFiyQYOZxhdv
	 FH3kOsRR8jdp/Vx1xykPkHqoGe/K6wQgQwPs5HZOY/fSadHOx9EC3BIl/4EQ1kqPGr3JB
	 /yHPOUgF/74QwXrVVfW/tCcGYE9+hvnzqHemx0pec+U7QWSGAFlFAJoo/9R5/f1cg/VFf
	 ssQ8iLPyufeCcSP5cIj0TfMo79sx0JI2hCK2DGwAA2bBSBc3cyX0FFDnvGA4fFy+A4JDs
	 0TGuwL4OAsEoTfF9AiPy70kWrp9Xu2R7WmnSSO3KcOPGhcA0dbSKIX8n52nmwQjwYrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
	b=LHwYce9LdwcfQTOwz5ccKBL9hwKALo8mVvLboXqorNnVH3KFl7P0uY2DqHodWbXfxf34
	 wHa5s3ddKKqfGJDwQ/ylB7Z+W3JZ5F1+1Vmh8WqcxILXDt7HPK5ri9Fg/PVGk1vx7I65N
	 6BA7BbFeEydozfL5UcqhDDyJZPLOanWIHx+6/nrjphacNje4V7bSkQ8DKcQfGWp/SRHBP
	 I2WoL6YyGuSQ0huqhn8xMjEBCmKKqz++DFwJzlrDdcAFjxf1cPFFn5dXL6zNeXRtA5b8y
	 vX9o4lUEiEnSVbY13lx/AUbvZPorisUqoz6Wim3zge+B8vPErdxW1etp4lGXk1RJTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz9sw6YI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37049606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 12:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37049606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz9sw6YI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arvqh3839905
	for <linux-rt-devel@lists.linux.dev>; Mon, 7 Dec 2026 12:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=; b=Vrh6hOSguzMzM4a6
	8iZo5ZsQyCYEcWD19XTmsd+XeujOiMDu8DF19BUG4qjT5SY7+PBohZm2aN7WxWsk
	C/RGk1r6pJjUdRr7kIfeh03QbPcPcjhhvHKW0JWIbrWWYvRovv/vwr1x68ryyiH3
	re/n21XnHoxvGAwNN1E9WptSA7ewU1Ei6cGlKCs9tuwbizqtEUm+H9xclyDWFWYc
	mA1C+ugYTh3GDvgTuxk5LIYtV08Tvaf/k6ukNlMwcQBcnkytVQaJhtynVip66fBx
	EI6//pGnYszwgUUqUbF/9j7bfQXSOciOFNcp7VwpdZoHruCrIwn8sSaE1xmUihnr
	3vBKkg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew89ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 12:13:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso3194818a91.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 04:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645585; x=1797250385; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=Qz9sw6YITvViBIf/3+8HN+WCrafMgyWbKQjdQUUVh6gv2mnhEOc4J1qG91WdKimVkC
         /sy8BSZipOt8SbfuBCXRlEXcBZ8MsoLZpFM6mzvrYD+573VFO7wvowAl44AXJSj1Zpoh
         msWtnbHe6smiIUfZT12vgKOrDgItjKDe8qklrpJ7ACqkM898kqNs8VUCdaK6c5D1tNbb
         i84l5Ew/2so6uLMQ+TIahwbYdakRVvBgUEIJDE7jO2UA05ztHGt/xSRD/gXwZQFVAKnK
         iLLOkzNPonUFTgQxqj6km9usFP6ncehYTh8lHEsK/+ntMqJKd7TOe3uMnK+hd+Q2O/KA
         1c4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645585; x=1797250385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=YpnWyjWpz4hzHf/98+R/9WaJUsRVaRvkm7UwaYytUmum2/QmBhfaItC73PolV+TByZ
         cocDM6rnwGxtMTVUUcKRKJ41wBQTJxMlw9w2o05ofEikC03nsgCDHiQu1zKxuDVIjQTI
         qI3iR1mEu0IdTxQrFXZEQv6FYfIXTA5K1PweRlmzZEpd8Ngb2GaWP4i4JKDQARSwpkSn
         DTUqc9Pp4XgTWjpM/qYTsBiSjr608ezrCdaaBAp7AwXZ9t/h5Q6pwWJWg3FkqUo/cIFT
         rv+cHkHUarnKnL7o740DQ13ih+Z2tm0iqXzb0hMBU4sZ22Jy+STT8d8FQ5iOkB3cQ2xg
         SIaQ==
X-Forwarded-Encrypted: i=1; AL+hErGuC/Dle4t27vpSnxVpcOC/P8o4Dfs4I214AwYyDjQfni4gDOk/BMSeAQWkMv/inLGOj1PEh13B/Zwx/gWuNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uELlb3RER2Q+IsR1VNx+Ozzg2zFVr7Nfj4TvT0aoj8z3bjS5wCf
	lewwR+FX6SvhCpLU+Vy5pcb8DkgnZfz/D/ofhCdxTf4Imtv+zc6hX7W0rL0PI1hlUvXz5mqQZnE
	anVLJXabknTuh18/vJJ+1LiAgB77Y77M5d7wT7uJ9z5ZpGQ9ezHNclRrE0uKmp9nj2WuEHG5FwM
	4fzQ==
X-Gm-Gg: AZFdTZelb90GAvJq27xmG5/jlR+VjVtvLYLTeYmmsr6sC/Os6LPkoVw9GgdzJyOo80w
	qWYUTyO91amAEKIEG78b2NRx2SSEgDNMzfCbyF3ivQsnfYLB+17pbivYOFzbxvGUa8KG89G3MkU
	jA0aAFGH/84SPqiJsFtnBM9xxKoIw+9PyeAaqxhZUjCLI/Q7XqK82cJpJbtRXP9mnsAgfOLdnlD
	7KZfsLFu2bccdAVJpQLEP8gq1cOEQnQ91H7TZyRyE6n0tWEc5O+JNl86WxsAQb5hNMsLoOFdMYh
	piZm+461Y3LVvQ/Jl6O9pgdqD6St/PgKuH7A+GNCNEqANKpu9izLv+hUecvIssGdye9sHSwqqKN
	kGkoBizqbfSRJVd0ll/K0cLNnGvir2hP0waf0ECY5ft/CcBF8bbYhGgAVHouA8Cq3uZ95ElP6xf
	JtzT8qF/viPKsRxh5H6Gnmbsaj/2Az6MPE
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286959a91.54.1796645584766;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286911a91.54.1796645584278;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:12:46 +0800
Subject: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
In-Reply-To: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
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
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2647;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=FcvqKX1chYU5FLs7cS365kxAn94URHgmLKka7AzInIk=;
 b=sETJYTj5tqmCXP3bNX8+rHY1pDyukFsQIQXU96xiuOHs0/51LuEBDRM3ZcRvPX/jL5MgpCMb2
 jx+Rs3q5OpKB1A3CMyJnq5dq6YJyzBzBdVgq5mIptPy9uGhdbiXa1Qm
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXyWuiwMXha7Nu
 v8iPjwzMUH5vid4WGrWTAu7egTA3EE5rysePl2wSA9eFKuhd/O7qfDHoawSAcsXxR3cn9luxvtY
 1wceIkYB39BN0t1qZYwLdmp+Dnu0LLajr2khSPgY3OC3m8nprNk2/IRWzYyn9K9bCC/SGqJ+ta9
 J+LLxHKk9Te0qFgJrxcWvGXuaV9TeuDCksTRuTIABIzA4eTwCst7RsIWkhP22UfYte5BO4FubLC
 6BL7NeKSDwReRFX/xXxzmdQu/jlPbdkt9KXMDspPQ/gDy3RD5GmmJctCG9Y5mxWpBRETwV5tpvW
 b962+0bJjzhKjiFX3pOulfTj0sR/Yt0b8oyXxsi1lgS4IYsZswEu1pjXdqpWkZ+KHonSKHU1jrr
 aoA18YdDFzpxGZTj0oP9JvvvvjR5foj55eHVpPPtGLR/ZB5EwQ+CSSyKz5Yakes8kvx75CbKAcl
 ChjvC/YBL5ow+sCJ3TQ==
X-Proofpoint-ORIG-GUID: lstaJKchKQY1cg74CjJ8B9-tcgbKI5MC
X-Proofpoint-GUID: lstaJKchKQY1cg74CjJ8B9-tcgbKI5MC
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16a2d1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX3rKRMQSqkJDB
 /378yKsVt8n3RO6WKSTy88sMMmISJ44jz3tI17W+o2IJpCoX/BanHBItzfnRFj/yH1jgyolsqdY
 v3wZ5rz9ljvoGwAVjGl9okW+OufuHUs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1011 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
on subsequent link-up.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..e1c8451d5371 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+
+	if (priv->hw->dma->reset)
+		return priv->hw->dma->reset(priv->ioaddr);
+
+	return -EINVAL;
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
+		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

