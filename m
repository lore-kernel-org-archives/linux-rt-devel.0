Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118787;
	b=hTYmdVM6I4R/rRM4UmArqErWT1zRv1XygX+gT3dfLhtwfIfa2fX/qMvMvWV5ZcfsGMJL
	 Y8mY5C9wgFT1zdqRnM7EQQ2l1jPXKcX1SXHUXAuZ+cwkJAsnC/L7in+ltoVH2esYkK3VA
	 mbSBDdfmxttqjnVbuMSxpzmvPnzOuh0hiE2Fu/5jHKdvRpevaqAxtCnw197uqBW7rM3QZ
	 p1GgjZxeDWfmJj6ojtDbsOOW9rAafyXzZi23IKMbqO4wz9fcwpVRLfzxAukquBNH9NkIk
	 O1lOjdJI+CLoA+OrI6SSaPv8duHbNsdxL/I16iy9ciSLSs5OtDTXBpD3Zy75j2OGe6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
	b=FF2eM4JaeBE61SHaUHyoRZSOncrf+iOsDfFptrjAS5GcNXW3Yc0EDbXWhjo9uplHaaWq
	 RKeiWobrUBGZpDCWJzj3JNjQ11ibCxj0pCsCxlvEBb9ha2aWwZH055xPTiCQS41cuM3OH
	 VkfxWHracwB+NfmrSTwm9OxrPD79bXsLEtFubOXDKJyBAU3l/bE6Onb+woO9c97eCKBJJ
	 Ip3XvNEIqOWU9KGVLTLxzIW3Ta9rvoQhoNAVjZVIAO+2sZ/itszypeH1d84R9hme0yqBx
	 wRfaH/PFXCzhSEOz1seXFiP12KDkkVUXjLECdb7ylTJZ0BrIY622oPv9ByTBMr6eT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XlTa/ysM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBRDr0v6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3335C606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3335C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XlTa/ysM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBRDr0v6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3VdP2701807
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CyyzEDqa9/VqdsYZAQy/C1
	Hsb3NNtLg1Q7q+3S4lVk8=; b=XlTa/ysM7xFeLgJw0M2OtRC6mr9hrMLUPipB1D
	99t+J+OOP/4ZEvyvr4p1/h+2jm9cJwOGeWNEftNiLW0C8FvyPkxXk/PRjyUsT8rU
	VosBm+8pCsPfwHmfALjvFvElwqskrRKicjniINd6CuYONqdaqkj9cV7bOcy6YfSE
	RwvtH84fIhwSbKpFP64216sXQlHBUEyH030n8qnXquMnRBOuG35IyWbpeb6H+82i
	eBkwbaaiSD6uWy7kkw7JphjEzJNxYpNtK/4dXv6hlskn4oNGEKL/Q786EA8v2OVS
	gTsvsjWWDinFYYilHzK23KQJvHHpypKA9gAeaxdPCzJkOQcg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndgexg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so2539995a91.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 05:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118785; x=1798723585; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
        b=TBRDr0v6s9wgT38QTAdXgEnWL/TBPGhaz7nvPxS0eO9X7nHJSlBh+8QlDhx6BL+XDo
         s/M/Kg846r8VAFPJbr1NGfvLyqudS5ADZ8ftns8dAW5UpdigrZP2zjVWYm0TG3XOSAdi
         Whr6Wka46SnNfaSkoe3+KyhVcVEsgcbqDYo9vCse4zFXGf5hhqQofjMUJS1BkY397xqJ
         WQRJh71h324f7UQrVkO5BKKNmq3sXFI90Vm1x+pJFZuj3vPbgLSKgSXX/aMHmv66cIvC
         TW3i7Yp4rDroqLzUMVJu7RM+Sj9h1BU6APig87QbU6PAJjo69anaFaUcMPGTa7gcUltx
         OGtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118785; x=1798723585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
        b=mAP4wh7HWoTbPj1SsOQITE09Bl5khCfuhB8cZzcJAy07EbBWW0Q1p7KShnbV26laU5
         +pK3UYwTNmJBRDtTTeLxr1ug7Ga9axqRw0I7Br+EoB1KwFB8uKPtP2KFmQTUc6G+Bh+3
         D3kVPEsa2G4wDbHyEX2OXvyoyRQOdLsS6DNcx/QvbEC0RoQC71QMhPnS3+IPwUZyZdl8
         mk3G828ilb1H3GP9zAfdl0csAsIm+NCy/LKboYYWN4daEdRqZmPlOPO3lnZqv4Ktupx/
         ic7ehnX3k2VNyygTMzG9zElh5GJOcY982ApbV6f32KMJVE7YC5EW1XSpKJGj1OnF20ml
         OpPA==
X-Forwarded-Encrypted: i=1; AL+hErHV/qvda0quC1hqPpMsI9hPvo80BJwciwqiNtFL8HlZ+Epp8th5EdTuMzxCEUkeHeVfSGOLYpWm8SEsLEf/2A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNSLj4/vjJvEAuxreOhyDgoDrfjzb/tUOjr0xILRrLM3uzKMrj
	lA3HoM83ZQe45p3DlHORlCobr3tl2Ms/3RB4VlZtybTbtAxfqFPskVlyTOI91A2tls/ZLoEbV8k
	H6cs4AMOqYpGKcJIeBrhs/CF0uuFBW6xGg1WMiCkqeADYnak/B2txhzmVmbJw9GJUCVbouA==
X-Gm-Gg: AZFdTZeibEp4uoYnECsmD+OmAtej7xwoxL4ynjneDInxtFSNWDwUjqKiKUzs77zM7yQ
	YgVe/zIfbINg97MmEbTA6m+2JOMGR3tW+E20tG9N6eyVqy2X2xh4jfF3NAfwnxinRKPKjegey3c
	1nUo+b5jW0hSwnrS6rzz6r1ToflnTlHbXZuTY6/m63cLLrnxwg6+xOmXQrj9ioVbqUYDfzwFctg
	vFaJL9KIwaURlbx1r8g5Q7gHoEz4KUiiGNMdy4uvkA+5C+yq9XAAAjcufwMr57W5J6w0ZancSvB
	PEAcKpvK1YIEWzhPS51eqUs8COto4DXjarysj53gmRr7GWMjohZrGe4YaL/88lPZJOTCxifScKM
	kQ3IoPpKiIv0/q6qdBEfQxJPxrsL/wA9cDdYycTVEGzfHqyKDOTlh3Hf8VMO5WS/1/ANVJF3TYV
	vOtzEdCi7uVCHdaRnoli+bVkgmj8KqdiWE6940DnnmGB5VhJQGvLK+RHJskaPTqV7kZ9Q93JRRV
	LT/p2w2Xw==
X-Received: by 2002:a17:90a:d890:b0:3bb:a232:e89f with SMTP id 98e67ed59e1d1-3bbbb46d9e6mr7383413a91.34.1798118784543;
        Thu, 24 Dec 2026 05:26:24 -0800 (PST)
X-Received: by 2002:a17:90a:d890:b0:3bb:a232:e89f with SMTP id 98e67ed59e1d1-3bbbb46d9e6mr7383371a91.34.1798118783883;
        Thu, 24 Dec 2026 05:26:23 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:23 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Subject: [PATCH RFC 0/4] mailbox: qcom-cpucp: support multiple regions
Date: Thu, 24 Dec 2026 18:55:50 +0530
Message-Id: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF4dLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3dyk/ApdA8tEw9REkzQjY1MTJaDSgqLUtMwKsDHRSkFuzkqxEMH
 i0qSs1OQSkAFKtbUAbHx6zm0AAAA=
X-Change-ID: 20261126-mbox-09a1ea4f2354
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=3445;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=od1EPeFyKwPHSzTIzKI1R8meiGV89X5EbJefGneps+E=;
 b=QwCZqVNecZFIT5sxU1OfG9b7k2LtA/p83/qDpQmKbd0XHs2zmggbyVyxxGas1u0qEXgXGauAp
 v+tie0A55JaDz8+ruq23Ipjl1u2w1Pp5wbvJj3hHFmXrV2uDpyvOF/1
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX7GsWL7hoYUpm
 IXaabLaLr9f4Dg7BdZUHUmtSu5orU26Y3wZl+BW5aIplD2DujHxrUHNSyyk5Z+CyKF7UGtHIlUD
 usR0AGJ3+55g7TSRuvDpHXx3sMmjoZA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX+RHD4KAaKotx
 Pmv+E6Nn2vSGZZFrktU5Tgo5EjhGsPki1X/JGVVc+WtCCvWH6HIDKo8pXPsyIAhOD0wbRXwFBmX
 ChJoSOxRdis6g3Y2gIrsxSea7v+jg+4E3IEj2TfYEOZxnWZfF6WdL0BLfegkU/vMMiI6h3nFXS+
 RIl/+EgATHPCJqTDKqQZBL/3qvWCALhjECkwKEFyB5E2+GZ+00fJ75L/8MY1D4r795RyVev45g2
 P24EuR6vJyAQmHjCSrsZTj6lJGlkJ5oSxq4b2PeDZRHid+nxjMLf2vwPlpO6MQ/r1MXAKSkPw10
 s4EPbyo95hP8XjkZ+nn43UuzM660tfSwP7PT5j8EdMgdDYTVCdQaJ44XDBbHZaRZ+irqgplFc2L
 8EEFj3wATkvRuerczTyUkwCulPUkFdBGL8ck4uy1kSFDPI3OwUXBc6WonVzRhhNkvSjMZZW8skC
 d2cNRbcNB+6+zsQcwnQ==
X-Proofpoint-GUID: 776IAEFA3JYZJce0wKa_adBNhKVGqUCO
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d1d81 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=XmA_So0b5NJ8bRjr9t4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 776IAEFA3JYZJce0wKa_adBNhKVGqUCO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Hey guys, this RFC series extends Qualcomm's CPUCP driver (qcom-cpucp-mbox).

The existing qcom-cpucp-mbox driver supports 1 RX and 1 TX region,
but the hardware supports multiple regions for both.

This series extends the driver, adds support for multiple TX regions,
and allows for sharing a single RX region. (Note: this series doesnt 
implement arbitrary RX/TX region, it only implements shared RX region and
7 number of TX regions, doing arbitrary regions for both RX and TX would 
require significant reworking. Also note, I choose 7 as a driver unenforced
upperbound just to get dt-validate to play nice)

The additions are backwards compatible, the #mbox-cells: 1 property is
retained, in the new driver, the cell value now encodes both the desired
channel and the desired region as opposed to just the channel.
The lower 8 bits of the cell value describes the desired channel and the
rest describes the region. For example:
    mbox: mailbox@xyz {
        compatible = "qcom,x1e80100-cpucp-mbox";
        reg = <0x0 rx 0 0x8000>, 
              <0x0 tx0 0 0x8000>,
              <0x0 tx1 0 0x8000>;
        interrupts = <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH>;
        #mbox-cells = <1>;
    };
    mbox_client: mbox_client@abc {
    	mboxes = <&mbox QCOM_CPUCP_MBOX_CHAN(1, 3)>,
    		 <&mbox QCOM_CPUCP_MBOX_CHAN(1, 2)>;
    };

where QCOM_CPUCP_MBOX_CHAN is, 
    #define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
    #define QCOM_CPUCP_MBOX_REGION_SHIFT		8
    #define QCOM_CPUCP_MBOX_CHAN(region, channel) \
    	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))

A competing/alternative way to implement this would be to set #mbox-cells: 2.
The first index could be interpreted as region and the second index
would be interpreted as the channel.
To retain backwards compatibility, we could check if #mbox-cells: 1, then
assume the region as 0 ie the first TX region.

The series:
1. Updates the CPUCP mailbox bindings for this representation.
2. Adds a DT-binding helper for the new encoding.
3. Extends the driver to register and manage the shared RX and multiple
   TX regions.
4. Updates existing mbox clients to use new representation.

Boot tested on glymur qcb.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
Sivansh Gupta (4):
      dt-bindings: mailbox: qcom,cpucp-mbox: support multiple regions
      dt-bindings: mailbox: qcom-cpucp: add channel and region encoding macro
      mailbox: qcom-cpucp: support multiple regions
      arm64: dts: qcom: update SCMI to use new mailbox encoding

 .../bindings/mailbox/qcom,cpucp-mbox.yaml          |   8 +-
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   4 +-
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |   4 +-
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   4 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   4 +-
 arch/arm64/boot/dts/qcom/nord.dtsi                 |   7 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |   4 +-
 drivers/mailbox/qcom-cpucp-mbox.c                  | 277 +++++++++++++++------
 include/dt-bindings/mailbox/qcom-cpucp.h           |  11 +
 10 files changed, 235 insertions(+), 89 deletions(-)
---
base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
change-id: 20261126-mbox-09a1ea4f2354

Best regards,
--  
Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

