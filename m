Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107335;
	b=J5EwXv8b5Q/qaiHdZs4u/E5PIvIcHFO9ye0W9TqmfL+V30nXkZ16iHzUyC5nLx+T9Efv
	 /L0hYAlNjWMkU4mPHtAzYGNJ4kamYN7LoI7ZZiGf7RYXVKGCXATM17f56yiFm/OV5yueF
	 9fXjfittLUtLK1wFTs+njmODdBDTXYpXrB/T47i01urSjfOXLhDGQf2+klPNY3CcTkVlw
	 7zuDM1S9FMXzs2ZdmDMxwI9HG3Kf38UOZoYl6wavz1unFVLbZbGVhuFA+49wojuBowQcg
	 M/jEXu/5XIHFL4MrccSjE7OjWeqyld/vtLY6PYFCwv4aYeoLWDfsY4sMc3+r1eDOjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
	b=ZxDpsRBRj4PX5E2gtMP13ANp40bVl/snYFCMN0g/tcZx3a9Z7Lz/AlnfuA1zmxfLZFak
	 Hs7VZBKpDlr0mgFA0ATqujgI55PkejqYLGqyzjCgZixalb/nPr07LsjnGe4aITLX8LFTe
	 DntiXajRNdj6zqE2rLXPDtEusnepZv+bzhvy49AU77ctgNjWYbCAt5FOdISdN83wCLJYA
	 FnH/tcM4fNxA7lydYT94FFy94vmTAHiTvpIQ6xQzdDpRy6BMVMCvqTcEoNIsS2eR6LcQ+
	 2umJXJRejVyqDLmGt6l4on6185HbBIwzExCLI4aCBwg15n8LQ5JVQl0t6r+Y3IDlNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5ujbQbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TZgML/TL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E12606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5ujbQbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZgML/TL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93jjB754274
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DUwQJ4Rx/zN
	O3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=; b=O5ujbQbALrY4uKOubRTvDqDP4Fh
	ElirRBL0HQbMJlcKVMOhMTXIj4hvgmtG7ayRMdCLGu+Qv42oL/2XN+S92RKA6wYh
	8NK1tOtH4xDgAbJUS1nZPI5DUgd3slkrvt0/rMfAoJVWGgFlEjYYr/YMwBDmTYgt
	c+a4adFKUew8I9o+FksxWcyA2EV46cLW/5BbSA9qbChFwgl5hwe4nWLO/GVD5t6y
	756c9fMLTWKG21uAxrc+EOtmWw1BjTBqmfyYFw+tsUeiqtM5NDgkAXsfmPJyQK/v
	4UmjbvqYnYPMgi7M4Jz1sEuHhChrjRA4pwho1LcIWVnhcMpLzvvMwCybstA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxc915-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f731a544d6so42875595ad.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 02:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107333; x=1798712133; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
        b=TZgML/TLyJeIEQCuhJAske0xe3kucE3PEgVNuR5pZSWZGMBJRWhJ+Vmx1e8KLnv7cB
         hcHYHjyNq5rx4pxgdVQ6glV/QqXj1S50oKGNrOpD/syPRhMMVT09OlbRYAC2WBzQaySM
         Bgm8bEn1LPYhK4h9VwZ3h5tgIbgpp7chAVl6kjAeQMJl/DbDk3KeC6hQ21mOgxHF3C7/
         PUEZF9hAYOhUYZhoPVyQvrTDXNNMvw27lsNNxnu1Qsj+nTCMRufXwILYh4DMngAfqyaY
         x4RGDm9yOENz3lkaW6OoJrqgeCky91lvQ56MXMbHzkQgOhw0WvBlhsOVbLEPKCknkxx1
         gTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107333; x=1798712133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
        b=UzXmvA3++AX1NIcowZwCO6tPWakbbeyMfHzAoT6ihY2DKebb/GwUjxu5ErCN+FdjKd
         49cQikNSFbUY8o7HoduVgvgot+cccYa1vqEIuSC87/b8IVzBg3k7DOu+4s7/GLUvwIm4
         mUSQ1/mo371Qhfy/Q0YvzsZR7672flK+xuNJzUMweDcczzG8ZW6XitNjV2veF7NqBmMO
         Z3ukBqhHwOSryo1U4ROikBIeG+zW84Ro3jZywvGVp953hycV7E0FF/KVott5hHaaNtuD
         ZAvHw9mXblPZzAoln1UcjYX9LFiEf5Adgdi/719zyO3nWHD7xX25e67Q3irDXY5Ttgwz
         jHOA==
X-Forwarded-Encrypted: i=1; AL+hErHjLsQeYoYgU7pi9cGEPfcYKtCKSQd6lVy34tbzFm87UdhPdHrLlo1k3TZMWSqo9Puq6XE7RX/RvQj3QofjxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqeA3J1w4wFA5/Cv1IaPd5BioZrsGehxJashigPrWoqRL0sXcZ
	2APc0VILKAWJGyGLN8LuBd3nkoBfiFt2MSO4zHQItMTboGMLFh6vgHSO3j0q8Rcpp20OPFtqHv6
	gVIb6WbcB0Z1wsvstzWiENu9gIUWnnuBb7sx4RvVwuGCap4jhEfxIo8O3Wk3YO4WOxOIASg==
X-Gm-Gg: AZFdTZeO0y8QeVA/rOOVIUUsAo0/HDfsqINS6X4qhiWD4/8boaTLtk1QhB3sPRMHLna
	N51fC4O6djKP67tTknXAMBDyqj9Z9MjKDlRpu011uEAVvLUqUR2m3VhzCQ8GUZZuFKJW0LmdBME
	u4ATVTJBn+YyccL+xN9wjQ46pBiLnBMqnyzBQcqF1WJC8N+vlnI/gjgCVqxiekdLogdJvSBqp0A
	hBXKGQZBo6tjV3D5sz9yYHpKDOXZE29JoYSsF/eEGbun/RiN95Il/N9bYmmDFlhWXA0At8dJdJl
	KfUqwtHgJcFGhzuA2XLLevlTDPQcSL3zcBT3X5xkHyAKpkCg4QqhrukH5Mmljn0MyHSuY5VMync
	o4EfaMkZhpXHlRlt9TIED53ZrCdW01uEDCfoK8koxepM0qlpczSIDl8uURhAL0uWgJSEw3dNSuu
	+zw+0=
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr87080935ad.7.1798107333083;
        Thu, 24 Dec 2026 02:15:33 -0800 (PST)
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr87080755ad.7.1798107332616;
        Thu, 24 Dec 2026 02:15:32 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:32 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] firmware: arm: scmi: optee: Use a semaphore for the channel lock
Date: Thu, 24 Dec 2026 18:15:07 +0800
Message-ID: <20261224101510.787235-3-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2OFHII7kbUBi-xhGQqxTXSftUiWazXQU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX/6VLe03V5wgE
 7vaBh+8Tc+7dYJSaTHo0eRbEy/y51FCnxAF4eLyZHGGJAl7Cyz72IqAbuQtte3jQDrPuo2BGTIa
 Y+rccohDS8457ELlUcgsYBsMpCR2n2s=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cf0c6 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=TZDI6YuE1UL8V_gXJoAA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 2OFHII7kbUBi-xhGQqxTXSftUiWazXQU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX3v2AFAxY8iYW
 4wSHDsNO1kd6EmztuGXgoZQxW2E6+dnAaQTQfj8YTe1n4iXsu+7dBfWKRpIspkeBmhanHkV7fm6
 9h4byARPS//8g367OWahnm6hjJXHHdD7t90CTU1PXFy8NzD1T72PnkPHz1fotzM6Jkrwn2HZNJR
 UP6hzC1lq+dA0lfWS8o0PjeEqCaU2ArTaLhP+HwGu6hq+A/fbsWQ2jc88bfwAVvLSRe4xcAevyQ
 zKBkeaIYTSRsxxnZ0Mg9LL120NCAlNfi8eZxt3IEMrSBY3NDHQ95OQ13cg6dV2qyunr0VFMDNJn
 QW3QC4CGvDOL9vVK6MXRuAlySVdRCqEXHJWezU9BWtmK0uu2DvjJXNWzN/a6FXhfkXQS8oV+z6o
 mRJkOY8mJ9HF2AcUf6k2Ws2FZr24X66hiMYVZ8UeYA1rq8r5ySSrN4ciRbrC8FMbbWbmCn/80wj
 OkF/bT/+7WqnQPz9hew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

The channel lock mu is taken in scmi_optee_send_message() and released
in scmi_optee_mark_txdone(). SCMI Raw mode calls .mark_txdone() from its
deferred worker, scmi_xfer_raw_worker(), so the mutex is released by a
task that does not own it. On PREEMPT_RT a second Raw message written
by the same task before the worker has released the lock then blocks on
that rtmutex for good, as shown for the mailbox transport in the
previous patch.

The lock cannot be dropped earlier: although OP-TEE has completed the
command when .send_message() returns, in Raw mode the reply is read
from the shared memory by that same worker.

Fix this by using a binary semaphore for the channel lock, as done for
the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..c3854f4fe880 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 #include <linux/tee_drv.h>
 #include <linux/uuid.h>
@@ -106,7 +107,10 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Protection on channel access. A semaphore rather than a mutex: it is
+ *   taken in .send_message() and released in .mark_txdone(), which SCMI
+ *   Raw mode calls from its deferred worker, not from the task that sent
+ *   the message.
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +125,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct semaphore mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +399,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	sema_init(&channel->mu, 1);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +470,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	down(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +483,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		up(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +506,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	up(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0

