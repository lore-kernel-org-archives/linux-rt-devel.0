Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645582;
	b=nLLI1XsjrOYyHgQSVuwdExQ0g95llARq2VvlT/1JZhfpUCx7+yzhUAqvI30WCElt13TG
	 bjdsiJvSpPCsvu9JOuLppLtsb/mxq78Th+j1cY/0/9naVNM6tai4233Es7udh7t8lMT9d
	 253azEBpnLigdXbPz3Of3wmt3Q9afaQ01MJih2mHS7NsvMveOFWaTybLaMZHnkvOd22mW
	 16FsxNI0TY6zTobvtPiC8GLlNuk0wQNicVviP03UGuCmDkBlMT706UBqChpgOZuHTs1HW
	 ngfGpNa5mbdQRmg96iPPhjsXm2FBp2UpJPCIQp+ZhI6rvO4PvWDChU+6kqkgaXQlQYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
	b=CieNQyS2AHyMXMmw7mlYbiMqyH/x9JUhRZHr4+p5HbyN9v7BNC19OLd+Obm6IYLjv0sm
	 HNX2hYm7fQBLiXhtXzhEixtF7ia9B1BJb45eFSyVlRPhU2Hr8qvjhtbGwvXVxRcs0XS4u
	 wXS+bX6ALlHXJ0JNI92KoDqKPGCACZOatZeuiXTMIq8QYxzDvJaDkIhtuZEEYRvvibjjz
	 sSR4xE5kMfdaQMk5GCXcgB+q8eMb5ZhVIIph6Qz4OUas7HGMYlVMx3temVuOk5h2ShqnZ
	 JPZFeSfs//WCdPmQhHReyXNXE2LzT5ETwlfkp61JV3Au4lkyYPJaW7R6/UuGnQIPziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMex7TQY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C203606A335
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 12:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C203606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMex7TQY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ3eb2876514
	for <linux-rt-devel@lists.linux.dev>; Mon, 7 Dec 2026 12:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ab3jc8vLZ3YA/KDW7x1hVb
	yNs4DT3po2vxVU+VNIWuE=; b=fIvCeGdZtzFRvomusXxkqQIa2lGnS9UaVd497A
	SnF3x9UxZxE2/J10hi7i8I9anGV1A/ocjs/cJyjosxnUabchKVEJWgwjSBFCFjeq
	OZuBIG8fPhQkVZj9e8+pD2DxNe9IUf7HEovvgTSwhC1gcFLwFpf6KTpenNqzN52Q
	gaVURDas3pIyKa0UTbiN5+BDKarA9F5fyqQmiXUSWMzGZHwWQra7zbyGToCDsaaq
	S/YBwZGcOVU27OapagVHVRmniFScqWpxzpD/lU5kRbur+ClbfHLXJXTBdZLv58s4
	sGOB5lVvsqHBQyVhBbyQy3q7FpW2r4LbM43wX+AEl9od+LZA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8j2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 12:13:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2281567a91.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 04:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645579; x=1797250379; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=YMex7TQYjlWADbg6/B62P+s4/gmrcEgd7BYzH5Iv9IarDLYuWeX8vplmq4qBjsUmIX
         Up+T9+ghJjTw0WO5XmQKjFFnZix2IW935dXDqn4FEsoA0bxfxV5KEod2oFF0kSQjrO2R
         aOfds6oB9QkTuPfqnOjCbQ3mIapzi/0AWyI77HvJfJwHVyZV8ZnmK+oq0tmCMXY0Wd8f
         XMbYXB447iRfsPGZoHBgLh3zqonYW4f55OJJOS3o9TfxcszhVpOD39b3p94Pm9zdxMW7
         /g7q+X2b8hrxdzi0FZWpPx/II9Gg6GUH+iHH/5KDfF5ZTv5cHYCIcbR39tPpQ/iHrEV6
         u99g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645579; x=1797250379;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=XBY79mBjOruGk/Tci0TSNFRT7DnwC+vKLblbQ0FGgPsc+8dygq1h0trWa3qlNmmOZe
         1cuczNa17/b+ml3QEGWeQ9ZDqZb5GYWS/8V87TILg9itq6pMfIS13q9xCxRTM+61+6V/
         K97Ni290pi+DXjGaThnnAdJ2vRiBs1ZI3Baqkgmi0YniAQBXOOAJycI69Ne2ESWmNqar
         NhhYH5kWqIb9hG6TQJbG5BcWRNn7P/rZJPk/ggbymEpkFqa0rLBNfFYrPRScTQbP0uAN
         BodQZRSxX5JxbjuRdsw5kUoCclRu4mpRMeel+fnV1Yzz+Ij8k0bjjd+Nc0OOzHcX1UWF
         g/4w==
X-Forwarded-Encrypted: i=1; AL+hErGv8IfcaOiUTvOzY/5Sa/kK+IZiNNJ/VB/TLouDVWKnISxELb0Is0w+19UUZd0JkFl/eB9J5699Qzif7qAsiQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjybQEP38sqP4UTZwubCgCJkkPFlFiD2FoWh2gry0iYmEiIyBS
	+RWvwFiizK6c+RqRCWXkIo4IEmHyuMo3GkNk06jNez1GEWUYZv0dQlHtaKtRaPVYMwMIL40ofwq
	2i84bQu+AaGhg2r/Qp7PGx1YKBaYdMd7XJ/uK5RGDKEXUEXpVDvLIfYxG+l6QSAkrjCOZOK45wQ
	pdRQ==
X-Gm-Gg: AZFdTZcRL7JBwNlVZCvncYB+Ja5sX5QxVbILO1/MFyGfZ3QY11AGl6cdFPIX8MfExHt
	Yl2Aef2uYU7kIiAgggnGcXf0jG0xN2leCHN7NAkPvy7nhkMpiCqEzHpURT17cgTMVXiNgw4eRLY
	49dphfrjJWLHv5b+mNevYpEvoq1+VQKseXJBZpArxAyLhWbmqX7YegETCuSnHXETDLSKaFQtVSn
	btWM1qOOOCuxnKr4dzlJygBgwtJu0G8ieHwQ6pefY0b6qHdjh3ZNo2te2EBBYgiZxe6tsvTQLCA
	wJZkQWVOzwxzMhkkhk/0y9RARz2s6JCF1CYDoOzFObDVn9VTLQpMdgNMVBCpvBXkIXZnagNm50k
	i++vD7FZ5Z2W59CdI5ViRBqR+/tM2jXQ6J2Y4rXdhgmkmSi4U4sHB/IGJ5qT3LPoIrwRIkMEvas
	lIKxGN7aV995bcIrm5cgkrj4WMTGX3HtCn
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234670a91.19.1796645579282;
        Mon, 07 Dec 2026 04:12:59 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234637a91.19.1796645578727;
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Mon, 07 Dec 2026 20:12:45 +0800
Message-Id: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAL2iFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbnJiWWlIZn5ZZoWuclmRgbJhkkGZqYakE1FBQlAoUBhsWrZSXWqI
 UCxEsLk3KSk0uARmjVFsLAPwmTvtzAAAA
X-Change-ID: 20261202-safety_fix-3fb031b0f589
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2324;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=2YxtjM7oe0az8mLeFDqn1cYxP3H66ZsMd0rYGZZkyUA=;
 b=3HplnLgKLXPA2mFBATInRMHRf8i3bHBtktbh8AjObsOHVzI4MiZkzZFCOhzPfVkGxOJXtoZx+
 /WhT1ajzi02CwHgH8X3iLUAk75Z9hCByi80bxConONzo69LDaf2eGi1
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX7oQocDRMfB3N
 uds0jnse2rfbuAAsIAYO21LgRoNq993IBZf0pWrS+uKa8oKAAzKORqBcoPY8iO0TWJ/xL+9XDbK
 /buU/4RLDUu407ehjQ5eFP0uRj43BdU=
X-Proofpoint-ORIG-GUID: buqMBxCLvs9ne-Ia-SkKPazYDoHDe-j7
X-Proofpoint-GUID: buqMBxCLvs9ne-Ia-SkKPazYDoHDe-j7
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a2cc cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=IYjJZdVcGDzRIidVkBsA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX7ka7Y30t60hF
 7rBEZbe3FZ60mVSFIRuWABVt4Wi+s9yy8Ml2d2Qezeoh/5i6kGR8hFzM/oe6qgCvAm8/vL3vvNF
 6TSA9hfe4kQm8UoN0iwNQsNv03Vy15NDvbbwV5Dz3Us8tUcOHpGeJI3mXZzQQ3OHq8WW0c0jLmU
 r6fChkkFt/w6SWNPq/2XHQU7O6aH6f8nfQznnCBq1UbYBuCAZKZ2tnBfEyChY+5vn1StfrVaU+/
 cptAFe4Bw+GnBa5Yg3v/OBOsTnHHxaAoPBFIYlrI3jkHgp1NZDc6Qm44/a/J0z2anmMTGPCQQ+3
 pCU4kVsUXdcCa0SuEbNgFgCU7NAUmcNEvB/aLX8700ScLowhTz9Z1bXvB2iYLdaJAuv5yr1IGhL
 qHmJwlIOFKqkITyidD7cnlqiNpnpvvOVpRitn8gU2H0Ouynl0FMApcik91M2mbrGbt7dl9J+zND
 UHVpNb3adIFyQwqjY/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error (TXUES), stmmac_reset_subtask() performs dev_close()/dev_open().
During dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open()
calls stmmac_reset() shortly after serdes_powerup(), the external PHY has not
yet recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the
DMA soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
TX-to-RX loopback before each DMA reset, providing an internal clock reference
independent of the external PHY. The loopback is cleared on subsequent link-up
via mac_finish().

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm on
the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot. When
stmmac_open() registers the safety IRQ, the interrupt fires immediately. On
PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handler looping
through stmmac_global_err() -> stmmac_reset_subtask() -> dev_close()/dev_open()
again, leading to RCU stalls and a watchdog crash. The fix masks all FuSa
interrupt enables and drains stale status registers in stmmac_hw_setup() before
IRQ registration, then keeps the safety IRQ disabled via disable_irq() until
link up.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 21 ++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
 4 files changed, 136 insertions(+), 28 deletions(-)
---
base-commit: 19c484e12ed269c1ce734f049cc5ccf12cb93a20
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

