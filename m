Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487674;
	b=ANzNEEzh6cBcZsynP7kb4SpAm7NmzJIgcg2gphbbOwLDXvm9c1KgZ/XCfLz8MLs9raQ8
	 NjRJ9AxLjagk6pcp9dRJEVASe9QleomoVU4Eoxpg8wzrOXWWglA9OD3xQoj0OVqcIt7GP
	 Y81z6oBTHhVjCmUtJAk1PliaQkXhoCWmsN3hWl1eZ8c5lCSDgYE++AalNSH9TQls4xvoD
	 4i+mPlBUOscr2aSL5Uk+OwqtL34BHOo/HyFDyI3eolQvUd18LM7M5m8Hh873U0gA7JjEh
	 bWXokcWUU1eRD5PkS2nfDafEsmpCvaPorWyMdXEKuStDFvPRMMADAkm9FQ7frGabTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8br4cATMdAGuEpG5DrqhP+ONxYNtG1e0WE37t4PTEIM=;
	b=XT8jz38u1XWNIgOcfZbFmZzZEw8QlrV8hRs9KM/zmseWRWcKEplMqsdWkDnrgFItJox/
	 GK2E2rpb1Vaw8sN+byWxZQ7RWMRAMaa0gexkLPst/daV6d+42H3JdGbQGfuF2ItXKq481
	 enZ8m+90EMn3pjSUXUQVLw5bj2/QUP5hC/rIVgvWBMNDPhYX9TA3EGEg2orXn9t8ShDVV
	 mxFxG1KEOu1SQgoFarfLgwDAIlgUzPlGUovsnq9wd1aMpBa8LCpMROm2mxZGx96MZwHO8
	 OXgfWts8VMHBchX4APBp6wZuWWOE7wCSzhE4hA90+sLHfoXyHvokQp6MKn9qxoStQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1mpkabq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WhhOarsj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771A9606A327
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771A9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1mpkabq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WhhOarsj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b8NP2229455
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:07:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8br4cATMdAGuEpG5DrqhP+ONxYNtG1e0WE37t4PTEIM=; b=b1mpkabqxFoVRflR
	QYlLcLN1oysKzJsM0u3q5aI1UdllVkHSkUKNL2yymQZ2iifBoBNbOntZZSTNbpMR
	Xt8HzjYC2DcNc44APmTkupMR9tB7gw4NYmC3fxbzSz77FXTzxaWGz1wIvoNzbGPm
	Qo1gEDnVGAGDFYBRwtPO0aGJc5bNiBlmfNlPLr8F3V902AGJ/uWUGoHRCG4crxiR
	fxCZ7uvMNjFb/I+WDRgCLbd5Zr1xI8UPMJXkiBqGGvOfFCGd8LowCO0wLsglpmv0
	g29t2w4jrx2tSrYuOXc7GTwJzbYT7jZZtH/MUMBQh5009hklehpZqx9V0sBKMB5Y
	8geR/g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2dxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:07:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso5046845ad.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797487671; x=1798092471; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8br4cATMdAGuEpG5DrqhP+ONxYNtG1e0WE37t4PTEIM=;
        b=WhhOarsjx2l8AbQD6qi2SPp5TBEoum5PdmAypCiWSRf47KKGqn15kriwEpFYCMGALL
         TW2EU4JIc5LcUp6aPxL0bDEPGpBBB0Ysj/Leq5V98Ne6bmHwm4JgbLp3Up7XL1qewzNU
         mRfxYWkVBl/mwULTZvE5AV7R6zRmz7dNQhMCAKEAQ01xkP6wtdqS53jAwkBiqZ1ORu+3
         fZb9lhpNiH2tSV9zpzoDuThQV24VvCNBePEvvCTSJQf3tW3rQM7AMPCGK6mZ3llUE0uV
         zvCx1o16SbpvdUMXRdZk20qWJtGXTIlSfb4Ld4EEO8LhBXT347rYXYQdgKZ7YH2bDuDY
         coJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487671; x=1798092471;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8br4cATMdAGuEpG5DrqhP+ONxYNtG1e0WE37t4PTEIM=;
        b=Xn+7DVUXrjby4A3BUoMwdxB4JIzK8saLbhAQO8iHpiA2T0osER/8RiAMsFwTNDFsZu
         KrczXW/n7jpIVldkW7kIctkuJSzSxE25Dry79lGrhsV7OeuctVAEoLNbUQ56zm4wRP8P
         LNSpNwxUxHHu9l80jjjx/Lm0mS2fWA3qjMgHuXcNF8eGqZHC5GmMJVc2eJqiVpeRmdY0
         R+7waentRziZvyaXVISMhFTS0iMxXbRe4gc1leJYT19Jmm3h7IzfjSEzzJ1Ys6CP6PeH
         GyDnDgsa0D36uIkJ2EPnlsXVmsv8ZHwLet6RCMVGidJP3H03ke8qT4aaCP6puH1MTkQU
         CLDw==
X-Forwarded-Encrypted: i=1; AL+hErHGBPpKC0shZzxtthcQeJ99CFa1snM+WhtcZeEz2I/94QktpeM4GKbxsVYqNct9hse8S24zsCMJt01VoS7ckw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEkxBGC8KhZD6xz6I+mSKvkNzYUjh9oxgxTt7tAiKWMUK7g8QwO
	eqV8lmnkTXPmISGAsFB7umYdOShUJMbJnCwzBVwwKB0DIgeseHL6xftx09TTUWLoqomEv3nEqi5
	MYoAil9sown4Y7LrikabrSArqWSKgjdELzafzbTii7c7z1HZe97tNC/v68dkUKcAotzKU5A==
X-Gm-Gg: AZFdTZepQCNqN7jmRN5KgMOJBoJEA0mT0qd1BwcPx8sZBxQ035gqQQ1CclaoflWCyTI
	oePwrxEg03fx2vy3kuNQR+T1RoYHo4OZdO+9z2YgOADklz3QF4dKCb7Y/9bpQrqgTgJeNMHxJhL
	lH8+cefRYmgNQxbhMA1ZeMI7P7ifUzUYAjQRlYhKrUy45LuIz5TClPOZyiMT/L8BQJl9HtW0/8D
	BKlNbySjS/f1mnObtC9PYeWLo4N0B5BzMTufRx8jHu1urvZlT7H0BH27pnLa+HgdxXT6MaLIruz
	gv+enhufHXe1aTO5b8iDlCCyO4pLLn7hwgaT0vnXI2i6aJWIChbaG3XCPUrYQk03NvF2FRBu/tm
	A1yWZKaB2So7ITlCDrwDrpRs9mDnWqosSCs6C/UC7SiZEjALirkni+yJbzZUDDooMFv15773h9i
	4DqyXt9frPoF8YOddT
X-Received: by 2002:a17:902:dacb:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f548a2e043mr8684235ad.23.1797487670966;
        Wed, 16 Dec 2026 22:07:50 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f548a2e043mr8683945ad.23.1797487670380;
        Wed, 16 Dec 2026 22:07:50 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm60539045ad.45.2026.12.16.22.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:07:50 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:07:23 +0800
Subject: [PATCH v6 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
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
Message-Id: <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com>
References: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
In-Reply-To: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487646; l=19598;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=aGlNAczO+InF1ChALZBFhhLXjloBwwlHNcMnPK+W65U=;
 b=LXj2TujNUODzw9nAuvrEqkx8FO8745TUyOPL7z+S7FUn010ejmM0mG0pAYpWiMs2lQk6yvAiB
 k2WbK8ML++JBkrNLPoKZk0C/FuenpMpXSYm4Sn+kWai/M06oPzF0jlJ
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b237c38 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OWBVLvtE8ghMhFbYE84A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 9PusXUkRgVEgJWsimv6MGVdv5nqYk5Jy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXz54Bf1xOO5a9
 36PeZnHW3SyxCciIo7QCZ9xi3lyNRw7jMB0MXnv23Eo9lEUDy7LxbrU4m6IfUSgW8W0oh4sqvsY
 BHqhBKUr0qNzOfY588xQ3peQZwTpqK8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX3/woVN6/arJz
 NA+R3Z2dhIkvQEPJQz0Jf0cHn2Cn2J27tzr4IIu7ikqErOfUTMUYVTyG11w3RYPFaPZa+l6uumr
 aTXcaoFNSV9ii24V6NLbDbOVZFqMM8URcb2Z238iU+62iXWL+U5A0mMPftLHi/H33886myW9UrF
 YCsa/TBF+9hQ2o/1h41A/KQkVe99J5rttS995MyQqrrT0baxu/YXWD9jVsFwMN4SYEaue5MKcSS
 qv1gxj/dLMASpYfA9JPmddsk3VRf5e7XVd9sha4AmdlDYxHnR/YKIgL2zFhf9JwKB4XFg7a70tY
 zS2/rWCnZQJx5cmGkcfPxZy92mAniPQWB8zb3m8+A8Sj4mzMatE5XPrQW4OpEl/OyDD3CjbNTGZ
 9+5BfkFLe7/nyH+O3i+wB6lsKocTmBv4on03tDQyy/0te2Aaqz4V3P0F5zVrVoDnwAQoL5rQdeX
 7fBtYaAq8AqLsro7GYA==
X-Proofpoint-ORIG-GUID: 9PusXUkRgVEgJWsimv6MGVdv5nqYk5Jy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170024

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
mask all FuSa interrupt enables and drain stale status registers when
called with a zeroed safety_cfg. Add such a call in stmmac_hw_setup() to
ensure HW safety interrupts are disabled before request_irq(). Called
with NULL still means enable all.

Rework stmmac_safety_feat_configuration() to accept a boolean enable
parameter. Call it with false in stmmac_hw_setup() to drain and suppress
safety interrupts before the safety IRQ handler is registered, and with
true in stmmac_mac_link_up() to re-enable safety features after link is
established. Also call it with false in stmmac_mac_link_down() to
suppress safety interrupts during link-down/up cycles.

Several functional changes:
- dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
  before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
- struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
  XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_errors[]
  exposes a new RXFCES ethtool -S counter.
- stmmac_safety_feat_configuration() downgrades netdev_info() logs to
  netdev_dbg() to avoid log spam on every link down/up cycle.
- to avoid race between safety status registers draining with the hardirq
  safety reading, add an IRQ-safe spinlock to serialize these register
  accesses.
- reordering phylink_start() and stmmac_vlan_restore() after
  stmmac_request_irq() in __stmmac_open() and removing phylink_stop() from
  irq_error: (consequence of the reorder)
- early return in stmmac_safety_feat_interrupt() when !dma_cap.asp

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 132 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  64 +++++++---
 include/linux/stmmac.h                             |  20 ++--
 6 files changed, 216 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index f1bb981cab7c..36e1de772a1a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (safety_feat_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + MTL_ECC_CONTROL);
+		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
+		writel(value, ioaddr + MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + DMA_ECC_INT_STATUS);
+
+		/* 2. Disable FSM parity/timeout and DPP */
+		if (asp > 0x1) {
+			value = readl(ioaddr + MAC_FSM_CONTROL);
+			value &= ~(PRTYEN | TMOUTEN);
+			writel(value, ioaddr + MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + MTL_DPP_CONTROL);
+			value &= ~(EPSI | EDPP);
+			writel(value, ioaddr + MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
+		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
+		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
+		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
+		    !safety_feat_cfg->epsi)
+			return 0;
+	} else {
 		safety_feat_cfg = &all_safety_feats;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index f8ab347f7b5b..c7bb4d3d215c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -274,10 +274,20 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
+#define XGMAC_MAC_CSR_SW_CTRL		0x00000290
+#define XGMAC_RCWE			BIT(0)
 #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..845037d97249 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
 				    void __iomem *ioaddr, bool correctable,
 				    struct stmmac_safety_stats *stats)
 {
+	bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
 	u32 value;
 
 	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
-	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+	if (w1c)
+		writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
 
 	dwxgmac3_log_error(ndev, value, correctable, "MAC",
 			   dwxgmac3_mac_errors, STAT_OFF(mac_errors), stats);
@@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
 	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
 	{ true, "RPUES", "MTL RX Parser Memory Error" },
 	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
+	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
+	{ true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /* 17 */
+	{ true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 20 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 21 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 22 */
+	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
+	{ true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 21 */
+	{ true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 23 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 24 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 25 */
@@ -837,26 +839,110 @@ static int
 dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.mrxfee = 1,
+		.hdmaee = 1,
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
-	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
+	if (safety_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+		writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		       XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		       XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+		       XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		/* 2. Disable and drain FSM/DPP interrupt sources */
+		if (asp != 0x4) {
+			bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
+
+			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+			value |= XGMAC_DPP_DISABLE;
+			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+			if (w1c)
+				writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
+		    !safety_cfg->tsoee && !safety_cfg->mrxpee &&
+		    !safety_cfg->mestee && !safety_cfg->mrxee &&
+		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
+		    !safety_cfg->tmouten && !safety_cfg->edpp)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 3. Enable ECC control based on safety_cfg */
+	value = XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+		XGMAC_MTL_ECC_CONTROL_RXFED;
+	if (safety_cfg->mtxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MTXED;
+	if (safety_cfg->mrxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXED;
+	if (safety_cfg->mestee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MGCLED;
+	if (safety_cfg->mrxpee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXPED;
+	if (safety_cfg->tsoee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_TSOED;
+	if (safety_cfg->hdmaee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_HDMAED;
+	if (safety_cfg->mrxfee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_RXFED;
+	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	if (safety_cfg->mrxfee)
+		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -865,16 +951,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index f5c0ff3af1d2..fea735b0be32 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -359,6 +359,8 @@ struct stmmac_priv {
 	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
 	unsigned int num_svlans;
 	int sfty_irq;
+	/* protect safety register reads/writes */
+	spinlock_t safety_lock ____cacheline_aligned_in_smp;
 	struct stmmac_msi *msi;
 
 #ifdef CONFIG_DEBUG_FS
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..6efbec85b8ed 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1085,11 +1085,39 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	unsigned long flags;
+
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			spin_lock_irqsave(&priv->safety_lock, flags);
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg);
+			spin_unlock_irqrestore(&priv->safety_lock, flags);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			spin_lock_irqsave(&priv->safety_lock, flags);
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg);
+			spin_unlock_irqrestore(&priv->safety_lock, flags);
+		}
+	} else {
+		netdev_dbg(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
+	if (!stmmac_xdp_is_enabled(priv))
+		stmmac_safety_feat_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1199,6 +1227,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	if (!stmmac_xdp_is_enabled(priv))
+		stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3099,8 +3130,13 @@ static bool stmmac_safety_feat_interrupt(struct stmmac_priv *priv)
 {
 	int ret;
 
+	if (!priv->dma_cap.asp)
+		return false;
+
+	spin_lock(&priv->safety_lock);
 	ret = stmmac_safety_feat_irq_status(priv, priv->dev,
 			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
+	spin_unlock(&priv->safety_lock);
 	if (ret && (ret != -EINVAL)) {
 		stmmac_global_err(priv);
 		return true;
@@ -3652,17 +3688,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3734,8 +3759,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			return ret;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (!ret) {
@@ -4226,14 +4253,14 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
-	stmmac_vlan_restore(priv);
-
 	ret = stmmac_request_irq(dev);
 	if (ret)
 		goto irq_error;
 
+	phylink_start(priv->phylink);
+
+	stmmac_vlan_restore(priv);
+
 	stmmac_enable_all_queues(priv);
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
@@ -4241,8 +4268,6 @@ static int __stmmac_open(struct net_device *dev,
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
@@ -8040,6 +8065,7 @@ static int __stmmac_dvr_probe(struct device *device,
 	priv->dev->irq = res->irq;
 	priv->wol_irq = res->wol_irq;
 	priv->sfty_irq = res->sfty_irq;
+	spin_lock_init(&priv->safety_lock);
 
 	/* Default xmit qdisc configuration */
 	for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 528da651ed7f..dda37b711eb2 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
 };
 
 struct stmmac_safety_feature_cfg {
-	u32 tsoee;
-	u32 mrxpee;
-	u32 mestee;
-	u32 mrxee;
-	u32 mtxee;
-	u32 epsi;
-	u32 edpp;
-	u32 prtyen;
-	u32 tmouten;
+	u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
+	u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
+	u32 tsoee;    /* enable TSO memory ECC */
+	u32 mrxpee;   /* enable MTL RX parser memory ECC */
+	u32 mestee;   /* enable MTL EST (GCL) memory ECC */
+	u32 mrxee;    /* enable MTL RX FIFO memory ECC */
+	u32 mtxee;    /* enable MTL TX FIFO memory ECC */
+	u32 epsi;     /* GMAC4: enable parity port for external interface */
+	u32 edpp;     /* enable data path parity protection */
+	u32 prtyen;   /* enable FSM parity checking */
+	u32 tmouten;  /* enable FSM timeout feature */
 };
 
 /* Addresses that may be customized by a platform */

-- 
2.34.1

