Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194448;
	b=0eP+yhK2P0PA9ySfgbQmD510XSCnSyMGkEYCRR/uvRYFHHC2QwHpuIGEvCjyhnBzSZdh
	 o6a8yHmIsmbDlBnU7nhcIEbLloLbAxhiIHaPp7jDgs85uGAXVaazxbBIXmE3gpnZXVmTU
	 rEPt5c/Z5adwuDeAPgkho4SVTCVKY7H14QT8Anp6hU9wHz4GMdTSDocHTlNG9dTT6O+Yx
	 9K5cpPh8R3mD39TNQ4pkszU8HW1R+Vt5Eja9TqHbR2c6Fv7A1tG8KDjE6Lf0K2NpnF+Vm
	 6QDcqrINwqaEDEhqpO98dGiy9z97iLbgLDn/6Q9bYsND35hBIEqeGgnT1CC3lNZqUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
	b=W9bL8Z1yemsKsB+dIk023S6zl5jiKl5ksaKaYfwnhPv30erjwjDFj6IqKGqstwp20r2z
	 YTgz2w9kQndjfyqqF80KD1oPkffgH9EMS3FSCFTiKPk3Drsfqf6D5iqciLNlqZxSmMB15
	 5sgMG7NiTYeCZKpXOx4E8KoyhbAqeSo6l2zqwUr1gIfrFc4XpvwEiRZQizqb5Dovu4gRG
	 ZUTGypl3JHogIqZhUzopCpHQnainTKlqfUasYRt+UXCJ/tz+rc9bR79OgD5WXkES9qbra
	 prIgZCDxvRT/Pc7bqVE3EQo6ixdNnQuYmv2s110if24TzXGZ77QIaKYzZ09/VtQX3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoRMhpHD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D1C606A31F
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoRMhpHD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP863iu2015817
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=OqTqGx2DLbvyt0c1
	raqw+W9Uz2UALewGIvg996rIYrUl+Aoiuz3x3vDzSeGZiI7v0C3WIpezhOO6xYLt
	u/HKvk10/zMY6s9VvuFHwiPKua6tMoPpj8wHDqZYqIAbZ3PM63eh39NI9h9MToEl
	fRUz+ePBv9KgzPUunOME5uzXzU29HwQ04j0Y+lYlMVn/ail/asZw/DD8DE+fAEa3
	TtHqaPMWnZRJ5M0mharSKynxecj6eYfj4+dQSNbgrHmhy6rhuIZMBoqgJ6JYOAy2
	B7s5J4VmTWrr4OZQCWtHXA+WPXZaeVrVSj+KU2HchM9vCN6Iqsegsf6nuQUwenUs
	GKNc6w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992sqbc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:27:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so3293829a91.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 02:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194446; x=1798799246; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=DoRMhpHDn1t8898oUeZItrtWptT/74klbLKxHZsayCBMVY+r3orUP+TRt2/jLac4ma
         BvinORFbuHlJNDFLfINu39hHHOWnLyePk9BfJB9/lR7RHASx2NIduSN8TEF24c5KK1/A
         B55ZQfKtYx8UitQcEgnn3tM0FrsP8QmiagKBMcr7S7f4beIgwMQiVs2gSudE1Kxe3hd7
         o6EpBo7Ba7YtCwDcHdty0nHD/l6igjrCFkVstVc/VIe2vSXQsBO5RhjeD0fEVAyGBRCa
         +H2cElbD67a6yALvi/FYa6Dn9egA18exMEZxyZdVuJ2Kb+uPdeGppTkh2Yb4bZdc34Dh
         aF4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194446; x=1798799246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=gkCrz49kwGyOQFfMacL1UU9KHgSM9MmC7ZZID97LXYYUO8y5AK36FyJEMzE9FM9n+v
         6t0CKhVmoWsl11H1Jc8hxQE5eFw5qq844NGA71YmSOhvKSN1Uj9/XGDs9irfMqjlYb3o
         5SYIuxwSugpfHjlpPiC5MHAPMrffUMqGozJij7zkh28+hWHKw8rxs0Se+uJ804gv+wts
         XMJh9vQ3EXbXXvq4/gOGH4vU4tC4lhJ5YwcQpPGgkBV85VlCYXesRiNp8gpGTXwlxqvN
         ko5fL3sIhPHPhPX1phSJ8WKRkPtpjRow7nEbLWukd9eFgmvT3LRld0u7AeyJElaLgOM+
         IDDA==
X-Forwarded-Encrypted: i=1; AL+hErGK50d76JOyitXHn0TutlofBS+/HH0+OtNWXb5qDsSqh9h0f1GjWv/rEqPhrvZHSo3D53VcUeDyGEhAwr2MRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5lqn1qFStP/knX8zi2rbTo9jvuDfpHP7SspT8HcZbgNp5HEgN
	WPc05h3tWfuty7k4Mc1fAnrRDqT+fDA8OuoyQ9A5GljR7oT3sp5QvGjc1Y6tpo2cvBmM2TaOnnK
	BZbF0aLVEktr/eGK1NpUBdqaspkMDGFdLaUoa03e+lldOrUd9vrOd/iemQWMWe8HMeinHCQ==
X-Gm-Gg: AZFdTZf9rB34/tNdW3CU+fSQD1oOfKDSqJVptF6+fP2AznmsEa82L3Z/obb10NbpPcQ
	Y6Hq/2w3KYsiP9oLRbwpEkP54RC483ts6o0iUBoKSEDJAd0RzB3Gu9UU94vzfuF8+FDZgi6+Mex
	eKAF6zFRCCCvpJPxq8DBkvUg9g655QikMaw28Vu4i+hbEI2GzLc/XIr6q9Sm6zmgZ84eu7uY/G5
	MAsa3yPQevsr6fgA9heY08M/7i0WgUEuns7PY9N7wUuLdjRpZZHctnJa1p2pmJY89BGpFre1u7O
	ay7GaYRgQ7bGGbLeBvS9a76P4eDlkPWjmuF80De8/tJpuwOUoOIfY/9ITBnou7+gEEinPnY+j1C
	st3ln8wNxx8P3y7XSujGEwi3URrrzUMgsaDm3V7FsNitITsw6bOq8Efu8IDqMQ4RuQtvE6FbFsC
	HmjUbTUeOZBR0Yxp+D
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788196a91.55.1798194446354;
        Fri, 25 Dec 2026 02:27:26 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788185a91.55.1798194445839;
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm18888483a91.8.2026.12.25.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:27:05 +0800
Subject: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
In-Reply-To: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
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
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194429; l=5583;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=JK94NhtHY4Gw+3qb5E3XqQLRhvdLAIZMss3EzqLoJ/I=;
 b=qCHPFDwJxAmN+qzTj8ApHcW74II8wk3hUAUQZuQ+OigPCi4L66wuhhIyo05CSNowezOzR65aL
 SMgFg8Zq9yeBsj99sfpV7qxrMMZkbBDWmqDxoMyH1sFKJyFmGznHkSa
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: SmBPGospUAC7TITjhwB7fz8fXbJ3IRBU
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e450f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=eiKkAcUCDHOdLUrZml4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX1aBFTOkdLPt2
 gpCtSaJqqxAA3YY1Pgqu1yWQ1nS51B5NsMaViQIRuUDEcH2xjEotM90+9QtYwANgPRWM46BKWMe
 EKkaWOll5ytzyHXnZUBbg7mnRdf57zY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX0sjgLhImwImV
 Ow/SAlXjCrLwE1YJrjwuL7OeDrgBte2mnLGDuDztuWJoHif56vRqoyojGm118zRn4vwo4w7ARPm
 zA8BroIjOdS6Qm0Tkkf6ucEZxe6YKxNtRfbQYAkMy28niEICDPeClo8ICLUN2artVJpKqvFSxgp
 nushc6F7Zcd5ODLfmDnRJ8SqjwnJ4ZGp45iYGhhSfeiT29sHglghXFYSOoNCgo1XhX5gUkP5o7D
 GBq/C4BLl6d/SHrWtzdQ9JWcOhxtqD3Z1dMhgjx4xsrU9nqkRmx8hKS7dYcGeefOt3gTpFFIFeZ
 lQ1cDk4GuWj4lIh0nAU6APabYsH5csg13RXINwtTmPpD44zAn3I9cYbEW6whnr+Va21JDTB840s
 H90bqArS9Ns/2mOLXCNO1746r42Aimm0B8k0nHtvxkM2g9BtnklvWMlA/eE0BpSG+bj+UBgR1iE
 98f1esV/w16uOBcIZkg==
X-Proofpoint-GUID: SmBPGospUAC7TITjhwB7fz8fXbJ3IRBU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset fails.

Commit 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback
during DMA reset on sa8775p-ride-r3") fixed the DMA reset timeout seen
when the PHY gives no RX clock at reset time, by enabling the SGMII
TX-to-RX loopback before the DMA reset on needs_sgmii_loopback
platforms. However, it only enables the loopback at probe and on
runtime resume, through ethqos_clks_config(true). It does not cover a
dev_close()/dev_open() sequence with only a short gap in between, which
is what the safety error recovery does.

In the safety error recovery path, dev_close() and dev_open() run back to
back. stmmac_release() calls pm_runtime_put(), which only queues the
runtime suspend. stmmac_open() then calls pm_runtime_resume_and_get()
before that suspend has run, so the device is still active and the
resume callback is not invoked. The loopback therefore stays disabled
from the last mac_finish, and stmmac_reset() runs with neither the PHY
RX clock nor the loopback. The DMA reset bit never self-clears and the
reset times out. Any other path that reaches stmmac_reset() without a
runtime resume first while the PHY gives no RX clock is affected the same
way.

Add a new pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls it
right before the DMA soft reset. The Qualcomm ETHQOS glue driver uses it
to enable the SGMII loopback and RGMII_CONFIG_FUNC_CLK_EN. The loopback
is still only enabled on needs_sgmii_loopback platforms in SGMII or
2500BASE-X mode, and ethqos_mac_finish_serdes() disables it again once
the link is configured. On the other compatibles the hook only sets
RGMII_CONFIG_FUNC_CLK_EN again. That bit is already set after probe and
nothing clears it, so this is harmless.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c             |  3 +++
 include/linux/stmmac.h                                 |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..7968b6445292 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* The DMA soft reset needs an RX clock. When the external PHY provides
+ * none (e.g. CDR not yet locked right after serdes_powerup()),
+ * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
+ * ethqos_mac_finish_serdes() disables the loopback and only a runtime
+ * resume enables it again, which a quick close/open does not go through.
+ * Enable it, together with the functional clock, before every DMA reset.
+ * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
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
@@ -951,6 +968,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index c0560109c90a..072358966460 100644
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

