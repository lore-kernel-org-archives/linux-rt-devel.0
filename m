Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403108;
	b=vFV0Kj7XDlyMUua8+0LcWBcdZ6COtdizNgmhMAJQt+QzSlE2y1lXicccSs6fdvJYA/2z
	 rtdtjQ1UXamuPstkJsIYLHfU6zgZyk2vZfryWrTEV7X1cp77nBOPKLVpLL1eRkYaY1kw8
	 oGXMI18zNrjBctXPSJJtC1ILrWmhm2yHWFNsPIuDroqn00iKqIY541/vjxt4RIIzgy8JJ
	 FptBxnkIzszmcXoiYEpqfDysaAEffYCHZdsFIF42z3XlLG+jDKQn46LhE+szIEKB1Wvvj
	 qEE94ULnETTHpb+7phKtNZiU9JbtQpy7efUO1+rlPmyDg3w7/RL+eDFogmToDODugXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kCj95Nm492yEq2QsBfLWC++smssXZyBfEJG5Lom7Rfw=;
	b=S4EaFd/CHRmziKbOF+glzEIDIanAuW8RXJNsktk3jheSG5bWlEA4KxQT59IBzpSW7nTm
	 o1vHXDXz//V4UqO09NxjlR2I2cx5FjC9O089Lcxtr4vj9vwhAwpJa6jXOpO+tyqwNpCe+
	 modIc76g9nzf9N86TZe1wavZj+E/wR3ZCR7CM8ReoEOyuqAhHs3ho8mx4YXBZ3WzpZouz
	 G6rIN33OpkNdLh7kfJ31An76vd2C9n7BcHuajN2SqDiexgFYgbzC5M21lZmkR6Y0v8hcj
	 sGqJHIlSEsKXw6oovRO8AqbXSddeM3ckqKOfs45CiO8H2HBdhc1P7XKvzL9XtNPsoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRt3EaBB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XZMDfuu/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30922606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30922606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRt3EaBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XZMDfuu/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1c6ss2028103
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kCj95Nm492yEq2QsBfLWC+
	+smssXZyBfEJG5Lom7Rfw=; b=CRt3EaBBVoKYw5CF+EIa+FoomGtJx+xRuWftI9
	aPzYIpFWpQE/lL9UfuzIX7TJapbiOR6TuwfnrkFbBv9Q+r7CEFoIwPO4rWDoVQG/
	IUI9bJu1mndxj6ZReYpd893+nkWCJYDKn3+BWrUbHy5eLwnOAFGk7YZfMnJkghxU
	rU2FO5MbJzLFXkiuH4Ncv792Sb6ns+fiZvbA/gq4Bdzj8aVMumfloWM91FHggPId
	c57aRPHKQ+pbnygABiJmSWqz8eTuVnN5CjQ2L5ZpnIjMDxsSROObNIoe45CsPeTi
	kjfJJxGrw5dqyqvPxBfUHqgQMQP2yWlNWQJr4K68SuUl34pg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4ayer-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:38:26 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f531930252so1269865ad.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403105; x=1798007905; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kCj95Nm492yEq2QsBfLWC++smssXZyBfEJG5Lom7Rfw=;
        b=XZMDfuu/BjdL1+P5LxNNESz6kaD/mhs8piME5gaar6xZ9S/kUUgOmsIzQ8VAV2KnFy
         0NX/QXHGSQ6FuqWkp6BtTZScM4pTAS31LYX6AfyzALeG8H6C+AGR7Zthq7D5TMOXaKnh
         TIAcn8AT9hVd3vr0ag/FF+ZdqCBV7piAKLGRHJSPGjsPRbI92C1x0PIbCk+fJzPM7ndH
         maeJ3WxHgy7ZpttoqNK4nmkJV51ubfP1VurSsc0WA4VlZZ42omcdUqltEWvAPzH1NkkG
         y6BQ99Kk+IoDQxlAvsLQxmcQ04j6uAf2aB2QSdoH6acC1NfA94Zyeh/Ucli+y08AbHMx
         Z5MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403105; x=1798007905;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kCj95Nm492yEq2QsBfLWC++smssXZyBfEJG5Lom7Rfw=;
        b=bRk3Cz3+NPFDJK7xoiYYCXBXYovtw3uCkF521Ei9P3QcvK/B88rT+sWqoEURLad07T
         Q9iHG6gXWEpmJL6cTs3S/SkHeLN4Q6kLtEHIBPBMI8kZAS/aAWv8fs7w3FA4vRTWlCKJ
         ieE9Tz/G8xQsEvfr7sfJSyCNSdmVa/0LtkTHLjsNpAWtXsvV+U7ZHRUfyUmbp+mNK3JM
         sKXvEiO4JcBAk0U2T3mySEtAvVLDAOsmUm2rBpwFyl3mpU3810+xsRwxoJ4cYwHI0wSV
         I4XsV/s09gkYE2B2jzAhJd3qEJNUImn7mOjnzWrcH2szxUAyo20/9yoBAAG3DfbiqDGs
         rEFA==
X-Forwarded-Encrypted: i=1; AL+hErFQW25splVCiMej8aVKwB+B6hX8lgHhJ5xZDMa5JO4pS/YBCpmT7wwfzhBjrUDFM7W4QwWva8pPCgtbVie5AA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHz8HQJe8rby8I8Dx1G6BB2FLgercgTnLkRkH5jB18H4FsDlCh8
	PMvsvWN/Ia3RjalAIIGqzafr2QL8LfIf69Uh2OV2Wk8hcVI9TSR6sIX+YhJKMtURhEy6mV/JSdY
	jLedLgycK4vPI5LIAN5ZMWupKkMucGmJd138JxM+hm4+t31PyNISY3t1io7rReTsOBOJuiQ==
X-Gm-Gg: AZFdTZdi6UMMso2/muvsiWE3+rDNKbaQa/Hq9xinWLEgyzzSZ98tbxdGOkrprGLyEVV
	3IroGD0Xos/1AOT1RA69zD5M3EJaoVaqx6+h2Hl9ZpRFkwqI0cOaRkgSOwKNnG+jf3dwfpNax+3
	6p15AxMt0+WgEBVJ597SB6sSD3KhUpcLL4DSw65J0pcS0gTrRVVt7HVqTupDDGPATAJkXOZgf90
	3LsPNO1BLX/7dOHvodBIiT8gRY9zpe68Cgeu/fKorDR1iccv0iNEmLXws9oBLU10kReBBSvdD+6
	zfLoIVSfhsA0OrbMhdFJ4gzJ5HMHlp0cQUvtC2CC+xS3uZrJ9QPDNp0gtak28s86PKD5RzPvfLN
	n7GDHq+I7WuvTxKiR9A+Xt4ERHoFqbVYglP3TfNKfayJ+uXqSUGDFdNB0rd7jI85hBVKj65lZ+f
	JrGT5lZhkG5nbZPTSO
X-Received: by 2002:a17:902:ec8c:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f51ffb0332mr16131035ad.51.1797403105485;
        Tue, 15 Dec 2026 22:38:25 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f51ffb0332mr16130605ad.51.1797403104924;
        Tue, 15 Dec 2026 22:38:24 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm14776425ad.76.2026.12.15.22.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:38:24 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v5 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 16 Dec 2026 14:38:11 +0800
Message-Id: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANMxImsC/3XO3c6CMAwG4FsxO3Zm3Q8yj7wPYwwb7eeMgjIkG
 sO9O9ADSD5PmrR5+7QvFrEJGNlm8WINdiGGukqNWS6YPxbVH/JQpp5JITNIhceCsH0eKDy4Iic
 UOEEmtywtXBtM4xHbsQpbtv8M492d0LcDM8SOIbZ18xxPdjCGv/p6qnfABSfKsfRSkdZ+W8e4u
 t2Ls68vl1Uqo9/JqWBngkyC1iBzsFhmSD8ENREAZoJKghO5clS6wirzQ9BTQc8EPfyQoTDGgFT
 e/iP0ff8G52pC54gBAAA=
X-Change-ID: 20261202-safety_fix-3fb031b0f589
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797403098; l=6924;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=qOfX5LKXwl/a6Y5e+JNouGieE74NwD7ZsLG5fdTDBeE=;
 b=KshfOqVlOUB3IzPK/1XaIAUO9EkXvXWRXkr/ddC9RlVkDoPwfDS0GPf31zFapnL0matX+5iJR
 7dxSaB7SFdyDvqpNsMIvT+Y209e0or5LQ9x/y89FpcwN+db/yitXo95
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX/4htfZCEdPGW
 4fmhJHntRPoldHyyjHJBHunP/gRm5vgdbWb2JMIBWQ65MsN/sUqReInHuuvFWhfsN5JF5xk/eqY
 1ESNo4mOc6S/Frr3EZSMQqpNeEQZuno=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX3N9FIKgmK8uH
 AwNKl50ajYCnXKe3h4fJdNb82ykvD9vB70zpSE1vSf+vNkHhd2bY9kkd/QpdiiWE/YF2lsLZQ5K
 upNVy+9/p6hXk2AhtopCJBg5v7pQtemU7GSlm5uw1LoTk0skMKa+k2g/zfOGColaY8l/1af8tXw
 0DWWYy0QMQAFujdq2xr/pqSeIZuBRZIXjric43qKFDmSyUL+7eF1Vch33ICM8S3fzUy0J/o1nYP
 Qz/qim1Hacm2LcDQdT/aG55Awmwac9YsrsLUQrMl4iWmJ8dfe9JtIin8GEcWoncr5iu0rjENL7X
 fb1hr+wBfkY49anIhVHch93g+oaVWJwrNn5e6YFGIexgtrfRkqIZoBjQLQx9rUesPmgzROH+4Cm
 kNP0rgioBYK15Mwljo6cYmB+CgaHpN2xbVHsLzWDtO03Zt0MbhUOSi/uxfkInWn0iFmL5zQRLdF
 IuFfZE+SrpbUu21QJig==
X-Proofpoint-ORIG-GUID: IDlEbotAesy_xtUnZwAqqr_zFJaDa7Py
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2231e2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=J1Y8HTJGAAAA:8
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=8b9GpE9nAAAA:8
 a=meVymXHHAAAA:8 a=PHq6YzTAAAAA:8 a=COk6AnOGAAAA:8 a=phlkwaE_AAAA:8
 a=JfrnYn6hAAAA:8 a=z9i1Ly-X0e_aN6ecY8wA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=y1Q9-5lHfBjTkpIzbSAN:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=2JgSa4NbpEOStq-L5dxp:22
 a=ZKzU8r6zoKMcqsNulkmm:22 a=TjNXssC_j7lpFel5tvFf:22 a=uKTQOUHymn4LaG7oTSIC:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: IDlEbotAesy_xtUnZwAqqr_zFJaDa7Py
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160026

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
functional safety error, stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
down the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared on subsequent link start
via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
interrupt is enabled by default at power-on and stale status accumulates
during boot. When stmmac_open() registers the safety IRQ, the interrupt
fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
safety IRQ handle looping through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
and drains stale status registers in stmmac_hw_setup() before IRQ
registration, and re-enables them after link is established. This issue is
reported in Qualcomm 8797 device when performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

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

To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Clark Williams <clrkwllms@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
To: Russell King <linux@armlinux.org.uk>
To: Serge Semin <fancer.lancer@gmail.com>
To: Suraj Jaiswal <quic_jsuraj@quicinc.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 134 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  75 ++++++++----
 include/linux/stmmac.h                             |  21 ++--
 8 files changed, 241 insertions(+), 58 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

