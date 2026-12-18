Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569369;
	b=PRhJzJYnArANGA0gdLjBeBP8IEH4pIiNoZM7X6XXVeRiaGD6YdV7V6ovK+DUP7ltGtfr
	 7tk8H76qHppbEAmbnmXJNu109v6U3Me4w9kGYgyOvd2hDf3HmCBuEjUeqkiOB+Wq/rgEV
	 h7duPNqHcIE6S4IM56UTt/wggs8SPd9GP4nlY+A7CmsdmycU7MKut6f+Vuhp94Bx9snOo
	 4Gbs6QmpjA0XSh8BHXGK5OjzVj1t5JCRygEt/1Eh3oxlnUSgYLNhuma/IKqoVyg0XMndp
	 9kB08XecIbABZNvxc/d0QkTHtrXX4jY4oHj2SdnUHnw7o98sUzMVPx+XS7Uy21TPB0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gl0c77rZ8EvKlcKcawrJnigH5S9vTnS3a1Z/BLYbS1U=;
	b=V6VSyckrZIPG4xurxeJn3A71lAdDSB4L9stnzdPAfd4Tq6Ion1X1H/HmamChwXZd7mAO
	 DvGBzZvRpUhp+ZgI6wCjPvAh3tU5vxAxUTVj0QgTHKhw7IacYCvCZeziXolru8gKixDOw
	 /6dnMp79BXQuKqlCF4vYsk8askpo8k0XFu+hBv8uFs+oyi5+sBBIg4rgyg5++NW0sDx9j
	 qhpNyh0hsDWx55rqEJ2bGi9/ZiZYahecBboPpji/Lf4LNEE8NrpwRFh9KW1X6KVnLwn0w
	 Lp4Z1ArQOfHR2VCSPrbmN1ro6YR2h/6Wywd6EqN6Oud0OQeRqApijXP5Fp4zhXodfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7NnZ8CA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jw6MWL3B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7157F606A32E
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7157F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7NnZ8CA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jw6MWL3B
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3beNE3234207
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:49:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Gl0c77rZ8EvKlcKcawrJni
	gH5S9vTnS3a1Z/BLYbS1U=; b=p7NnZ8CANRtdqazwd+PCj+5ZohSSo6RqYFKB0Z
	0uSLeHThHdhmYLNMXP+PAPqysW+PZSM74YZGkmsy+K71c5mNRnX6ukbeUGATkszv
	+I8PGmpzyE+/DL7W1U9KlqR2Z47umUayNRbyVSycc5ZDpWXJtrTREW/veDbC3yXQ
	VdhBmOtoufj0gqV05YRPcb/A/hEmQt0clJmc+rNEpbv+ksqTIu8Y0shyE68W+ITH
	Bbunrk15wbGWrrVxIRnmN5huQ+U8JREGZayuIf18gtT5TnxS+DdnHmjNrPFwQ32N
	+txF7Pqk22dELzs6RkCj1bN71NFuUosWTJfQPTmi8ZhJe8Bw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tx81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:49:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso1956465a91.3
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 20:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569368; x=1798174168; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gl0c77rZ8EvKlcKcawrJnigH5S9vTnS3a1Z/BLYbS1U=;
        b=jw6MWL3B5xagNF9lu3d4aulorqKUtz0pi7Do80S/5KgWT4dugvFv9ChF1CcHJIe3oa
         te67SBDPg3MHT4Zlv56w1XmMQaYvlpx5rwAUrvjeVaUJzZehgzBcyCVpnlytOh6RA3Ru
         nhrvMi27OSt54klnQIPoeyXfDqeZeMn/4VIWlUJPrXZcFZi/BNLADfsiPKFmovK3syo4
         8L6UlsIbWLxw63o0YDFBv8NxF73P9i0lXYiFdgb5gf1SDk46DjGdBEF4M4JI3rKq/56U
         yCSepDQowWvHjPMjFJKf5kYX97E+RlxsUnOC+SsfEo5QDn0mGEGz01d9MJXbX/i5ptcW
         CHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569368; x=1798174168;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gl0c77rZ8EvKlcKcawrJnigH5S9vTnS3a1Z/BLYbS1U=;
        b=0y0frssm/QDrKiGcO0WcRBuzrwLVIi2lg4HUsQ0AKgOkBq2vAStCDroSWCxSfIpmO6
         J6+4A1dT2Y2rRD86zB8ZK3rRJeF304x4hZ6zWN+auQMRybpuXXlCTrLKHBTpnyp0Wv1Q
         L+WlQp/pagK7Pth6wF65jRQc9/qwVeaNm7Gqk9E9VZV1bBxaeggolPh8Z0+JIyxKtxAc
         arqUVcVqM7OIo3GqlPJhwNf85GaFQ+SY0mIdLg7xabs4XML4FIEJpVCwREXkfIM5SOU7
         +/TkUfjSiDd9/KQNeMmypT4lmvqzUnGqNshGQ//7oqs8VQmS690DwtKBxt8qjbWPzl/I
         t6wg==
X-Forwarded-Encrypted: i=1; AL+hErETQNe+jH05Gq0WddEvjViUPrifTYb3Ay1m/cl3OiDn7NDV4+DcYimh0XofpuoaPcsD4vH9O/94V31QQRRNcg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGUq99Bebb+O1ClpIlEf8EahC3tdBFPyUASIHqH6Lp+qPsF03AH
	PYMQsgiML4+gAqFjKBqqaQv6vEEOGaUr8AYZHkWkHjTaoxSWrIkZ4DZpz57wqESOIxDsvsDsonm
	pyJTye4lHyzdZjlnbdBYUvJ48e/+bK177p49aOD1nsqeiFM2XXqXv3kS9mOjBTfNsKlsLFQ==
X-Gm-Gg: AZFdTZfrj6GngxPmLS+Qf/fOxSJ6+HIN3lRgwIe4ueZgcORBDKh7Sd243Lz39I085Lm
	KNLprkonce+406I6OUwNVzuXuwLnhOFdwUuKNPEkvKtyTsA1u+62f8Rou5hxcn2P2DFg6DcZjvi
	ftyfPzmWb1A8KO2v/jhAI/talqr0QqYGKt9PVUxBdrCvSagmKTKwAQ1bYyGClUoAz+XMZ1PC5rv
	5RSeNWjz6pcaLOZKSVoNXl2oJsy/lW//H1cmhtULhrgqLLBQaQhnjDG5baio8eHu6xDzZnQQJIv
	9qx7qXobqiMF99yQfOjIigKPWIlpqXuH7hlPATYED2Cv2ZbA8x5Lb8Jlky4zMW0Y4LPToCJEK6j
	AC/G6jwiiqYueRljEiTRQe2/D+kMJAD9qse8TvEId8oJvTTJJJ5jW8UPN/NbMXu7PczV+9yStrv
	NrgvfHLp6mZif0dQGV
X-Received: by 2002:a17:90b:2243:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3b97023e2ffmr3432776a91.38.1797569367533;
        Thu, 17 Dec 2026 20:49:27 -0800 (PST)
X-Received: by 2002:a17:90b:2243:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3b97023e2ffmr3432740a91.38.1797569366993;
        Thu, 17 Dec 2026 20:49:26 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm86827235ad.26.2026.12.17.20.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:49:26 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v7 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Fri, 18 Dec 2026 12:49:15 +0800
Message-Id: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEu7JGsC/32NTQ6CMBCFr0K6dgjTmCKuvIdhUcpUaqzVTiESw
 t0tuHfzki/vbxFM0RGLc7GISJNjF54Z6kMhzKCfNwLXZxaykgol1sDJe22AtaU0g3UfYqi7Bsl
 i0ylEkZuvSLuRi9f2xzx2dzJpm9oSg+MU4rzfTmrL/X+YFFRgtUbqT0dpJV0Cc/ke9cME78sso
 l3X9Qvc+P/jzwAAAA==
X-Change-ID: 20261217-stmmac-safety-fixes-7b91ef19b611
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
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797569358; l=6858;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=NwH79+CkXZjsFtjFxlkrBww+p4CtKqQtqXDWFYzycZ0=;
 b=jIN43s8k2tKan2Fl6UG2ljwFK3AORzpBvjt9lLuNJnVH2NYjkLZ2MoaqtLAi6GBhFOJzBTVWJ
 gYaBVuxiTYTDRaAO9c/vZSZg8DA/mfM2IsLyIfuqBcZ4rnysrk9PvV1
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: LOnpFq3-9r_4YzJmGnFSeddzT-tiheU4
X-Proofpoint-GUID: LOnpFq3-9r_4YzJmGnFSeddzT-tiheU4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX/l/CwPp2+w1S
 R9ZoQnoIpNAXihC30heBPLfImMIzL32QGuA2704IiFM7jdVYuOPLMHY7i/bBuz9fb92tkYkGZ94
 MWRJ2lsKTzsUu61dOgtyDinYsYmymsOFE0DwUEZ3PBBv2JxHUcGrKZ9Ed8xUi6W6S78yMTnwmQ7
 O63jxmakWkFaQxkP676aW2fBM9dVel9ymhxz6s6rdjRbCa5NWjQ5023Kd5Iw+r2+XzdWBDY2i55
 f6qDnygCArre6OVwS2wavHZs7NTQYKeXI81XrH4OZjemUouLChDyijVW2xhI74KryBhQZS8oZlB
 QG+s5+uPyUiGA3dgv3BkdPMnhTQ24nxhWlVK7j5KDHMcVkiOmL9/FY1nIzzTp0kP38IzyyPBNkT
 CPvhpowWR6gQEJhYzGg+ASo6ne1f2GKECxzqTVfGJDW0NGewhVSRWsJqE1HgRBt1htr75gT+IgE
 kgWGUwHigfLpKgJPljQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX4il0Y+QmTNPd
 52aeWuIAlmaCT/ZeQ8NsfhB0COfnI9npZZXQshtS0rhi7gz/dMddt4vLdupAr/vvk2WtAWHWcwG
 bH5kDwDlXEnFtYTmUR3JJ365Sot8ioM=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24bb58 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180018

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
Changes in v7:
- Use read-modify-write for XGMAC_MTL_ECC_CONTROL in both disable and
  enable paths to avoid clobbering unrelated control bits
- Remove safety_lock spinlock: in single-IRQ mode safety and DMA share
  the same IRQ, the lock adds overhead to every TX/RX interrupt; the
  drain/read race it protected against only risks missing one safety
  event which is acceptable
- Update commit message to accurately reflect all ABI changes: add
  missing hdmaee field, full list of new ethtool -S counters, XDP gate,
  and per-field safety_cfg gating; fix "zeroed safety_cfg" description
- No changes in patch 1, resent for completeness
- Link to v6: https://patch.msgid.link/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com

Changes in v6:
- Rebase onto latest net tree
- Add Reviewed-by tag for patch 1
- Link to v5: https://patch.msgid.link/20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com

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

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  55 ++++++---
 include/linux/stmmac.h                             |  21 ++--
 7 files changed, 227 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

