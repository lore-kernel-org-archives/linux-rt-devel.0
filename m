Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977295;
	b=iGUi1jHlbzpYS/znT9nmU1UsWjXK4puakB4Lw4OPfxnKzJ/FLwW/QBnOdSZpCUZ4wv2+
	 cNtBiJCNkij7SRaUNl0T3Xk0I45U+TeshUBlBpRqL3DYfoPVJk+oSLeQcx2fHZvWf6izU
	 naX/n7PDD99ol8OcMHIYyUo7lzRMHGCg3lYhMDBgJYAq7B1fg5m1CLBroQJ5MlmcY1TkD
	 bO7zwj6IFGJAKx00o3NdJW3YuXblEE7e0duqYuIcaHnFOCBQl1c+jkfTDgx/1c9SICxvy
	 ahXdkDzUII0dal6n6ERvqaL6NymVnSwRBArrLyehdF2Xd6wxFWIsAkkzwX/tZ/r3jtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
	b=00y6iKBf/h0mLrgp5VgNaK5/OSUV/4gQswLUHs4g2R14cXMf6qyAbP/Lm6obWP28rst0
	 ytWBbmWq3Hfj7B7o8oySuhkchnSh6PDLrXHHveQJchOQPmlWSIlndTjq45pW0oI2xgqRX
	 1t0pZZRO8On4w9RK9lX3o8xGyHsV1BOQ3XmZcGGLrxGQvX/0Ze5ruIjxghMzHYY5p43pR
	 N0NpgnzUiPglY81OdAE4hddqAI1d2LlkWLiP5d08jtt2midVQDYnrAwN6Vek3hc4njbts
	 I3cA+ahE6yMPqRvGBNo55lM88++jfIRz635g22IY1xyveVMUEwANGnW06CO2S5ypfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fq/z0w06";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vj84eh8C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A0E606A31A
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq/z0w06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vj84eh8C
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uV7P2421562
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:21:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=; b=fq/z0w06JTyewcKa
	ZG9WWbKrqSTkmUzg97jCW8lXrtc39cVz4J/eTtN4OQxuj11usgFAduKaagfccwpj
	ZP6Uakz2oOhs8HPY87aUH1SKjT5BOlCd3qit4tXqbMenT2OtPAOUouwl8xSIqa3I
	umMFGRPKoVK91Uki1PJH4VrirOdYm4bbIQEfyVJLJukS8U7asU+GCsCcIItTpNkR
	nKdohioNvJ7YVfPJqqnU29b5dKf0UYcNtYEgJA61dD4XwUxTVGYwVzA9q1Y87cM7
	g0iRAPce1Fy5GVsQQPWQR9aFhcNbuwAMxJQTDlaG5wPnHcNgyFsC0hJ5B8O75+KV
	TsbmlQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw23s3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:21:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso7432205ad.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 00:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977292; x=1797582092; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=Vj84eh8CiBSND/MCu/eL+wgtuKaYWL1jEcr1B7icVHjcrBo5JGD8k7qXPJWnhSAuKP
         Bs65MCW9F9w0gVU/9cb51GT/R/ZSu3qr/p+7GzW5dreEenEQBVfSyuvbV4ulU8VelMg6
         o0LxujbdPdLl49sRkukopgpn2YpMHbuBXi2t7Oty0eJbE03OLqsnnFy/8zcCfkPlqhdN
         lNX8w2gZlhBgnJrZEh1xwIwnnvcP6ZWwxQIAyjnXyVb/TYeXjO0Bq+v8jRENzJrp9yBq
         0EJOaNfzqAnSKAO0SiR4weB0/ZRVhQDdPfVun0SqQKWzVlB40fVw10gCKA0Kg8a8TduI
         ZfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977292; x=1797582092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=jk2vVMwVUOgCYto2tIpNEgD5Jo/MFSl9vhNpbEWKbNxiDVZeYhDxj9HQIYqZuaofZJ
         3FdqP8b0nHpgGB2pQTFiYFcYQAOQQGMJMW2wYsV1fgG1E8iRPuiXljh1XECA92XNZnIj
         /qmzllrd/VusDW1fdUqCGBtbh9qyJNh4cdMYEKfy/Rc2sm0n0TDc24U4Qy+fvdAUHseR
         T3pVdnHthJukWrpsEuI0NBqMPveU1auu5RFpyKGJELQD2kVxqbxyCDq3kWsv8Km0ZAhi
         b55aoFbwHNLRl7USnkglvnNRBozUsatL8h7xBGqcr2LnHf/66A6iAfVAoSFR76r73Cts
         WYGA==
X-Forwarded-Encrypted: i=1; AL+hErHkJ7j7hRZv5j4TGtAIrtrx4xGk/IQd6yzoaHbfoAVFHCEaq6Zggw3OQreQklWvy2TOW4Y2ATUaWouv5ypEoA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEah3NudgZS5AZg3lUfyNjCTKaqscMS62E99WpGNsXG3sLP8d7p
	cPvzzn/r2ZUgB8GymaW4W49woCA0Jf0i42c+RSFMGjamJF3lriPkP7WzOXzRRr0dYn2mB37RhSM
	oJ2RUO7halfXN6Pyyuhfd3BnkDpMaFwU9bTePpA5uXlW0vA3qXW3ioAlS9RvKFs1Ri6yBNA==
X-Gm-Gg: AZFdTZfzIMDdHxtBTLf+tZ9sCbis+cY1k7Qrb8TdTbcKiVI+wVo4D1S3IHyp6XOSK7H
	Os21+o2+PV6uJpwkq798pQQnevxmoEMFj4zXx7LlCAOC52uZDbm/DowRevvUWYTvutgW0WpXCyX
	HlJTb1gsn5JVNqjJRL9jjfMTiqIHugapKbhpokG5kj4167xYvQWAuAhU9iMeJY9ktsahza3lbJs
	JZ+acBPoqHBP1X2EQwhOhf399FZzXj0ssuOqrt7dSROv2MOWCgXKy3x7I8W7iAvafT6tcVIOX+m
	XfXVKpZvtM5pf3ayZNoXrTlM8m3oJpd+usccsznhUAVeJKzfXSylg6/KNKfHXjFFuv1tLOc2AZf
	itzuxQL2xwJsV0U87iXbdtIh0Sh9qikQx2xNvAknQBLCfbmyR3Jg7E5szj/s4njYQRpQ/NiQrfd
	GsOjfTiw==
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21973925ad.49.1796977292496;
        Fri, 11 Dec 2026 00:21:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21973765ad.49.1796977291971;
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm11764615ad.66.2026.12.11.00.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:21:12 +0800
Subject: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
In-Reply-To: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977279; l=2641;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=OlFFgokJB2gP0Eta6VsOf+if33xfSLQrA5NPzgGk1iY=;
 b=Cm7QahEMe+YwXEguyCQCWZAJiOdqpntMvItLhAvp1O6xneM7DLEvoIp6yjRYXcgOit9hJPsWr
 R4kD1FvFuZUD2q5EwFopwydU4XMJxcsXZ6C4DNt4neo8ErC+DH2nFXE
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX7LyvcTA9ZfvB
 pKbAUwV2on1AhOwugtUd4IkJGU6+bxmK08e8xqtLm5hTfl3MSMyLR4z7rxZ6c3vucSvQI/9jsK0
 /6K41nndshaqlPjgNheYQMNScGhqsmc+Y64SHsDaB6gH9jWQA67VDg9MZigJBVVS1Ys3AnhtZWT
 PlaGZSOYoxY1eN/rVkKPUUUfZMuEa5k8ygaYs2hTNyoU7MRX2aQPM5MPLCpCtcF6s+UQ3f9UEBL
 Y8afOAxnD1lEnBwo9ay9mY/VL8yvlbCu8v2Xows00KgKO3gx/R8RKdfLwu+/1I/RCGr8HId7zNv
 uXGpfL87BnQAaBqptoPH12k6Fen/ZPT2Ll7VQBNgnFUEPrW1esYzTmMKRm1kTi5HMfhOwrw4Ssk
 1ABRMWGzFuQV1MBtwtyuEHxsqeqfPFHXRJEH9m80jAo5IiaqMALNEYBTDJtKy+VhaF2oE19FuXx
 dmMwEXVadF8+P23YZzQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bb28d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: o1IdqS3HORB5pgq1_F8x-97zvKrehboi
X-Proofpoint-GUID: o1IdqS3HORB5pgq1_F8x-97zvKrehboi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX42h15qZamjZW
 S/w0lEIq9ndsu/FOHFzhWAtELtr5LD7rnXUrI2Gx0Cm2FdW31Tl2/vOw6N8BnmMIoevfzCU82xA
 Sq/vJy6ZkWK8D29MlG0ViIZXpNVDZj4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
via the mac_finish callback on subsequent phylink_start() sequence.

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

