Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820344;
	b=JGQkNvHOECsaOmvuEplVDlbhVdaB28rW1VN0UjoVFnJy0JUyQABGjswjKu2y2nyM1UI4
	 XIx8bmLKTHebFYDoeIULyl3YM93JY/XH6fDTEFXdw9P/x0TvttcHS2/xAjJLoDIhTP7D7
	 CJeYJADoxfQroTQh42GHGxKBjjNHySgORjFaoYbXV6LnRYLKDUu9+AC3eg7GLS/RmSneH
	 2mjQWoOWHjI9pHBTRVJyR4TkG+8qT8it2r196D30Dywhu1d1Rwx4FgqLHn1bSCSoipfKI
	 /dUVzBIpNjMWKmC6spQjCOAhGGGECqfsBwAJViYrx5SvkFHq0vo86X5zhkLKHSVkn1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
	b=AlK7O4n4tCzvWJW0DadFKcuiW2vw0pZIa8zb3AJioeeDEu9R0GIQT2L08ZfEux5gXAtX
	 jMlS6gEBx+6MxAwz8df4xpz08HB0q/y0P+9KU3yPc2NYb/K0a0xKAkCHaNLeB0RAFt9R0
	 7Kv67e0cWcKgYIUuVDQkeby8YVv5maX1WMUDFBrXl+vBbi+te2Ih1eOQnT1yQAL2xGLF7
	 bF7OAWHxD/0iHg6wSU/LsriESkLO3qo76mOQlQoM2iurtN5Rjf8nv0sba1pExm+Gatotp
	 hwTHKdlZA6obd9j9X16Pa/BKyqAIHojN+llpJ7f5wrDO3xfFoaJ68zzXmBKGXRSwS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFQvBYA6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kj0qlr9w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8921C606A33A
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8921C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFQvBYA6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kj0qlr9w
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKXT423131
	for <linux-rt-devel@lists.linux.dev>; Wed, 9 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=; b=AFQvBYA6AKg74Zm8
	dmDiuP9qz24BpcwLMRat18eoU6BmOzn9CLZ+l/ljOy5Wfq1U9K/nbA1guBpTQ0bm
	KltU5phqlhEqufE41oIdBsWKquq9acLmAXzPHNYtK+iKn3UbHxXRM737IZxCp/wL
	pET6i2UHpfZqLjRC1OaGumsSI1t7BM5hN/O2NmwQ3b3tZMHbIH8fAUzML3LjB4Mu
	Zh9NFPxFizYRNKB6hPCtBujWowjToAmqqcLn2fCiO4H386svwNiHnnheoHbaNoix
	VDIue9q9/c38FDJOGBR5MWSvMlJvPMl7KsIo7VQoEtZXfBo7WGQWjNT/kvnG2fUl
	mBWWAQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3qak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so12982335ad.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820342; x=1797425142; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
        b=kj0qlr9wjgl2KqaPhBHKbV5fobiq10CxQ7XnIgHgffU2RGv12xoDc5iNM4mlqpDgky
         M4A55TMP8KOj+eqJZMc6AtIZd3/ZTfvvEU217KexXRqDDjD/O25YglGzpaOmePKhsTju
         hHzayAb8vT/lQDf6FSe/tE3ZolTM+gs+9amnNcs8Q6y/3GA5Lx/g+cJ1bO6JGHcaZlL4
         VIUGVRX2c9s38VjN/pGx+nbV9GV9xEHWVlF+CyYXwPP3Ro5Q59nCwSgHQ31yMugMpaoV
         2t10nVGbaRUIhsxl0XIokBlTBDaT9vKTtNOidra03fJvk2GuiKG3kT6SHeLLRiq+cg/6
         pHBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820342; x=1797425142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
        b=iLzReAHZJWMPY5hoFYnhFEY78uWpYlyLfi1bcjUMF4iycJ9Q3pGH1scVsGfEruYS+8
         qq6+rw8A6kdoftP9qgp1G8opSNwOaK06f+ndEibybooRyv/PoXtTxFJFyG4dMfXNfvb7
         6qeu9qGcLfch4iXalIZ9wKxJ2brnqL+KRA9v3DEcSIQVUES6RZK2Ur8YBynAp6ZMLzMY
         Wa0yzRE8UIvFhyeiCN92Z+xt+omOQFzT77qYE0T68o8fhjd2MSRYKcx0sNtrQv8PuPO1
         wHI3I/Ot2UnHIU53rFYrK2y6zNq4WBhvG3iBbklXxt//ELsbcy+4p7E+9cQgAElzFFAg
         1eEw==
X-Forwarded-Encrypted: i=1; AL+hErEsxfsMO+/tp7YlRLPY8VQIfpwsE7Z9arg73VmAT1S1LLQj+W0PV7r9MZkchTciZ6YgfZWlYsioBtIxBY2j+Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uH1eYy6+gmjE/XhiFFhwxb91Mnp3P/Ha+g461Cnii1c+wvNH+Dn
	kz1ixv+QvJmv4KWz0Th+vKjcHo5HhpLk4sNVKS6QKXIEROYMezzTLq0ntc+FXiw3FMqYxEqpKkr
	r0PkeZD8uRfseNIwMj9Mz3IN4RVUmdxwmsZrOEeU41s+zrIEg4wUNhXnmgNis3x8c7hNX1g==
X-Gm-Gg: AZFdTZfpiQudvmiVEPrK7cMP4OKWHEYqnSA+jmhgIGTzW7PW73t3LbYsTjf77JpCG1w
	BfHmhfR5t8NN6UGIyHq28Pj1Aq6ZfLzVdec08jPTFVvBnR1/2HYWU9Ea2TeUSxNH75gDySjYGen
	L57WEAHZqmM0l3Ko55y4ouWKlmOaK+pByWzLIZWmsdtU3WHPDqBX63BOGqNyXsUI8jQJ62F4Ijq
	IvNGkfHkwSp4eZq15fR/XSgu3XVWK/edzzT9AyC2PZgmto1ClQPLo07bhsyHG1iAJJmsQh0d7dP
	sdFpH+vS553ktORzQoxh/UairvNf9aH49HZgp9A3epHpcd87zZwtOqSz3xr/QYuXfoEP8Z158LV
	fGbYKgV9EP5+GkokINPvCeOL1/6ohp76lsE8xZFeyYHpaFYCTfqo/h45/WXBI6qyQkiHAu5fFRl
	ZFdxhOL/c5xqciFCxotIxPrSR7WHoAOpYm
X-Received: by 2002:a17:902:cf07:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f42c34b569mr28738135ad.3.1796820341913;
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a17:902:cf07:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f42c34b569mr28737775ad.3.1796820341308;
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 20:45:19 +0800
Subject: [PATCH net v2 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com>
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
In-Reply-To: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=2624;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=RrTtYC1sJ67bPy8gf1KQIiDi64jSH6WFhGoXiQkUZPE=;
 b=vvKmiXB94Ga5vVis+JbftTkJ7F+Eonx8ENfyS0kEg6krY89WjnkUVH9ijWIMIgiqD9GLpN46c
 hjAg8fxKjOYCvfWkXQCEn8Ktv1yonmBh4aGIeKGZusYCeuu01F7FcXq
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: CzwyQBrsnYOfQac8dfcori7Kbxk6TyD7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXyFNOrUTqvJoN
 UpS8CeK5rEcU0RpbAUygLgt21QR8GnmYJ5MpAxjxYU0JBt+ec/oy7ZB0TVUQhrkGDmbyOsPK2kh
 TnLOjfWzVfyknBabRKM68iBb+xT5GqQldowse/8lZRxtx19tMM9se8x2P9BildwGK5qeLigUesr
 kAgvtp6kGEeq+2yuMC52gyrqptKyAydaNlafZG1RcHYx1UfNymwnEopAXRT8idpnvBFFwlIuxJ6
 kmmvudrbgVME9/NwMxyU6yLS6IfaXnq9i8aIQYpHF7EzOjahDqb5hnmW8tMdRutvUjqRwJdj202
 d2HOeYrOehmy8uB5e15lvwD5cM/ne1D64whQ11MKuucr8iPn9FRwPbUrTkqFjhl+wTGToDmSmi0
 cYX9m0xpCVY/6qlSvdWIHDNvmwASKmj9GQdWPKxG2RDv5T2Qpo4yEylQE6gO3R1L1VZp0qQtgTW
 5OKMEICiS2jJXCsnQ+A==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b194d76 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: CzwyQBrsnYOfQac8dfcori7Kbxk6TyD7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX0rxkptLqxTTG
 L/lXIHyJihSJ+mx4uwLrz9YGEvHa+Eo1cvOlHmFgNC5ziPTG6oYL2H2h8mEUpdSbSLvy2NfzoO7
 Jf/qq7Ep9vREDwqJii5TsMbfnhvWRsI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
via the mac_finish callback on subsequent link-up.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..dbd3b53b31c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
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
+	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

