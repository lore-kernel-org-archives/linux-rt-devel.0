Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820349;
	b=SOrR7j9x01LxiDrd5c0OdRpS6HTAMCG9GkLO1O8UxoZ8+h5+3rSaT0NfRsCFmBKysT32
	 zQhRYtLLSzZFSbXpTuVMUcERn+eidQutcrL+AkGrFnJlZfIPw1HWeVeIdUBKHgFTXIm0g
	 8j1X0y3831kFJwpLl2ByMsIbnNbCd8tvCjEzXRWhgbuep8q3A5CmqFFkvzzU1Q7ziHUtZ
	 hxX176iVatRIwa9yaDp4VbGAmjZBbdKnV1BRhTu+YU61+LNW8A6RgybB8MbFR8yGDw2qm
	 St9YZ6PZ3skdckxb08G93njqHF5e5zUGGoqv5gc8NiFeJHDL+atY15gc3sgS6WpCvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VZ4qe5HijLff4IPfJcumS+ol87+IFWjRuz3shtSw8PY=;
	b=HMi2wdo5HWG51iG1lG1S3lvKBjLjNG5VzS3Z1BDqeqAAg4P0nY7k3DCSwAX7FFE0zC1G
	 cif/QBX84UBjvKMA60FeeihWI7DPTE/HFhgpcLedK+cojkDuI9frW+851C6IV+dHyaWgI
	 8IlYqkK8dTQ2zwclL2TOfhbfSYFQN/u2+YmqGnVpyLAwrZreBlMAYbpvm/Uckdw8c+ljX
	 hRQOYYe4mOLlOytlh+8zI1AcTg9jFvhVcCQMvmBwJBb7WLJYheXmZ8RNIGdhpUEja1nXL
	 uQwbgSCGXyvBCibLZXruRgmJKIklqCFULC1LWlGtS4RLD9UajptW2I8QRLuhmONqpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hC3kYOe5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJeDtBSd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25071606A33A
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25071606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hC3kYOe5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJeDtBSd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHSa1863773
	for <linux-rt-devel@lists.linux.dev>; Wed, 9 Dec 2026 12:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VZ4qe5HijLff4IPfJcumS+ol87+IFWjRuz3shtSw8PY=; b=hC3kYOe59JpTDC10
	nyeJwabVhp7FR9k+WNBOhfl3GWrXRgM5QwbZ1w/cAObOC6RbZZaWi7lJaXClswu1
	2XUVflj+lGm1Eq+Dbc9XdWZMGrhrlXzG4iVJc1DAkGxyf1jhDHEX1R/RAnGksEBC
	mMV31etYjzFe2sf4cTLN19msUVtv3jl0c59pDkvYmbtIxtZgZeNKt06GWQOpNVUo
	edobgnw//0aFAAPH0b5plecgBRYloVvbdkFQhAqppkkT/M2WAWm7s33XPTgVqzRy
	76KT/MykSwesQBjwu9GVyhniHUtsWrmlZs53TyrvYVwTwNnvx4YAcrxV5n/jQF+F
	nr+Xmw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererbgcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 12:45:48 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso816363b3a.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820348; x=1797425148; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZ4qe5HijLff4IPfJcumS+ol87+IFWjRuz3shtSw8PY=;
        b=NJeDtBSd61k+cUY7KwJHl8P2+sF+iZmHWmnMbrEOoE1EOns2GUYiyUylib0eoXJwU7
         661tvx47MftfSGCcA91yesbd7RDB5Z1stQHboRZKNb7hAr5iJk38W1M5ENMZ9kF8tjvu
         GbaZqSu2cg5udtB+8dThyDa9Agmd0+UMxe+fw1xxnd2niQIFVvpstq2mxdyBsEpvtVVD
         4+ER8DmPGxMjCF5vCXrfzIoCHwASn95vhRrQHowaa7jzUqiF0xsVF93iDUvCkHDA3AMY
         7g/SsxhUOKILFPJWnLRindYfBA5T+eqGUsPO3r3CZk0o8DaZo+6HUWvesMWx9lBjUeoJ
         /ecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820348; x=1797425148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZ4qe5HijLff4IPfJcumS+ol87+IFWjRuz3shtSw8PY=;
        b=00ke/3GWJCslLttIdmC1pTaDeipHinw1JA3eNDdSCRsCytEch6zcV/KyKPe+dAPQL1
         3+PuXHCEgtkVFmhpFCai/OxFR12Z2aSmWXGxxzgyyru/phiuaIpa8DSKPYfqvWLq7mey
         Aa/T5p7Hv5aWj04ipG/lKMup0rKEFSufd5RERj4W+P0nr6QCbFG+JtrYZZMa9kQT3nqE
         RlcVqYD5OmZp47cU2q8yE8NPhdadxnuzg6x+Wcy4s0rtfb26sdGwiJ2Gs++ppojlIcFt
         Q+ZrXMQxd2zfPdN4u9WS36jNQ/IcsvGxZHmEa2XK4CiNcQCGEVtzxo80HSJXCi4SWEDP
         7GSg==
X-Forwarded-Encrypted: i=1; AL+hErGmYfurYzp1mHg6JxvHkGe/vJ5L4LYSh3UKiiZg1AL49qlTh9bCHt99GadKTP4qZHIzsnbLAXqsW+mLabVEag==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQHI6ZMTGEErwxkyTuoXeI1C0ERHfGMA9K7YpoR+Z4Xv6jlK7q
	v+kQo465pVpWkh01FKCOTy1sYSYJ19aK53ZG/EnYsMvFi7QlnemZ4AT//65BUgVarmvBEoh/SYp
	2xnBAlvaaiJoyvQ9ENKaDP2NNt7byQIu6jyNRqPoJON+oCgj3mdDlsQOqK5bRjoMvn6tXpg==
X-Gm-Gg: AZFdTZeMbvki/FCWJu+BgOsyF6bQVbVb4FzB2rGCtjrG5eSvbN1wcEhcm85lNf1BHbL
	Lg5WAjmUGv2ltphGHCTyV1LZnaqTomznhNCD17SGEX9krpl8laNXJrz0E4677PrSoZZ+oe2TWOy
	Tu3Pw3mAf/NvqouLtTK7GzGFR/IbLAxtJuFcmvgETjgwJ2p3jPnBmdSa+HUvdCC2JSI9ogdMps5
	PUhw+jfCgJJCYUeLRPwmfSFrHoBKQGJXxJLo8kqYXJeiW0x+YIj6cc2a22uQc33KZXWSKD6xS7V
	1klGjrvnPe0B35buh8RSYcqiPh2LVHMyvbaUDWlinZvtyfnPCvdvfPB3NDM1teDCzriL4uNueVu
	7hHfezCqjgagyilb7pm7iAUAHm626WP1/5+OvI4XTEOLY2NLcwm959F/+y95KP3+Erie8qEC5jP
	UHawntjaoh+jrg0xtElN2QdkWiKgQTYNYK
X-Received: by 2002:a17:903:1352:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f42c34b543mr20040315ad.3.1796820347400;
        Wed, 09 Dec 2026 04:45:47 -0800 (PST)
X-Received: by 2002:a17:903:1352:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f42c34b543mr20039755ad.3.1796820346830;
        Wed, 09 Dec 2026 04:45:46 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:46 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 20:45:20 +0800
Subject: [PATCH net v2 2/2] net: stmmac: fix MAC safety IRQ storm before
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
Message-Id: <20261209-safety_fix-v2-2-4412819ed6ef@oss.qualcomm.com>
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
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=14848;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=RKX92L9XupRIlEbKF89+NjtXk7XLA+fDRqN1IWIuJiw=;
 b=aPB+V9pkqVm3dY+3khZy8m/tvtC5fNpBYGfSAZ+hrX1i4LiNB2faXXGve5ZQZhuG3zpcUFHPx
 5r6KbLDr6FTAQzCqDwNd3nlvF6PK/gyI19WP1B+H5CBUOkW4CYgRc7H
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX/FCI4FxCQxvd
 oN9DaS0khowP03XGfv3J8mUL2PDTPgxmQkL+jrbmQqQlHnkOF3EuTlPNamyKqMOZUvYb1xCbMIy
 vvrBlBKwbM8WYiWRkQzEB4isqWqkgngPbBXX/TMZHtFOns0V0kjBJRhv9E7jPooGJT8sg3tPi8F
 tk86mnei/uzh1S62Mt4cFp/vuAIlZYDqIl7SGX6V2dK7GzALQQI6fPR8pbM/V+FBsF/OGKlGZ+a
 6MF1rH2QiMAf5wsWPepQL5rS95ZdJ47Vno66OKVFfgs7gjvsAHhp1IABg7HQ5jP0QJVLH76XDqS
 pgDUnu5b3XFDWH9j4xTEQGTcguWjEC1w9+cHzKxmJd1AaP6ENdYrVOKjsP8VPV99MMFfGNnTqBg
 A0z+dUozUu25XY6LuYf2FICgChINLeY3PHHBtzeBIPQHeH7abnHYoYVWjBuw/VlfLlObntDYvV1
 qf0DOmAXvgIoRgFu23g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX+dm10cSFbzYO
 NI/7Ot+Rjd5oJG9XaDTlJ+SSO5Ec7LJTlpQ/92cbX56jI/bwhjcK8q3K0S29Vnqw8aAf0NdbdhV
 Ds6BjkPCwgob+D1yBVqv5zsZMTAi1LQ=
X-Proofpoint-ORIG-GUID: jA6Tj4eMVve0GV9-5pbLzb0rhejGxYSw
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b194d7c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=osoPR-ag4eg4mhZa8wsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: jA6Tj4eMVve0GV9-5pbLzb0rhejGxYSw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090047

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt enables
and drain stale status registers when called with a zeroed safety_cfg.
Add such a call at the end of stmmac_hw_setup() before request_irq().
When called with NULL, skip disable/drain and re-enable all features
directly (the platform provides no per-feature config).

Rework dwmac5_safety_feat_config() to return early if it is called with
a zeroed safety_cfg.

Rework stmmac_safety_feat_configuration() to accept a boolean enable
parameter. Call it with false in stmmac_hw_setup() to drain and suppress
safety interrupts before the safety IRQ handler is registered, and with
true in stmmac_mac_link_up() to re-enable safety features after link is
established. Also call it with false in stmmac_mac_link_down() to
suppress safety interrupts during link-down/up cycles.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  11 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 120 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  52 +++++----
 include/linux/stmmac.h                             |   1 +
 5 files changed, 155 insertions(+), 39 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index 37e70b82c8b5..eb14250eb0ee 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -204,8 +204,16 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (!safety_feat_cfg) {
 		safety_feat_cfg = &all_safety_feats;
+	} else {
+		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
+		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
+		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
+		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
+		    !safety_feat_cfg->epsi)
+			return 0;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 1fd501728b18..8f03bb69ed48 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -277,10 +277,20 @@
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
@@ -352,7 +362,6 @@
 #define XGMAC_DEUIS			BIT(1)
 #define XGMAC_DECIS			BIT(0)
 #define XGMAC_DMA_ECC_INT_ENABLE	0x00003068
-#define XGMAC_DCEIE			BIT(1)
 #define XGMAC_TCEIE			BIT(0)
 #define XGMAC_DMA_ECC_INT_STATUS	0x0000306c
 #define XGMAC_DMA_DPP_INT_STATUS	0x00003074
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..5d74402d339e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -687,10 +687,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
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
@@ -713,7 +715,7 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
 	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
 	{ true, "RPUES", "MTL RX Parser Memory Error" },
 	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
+	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 16 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
@@ -841,26 +843,106 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg,
 			    unsigned int csr_clk_mhz)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.mrxfee = 1,
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.epsi = 1,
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
+		if (!safety_cfg->mrxfee && !safety_cfg->tsoee &&
+		    !safety_cfg->mrxpee && !safety_cfg->mestee &&
+		    !safety_cfg->mrxee && !safety_cfg->mtxee &&
+		    !safety_cfg->prtyen && !safety_cfg->tmouten &&
+		    !safety_cfg->edpp && !safety_cfg->epsi)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 3. Enable ECC control based on safety_cfg */
+	value = XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_RXFED;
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
-	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -869,10 +951,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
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
 
 	/* Program the FSM active timer so the timeout checker actually fires.
@@ -889,10 +973,10 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
 	}
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c..460c881743e0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1086,11 +1086,38 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	unsigned int csr_clk_mhz = 0;
+
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			if (priv->plat->stmmac_clk)
+				csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
+						  1000000;
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg,
+						  csr_clk_mhz);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg, csr_clk_mhz);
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
 
+	stmmac_safety_feat_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1200,6 +1227,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3708,23 +3737,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	unsigned int csr_clk_mhz = 0;
-
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		if (priv->plat->stmmac_clk)
-			csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
-				      1000000;
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg,
-					  csr_clk_mhz);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3796,8 +3808,10 @@ static int stmmac_hw_setup(struct net_device *dev)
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
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..ca55afdd246a 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -159,6 +159,7 @@ struct stmmac_txq_cfg {
 };
 
 struct stmmac_safety_feature_cfg {
+	u32 mrxfee;
 	u32 tsoee;
 	u32 mrxpee;
 	u32 mestee;

-- 
2.34.1

