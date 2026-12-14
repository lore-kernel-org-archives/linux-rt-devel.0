Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226917;
	b=rAxgtX0UCENO72abwq+5VN1ync5gIS47DFNIKKwdMfpbhGUpmSuxZKyTtdlA9vVWKQ3m
	 gKUV2xszFmH0JBJRX5SyvC8CvvDTEdUQAzN693L2MpEFAOrQB63NCGK6V/nIKmrqSluEB
	 CY/7mIhOV3uqkFmXud2uYqVvBGx/F07K8W1a/uzukPsBaCg0zYE4sOBkt0JT4mScb7RuN
	 3e+cCbEpu31Z9EapUWBoFiZLt7zpW1iLrBEy9GvFkdEwCFxGfJ0ZWbjETo/vNwpFvAbuz
	 n989Wl4k7BYTET1/5vjFr2P8BeISHRaAGTZ8j1QDxeieH+Pfttaku3gQFbXoFwl1g8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D05ACNB4HkfMXYoJOjlKE4jCnnlKoZ8elaOfn9JfmfE=;
	b=B6TXzu+KiDhV+ppVbqrhy+tncelZSoAdSOl7eTkDEQEjtV3s4De3wBj/X6tyeepSbSQP
	 vJCyQ6ttlYTxaLMt0+Ep13oZ6O6nEC5a3SdSkM4DBtmorQ1fvAyBqoSe4aZ+UCq0tT28p
	 ptH4RFZ4aRrC6B0E47osGnkqr3kTCy27EdT4j+8IK7oeXDgI/EtrXg2sO2fglDj0oDSry
	 a9Fhx/AEArHXGbimfvCB8lbzLaPTe45Yye0gmjqJsgGQEGW+8KntA4fPL3p0oq9zXGdgc
	 zojbXbE6U8ZhmwZSBB7qQR6FxPn2gPOPcx6BLLLfgVniNnF65KVY2/Q0HW44l7xeutg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P648t4ZQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MlbvN8IQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259DC606A329
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259DC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P648t4ZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MlbvN8IQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fAJ42898517
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:41:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=D05ACNB4HkfMXYoJOjlKE4
	jCnnlKoZ8elaOfn9JfmfE=; b=P648t4ZQyeEG1SRSYyvFhmFq6/UQ1KGypj52s4
	ATzCfzfiewHlpwTImIuxwg0RSG33o07eWYIrlUISzi3gX5IzCe9TA95gRkcbapse
	2Df97cmdkCbkqvozJ0fw++XFt+0kqNWRujBfZ70usSbl5UVF6/8Mzke+bjKoAijS
	Xd7LhG5VjX4JpN9+JlYCqlNsJPK4RwH7V5z8WOHeMHiDTOyl4RoQCno5OKMZrH3H
	Gcv0z2vdGCdV8N646mlrIy4MYSndEfLouSV4ejqyrCyCob9slZmOkvVRuul8mAdE
	j7FW3/ZwF3TiK/WJ2Rbwacx4ReGQ9xYagJWi0+99JnITHVUQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqvga2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 05:41:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so1970936b3a.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 21:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797226915; x=1797831715; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D05ACNB4HkfMXYoJOjlKE4jCnnlKoZ8elaOfn9JfmfE=;
        b=MlbvN8IQEL8a9A/QQXgpfDK4sjCJhboithR/ErI5xcZiEfP8MgDdQffB/eGaHR9eS5
         /+fFtc8liSMCQjg7MJwHL4rCS8TDq4Hz9qT0O6SN2GxLbdaTj7Yy1dnnYtcrE3GPxdxC
         dNRBhYo/3iCMK6CiI03e+KKuL+cimzEivTha8m1+WgXN8IaiBCKZU4OCoe1zQoPAeliq
         eMF5ZCZ09E/bZ5aNw5o6KP3ksRbNhW/6PU82Dj27+dCFtYnVyYxVcui6uikC5BC7tCTw
         joeHHjNkp58EhY/RA7tr2ZMUffUkXfDsn6WwG5oQHTJ+kIJr/mS4CAGAJe+5QVIxRXD2
         pmdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226915; x=1797831715;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D05ACNB4HkfMXYoJOjlKE4jCnnlKoZ8elaOfn9JfmfE=;
        b=ubp1gawefPbUmPIkZZz5Ce+yxa71IbV1jkT/Tw0LFbRd9niVWFE1H1CHoD4DKTafPc
         XQpmVKGWHk+0leRwfsOYLoQDD6k86oLJ4WAlfNVtd6mQ8rz7XhCoKeykNw8Se/G+ENAP
         6PsDQsVCxyrGxTu4UK76Ib5XOrHxFdFP0H3B3umPLClvM+WYNbYhoerAnVnM+ILKdEx0
         YbgpGa3wUywKUVk+EEOdLXkRQ5ns4rCOziMDY7Zq+1Aq/Z1SK9RFZONPzhscYRt8mzfk
         YHvfZgSwiM5MZKp95f+ntdBt9b74G0pZ8f+479ss4xLE+7j4u+yG76Frfbd50KKmsqni
         Ru4Q==
X-Forwarded-Encrypted: i=1; AL+hErHTngiv8bkVg27CN3Q7IlNjoXe1fM900dThAV4VLzAZrHT+q8btr1O4tuH/pSRvEkzS1tTWv4OpI7wblKiDsQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3FlMM4rLID4/iW/maueHmAbDrfeWhWjZWeSy0mGZgXClA224e
	OksmZaLAO6nuvcbBwqf7ft0nsO7DMB890PFEPY85k7agKRJ49TPfXnjYDaiqkFNy3+NPFXxBR/Y
	Y/1Eb/hqxBn8iWu4XRJLrq5IQvyno5E4Qgsxf+SkuAGmvfN6Ynr+euK+s1ccDYibJJcfaXw==
X-Gm-Gg: AZFdTZeLLNBE5gdcxvOaKuBjPQwRCTmTDQxYhwbLVItWL36BTTYHZ24Gor+G/gxmVcc
	K7bu/1VJhJkG4WnxU8nL+vtTwHm1NaDmJWQ6Y31z9fL2cv+366niBz3wY/e0j/2FYgqPDSlKhsR
	p/hCX4GjhijsvhYN0Bcp2y1C/CXBXOfq31Fs754/IYwaHIRSYQcN830fvjm2Nu4Mlgb95lqNNI+
	LcligGes7V3d2Yv2yqSgEJDUbfzREjn3Lo7HY+hSch0mzHBg0xAtswcn6JsLVoH3v33wlZJNdFm
	egHcv5r/nN7UWDxqrmhmSdVU8bZqqx76A/9ihvVefcVgisgUCJkuvOYWKpSMURu1F0r9cWuFs5i
	vnEXSSvoHQJh4IJkxJ1oadjBho8IlYHQA/DiQtOioC86n3qPj/Euo2GoUMHiXJ139fuI0tOJgyD
	f2hKHKOg==
X-Received: by 2002:a05:6a00:4291:b0:8e2:70c5:683 with SMTP id d2e1a72fcca58-8e9eb0a10ddmr3334319b3a.45.1797226915313;
        Sun, 13 Dec 2026 21:41:55 -0800 (PST)
X-Received: by 2002:a05:6a00:4291:b0:8e2:70c5:683 with SMTP id d2e1a72fcca58-8e9eb0a10ddmr3334294b3a.45.1797226914799;
        Sun, 13 Dec 2026 21:41:54 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45646ac4sm2497786b3a.45.2026.12.13.21.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:41:54 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v4 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Mon, 14 Dec 2026 13:41:43 +0800
Message-Id: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJeBH2sC/3XNTQ6CMBAF4KuQri3pHwiuvIcxhpYZqRFQCkRCu
 LsFXUCim5fMy8w3I3HQWHDkEIykgd46W1d+ULuAmCKrrkBt7mcimIi5D+oyhHa4oH1RiZpJrhl
 GSUr8waMBXy/YiVTQkvOndJ2+gWlnZl4rrGvrZlhe9nxZ/ur7td5zyihiArkREpUyx9q58Nlld
 1OXZehj8XuxFtKNILygFBcJTyGPAf8IciVwvhGkFzRLpMZcZ6mMfgjTNL0BdXxrL0YBAAA=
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797226909; l=6465;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=DXTJB+NsLX70kM1Ge2bpw5MMMVUoeIn04aFYQozVP7A=;
 b=lHidxZ4LHm4U8h5n25EHyb+uKJuO+/N4tdqMJ6feqofRBFOYAMcrwRgiqDi0qwVvZhWLYy1Pa
 gIHV/XWLlO6BA7zMHn8WDhc+wC8G6A+HGCYGe+sJsZnP0J8UMynxItE
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: ACDANonAWM2k58cWg8qiYx74qHzetyyq
X-Proofpoint-ORIG-GUID: ACDANonAWM2k58cWg8qiYx74qHzetyyq
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1f81a4 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=J1Y8HTJGAAAA:8
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=8b9GpE9nAAAA:8
 a=meVymXHHAAAA:8 a=PHq6YzTAAAAA:8 a=COk6AnOGAAAA:8 a=phlkwaE_AAAA:8
 a=JfrnYn6hAAAA:8 a=z9i1Ly-X0e_aN6ecY8wA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=y1Q9-5lHfBjTkpIzbSAN:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=2JgSa4NbpEOStq-L5dxp:22
 a=ZKzU8r6zoKMcqsNulkmm:22 a=TjNXssC_j7lpFel5tvFf:22 a=uKTQOUHymn4LaG7oTSIC:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfXwDAFSktF6E0f
 siutuEPpCY3aUI4ucGi3LyEVuVYMu83HCvbzVmv3iuI/jh2cSNpswLtYgfwIjcVzZ6q0dASO5wN
 Yd6481q3tyXAGb07gImDw0Hau0kNjzk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfXwtnUNlJRxHXO
 pE0lEPrbBQd/pQEPgYmLfF2GZHG/grcL4e8kqCnNkJ/t7+HFIJNOOLH2Eh6i0wvq/W96AbT2mg4
 gKrv/uZdofga00Gp7bebOHGdk+BMyOFeUQeqgY554Q/FC5+OrpK+vpYXkrvnoT53rVFZ0aCEc6x
 EWqhEOUv9H3BfmK3x6wsAIcLv8V9ZTUG3Dp4JhLXWctk0XDADepiEMYlPm3RTJ1oS5z8icXyFMA
 hb9NE8KgPENF5bMZ7XOGmD/8UCDOGJ7HMstSzh+QfHvDfHmd6Gkt5x7JHQKzTwi7KFee+weyhs3
 JqFk9f/sHgvVR1+eMn5OiZfweGEaXScbblcKJZ3FBjg/7oomkDSKfLxKVHL58YPbpogTRCJNpXh
 i6xvJtEtEKDQlcGk6hvzcrG6oSVBiXeaQycbvqGol+mxZ5+RDAtZ+TkqOSBC+aTZbMxKQpxNmwL
 YZeIv2g9JlOIovGY1Ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140022

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error, stmmac_reset_subtask() performs dev_close()/dev_open(). During
dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open() calls
stmmac_reset() shortly after serdes_powerup(), the external PHY has not yet
recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the DMA
soft reset hangs. The fix registers a pre_reset hook that enables SGMII
TX-to-RX loopback before each DMA reset, providing an internal clock reference
independent of the external PHY. The loopback is cleared on subsequent link
start via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm
on the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot.
When stmmac_open() registers the safety IRQ, the interrupt fires immediately.
On PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handle
looping through stmmac_global_err() -> stmmac_reset_subtask() -> 
dev_close()/dev_open() again, leading to RCU stalls and a watchdog crash.
The fix masks all FuSa interrupt enables and drains stale status registers
in stmmac_hw_setup() before IRQ registration, and re-enables them after link
is established. This issue is reported in Qualcomm 8797 device when
performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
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
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 ++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 119 ++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  73 ++++++++-----
 include/linux/stmmac.h                             |   2 +
 8 files changed, 220 insertions(+), 43 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

