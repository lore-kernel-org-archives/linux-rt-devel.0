Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118791;
	b=4UX7/EuS2IylCdVPZBxIcbqrt4QbsSLeBdrgqVM+LonBjIYf25xdZ0g8zg7QKHLF9Y07
	 qhIaP2rAkGBwqbD1i94gA+OqQlPJc3s1m4GSb/JZBFS+hYvl0jnZ40+SlkmT/j3wDB7O+
	 8meCp4f23Vp4DzkBPl9XhHY2hbO1bq2ykLliKErpdrBuOOqSB+GHDPoVHXhmkT0wawjJl
	 NW3keMfxJDhtnp2Q4VisAnoiqO5uRYxvxiX6wmvc92ryqQmk3MCBLxZVViHemGWtcMspT
	 VGjaFNTCKKyz9xAlvP6gfYrLJapSm8cV7KLMBm754+7bwmiSM22p+xo8Blv13dEAv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
	b=QsvmV8XUvD95FhXCoJcUOeQsQhg9M1o1mPVsxfx/MDMVvJ6JlVX5ZVqPxnbIWvnqm/By
	 jb0rZdUO0W4LoR3XrBR+LxKFxaPzAO47etf4sa2UhGwV75qJzj9lPIOpcLeTHw7m7qYY6
	 3d+MvcOONddhetRiSuqZzjBCJo2DE3ye7YKXU43r7Et6JHZNk+aq5JdHaEZ3jLP0uVTlR
	 kayKQgtWMp7l2V5hgMv/wNnmINqPnYWbHMdd4vyoMYtnJQ88QGRPe1OZbn+j0YPTD5dtF
	 nxGBLfqyIBR9Q4o7zwJNfrlV7UEsksi8zCD/f6n1kcFLdbaXnDtNnuHI5P+4qnAdAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTs80f69;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E7E606A324
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E7E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTs80f69
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3aOp182170
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=; b=VARgn06uRaZ/gtV1
	1liLjAa4OHHdQy1D3fy8Djkzij0r7sc79ULp7yJrtQEWnz0lfttGrRjkWSjYlNzk
	zDuwfHp+X6r1Ez+jmtTrnx7GNA5pe2MQ2BPZWqzri7K+eS8c+qZrlSMBaSTk5YmN
	M2zwP8ivzsK4UgMatw9JRELFyU4GJ1SZBiFpf2piHUiwCz6E/1AJvKhFOgDozjNJ
	q7VZjoLK07psUVXROpd4jW5YfxN13iPuZBn7NbR1+adupDLmIuL5QrJnmcBHwNPZ
	rvbi/FqLZwqkiMAc1NKsjZEhkYqlPL3K/+PD15xQuxnZ5AIECCA1N6zLE6PeeUF8
	GiksCA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0vhw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so2850383a91.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 05:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118790; x=1798723590; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=XTs80f69Es7/JJp/QEEdN0NSla3ypGERI8Iaqa0J+UbGBZ0BnvdsG/oWQKCbszzeNO
         lEmNVaaJfWrw6A+LoQs9fpzm/eSu2iA7lbj5i83xgKKq7/8LNUdWNWoXv6W/IKGBZznG
         AMl0nWCRIR7v/9JM37g8qNTZIa9XJIXonsJCaEsFubjfEX+h0o9jtTW/f1NM/Kh/m2Od
         hnwoYOqA18Za2V97huEBY7YTw+o/90v+5ARupDmp55w8jJDjHRA59+epwtjZ1l5tQspG
         xos9CeAthpkrgEm85M5G9Q25ZJL4kaO4H8Ukf2IpVXCfAn+NTGuPUE2ny4OjMn5JpSPf
         1HVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118790; x=1798723590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=iBTeoyl2SQyzCz1D4iG12RTXvqSvWsST2irKI9P9scnbvOsqwYePUNr8sI7uj+luHf
         AallpS6SiXQEn/P8jJ54vnSLpZ20tnfIvOs+LSrYBjLBOv8e9MhIT3+pI6hlH+BvHto7
         aXELEXwriDzEojEPrSRtlterabeXr3nsrF4raqJHm+f2mILMGmGpJR14D/kcGFdG5Gut
         YewCwVLa4Vytsf0cCwVM2/+XuBMHUdRKfifqMfLj6LBmUewlzMTN4sOacIfuM1XXyNHA
         2dRw+qBCxMED2b4eEGEdY3I/nC8ZyuqxpdNHMaKtqsZMxdyMdYXPeVZqqRR9lkqDf2zi
         4Wkg==
X-Forwarded-Encrypted: i=1; AL+hErFLpwz6WIbnIFP/40cqWSWmtwQYPBjR9M03YCLde1y2kbsksHZDYDeQuIGBcsy6Tov/2jOXS0zXmf5krp8B9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHF6oNsf8SE2pYreduG5ygfGg4OEvuv8BVAifkKAnZgdsDeM/U3
	4TqWySpn7e49odCwUKdJ9Q8yDLKLTsFRmfFY6nnwW2UsgqMclccol/GVQ4SVwl1fcca5D2oSgKL
	dIC2gV59RP9DqoOsYE+fQTDhVCQhOhbLfL3oeLDfCNfQJhgpObSnnd3ezcS33ioUfKMFZjw==
X-Gm-Gg: AZFdTZcfVfHKWFg/xKRUFYn2Z33JBD1PAqQhITbo0FTrl28ZdaTUd9s5qFD4A/oxf5k
	Ho5CUNM66OOibnyxjU5EEfMf61bgUtANtFMUfl8oICVIFC1Z79zlbjfRnOFxiApzeVgPoZoMl04
	x724LXUah25AI0J9To1VKbV4SnmbrsB2Q5IOaCQthbT59rEXeMasXnOckuyH8GT8r5E8Hxa+q8K
	5GkrznAU9RkE6Moug+WZkplQqWBKgLgUCCrbCWJm+MIzImEesqNnQYmhP1nFQuJJTp3lIUH5pr0
	kNM3JjxZhNz4vpMVw3vK51E6DntOcXuZyqUN7q+CCksj0C+IuANFydVRM0UErt0M5Y4nDE2ASAr
	nr8M4fsAdsywNy+q3H5Ob+0mCvAqDHIpfo4lOes3Ubc2hvKCGEJ3ugsp+P6dBX5HKTCCOOtDKiO
	Ys7SQ9xDWYJiE0vSIDjxy+y8XHS5FHtvLZmxbwaDKpHP3fGO/WUivw2+PVrUk0P2qMjDg4nDb+G
	rYYXif3bg==
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392386a91.10.1798118789574;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392372a91.10.1798118789101;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:28 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:51 +0530
Subject: [PATCH RFC 1/4] dt-bindings: mailbox: qcom,cpucp-mbox: support
 multiple regions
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
Message-Id: <20261224-mbox-v1-1-23822f62502a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1390;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=cerU3WNHrkVxmgNRLAailYqMF3iXnXKyjhX1Sz+opdQ=;
 b=o8onMG0/fFkDiuzmZdPT4Ky7uy9f1zD5h8FEayZmOBOH1oLhaE+geKlaOJ4b5h00TYnhrJK1A
 iQCHJxy6yeUDJG6SMXgJD4hmslJl8ZVXxz7d638nXR+t5IBQo9c8OLM
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfXxjaEWq+vkG0J
 Z6Jp0MD7N1TGVWd2Ro3OHmIxdS5WEx+7QzE+vw4A0c3d1L8pO22sWVm50SKLMZoV9jRJDbvXpDG
 uDIgqtBf1sIUqbdie0j6zhS2caT5RaH+qk117PWCDOuxhgXWKMLSXz875DsXAcuInY6rZ6q9chn
 caGKMxiDfTU+GIjBtPID07bAu5zM0e0JHjPYSW5/RIuwh9CX81Hd8ma/3OpAKjtevTlMqmmrkKg
 QWeTlabKaRDFdzd5BoNQ2VpR5m9XU+DKhvlYfUQMLz47/qMZJZor+FJ9VaazOFcnGFOqcrsNNIU
 rb2fmZHUcL3xO4GXpLhodSdDTNaZP3yJWYhatSvQitqDu6T3JD4wDg9uMaXGB9/nPJLZaBMnwJw
 YM8apePR30uL2mWTYPEQ9F4v56oOtfq26KAK3id1gPOemZoS0w6otlQp+7cXA7rnB+mh6lY7q9F
 EWidUKW/uEt6E4cr1pg==
X-Proofpoint-ORIG-GUID: _PgOPd-n5lPrQMNwGwNZbavMGCeKhCE9
X-Proofpoint-GUID: _PgOPd-n5lPrQMNwGwNZbavMGCeKhCE9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX8pCyDJeIHoLz
 7kKWmnOaekegbSAM9/PxJ9c9ilVz7oUfdnwIEMnf+k7UR8V3IBZHjoMHMM8eAR6sz/hYIKrQS2h
 dwCGG2rr/sBlERuYERMR9FHIX6lf58A=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d1d86 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xyU9riZhwRvQypG3n0kA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Describe the qcom-cpucp-mbox driver dt node.

The new representation assumes the first reg to be a shared RX region,
followed by 1 or more TX regions.

Mailbox client now encode the desired channel and region in the passed
cell value, the first 8 bits describes the desired channel and the rest
describe the desired region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..9f27fe9c0cf3 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -29,14 +29,20 @@ properties:
           - qcom,x1e80100-cpucp-mbox
 
   reg:
+    minItems: 2
+    maxItems: 8
+    additionalItems: true
     items:
       - description: CPUCP rx register region
-      - description: CPUCP tx register region
+      - description: 1 or more CPUCP tx register region(s)
 
   interrupts:
     maxItems: 1
 
   "#mbox-cells":
+    description: |
+      One cell encodes the channel in bits [7:0] and the TX region in
+      bits [31:8].
     const: 1
 
 required:

-- 
2.43.0

