Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619717;
	b=Pu5seU2bRVtF/h/sZa1FZ8e1XRPSQVt1KtrXj9+5cWB8ooZ+AqS9SggPkfrKXDOODp2Y
	 nWlNjj9c9teXA400QCS1p7uaLQTfUi/sok6jI+pFNQKqtRlQs2aesrC2bwCgNcKpvDVbX
	 /rvmlyLHIy7QU398Qj6zUvLDfCOGmNp76MTlvbpQkZXpYZp+wzN9IhBrZvjR2dqC1F37b
	 P2UFzyoDcp0m+CB/Z8WdfvkeBzyIGE9XU+HqGfbcawR/Bmcjj59lz4gDbRLnRPsBfRk7v
	 t0lhxRPpT6yb1It0ZyFxiPHo5pERz+i1Qc7l0H+jRIHfrt2lDMEBLdxOBpt54PKJSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=;
	b=XGJxIN5Kb5M7nuIxFSh0DW8LkVkCewogiGOg/GtkP4bzvbeE7fokX6cs3fzD1NrpF2DB
	 Bmz33PpSeVruHHmI8mhoqx5yswPp6OHhfl5j4akWrTicelH4x1MsAh+tOTg6jkjlSkNx0
	 yPdKyiwJRhWMXwuAVv/iR3akYO81UYmfhz7cnnGMNJJT0wvkJq/zbTV6oMkR9MVz/dIp4
	 1GQ/2MjskeRF8Q6V1avkt7+QRnxnZPnZQm+OLTR/rfmNA543mKmSVhy+BxwLU2Ckp5eyR
	 GQVuxtiqcyPDLfGMtSwysvfgo1uCU9Hn+3+auVdPWsRNMZuoyLklJC9T2TpPEaIyFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJYvpWCs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UE8taob8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA5B606A683
	for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 08:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA5B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJYvpWCs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UE8taob8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a3C7974940
	for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 08:35:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=; b=KJYvpWCslkSlxErp
	D2S6KKL3g6F4+EQtbMqWKIxVyqsE7SGMpgCAuZNiyyMQU8rFdVJE6LaytNydRFjG
	vZkFduxObp9mbKT19cqqISkQnmclo5IoRH1UbdqIelKhM/EvEPFclfeNWDIm/onZ
	q8b0lxwZRLEpsonceR8m9no90NSv6jUeg0hGVckoq6/MjsUnmSGqt5EPL7GYena0
	VNyiWFxqDqO5z2EIrj0wEUkVcUxjkXwxD3Jlzn5clMHRT4EGn7kpXICO9rGYBcRm
	wjVwn5L5c7nzBbAEP0i/eWIngICrDTsU5foeKnNJKfKlDmDIapOJRnR6xNnZ/jCI
	Rlt3oQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrnnp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 08:35:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so5465518b3a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 30 Dec 2026 00:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619715; x=1799224515; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=;
        b=UE8taob8BqAS8zvJriBvKmO+TK1QA1BsY5zX5VW7XW19A2kL3Zdeacm3rmU3UGAnRA
         TRy/LMDjc5eCtgCaFBpwEbFsSn1hQQKzE09UD7IeiziLyl8aCPz0tLn42p6EBxhw0C9F
         2uiKOp/nKZajp/RmMG0D6kQ23GWZhD9OjGP7GQn50oXpe2laNRQzYqAFHANgulruxhDp
         XGLRK7lmMY03AZepFmS47mgpv+d1dZmIiIbc2IO8Zi5Nwnl9JDgnUHk6sEH25skxBAmi
         MFyl+6M1KounUXec/D3f7of7VV92Vc46wJP1VCTy3bkvY//11oJr+lQdH3ePJxo/2kWg
         xfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619715; x=1799224515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=;
        b=JCnsRhulmpZlRWEhPqY8zrHWURJ51/f3H7KcMFFuyq/lTcAY3ueGBgCvrqlofyytn/
         yovSyhh/O/XjMB/Y/GUwPzurxkQQhyEto684RvajK1/rR+pUkdKBWnoAyjR1refHU96q
         EvyCuL/1SmOiR/6T7hZr/koVnT4nH2xzbiT/gsf99ScMpTen0cLecwiBwnfwmyRRmSAq
         BfNr7fV8W2hev1Z1Fc0ITCa+R7Vjhn0ujULO+J/HHoru2rNNMo3X1ztAwxlHt2sPxf0c
         1ywAg6pMpXuQxyE5V9GZVj67D73eVuIC77KnOiO2fLimGqi2DSEEC/3ElqKI6XyidCpn
         TZrg==
X-Forwarded-Encrypted: i=1; AL+hErEUMlC2Kz481pVPZzr8Z4KB9+FVT7p6nftm2dFx+uomfXmPmqE9JdI4FVlCNByViAvx73+BXCwfsWQgUHoIlA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGaWxmqTxinky14lz2BUjhb43MAvV+hVANafnUFS01Pam9XlOhs
	auio9S9SRXwNOvH245wKgxVhH7/omxtJp51trwIkAW60gFUtP/MdM2sEme5qHyoRKN1S9Y3MB+t
	WAlUieGRX1Z8pAI0Gf3CKzda/QBOorA0YiTkOdOPM5mZFlPqckxNgtZOYO/8ST/7kUaCCGw==
X-Gm-Gg: AZFdTZcO5huUu+Z7ickULofphLOFb3alAsMlIvPctxIaKWRODjzZI5NKz3g2wdLD3Mu
	y8ltQ5AVvYbhVU/2wuviDhIHnV9s09iSkJdvY7lYdoYDezCAH0hmXHX5wgKbdcjkRxkI8ROsANS
	T0BySBh9bRR/f7UQYFvSM6G/tKb65uYNilj8o6FdRiXe2OGj1hA/hlaWh6f6Xa9mUmae5cMqkFO
	azMKaP7/aJYr+pTJnqKKBP3FeNbSzJkMJUuz2Hs9776OCb4tVbQfprS1K6133Yd794bTGL8dVqD
	hObWtiQnZIws4M+0JOFlzT510AuO3tDLVzY8PLjsnU5YqIKxfKgXTcT1H0x26BYyjXU0M5/HnYy
	ruiCHfOlqq3RZXUrDwyDvkufibI7GyVoCaGDFQRYPSw8NgzXloLnnpzymliGGlnSW4jxtgGWbwe
	PIvKSU9miQJn5NESYM
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr21066866b3a.52.1798619714725;
        Wed, 30 Dec 2026 00:35:14 -0800 (PST)
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr21066824b3a.52.1798619714197;
        Wed, 30 Dec 2026 00:35:14 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm24186756b3a.49.2026.12.30.00.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:35:13 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 16:34:55 +0800
Subject: [PATCH net v11 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261230-stmmac-safety-fixes-v11-1-d6d144db9c69@oss.qualcomm.com>
References: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
In-Reply-To: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619699; l=6674;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=k6YQOfb/JxaV1ib3Ei/eYN7JZgNlBbEqjmwc8lDkrx0=;
 b=jQDn6CbH5FMEWNTjFn7BvHUTuKxApIz9qxpa6sk2t3LVmYUK8AZvqOj0toCo7qafMSJPluTZ6
 buDLDVVSFC8D3L4snmMPpuPPj0gTybkQK8UBOGfyXdqfoGv1xcO875e
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX5wbiMsoRxVdt
 CA492y3LN7rffXiPu+T9O/c3ebLPBKM62eN8Vtmd+3fKP9wZB9Pib7VQL0NlXM48l26NzPAHf+o
 rF3mxazlXPaR2+iAxICluNkFySn5+ew=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34c243 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=i8fJuL6xZ0dS4bqoJMgA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: tqaQwwItbspj486m0NtAWOXSx0WW1Ef2
X-Proofpoint-ORIG-GUID: tqaQwwItbspj486m0NtAWOXSx0WW1Ef2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfXzh6wJpLt1X9P
 j2x30hcji/4kZuIbr5SHbXcNFXhDJsZHJmoSo7F6TsChg9DC3/hQYT4yAoC5gHSnb0MHFP1xgLU
 7ge/opcpcWYiOrzkrIsFFQ8+VsVJjYrSLhX2MLb1K4x4/wU07LYEMIcFQErww9b4n8HnAdrLKkT
 8Z1rCS3lJCs+qOc28h7psj7u/PWLEJAl4sL9fxzqN5TKP+NS1AMlu+wpJt2rL11MFU8cDl/c8Dv
 aV+n8bn02zZxq2an0CFbUMU+NPHsxDh/LihEDnrn+WUbzfxgxrplutJGmiYVCMRvR9LT6tJL+Xf
 T1EMOeYSa7Dst/r86TL9fXjPYC0qOUrSoP14NB+ejDhumJse1/QPRUj/eSSURZ7jVC2BvN+LY5I
 WLNqABQQzFNfhS5ZgZOG0K57AlEvfCC3OqZ+tYMdao5uBNKnY9oZ9ai4EabaNWRaq8akgV5c0Hx
 jLlnPiu8jD8jwr1CyBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031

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
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 26 ++++++++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  3 +++
 include/linux/stmmac.h                             |  1 +
 3 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..48633e0a36e9 100644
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
@@ -706,7 +723,9 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		/* Enable functional clock to prevent DMA reset to timeout due
 		 * to lacking PHY clock after the hardware block has been power
 		 * cycled. The actual configuration will be adjusted once
-		 * ethqos' fix_mac_speed() method is invoked.
+		 * ethqos' fix_mac_speed() method is invoked. The same bits are
+		 * set again by qcom_ethqos_dma_pre_reset() before every DMA
+		 * reset.
 		 */
 		qcom_ethqos_set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
@@ -841,7 +860,9 @@ static int ethqos_scmi_setup(struct qcom_ethqos *ethqos,
 	 * whether the device has already gone through one real suspend/resume
 	 * cycle in the meantime. Call it here explicitly so the wrapper is
 	 * always configured before the first DMA reset regardless of that
-	 * timing.
+	 * timing. Later resets that are not preceded by a runtime resume,
+	 * such as a quick close/open, are covered by
+	 * qcom_ethqos_dma_pre_reset().
 	 */
 	plat_dat->clks_config = ethqos_clks_config;
 
@@ -951,6 +972,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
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

