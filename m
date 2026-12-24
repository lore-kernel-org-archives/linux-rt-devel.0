Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118807;
	b=eoA4SwTVJ23uuPpqrF1zZJr3rW2v0P3TQmJ+VqhiGGK1tcGROCQl7dX3bykiXIKiFzlj
	 IZn93ESpPD5GwG+z9Zxfq26/H8m9KsDUX7VVnjI3NjeRyGdTjaHOEeb653mRdrGGhPcVp
	 GSEJ3gbtntgX5GyjKNBSGpB/K8elPUstSEQGCwMCW2st0Izu6EaKMpDKEW+nCBIMehQjI
	 7RgmLbWW3u82XBJBzX7CajbA8i7EkD7Ki3/rPD21IhEh1K/U3QZj2yKV7aLlFqvl24lB/
	 pif5cePuV+WKHH2AGwhjvGvO7yMIbSEZVgxRzA/YMQb3kVeEA2H8RIXWcRGqgNBXGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
	b=sAU7x4QgeJL2uFXVTsDnOY91Iq/rqrrh6wfT1Cwie04NqmWGnj6qonJFHdJcqLlB/IdU
	 SOSzeC7ymXZC9+YVF2R6+MwW28c1c4KydFzXJae0QaH5L3N9RYwIhBEyW4nXld1H3Nsm6
	 xSmTb1Rel+mxOFcba5TKVrh3JvHtlgYxkqihZrzjJl8qyGNXmWVgrMzNN7fqUX4KUYuIE
	 X8p8RgfetPDchqdmnWEPQYOEcyXNNTKHs+MG3HULJyjpswdDaB/JnZw0+8CjkMXaqV0ZP
	 BWnU8CyepmdORo/SRhYfM7XIBj2u3zX+rb/46m8UFz0H4sDLQ4uNmM4INCznvOG5eog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEPhgu8E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPv+rs+L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AEA606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEPhgu8E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPv+rs+L
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3XKO2701864
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=; b=jEPhgu8EEBqLEIbk
	f5gBWC1ijFiWzCBgoZnXtf7RF2dR0Tyxj6lhYCwybnSRk4UM/BrVtB3eM+ap/mwr
	+OPxTt/JBAGm1mGYwWMKmHjj4axHRuL5TCKRzi8PxblgqAz1P0shvZekbeiqTrKm
	vQVeE4P0TZwDi/iHTQRN+ZG6wJKJ7rGg4xTqsWgjZV13OgYFxnP7+hVwCgYHA5O2
	XoFRTFo6H8SMmX9E7C14Eih/6B5GIpEvW195SHuKqLvuAajRE5DiZKnlc8Q6SIa+
	ChSmYI5ks74lIPookuVYdJX15bWcoCf0F58oW8jeCyJCYxJqhCX/v46vUBBadZnT
	OAM1Zg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndgf0t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2677983a91.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 05:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118805; x=1798723605; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
        b=QPv+rs+LBTJSCk+28PFYazzSBHSTR7BpiKGb/Uo9qniXqOZ0tRIjT/t3LV4r60dvRu
         FDG/B44nWTXw+NQkzFQ6n0T9aSEHqpWbb3w+Et/JXjIzgZ59NiGiaHT+oZIpVHr5e5mv
         enqm9qxtLQEcjYCjbS3fxp3vdDGFc0oUHZjeKuL3G9xclgE3jvBc+wHZgxixyV+PDr8o
         2w4IY/LLxIxTHlu+D6ST7mv1Oqvh4HWWanFSTiGn+tDMrl8vlZcdAD75iq+8l219C/wS
         5P+BN25B3jeIsB4LPMMRWvyrO2gl3XaXixjDEbu2OQ3dRlfI5HZ6U1hOKmeAAp+FOQOC
         4m3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118805; x=1798723605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
        b=0pa50dPcV5dsWpOW1qzvCBupg9pw458zLqWFGWJsbu+AKBQvyvJNg7RL8adTb2X2zh
         VrgjYnQL5b/wAm5nu77ooL5JEHM+xODGBv/4wzl5hG1/1OtIoT4WbRxD28vpUTkX14jf
         sH9sqK9LveIr2oM7rcEs9UbQOZaVfvCUUwtjZt1Ei/whWjUvYPXpSkQho9Ry209E/0FR
         Ov7TuVC5KvNpj8kvTIGl180AyUjjo2GWkIIkxR4ag6vUNhBnPvIo3ab1bn3K3itXPwKl
         S1N1XfPI1myzhZBc6rUsg/Ka3Nv0PZRpeUXUBNn5k1fYaJk7dARTlIJC87ghlRMtJdG9
         +0bg==
X-Forwarded-Encrypted: i=1; AL+hErEAPdY9ypYYS7opvGzz3Rn3J5y1dLeAUMF9AWUZeWrH/ui+wQZs/9qxf9Pha/3ITxY3zY5TMJw5i97N8tsYcA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE75+MZSh5xBsK1YPnZRZYakU6tQu6n+QA2FXNOejEygnyFcqIL
	F6ep3sv0EFwujGo7HyvqPQz+1J/ZaqcITQZ1QoOOMobU/hyEucHUlRBGKol9QIdTkdn9aXhTfjm
	LvvaSAsVgnWcZ/D51HWg41MsppYS+gq+P8jkAR7GuU5hVbWrMaYMdSb/+4v2QQ7Mcmz8dBw==
X-Gm-Gg: AZFdTZfhsk5JsQE31cyjriSddrOViisE92CshI+sXVD1/5ZXaMsgBGJU9vMNjjSbZyK
	9lP7fJ44UZ6Vo74T2lkEE5R5k3/oVbtA27VSFpiQmXs8B+3QVndIlYO2eAMmO104Ioy25UOTix+
	Xw5ivVh7KVSP1801EefCEM9iFVelKZv/KkEMhTJUuynw44o8Nd86i9/dWUtwChL2HmH5nhDfKsp
	JrS33h/1sYI3ESuVxMV/1CxnjEAneXCcRrGTjH1GrNwTlUmjD+SyGuSVBRkk6ZS0FlDcDYH17Ta
	h2o4BIwyhWPCDmDQFnoHwZsNc+Z3mL1UUMLpfeKMGQmTJCfO/emGydLvnHZ9aE7Xzo/7PpvishZ
	++cQNmbL51Qnazkg5r/GKONJ1YOYJK9uRfkHVx8H3fbJBm+zpIcOpS827Dx/lRIid8TvhY9KVyK
	3kxlZwjrVGcHXceZElugEgWI/8KqCvhs9GLqjlfcZ2OwDJfIhYKGll7A22XKV1UKn9OeGyg5HWU
	dloU+3SQQ==
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr7709934a91.40.1798118805210;
        Thu, 24 Dec 2026 05:26:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr7709897a91.40.1798118804691;
        Thu, 24 Dec 2026 05:26:44 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:44 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:54 +0530
Subject: [PATCH RFC 4/4] arm64: dts: qcom: update SCMI to use new mailbox
 encoding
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
Message-Id: <20261224-mbox-v1-4-23822f62502a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=5701;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=tOIBWSi7lWPUsuYc0SIiIeH5qGHlWdyROevn9jNlWwg=;
 b=6bWqy98LZfiSrCN6rUCp+GieVizkfMKrHNUecHHT7AtUHM3durGVy2ykln3DZl76OXqnsuntY
 LD/qHbtaq2zBZ4a3hOtUcPpMNFU/JtwGCok+QqE6/It1m7pvCLwGKJP
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX62/j9KTvPg50
 XXrAU9f5WTshXofP5lVPLckLaDTuFp383bGkDHnswABqaBB4112lgPH5OVGuxGcAk+8pDl/NxnP
 VJeByU5ngtrFo/N8Ga8u/TLASDoDWzY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX44iudM7P3PVr
 FhoBlKu50lleaviTKW2NQLsJrz6VnyQ4rsXtHeKd/iJLco8o2w2mgz8SHewi600tLfKwGnBpib6
 Y4RTdiaLTUhU/FGLWia06SAMdxDzxpaueuJfzl4Pm0CLZZcxx7RQOyNSoI0M2KuMMOAgkpQUn/f
 dGdIP0TLjk8NUdpbb7YfdOfBTLUUBbXcnvxrAT2KUKhNmn8B6o65o3XJcUb3qxhk0gXPnWhNYP/
 YugXPrMRrELgfqMw6kZTcjJl2qoYsM8ao7id4Az2Jjm+oWOhnbASQ8VwU4R1xc8FcHZ5KZjxIAu
 SEYWvAveuc1L+LyZ7MTxJNC7NCBYyCznlZSEMxyqIDN0VFAeX/GjbesKItkB/Z3WWnQ5H5cZ91d
 lvrZQ7xpRUMg1RpyQF0O79wWfzF9VeLHS2AVbRiEGIjj+YX+b5qOP+/9UkD1CGpy6fEov2RXHp4
 szBH8M3pNtiTgS8YYzQ==
X-Proofpoint-GUID: -o4nPAQdzbBYQEx81yVRaKMReANefHzu
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d1d96 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=N_qI7lMjragtr8ymgcIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: -o4nPAQdzbBYQEx81yVRaKMReANefHzu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Use the new encoding to update existing mailbox clients.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi    | 4 +++-
 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 4 +++-
 arch/arm64/boot/dts/qcom/hawi.dtsi      | 4 +++-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 4 +++-
 arch/arm64/boot/dts/qcom/nord.dtsi      | 7 ++++---
 arch/arm64/boot/dts/qcom/sm8750.dtsi    | 4 +++-
 6 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 65a398c0a992..c29bde8ff533 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -18,6 +18,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,glymur-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -407,7 +408,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri1>, <&cpu_scp_lpri0>;
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..0e80e048def1 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -16,6 +16,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,x1e80100-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -336,7 +337,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&cpucp_mbox 0>, <&cpucp_mbox 2>;
+			mboxes = <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 2)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri0>, <&cpu_scp_lpri1>;
 
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 6b0a0ff0faa4..bb3f2f35c4b5 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -15,6 +15,7 @@
 #include <dt-bindings/interconnect/qcom,hawi-rpmh.h>
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -219,7 +220,8 @@ scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&pdp_tx>, <&pdp_rx>;
 			#address-cells = <1>;
diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index e48a179d0722..44293b770f81 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
@@ -230,7 +231,8 @@ scm: scm {
 
 		scmi: scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&pdp_tx>, <&pdp_rx>;
 
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..e36a8801b722 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 
 / {
 	interrupt-parent = <&intc>;
@@ -351,9 +352,9 @@ scm {
 
 		pdp_scmi: scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>,
-				 <&pdp0_mbox 11>,
-				 <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 11)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx",
 				     "tx_reply",
 				     "rx";
diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index cf947acc5760..bd868b53fcb7 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,sm8750-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -225,7 +226,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&cpucp_mbox 0>, <&cpucp_mbox 2>;
+			mboxes = <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 2)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri0>, <&cpu_scp_lpri1>;
 

-- 
2.43.0

