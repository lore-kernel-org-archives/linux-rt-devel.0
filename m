Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226923;
	b=zvNuLUvpRA1z9L6f5zP5F83jL5iW1MndoggLrSGgoZX34P/sWP/ZioRW2a8oCea8e+I4
	 IlMRQdM9lYLFQcTtngQXdNNCLltNtasnHDqYSWjmRvHmCsMy89IylRAIZ0CJUDrihLEzb
	 oL/ksOr/Y1dvLv2L2P6aQBD2y//1hAM2ZNVvRKZcSJ3sFa7g2MUic03Pqb2bEXq6pQKD1
	 aVxw3IciVaRmHWU6Uw60eJKsvs9dT+iKTV/elwN1y6MiW7EBD/lNnKtTGO/b31kQgVl76
	 WhyMulypZ98y1AqQct4n/OkTXp91No/WwZzaIxzr/Ta3M8JweRYp4Map72KOio8EM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
	b=1eNCLF0v4Js8NjkOcMooG1k+LVAV3KsB0e4A621gpbISOQ6DFSsFRF4qvUA9RKJPMzi7
	 5oYad7kYkC80XqeecUt5abQA0AECMInU42yZfocbvVGy2ywHMRi2HQWrGNe4tlzTR4Q2b
	 DdLUDX7/PqXJB1PN1jRkk4cuD3lJpxT0Ls4Sy8nXY9nFZvPIIhtp/qSNIcNcfvRNDhwwW
	 iV3USHa/zc2WShnfCZerBjtzNNOUsTLq4VudMg6UPKnz6P1sZIqJVzb9p7oybnQ9PTTFU
	 ogjWYGZa1jfkgb4Fg7dG+a8nhgk9xv33hiYhcTdzUOt7gXYSHP3HXhCx5ondGod/xgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlPylJ0j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYbzICCW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E89D606A329
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E89D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlPylJ0j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYbzICCW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f2uP3203595
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=; b=HlPylJ0jN0cARkfr
	Y2oW5CVzR3LzHs9kw9OZbPUR526ds6ZU+cFS0mZEVx8bvvfCibd8xXWW1dJtMNT4
	zoD6fe2bVSJXfO4wxTNhE9pdJipn8dd/ZckjZkrUpAs7X0/xxYBDuKyZnRZHkjp3
	nOeXouSuW3L0Mp7A6jC1R8wo2Rqs4H3ypNUjz1Z0YDkE+xdGyIgMxSyHXSsGbOLw
	NfeD0If2T/O4/fPsXKMtu+QyH8w8jCmHAaQxGx/ahpBZWQXyEeTjbaA2wSRiCxnA
	tNw0P25VBwWs//s/UCXK6+/kZIDtRbHzbXwMK7ra47VXFzq0+BIZBCkhf1VRRumA
	6bAu6g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnvjdf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:42:02 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso2264163a91.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 21:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797226922; x=1797831722; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=ZYbzICCWJGhwvZqgReKMJFwA/8HfYAHIWbmNz9kO1pBgjWf5R8eV2TWxQkKSErxLOC
         ngl1fCIQui+LwD2DN+DqoNHE+IN9LIwpr3Sq5tHzoLTT0VT+zUe7d8iLpXFvCglIqPcx
         GbT+dqQl6Y44/ZsKOk605akPBp3jj4jRAaP6q8igKDxhpK56vkMCFj+jNU2o5ZvkqZIu
         abdH+Ttsmm1/A02FM3mmBsFiks9mmzS71fOSdAJtBqs/TLE3jP9pMpbYz4jY+DdtApA8
         vIJoCjqSAWWjm/k/Bml6/JT2GAg9UlLCe/5EcvfFzS9h9AY2S7L9Un/Zi6iuaf0cJ1J6
         BfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226922; x=1797831722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=YWqMnFSX9gMFR/UdyX9z+JcaC2qzUTuEWnZvSA81XyZCDlypzcNKJ4IkLLr51d78xQ
         pcXmJwAJ6jGImM9knF53w0xVlV0KxN5RZWHQ+fFDELL0vVMlH5n5MLSLIN6gymKPPoIb
         YOfTbcmyc1Xmji6kZAsEaJBQl5NqNk04d1lIA4UgMdO7TRmgaKG279lnyqtWJuenMpbT
         IW3RmkMHahYTEeO1SqMTppyITQ6p0T3jBpfnre/1xaqPpBVlGGkqaM7hk+hJQvQ3NpLD
         G4MExr6lNoEDbGJ0Lm8yVIeMQ9NnyFvGUZSRtTGtpRS+6NGxISkPc7cjngx+6g/7O45/
         tChg==
X-Forwarded-Encrypted: i=1; AL+hErFfBP3+kYomSNJcy4VWnIUsyVjMh/BWqIV8T1HxexVuAyE4lCMYtqN1BLXrWmCO2CJ1VOzv9qq61VDq5hYIRg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHeoAFGKeIwF+nclWtqVsee+PBXbrEZxnidBl/j3h3X3oLVPtaL
	DLsEnvFAzmQdBvcDLLMF7ONU/8Dal2rn2PxAzYZIZoXOwVr4+igEVb6d9XuWX1jyRHAotoH79/t
	stft7dmZ0tg0qzsmz0VaUb4gNg3eYhDQpc/DAUQFQkI7XvgZx0wFR5KEojX9+N2skXW97rBBm4b
	Ty6g==
X-Gm-Gg: AZFdTZdFsY88XjVR2+/YQwZWVUQqzPRLarpYQXCqcVD2etvJjT2u9w5Jujoy2zhzx2d
	ZgGluoUop/M7aeaX3HMGGh/1hWdjvWElNm0PUBt5lTO5zX9omDXwQozQlJNUtrYgeyoe6Ts2bvl
	EUVLkKF16upZu3P2lwOFwiOOmfcqycFNPcmcvV+XN9ZZx8w139jcLzMkAUCZQsYsJ6YSsqtNR8b
	H/OvCq3OSj4PQigrXqr2uOetuB4SmbqcAXl5Gwl/SeI4nUCmkQL1ya6xOsXS5fGlBV209CTqpAy
	g2snbaSqX4jjA6NV5TbskDfwQMMr9g0KwG8tBZ3e45Z0cjBsqkrTmzDTOo+SqKKum/xIZLCnNPz
	fAKPpqlD8TyF6yt58N984h0HK5zn6BXssSAsw8HO2CH9lH4TuK8XtHLEaapKbz9vusf9V8VTbvb
	vjePOxGg==
X-Received: by 2002:a17:90b:398d:b0:3b3:c00e:bbba with SMTP id 98e67ed59e1d1-3b8dd26a113mr3869176a91.25.1797226921346;
        Sun, 13 Dec 2026 21:42:01 -0800 (PST)
X-Received: by 2002:a17:90b:398d:b0:3b3:c00e:bbba with SMTP id 98e67ed59e1d1-3b8dd26a113mr3869156a91.25.1797226920449;
        Sun, 13 Dec 2026 21:42:00 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45646ac4sm2497786b3a.45.2026.12.13.21.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:42:00 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:41:44 +0800
Subject: [PATCH net v4 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261214-safety_fix-v4-1-46e0555123c9@oss.qualcomm.com>
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
In-Reply-To: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797226909; l=3834;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=IuxVrmxI/ceeJ8ebk6BRLyjvJOT2eiPljxwiGILZyxU=;
 b=bRl/Dm7vJHq4j5pFHxAp3jNYp0csf4jUaHfr6+NEQcRYVoiImo9HBZ60wX/huNP8ilJy1sjk5
 6vS133FopFnBWVcGUKKInvV82pR3KOO+tRMFIbTy7r+ZMknCGLx1XZd
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfXzEOWGyFkHJa4
 caNjqQuEY2kK/69yr829b/3iPQJlo1aVVujTOQIBYLLgz0b6qhMbaRwqFyYk8VbZ2s2BL4IfQYg
 7/JozaYmGme1g5V8b0H+Jz40INNUgPNhfMXIm4S3hbUlOUilimgnZHhfWmWMvfACtVcvh93CReM
 fYRX7OWC92tlfdsSt0D8xuM7tXiaGtpRLVJ4rfBsIL4X3nPTlXPV2GDSxNuzLNHaer6WNoNdzQZ
 xa3NdDdqkMuGcgM4lg0/9P3JJtBnRCkHsGth+P9C5B29m43smlM6mMD4zplQWZBFOYtJBgAXk+5
 +kdBQHhTQohTsTreUJRSIFOLrSwdhpLDQ3sDUHqhXYoDMn9M5nw1txpRlGilXOiAnfCu1k8jgdr
 LqrQAuR82DiPB3RtPI9TjbVIPbbkqvcJerU2bvVHsI+iaRDis/dIvq5vxC4DSYTnGFiMYmq1Oef
 UghhYIKNVie2GfZ6tng==
X-Proofpoint-GUID: CVinnO63VA9wsCQNmkgtZD7dics4uZ93
X-Proofpoint-ORIG-GUID: CVinnO63VA9wsCQNmkgtZD7dics4uZ93
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f81aa cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX3Tuhy7ehaRdu
 6yAC997O37UX7IWTXe69sUnxeNjJdAXdOvO9r5AfUl3CBD5eGWf1GSThYiHw65LMnjJbGQSasPg
 mE7oOtJHwzhB15fx+ZoHqMsgbLciPLM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140022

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

