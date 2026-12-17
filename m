Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487665;
	b=qvybp+NlvmbGn0Qqr4SRfyG6x/J1ERllJBAQiFef6CY649+GiAfl5J9fyTTX7EO9Neax
	 2Kb6ZjnQNT4KxGJc0w9ZosDZhEcjUy6fmtldOT8VDw1Xma3IankyqCuTQ0QFsNyQXOSX4
	 iRwMBvlPde6QhcXcUzKWD0Z7cIvHwQ4O0IAS2DbqknZWSggiqsyt8WqhJMbI8aB4RN1kR
	 vOlXopSikZ+ZqIa/Yi6kkzFzYgWsSiM1T+ktYovPTfmbe1OvjMzI3HT86Qr0a9i4ljKrg
	 Tu0xvgS4z8c9DqzTLcDpbfsQQoxm9oiZ57V4L0LG6D/hNytTyOrl1qedKAPCaQ4S7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487665;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
	b=kBfO9bJvSNJZmclMBZTwLd6nW0cAHXyMFLivGpIBUxaRtZy6f4iMpitt2QpIRPSDj2D1
	 QL+57h0CG3QB/J6sYSl9YFUog2iKCimqnAWRqePNcOsQzcP90fB+DOqhOEdYkACiiQJdM
	 8VGZ+WL3Px7Ho4E344Is4js/q4VjEdSttz0YvKJw63EMIKhwo+mNrACMA0WvZI3mT23Mw
	 M+2B9wh44j9+M4V0XkmJlZ/ID6xGqtPd3JfMyNk/G1A8GD46HvqUgjIJ2MsCDMQLsW6Pp
	 H8rGk/7hoNhbKAjHUWWItb4SCfYJ2G3RVHMViqjP68T656j5SoiixJT1ohRX9ROkaPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZYiJ4Pq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqeIY5zW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E3E606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E3E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZYiJ4Pq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqeIY5zW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMum3529772
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=jZYiJ4Pq+fZoL6PR
	3krkQr1O+Gix2do1N32O380Ps72o2Ql5NMIK1nCu55rpw8LtTI3ELoajQOdX2VyQ
	QSpn6B0ILaUaVUDswY8UplxKOeuMoyhgDP3AqG1yioYwQ17tC3NtjHland3CetrZ
	qYAq2eC+UWpdMntUocx7CV1F9CkjTvc8PrXrwHtYMCNNl/BPtfSbsCcHdQos5CRu
	ubGwSr0XRwAlpNnho6TIuiRrUBkDB+Aa+eESV1OgZwPvviLKAlsxPCzYjVANZogN
	yMXsLJ14ccGDnoQ/pTjJnL7wXrk3RJ0plXkKKL6SnXSwfYqQhhYph5zugdhWS4zb
	fX+KrQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h3j5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:07:43 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53522770cso3827165ad.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 22:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797487663; x=1798092463; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=kqeIY5zWWTBjqv2nWuZ/8JxQlchJw1H7zGJUovWxnmMeX4HiTtXyzK4VGlUHGYqgWM
         EMS2tebO667oyhIK8vFFNs//JHpE9NzgH2GBxG+asHcwGmXcMcLd4V41rO4vWueqEBpF
         v+wPf808qje3ErCEOy5wU/WoBKKOKN1Iaxuu/c7UYLN8TqhvNUB/AcEJs7S/H1+SbxSB
         MA33M8HF2vN1s3XZFQKsonVo5XcGL7R6+krqBSlMXyVxTfI03cisWe9IV7LQXDLG7oVo
         ABoOArh2X/4sS2ff8fe3Wvv+mmUXv1te5wHRPU1csMp+DS3CMcr91TqqlEgRoh5xNZf9
         xQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487663; x=1798092463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=pP9Gk73P5Q4glKGs57AT1fvCVUmfp9NrK8R724KtSVCgv43ys0d3agrz966G5lrVLz
         HEBT8Cs7hN3kLPBNanml+jANQof/LuDh98Gt3WQx7BphiMtWSaZh+hAY6HbK1GOXHMwg
         tjH1jeJ2aDreflZhg101Ri+vkheaPGXuh/P/S+13nnv1meKwMA0brprwrj1Yt8j0+Zgy
         sCcIwat3FZYsP+POa+I/5bdTF7/qydzr8gLqOdCkYGsz/Ne2jvwlcQGlUsQJBYsG4ifa
         EEfdHhYasUyWlxJPi5dOKvfWWvpAMz2BLbBxYtI3VqG9DRD4G47Hmk7H2vzRp0+9TgEm
         KQ3w==
X-Forwarded-Encrypted: i=1; AL+hErH/y1rCi+87W6Et+msw8J6xG+kA2i/6jrc7AaFqxVQ3lD4BATEUZdmPg4Qti/PVLHUMTpuWFWPQs9wWjUFxwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVA4O5vV8el91jGelZB50eTD7lXY8VLCxWCID2gKc7AmvHelOr
	jvihlgHnT9f6wB1Jt+If4eJBIwBJg/QgdjClT6t3YiBxdCISPRcoMrMrCHLUDUxDrFNiEf5P5R+
	GVWMVgnks9tgkxdrKmvdo2ua5BjCYrYC/WJ+j/B3kVTN3vMrgXgBcYfdE7o1kfXRsUVF08w==
X-Gm-Gg: AZFdTZdtkNqOLLQbHxZUBvJH3GMw3vkG1+pBGKmqTqXKlJMq7zpP2zuwVzLb1I6n5dK
	0lgaLVcosDh/YDwU1+W7OSepGk2+3xgPOSOyQny+s4GzK2kjy5U1sMZBIAYZvmCI++VKi8jqy5u
	MEXVVDLIrmWmFsabP60pDPIMyHQhj5Qb6osUYI927q85wsydbNLqlqJPv6JdyEpyn2IdLrGfRQi
	JP/AwJPHhUb2p408GYyChSdFkkHZfcFgzPBK5lLeOmjcJ2EHasroyzdCZYomTT3jEId63zOM5Mw
	m7T5F8lD0yQAmEg42b63umnud9uH/dzkWokrL9Vcl5As5XK+877Nv0O8wNUDHhhoDCKL17xMUF5
	Enbt8uH1Zdkm5b0RhAhtmaLMKasRVMcIiA8j8jN7n8YwngxaIf6OTrsnyT3SgxQUZyz+5gcoMJI
	x+xJ8YeUH8SKNBRMKR
X-Received: by 2002:a17:903:44c5:b0:2f1:984f:5f18 with SMTP id d9443c01a7336-2f549271231mr6471255ad.49.1797487663180;
        Wed, 16 Dec 2026 22:07:43 -0800 (PST)
X-Received: by 2002:a17:903:44c5:b0:2f1:984f:5f18 with SMTP id d9443c01a7336-2f549271231mr6470985ad.49.1797487662655;
        Wed, 16 Dec 2026 22:07:42 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm60539045ad.45.2026.12.16.22.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:07:42 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:07:22 +0800
Subject: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com>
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
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487646; l=3907;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=jl148LvMZbq4muGBWZT7y50pObcPYEa9kRMWzlo65bk=;
 b=GSTpsdkt59gKXxQ9kW7QAjuSJRU/PqRTVYeznsEkxfFOXTViCoGnCazLCh/15kpwrMpBsx0c3
 u/h4giw+PvMCXuAEuro+WdSoH4rv6BtqQPg1r6Jb/+jNLD62Ycak9pj
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX+R2tLacQcxG0
 IP0OeVxlN2ulv0GbNnaHf36mX09wSJahCIFzGOD0GA7Q3uTmtlNuO/FoFACTqVcpBAG87W3HGea
 x3coBY8vc5TIh4pLYRa6QhKR/PlADONmOJE3U8vNR64Ws3VKOYpTOWpg9AXEh3TxycYONhdh1Y6
 kjzEXvKVeN+KyvGukvygZHJe5CPxySKvOy4Ck1pm4ZwRR6fy8Pjvqicohals7f1UOYWyANKrNAh
 rXccDERlUNIVHhp1d1ZhuZdoY9qiYOdqHn2cxNm7IWDhgmIAz5+ROjI9sa6JEQWDKSG9qndOteH
 Key6GpEO4w9vL0uxaDHWhky+oCWweB1UcWhuaAV4gbSGaPkHFwSiF4Frh2P6aKh1wRO4Rk9f1Kj
 6Q7yXSU7Ptqr5LbVtExqthj/VL+Yk6AvFfY2I/KwZE5OJLGH3i/7qBKOI5+Pdza1ntX1STEgnXe
 chDnissVdXDMsdH1JDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXxkemolxjz+98
 fYgOusfWY0XDN2bg7AQAJ4mZKf/CrUeLSMlVKOFrytD+D9oHlqpk7/zWPRw9bPk6HoPsDskB0Ky
 DkvLXVr6RIGw/5661yKeQqgVTyKp1BA=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b237c2f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 0avNGYiR3a0G4ydbQfSZg5jbAEURiFDD
X-Proofpoint-GUID: 0avNGYiR3a0G4ydbQfSZg5jbAEURiFDD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170024

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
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
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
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
index 00be2df63d22..528da651ed7f 100644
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

