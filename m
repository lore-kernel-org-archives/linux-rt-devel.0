Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118796;
	b=m5KfZMjsJIcOtiB1QeqBfvsqMgbbQi9Rsz2kRdWIOW9c8KGfctJUelNqBrHhKObrGCu0
	 4eVSGipxzw80ZCONy2VODGh6Qr4n95U+c1yhJcQUdM3TKyH+UY9mRwcprPfXSRFIVB/Xy
	 w/iV11eddbhL1td2XGZR22z+KSrJIjMqH6QBWdRN5lL6asW1cIPPAtNu2CgA4yupWdClE
	 c0ZgR2rd/D+ezKpw1k/LD0ghvWXPC98uKcNrtRbkfgk3E+uFrFx6U03mRaX7v/xEAUbkV
	 aYC8ECqKd1GpaD2ywq+SSK8N+mbvtzCl9M0+qOOQHt5vDkr8+cADjhgDvTRzIejIXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
	b=fPvHIGZMxScKTd67fu6SwCjRYHdW3PY2rD/m0jIZaHGo7x9BjkrIRA7cTUCSNd1rd8V+
	 XmUokC37Eqb9rP5YLjwe+1c82FNQVqG+kmP4GGE+ceQBujT/YpfZ/5T6hCMv11q8aTlNU
	 tPd1FhPw1Mcs00Y6dwir8F1WT6CG3arPT2sf0UodApYxXSzn0KDFTG6zz5D/BVzkv88qX
	 ysWdBz2o1fm3GXpzofaDckRHosApXRtx0StUCM034Vh3LxbWkts/doCrunaLQ3/KpnvLF
	 LW/uZxabter0tF/LRj13N/OgJMy0RvsQUoy8YutSjyJbbCpSUtHY1S3qvLSerTBbRcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYkNNSdp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BE0606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYkNNSdp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3aK11749385
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=; b=T+p5PvG74yfZQgVo
	pU5nYsl9I4LcakLWKnlEi47AjtBZA3O3Kwl2AT3Zm0LFlkADXXD5FAP4IWtlCL3z
	13yWnJbicjSzZOVZNOuSiEWgzSh2rCDY9M6a+/913wv04DSntGXKI8nz5paFUYXz
	fPlcqI6XWEZB4X8yAZPnV6efz0n8EzWFkKKexDls4erjGfFch8iJg2rt8YnoEzEF
	WWdDnwjJrpmI/1vsEhlEetxlflJMiFAlcpaXWa0rJPSXBSZEFnMhcKLqwZig9QQA
	k6CdO2uyfsfsg+Ycq2Of1QvneH581AmS0ZFdeTUIEs9B0+pyY8FOvAzayranhIvC
	civ69g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnkrna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:35 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13c91257dso2179296a12.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118795; x=1798723595; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=kYkNNSdp5WRJEKChc64IDASLb+7KyXXd2M/myML3scOtP0RjgVhUCzrZ5zI8ZFqbDs
         73YteZug6zqN3v9ty2WhIW0RUnN0aNG9LmrXyGTj1OS/Kf30G2dAII3F/mTL6gfjuGc/
         XJCxwUw5HvAhtdk9wGniix+V9pIxLUrohVgZW5YiQrl9s0FsKXfTcIdccyDSierLi++0
         qnSDKtcoC4t7NcLZVqPT1/t8muzdHucyorpn9eEG2+cJnQO49SU4b3ZpevCaJJGHK2Kj
         FQ2kKvjQyIFD+95i2q3BAsY3sOBEt/+v36irBVHtibg3ud8uS1ZGOQ8U+9NwkrhF1g/e
         OUEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118795; x=1798723595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=IcFRmcxCrKK9vMsV/1tJKnDn6TI5kxCAQPMbiqG3BX5YtNlTux67GVOpDZIP/Hgk31
         ZObG6YbfHxmJWnRQPQWG9sKiJ8YHfr2OKA0BdBOcjCM7zAMASft05AUtIY7aN4mxgzuO
         lCBt2VyKYGxzbm0PQYRMqI8n2IEiCFbYkmFMRVp1XV6kywhE647UXYbHQEb1d4iO4D6l
         B07zR8bx2I0ThlaOYquDxJsyog7GsQwUnDgKDApOkGBsC4uu//LcubJrYHOeANdtLsi+
         cStgf/n5jSqyUcbBHfzq3iEcY4Q5JJVRHM57mwdT6QbjL+EdTyx+bapJcArQpp0EWtN/
         NGCw==
X-Forwarded-Encrypted: i=1; AL+hErEsNIs98Smuu5IzR1nBAbKnWkDkuMzwyBlDyXz0HaCH4wXCGY8WpXqBScVc29JgUJhoFSm60AObXQ1fNzbOIg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHdeiCfrG35yPoRwkUFyHyvbV+KUdEYt6pb4gO8KgNZXA9DVMo4
	KeOUPz9zfIzip+ZX+qaH6a3ANigKkxTb8GYw5VyGEU/SarBLYAiAdvLH4NWKmy38kFjtfIbxOOr
	7Vr7Ygg1Q5jnKyQ2rawg0C1iOtDRORkD6D2bWk1fvCUotzfrPVuUz98bQeqNPwAkyLBCE8w==
X-Gm-Gg: AZFdTZdKcOhjkdQiR5+BnY7UrNhl8vnYpF1TFoj0SJr5UB3/DYRBnh+JX3Q/a/8j29j
	QuxUqr97xMVjwLFVDgDukX98oieq1LBloUp9hk1VOa+uPerjdhW0TkBpeIyX36Qv4ORTwkI8TbZ
	rPer5FAWAfLJBK8QQwCZhCXwsa8oQu5SymCvAIt+nVxUi/wm7EXqgLvq3jN3/XhsNG01uSwxw3u
	+xJ6lWPyMUISFkT0HW2dG/AmTALaXKjmLqc1THNyzN8HtPuJD9QBvVEeXS0l//2guiEcyqE6sbt
	WgS/Guiw9BIeLbTJ0/EyiWodYucGnwoy9P9AKxkvcAjbUSDPpH697/WCgqoLBrrDnn4EoG1fRUE
	/g9HdlluE0Xse+Ni9q/BO7RN9g8tHehzvUlJDrDIVuQDyat0XfnazGR1WXDIt7haHrxSwe5qsGu
	2RArpe/7142K3y+JxVI95PKoK4Bowev+MridWXmCBAaI8+q2teuT3RWkqbaLihrfIZ++KMkN0e8
	eUElkSMdw==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7197029a91.8.1798118794966;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7196999a91.8.1798118794284;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:52 +0530
Subject: [PATCH RFC 2/4] dt-bindings: mailbox: qcom-cpucp: add channel and
 region encoding macro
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
Message-Id: <20261224-mbox-v1-2-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1314;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=lS1p6aHLEfHk28p9d/ol5vjYw6CNpIKHC/+O4tDpiFs=;
 b=Ex1ff+vKAQdGp+bhV7svNjkiGvRvKsfKb9yQ5RXF6N+rklgjraqi/0zhNa6W4hly//JZDyDcJ
 1zukVqYwgD2BvQllMnuJc78bmuDsCRU6v4LbVlDUu6Pzfw3FORLTQaV
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-GUID: SNcatLKMAi-iECXrJcK7dCNh1bR92yf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX/GhBcoL+kjxp
 AgA5jjHXdjrsuulYBdhP1mTU74w3QSM8srDc37S7Uj/NZbVwoWuDYibGpwqEP/GA3ZqPq1KFuRz
 dPeJb4+pkuMnIP/yCeHvuMdpB/77sZAWwwxUhV1oh8gvJ8MkSuBvuihZs6uIc4mRewqeR3p1LMI
 91ck1/2hl8kUaolpzkh+0PTzqGC/ktHJ6La/OQLBz2jWQkqQdJv3fsY8i+cv5110GJNlrO7HrCJ
 EnueD6M9y4NAufw8hqCGhdgdb8DIDYJdbnALI2kzDkrzz34OWEha13+ASEa+Hh1WyQ5Jckh06ej
 q9IWfK5zJuvLaLoby79uabTpUrgZITXRNJkkKnlEhot6jBokfv//LZfHZXp2PattbcZJCdmZBLb
 fpdMgbJ5B1etoLDO4/OLpnkbpFnFoRIm+NZxJHXE85sYPgXEMPE3m1tlCJHDuzOBfPmlex90VZ6
 HewPNLamiqxk7GVcBZQ==
X-Proofpoint-ORIG-GUID: SNcatLKMAi-iECXrJcK7dCNh1bR92yf8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfXzWAjqRix1exO
 zcHMqDv0Gy1hhR36HzhnNaw2JJsE+S0PLL88MpnlvD7zuTP/G+TqLBUJHLjHkV4PMmWK6WOm2pa
 BEsnzYneFC75iOYfdAhav8L7VdrsnlI=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2d1d8b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=p_bnyQuBQKFXe1mSOP0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Added macro to help encode desired channel and region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 MAINTAINERS                              |  1 +
 include/dt-bindings/mailbox/qcom-cpucp.h | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..d4e8fad2668f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23117,6 +23117,7 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
 F:	drivers/mailbox/qcom-cpucp-mbox.c
+F:	include/dt-bindings/mailbox/qcom-cpucp.h
 
 QUALCOMM CPUFREQ DRIVER MSM8996/APQ8096
 M:	Ilia Lin <ilia.lin@kernel.org>
diff --git a/include/dt-bindings/mailbox/qcom-cpucp.h b/include/dt-bindings/mailbox/qcom-cpucp.h
new file mode 100644
index 000000000000..8961d9e3ff9e
--- /dev/null
+++ b/include/dt-bindings/mailbox/qcom-cpucp.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+
+#ifndef __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+#define __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+
+#define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
+#define QCOM_CPUCP_MBOX_REGION_SHIFT		8
+#define QCOM_CPUCP_MBOX_CHAN(region, channel) \
+	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))
+
+#endif

-- 
2.43.0

