Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820339;
	b=rChfQrp1tfxeCMBOaXePXfncXCHmYLGk0MVYbZR5VEpyJxXroehjtrwZcVO7RMZ9fo2W
	 MM6DDpEHLB1xOrnoiJg29iyZufjlx8Vj4f4KuBrOU9eB8SYOSRB0GxnCTniNBvM/SOOgd
	 yPctm2EMCDOGm3MXoPuYHnsOLJMEgGCxBnbPmHnuRLFsvMEoRzOpAUIrWbAKerV1R4kt4
	 c9YOS42K6qYpMgKss7jp+8dmV1Z3uDqB/OtWQzbq3qybnUEpJmdwl0VUyTfMZuRzRSa0g
	 dX66OQ2JN5Q3NFk8qrlNXiPUhH7zhhw/EiK5a4hg2AtzGVVwDG0JiOpMFmUJ3CS0jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
	b=Z7jZm8g4BJHiEe3XNAu0sUSXh4Rfx6yKGLM7jbm6T8zixq9FVF82P9Ev8LgiJpeB0Y2Y
	 EMO2xRJCwdaflo1M4jc1PidlEZqHHi+YSDZhEMl/VP00wDnmCSc4NXc/Y0ijtd4dgiQ04
	 OxV/zzubT3wVLgc+A3iG88beu3877GbCcVK1ZQw3cTAunz5HlgTB8QGTbGOhx+3dpwkUk
	 9/bh/eHxDcL/cJ6Q3yKmAh8AKQBHbPkojEU2sFYZvnevS4WoFapunN3+EL5dM4hpXGJtZ
	 LNsLaRkfaON3ft9k7BHYirS8ct0MFfa988h799KwoeWUteuh5D5bkLYhYZITcn9KPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEFrUVLW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKrilIS2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8817C606A330
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8817C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEFrUVLW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKrilIS2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSsk3665755
	for <linux-rt-devel@lists.linux.dev>; Wed, 9 Dec 2026 12:45:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZQUDlDAUyF3z0TKTJh6YrZ
	BmHqUaETGpPV1QEdfpp7c=; b=XEFrUVLWjHgeeDoAjaIpY6YwnoosLHPA2b9+yE
	Kex0wNWSlhRqWsklOO6YYYkShBKaa1/N9gRzgySX85/zfQ5y71sqpVk9UeSUvGA4
	42NOOJMI6UC5t4x+xkjsAjgiHtIynLp9vGtY/w+FryU+LzIHWa6+ma9k9t0huHHv
	7IEy5pn6M9c79gmPOA6tU/3g+wE9B1tED5PlZDdxYaySGGXcZ0va1RGfs41rQH3E
	hrpouNyIRnSQrcIL5bxcuL1rc1UXjdEexHAAfF8bHIqHjIaQGAkKT07bqp94Wll5
	+Ylc47GriXpGGu/zqYQ5WJK6oe9Cbebgsg7CKFiiI0rTM86Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aah5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 12:45:37 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04004edf1so6271475ad.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820336; x=1797425136; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
        b=iKrilIS2v/XyNndC9zROqhAPlEtMqsvnfN+aNNwFMTPMhakUwXWtqfgax48iV1e25C
         c/jkkuU7BGitD9iVQPkkebFhNtFE6wG5M8SvF4NZ2/12TVuvwzyyL1cbhntJ8EU2ouAD
         QCS1bUaUmMPrrAh04isllvJ5nfetDvPFGuLZNSoczzew1oY2l1YV6ZDMOS7isIxKg7JU
         WAzRr9qLbb1zNmgjzuqQdXPpIQwpX8Rzn0zFyCZoxfHVBgi6cgtjLLY7Irta6B05nOHZ
         cNLEULhb80jtyGfWFzOeZYrD3U/Ymhfc+aoEs7CH4VDEfqcAQdZYDdbAy6CnEyCIuaoc
         ldyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820336; x=1797425136;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
        b=HI68ak03Ls8SIAzQ6xJu+EUdnmpIVUmqVXjf0H0uAZIj6ltiFzIs4aNGHgzp3THZ06
         wyzxFWMnekBup3GiV/P8Jaafo/I8RekIO7BaCFvm1aFHh2unIHGqlhRHH5L6EHgYNnvX
         ypqWmYsiRq5nogYjrVShN0YMzKhjsQIOXV4lEFbgXNO1YJRGvimguhMpnyICi575pakN
         bnamIwC/BsMKYAp7SnfSA7pYnYxT5iRHIOp0vUyjR0p38Mcp/WdXrVmkwkgyeP9fLAxp
         VLyxG/xdV7CtgK8ApMEmZ//Hv71EADojtA4YJp23/Jqb8wdn4HTVI1Mn3cGw76/0px2T
         mofQ==
X-Forwarded-Encrypted: i=1; AL+hErGGt1SJWezXyM88Eueaz2r9oGZPB23iKYuxWw+i2XOPYjkTtm7ZoGXiUn3SfKQAEZzp7KKGpxg7Gitmees/wg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGzSYZrf5m6dEFRJY3LYu2+z4dlDlwmzOiE/B3dn5fRWuu0rqpY
	w3ok8yFjocw4x4SVbvHzmZmN+/Im2YBqPkCG06rsGCK7fEtCDIGJRl8AUvCgAYY2sazAs0cENVy
	UuvweERMt+0JtgEjsA1C3Ft3Wa8lxY/vPgjoQc+uYV2YgrC2TvJXBiLpFiZKfnjJv+MF+WyYuc7
	wa6w==
X-Gm-Gg: AZFdTZc6Kd5c5NN7N2TKbDnXFhX6WVEXSLXp8OnubMptadSHmBdmzrxLzljQkkLu6HD
	M+coBe72ZIv5fM2t7dVUFZF+1DImUjO3m4LAcJtTgDr1hI2j+R+QRTLxkelHm0AnKulIiiDDzIC
	LP21BdneS20ZupWvkFmbTo+Wd4cw+kxSx8PYvIdfDgG0eSr+Kq36m6vdSZNzMMsZkKYYWHFFHoS
	sM6ayCH8SYpWniZmWJKJssxLURyuyD15dPBEAuDbY921G8aMb5w55w4Jhcqs6oWxvHxgCUSfi8z
	bDfPsOvvs6FFVoYbC4gTRIqmDdWbcufGxHpU63gjUGI3p2/prDAd+DkhbTH0xA922tcIbnjXlYv
	o8li744jcMk0qIa5I4IgYiX9V0oS4zZgjXIsFkqYTl9afZEoIUx/Ugk2HyX7c80jghhsLAV8fhQ
	k1Jh3votWRFmhV6oQIGZsV1sQaXzpB3uXi
X-Received: by 2002:a17:902:d2cc:b0:2f1:9359:c2b7 with SMTP id d9443c01a7336-2f42c54587dmr25994855ad.59.1796820336249;
        Wed, 09 Dec 2026 04:45:36 -0800 (PST)
X-Received: by 2002:a17:902:d2cc:b0:2f1:9359:c2b7 with SMTP id d9443c01a7336-2f42c54587dmr25994525ad.59.1796820335739;
        Wed, 09 Dec 2026 04:45:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:35 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 09 Dec 2026 20:45:18 +0800
Message-Id: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF5NGWsC/02NwQ6CMBBEf8Xs2ZK2oKIn/8MQA2VXaoRqtxAJ4
 d8t6MHLJDOZeTMBo7fIcNpM4HGwbF0Xjd5uwDRld0Nh6+hBS71XUQSXhGG8kn2LlCqZqkrSLj9
 CHDw9xniFXaDDAMU35L66owkLZqk1loPz43o5qLX8ox/+6YMSUhDlWBudUpaZs2NOXn35MK5tk
 yhQzPP8Abse6G3CAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=3639;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=mnKdMxziuxmjqh3ca4SKVDr2FQ7ELhT1m+wAQ7kPtZY=;
 b=3GCSp8LfH+CVqHjvSNPNmtB3qVYSk8Eg3Bq9UKQFZatGUJmISDYcfnn3zHUggYBuLAZn7t7if
 S6fKHqxcNUaBfhBspg1QnKPYvYnZh8RnriBvUKmQ/zx7k3VLMi+PUz5
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b194d71 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=DVlsCH7TADcPKz3ODAIA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: ckgvSmLugdUgSI0ZoIbzRAZyzoei2M0M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX/FiCi07URvx+
 CAlkvpltJSskOhoTPCPoTl9zGFza/WhOoNon2hK1HN8+A4Rpf8uX4TVAZRznWcdKyrApzitrqz9
 cAIDn6ckfXs46ZO+878ZJZqMjqpBbbgniFoV5jqAAtcOq3m4KoQpVRfkiIzuJgSyPMDwYZON4yz
 aPuCA6/kRc7TddBQ5z/VcqYwhzCfqB1iekFB9Tp5cGF3tS84nij0toBznZUSv4U3OPDy1Zqz6Ff
 pKXecz8BwmH1Df6awybk4mdBF3NKhzlCmeBk/P4BXrpXbGU425pVvKZWZK78CfbK5CQKTlabuep
 3QJmi312e/X/HBS6DkofOMtfPtarjW7RQ0GYpoDuGxeZZQo8dHD5Rf0L0cwYNeUCMagiCDL3WQD
 3PYWRtFaStqcZtwMkdidcNFGtIHC/4Ppi10iCfUT8P5B6IXvMAPEI3XsfBPbFKjyGte4+f2Wcu0
 rQWFi38Kp1TqDi4ELPQ==
X-Proofpoint-GUID: ckgvSmLugdUgSI0ZoIbzRAZyzoei2M0M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX83iktbIp1Hfu
 Kb9xUx4J6TEY1liCBazMAD32DmgriFqtah3v8bkJBv9ZfmbOKS4K/68iaRzQDE238PRsYQIf1w9
 KsKVErJV2v0jURlOr+7lpdu2gCGZ6x0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090047

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error, stmmac_reset_subtask() performs dev_close()/dev_open(). During
dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open() calls
stmmac_reset() shortly after serdes_powerup(), the external PHY has not yet
recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the DMA
soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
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
IRQ registration, and enable back after link is established.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  17 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  11 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 120 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  52 +++++----
 include/linux/stmmac.h                             |   1 +
 6 files changed, 172 insertions(+), 39 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

