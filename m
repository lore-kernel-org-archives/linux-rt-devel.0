Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530130;
	b=Jwa3iRoQR6naXq0vmLTglCHj+tANpHoy7f/7vq6hgS2ak18BxrYVECQoY73lkznipUJP
	 z26N+iDWlAODBrjHuOndtWQFfiNpjppD6Z6AQe3gbr6haE/o7iyhuv/B7epC1IJsshyIP
	 Z+9YKsxTjAV//vegu4Tv7auCwzSijRgsP3FwgGlPLlgJyaYNOBrRbrwL5L+1bUZEgudfL
	 /hrgpdp18WpMMaU+23LSTQrQYebnk2mwOru8PuZo4EvE5tQw3swaxbmJ2xD+SUObXLjSd
	 XKOonqDawsYKL+U1Fx/Gr08kGMATqck8XRv3qbBUxlfs1tPtMt47NVnnesfXqWYV04w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
	b=ZYDmF9TnvG1zDY8pg0qT8oESzQec9GNqNP4pIpzGyZO7lPNJIGyL0SRrtP1wQG2s+XTB
	 w9D9xiIwGkjL8QlTGNOtcmStwa8zpqVJGbiFGqClrlIJPxa158yU93jxJL1gbbPsK09q9
	 BR922eXasDhS4TOQQ0LUU8Pv23Dt2PeQJfGEt53iZr+H/q7lcumMEDUG6+5FI6APddjEf
	 zQWYHd2WFg0d0Oh72LMN+rvOyr+Pdwe9U4sF47o5YOkMgtnMqetsgRP7EmsgzMOZd5Lmu
	 sgZVLFxLRChlPi+IgJCvqUrLO9SmYq02WUEQw98D6iTvY7/U6k0sa/MEiOT9WM2Z3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NpIa/6bF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6EDJOMh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A606606A335
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 07:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A606606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NpIa/6bF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6EDJOMh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mTW93975444
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 07:42:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=NpIa/6bFQU4wnv0o
	TbtdXNQ+cm0MUGLD9KY6V8Wh1S6E9vgAkCIadepREra20HpPgPq+1f98JgHwtOTD
	dVN9BkkZI4hEnLrIPV8mQWgbFLdWP2Oj1ekEE8Vc5MLi+cCInKyNHPNu9BAkMnHN
	/U1pBz/EsDhsAm3I+gRskimstVgOlUEFQpqJKwfCLNpJHeGzNWbIbL47qlo+3XuV
	5eU2MW2YHDXF/u3SpUJXS7kGrk9qQLb8k4SaoAN+3e8IfOTSrEA/6z28fgAVcc0b
	n4QBVXRRpZNgeCMyGDPgMrW6NZrSMqC2RVMJkkg/6Aab4LP0GGkoYBiOFsW0x47v
	u2Ycvg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs258m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 07:42:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso4427352b3a.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 23:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798530128; x=1799134928; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=E6EDJOMhfmgsqYHQYw5xnjz/lP2MhtGmUkdzePMKrTen1Es3xqLcZ0NOtNaN0yL7/w
         K8f4bUqNCRfyRm8eCBi3lVBraxY1g8mxgYFhl+TRm4wLeI/8BA3tM98oOtD5BZRClcn1
         3FSVxm6suX/MoqbKS3RuIvoDJ9KzfwGY178tr1gtligR2GtqXACr71yTmkNMouQO+cWf
         LsmNx6+BUF+kG0OrA3NUM3pZdM5H+2uizWz5/28d90JKkL2zkuINxMrxcdFto+flqjCH
         OwGvC0miErY3e7G7+GXPov4IiVB0Os8MMt8LmrgEA1ns1g8IfM2rja2K0+Nf5dFD22vf
         47kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530128; x=1799134928;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=H7msMgsT6MMSBaOtvpRpyx5bIlL1u71aJmB1nZrhVUbjLTxy08L23vTLclJlVSy3Q5
         w9sLSQHndcE+q/8O1n1QEd5AGxsULT7eJS/wcGwGghGT6XprIuMKFAPsMRNPgR5YjzU3
         Cvb8a0+ceC3FvXILvdUuGfjso/tHzuty8n17VtuxU4HzdKuk8CWvbvCCfRzYZ8EP8g5s
         at4vW8nzPEjb2+kQOzPhO5hERy/rTOS1YysdEnlexKoa9Z4j5tIsF65CreSwrfUSocdb
         NhQKXtAQK2N2CKSl4GOlf0kpZDZUovLJayUdKCGZAC2D/uSJKlizcDWrunj/R92yN/9F
         J0Cw==
X-Forwarded-Encrypted: i=1; AL+hErH9Fsd1806s0ffGysppT8DcjVD7yjJ05Ldc7ON6bH4L5ybStBIMBeHGgXe0BzO3IxDkatR1HBcgF1vjrScfxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uENgzAm1UnbYuhSbVoa03y7IJscfUBdHx5mFYHpmmOFxdClgpzY
	B9L6ueS5QW+wRMI6VIJ4u89A0ouXZDFkhRDvMYqbZjjur0LtAlG5eQBfvwza20xPv/l9qcK9Nw3
	zc55AEykDjgIRnDw3oWMoaUinkWyY2GzltZJpSDlKPk9MRCeIhV8MY71cI/VQqZQwOD2vLQ==
X-Gm-Gg: AZFdTZdmSZXy23y5SfeZD/7JzONDFwYyzhoFnVHTg7ZOtM2gP7690BAjBB7B+uwdYNJ
	gxqlIoJvUnWRoAo/zmP0ADuH1dv0GEKurWEdVUZLQ5ZOslNiRHrE5eU7WqR1I/APtFXeTg5x9Vy
	bsZUROi3aMy6OPVTEni19OCfGaB7ZQEQwuw9GU2o65ixE1IRvYq8o9XTafOJu0KTZpq4xidW/wP
	vgg3SC/0J89AA45zhhAbqDeZuUoHz/jBrqH4EWg4qSI9+vZdH+/hJ502pAYu8BTjcI9F0bghpFb
	8XuwnqiF4deyvsF5qGDFhqNs6m8PASTAfxVtdlwfJuRL3GFbghq5kzfhNP5ngTrseIyaTbkkjgF
	Fxvx5SoE4uZspTgoe2YAnYMkAjZ136ty+4htl9I6XwfZB6YunuUqyx9GZJnIkbkS4PWnaHoQlq+
	JInmUoU1LwvXoDWYd5
X-Received: by 2002:a05:6a00:10c7:b0:8f2:2638:b7ad with SMTP id d2e1a72fcca58-8f274dc27d7mr11415803b3a.14.1798530127541;
        Mon, 28 Dec 2026 23:42:07 -0800 (PST)
X-Received: by 2002:a05:6a00:10c7:b0:8f2:2638:b7ad with SMTP id d2e1a72fcca58-8f274dc27d7mr11415786b3a.14.1798530126952;
        Mon, 28 Dec 2026 23:42:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm22274831b3a.44.2026.12.28.23.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:42:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:41:47 +0800
Subject: [PATCH net v10 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261229-stmmac-safety-fixes-v10-1-c83c5d9a2db0@oss.qualcomm.com>
References: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530110; l=5583;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=JK94NhtHY4Gw+3qb5E3XqQLRhvdLAIZMss3EzqLoJ/I=;
 b=z3M17pLxhoEzLUbPPoP50H4y4uDZ5c9h6/UKvMKSNmP+XDpgD7sqJCuffb8F6PiA2S2y1vCEy
 Ptc/X5L3ge4CKbGUJAbXn8xXjChi76faQFjTbK34N9P4dyJWMUW4lW4
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX8SSB1dmRhIz+
 +6i41/ij9iM5bRrqTn6G96aGlBTaVk5CvlNF9OMVgGXjvLdEF0L0ao2zmo4TwvTtE4yyLKJyipz
 oYX0TfbsuJEdATkMjbC1tveiomW6KSQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX1jvuSefq+Zv9
 lvD1DzMxk2mOT6rjA4w+8Jl5E+KbGxPR6n3uMAuDgqrLU0t7mQxzyAjF1JuXukzDp+pqIjcb4l8
 bFKN5n4niOr5Gb32nA1HcKncFK0MdgWGxcKu8Sxi89jrBKCDzXbq+c/buQaJkaWtXUi1qq9cVTE
 VJ8t/aJc8fVCAuagxU5aJRnj8dC5FxxCwdjx2pi5ADT//m9GFbU16pKhKYgm+PiY/ORA4AC72g+
 KizwM6rxhwGzKe1pl+BFwDugDqTBt3fEbUHBUUahe0VIt0b4bDLlg3sErxz9yGTiki59TtVH9j3
 h7rqtxaD1GKSQ0BLblNQwWdvSf0/650GcC3tFkF9C4G/pdhUKmUJwre3Jh2N1Elay6/br4eyOvG
 UOq6R+Ng9pvKBNO1NDGLiLlfIPTTGn5QrGwwilYt45sFqmcPboeMDZ5IMomnG4AQ//wKTv28GuB
 AbLcriJBtvHDC6guP+A==
X-Proofpoint-GUID: jfS89NYdgZuNWcET5TJvKmzvOnU5z2z7
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b336450 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=eiKkAcUCDHOdLUrZml4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: jfS89NYdgZuNWcET5TJvKmzvOnU5z2z7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290030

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

