Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107341;
	b=pxH7kytWL0E572g6odutIYkMVeyN5bcW+jp4duBXJGyOfgJB4LtyEMq2OhGbHndsDb1B
	 W45ecId15mom5res7HICsuD/ogRZ+v5NvLwv1t59gR1EXCCJW3japTJdWzfiHdVopWaHL
	 VuK4lxID/5AI8im37QHeXqS8lkfJWIoM7SZAMMvhXiW6jmKfA4u4a/K7tByeIqBBj3jN1
	 fnniJLkanhzu7fcKbM+v7+2hpgZ4MF8KgwY9+Pmo0TcNge/Jqs91rAnBjCHj2uebZTPLS
	 GkGflo3pEEXRyvhlZlX7EQ2CJ7x8omUBqUBbRNlVdsi4Xn8EoTC/GjyKauD2VgeF1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
	b=aS9hpOlaes9/cI6Z7VFfHrqk4JjdJoxSO5RRk9iPSQR1OxiER7T4hA7IsKejwS/p/nrL
	 zj5aJ8eA20OyevveW+LOeATS81iZsxcA7crvLX4Eazjf+e2zelLaXsXeFve0LCpMh8nI8
	 1DvOWIygD6ryt/fGiUHh6faBNjWwcbyoQTK+/lUcAAHQoJFjGxd7Z1vbZ4S0pOr/TlzdP
	 80BusYwbYcrulBf8Tt9Nzl8mAEXFVk+Uf1NtK9cdmxwC/F4K5bDFGct/FnvV2TQUSttai
	 RlI0tAIXMFCvaD8fvDXtoAX9XGXpP3ITK9QLMKz1TZq4MN9gA2P90152FzpwsBIZ99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="po/Ttlo+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK9RYNxO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C45606A321
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C45606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=po/Ttlo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK9RYNxO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93VMm1284154
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=7b+5DAw35Ke
	8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=; b=po/Ttlo+dRRO1ijd/rf/PsiO/FU
	vrVE/sVU5aVcmvOc2915TPFAz1jLF86lnqnUvOkIvl3n+JyUTlj785Bbc912KT9Y
	nFIV46OmO6owpG2Px8SY5wrvH8H0L5VUvazd0s3CNqIcLNo2XIDrVnZjEdfsAwoS
	5505a7TSu5F57c9+R7pCm2wMJR/4xWc2MzE8uZB/QzcbUe3Gx0EhZwMvMGH0lFaz
	6eB1vtiJn1pwvRkzk7z76ORNPoYLdb9VcpKq6SXd1AaJABLAqjLjvrbco6SmkmX8
	20dKRCy/6G4l9pNCxx+hYtyr1Wzz1daQQJvoOb9vrn1Qls5zvEpou1xpH7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stcmhu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71b09ea9eso42547445ad.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107338; x=1798712138; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
        b=hK9RYNxOBnlTv1c6eZlwPmnaCoaPhv4+shkickcxzbQ22NPBF+nKJ2I5VcL/hS1Ne5
         r435c/YqCS1jgmAANrKvrVFRfCKAINwSBx2UlDNH6YNMQ+joLcgZ7a7GnkwIyguOgYVs
         mK2gI3263n9cQfyiZ9KU+4sS4PA4DPbiPq66HKbG5F8hQbclnSUVRcaFn+d4RPdpO2sZ
         c2Ww+AQ70Go3GX9MkLMnNSyBwswZ8d7TS4+eyTUU3uBCt/cfLoWvLtIYwqRAd1NiTuOs
         7Pymtdk2pYI0psYulS3to75BWczfaza40DxYHP9NPnbNA7fj6SIzSwQJKS1kuJ5G2L2j
         PuEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107338; x=1798712138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
        b=1GVnidw1q76seQQmM/vINzIJmPk5BEwXxPZ/zjRY5tdeG/I65a0Pv7hduz6CkSH/Qs
         PiHQQeocDvveLfCy363eipGuoPmyF92ETzsf3pZ3dhdIo6NHXWVqNbjhsj2cDZSn+6v8
         qHL5YIF91MrJAi1zEmDia2YhzMCjyyvYMoYSD28Zqy5bz7I9ZiBXS40mGQX0Rm52tgeN
         PfWa4wzidpMFXk8PkuA2Mhh2Txl9PG/oKUgzLyN+QSZX4gtaTq+Zzoi+qR2C16c23JoT
         g1rR7bOmmDKUFoPeTn+iFINVlyFzdYOqxTP1oV1Tb51xCpMtUhUoAzKdv2HuErrESmRp
         V+fg==
X-Forwarded-Encrypted: i=1; AL+hErEN+1RYOUgZeORI4IRgidX8hGQdeXtJ7TXwK7xErvb/GyWc9t3vwIaUvH6D5KrxcuTXozvJN3/8kS1a3Fz2Kg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEbyZ/EgPCHIc6h06UmtkiSD3i/idJzOFmbOabugnYraSJn/wgc
	EBDtyGdHQAtroXvi/MF9LKMpavQQ6u3bh06BkmKwYk9Zyp6YzqgZY7PnZflAYrqQKLGVNtITCA4
	y4IjcSdi5ppXv2yE8Ff6EneBB+4dES/2uN3OBFdE2wwXkpZ3EwGw4IXN/7ch/CAwS6ID5Pw==
X-Gm-Gg: AZFdTZfdYHB0BOU+ocb16Olp/0Q/QmEEAaLDrJ0Xhfr4k2pu/INn1+6ZCZErQpKOxfo
	7D4N/bqQHcmodVbJrA63CftuRSXBMNq+LNe7l2an3yQNhhd7Vh4zy9x/DtJHEOdUqjWSsjtLD3w
	fEp1Cw4yqhdDlsOSsG1kixLRHw8UYUG+Z3nJXK8wkm+4/DqlrwdgHhPG02J6uKDUdlAyTCAkIc7
	6SEOG3A7FOyzSSU8rsdY5oVAmifeF9RJxnCSND77ynSEccxZDSvhTDddbnqtTQihKa6LWPD/wiS
	46m6BK/tjIwwyog3YTtiIY32Iu7mSDVbZbE3Z/ccYmZ+TMSqNsMnXyYwInBv2eFNSCd0KNsB1DC
	ZM/FVXPrvayGR0wYjZGXa2CT0dQYpVg9DoL7EgBdPeIWq1uSlntAfyoP0naNS8XZ5KfB7DEvPbs
	zqGmA=
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr77110475ad.43.1798107338103;
        Thu, 24 Dec 2026 02:15:38 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr77110205ad.43.1798107337635;
        Thu, 24 Dec 2026 02:15:37 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:37 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] firmware: arm: scmi: smc: Use a semaphore for shmem_lock
Date: Thu, 24 Dec 2026 18:15:08 +0800
Message-ID: <20261224101510.787235-4-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX5NC9W97mDMqI
 /6fhGjbhd54Xzat9g0qTagdyQ4/dI9PDbEkpE/zwC9iTt/ZrAREb/niWX7JJda7w3IIJPDajOmz
 xMGKBfxhCMJh+1i2+0VPWRNBv5HMsyY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfXxhbz/CPAdcJ9
 z9mkg0GpZHkq4LT/MagXtVrwYsUS187lkfOMUb+4oFhjoAvvPye52Gqwkh0w+3ZFuc2T++XVYin
 xvCwMvBRSD1mcrn3lEu6HTup55ku8iJPDgdGQduQtAEMKKUPqGxomw13Eib8/jO5mga6Dla9aoP
 Fgec/ktjTeY74Latdz5dhMCxhWpLXHnbqPtgZpDG4uHLkieljDkq5rQLaPsXvVXpi5J5/kaTT6V
 1as66E3RfisOLVwIrlAOhvAwwzc+zDWq3IfmqFWhDVGbNyY/j/qC0lemB2XL+xcv6u2uiVhGWCi
 rZMPl83E9CeKX3/g8KgjKV7JON8AhvvWUK0TJV0+lM3MRlj8vkVeMXAQMY5tuGKUHs1zuZNdamJ
 m7VLwJ6/7aVVB5SG5vhNS5eNZ5Io/QdeKEJPki99KiNQfdF9w4DezCQ0Fn3JziX4jmSRYzt19st
 kflr2uZsyrhTvPevpvg==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cf0cb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=qAnhzKNIWrbGaMYBKhMA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: Wz3vh3FR_OAB8yNvItZ1vhp6PydmkbkR
X-Proofpoint-GUID: Wz3vh3FR_OAB8yNvItZ1vhp6PydmkbkR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

When the SMC transport is not built for atomic mode, shmem_lock is taken
in smc_send_message() and released in smc_mark_txdone(). SCMI Raw mode
calls .mark_txdone() from its deferred worker, scmi_xfer_raw_worker(),
so the mutex is released by a task that does not own it. On PREEMPT_RT
a second Raw message written by the same task before the worker has
released the lock then blocks on that rtmutex for good, as shown for the
mailbox transport in the first patch of this series.

The lock cannot be dropped earlier: the reply has not been read from
the shared memory when .send_message() returns. In Raw mode it is read
by that same worker when completion is signalled by the return of the
SMC/HVC call, or by the a2p interrupt handler when that optional
interrupt is used.

Fix this by using a binary semaphore for shmem_lock, as done for the
mailbox transport. The atomic mode, which uses the inflight flag, is not
affected.

Found by code inspection; not tested on SMC hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/smc.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmware/arm/scmi/transports/smc.c
index d8cc87e77738..8b9680d28de0 100644
--- a/drivers/firmware/arm/scmi/transports/smc.c
+++ b/drivers/firmware/arm/scmi/transports/smc.c
@@ -11,13 +11,13 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
-#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/limits.h>
 #include <linux/platform_device.h>
 #include <linux/processor.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -47,7 +47,10 @@
  * @shmem: Transmit/Receive shared memory area
  * @io_ops: Transport specific I/O operations
  * @shmem_lock: Lock to protect access to Tx/Rx shared memory area.
- *		Used when NOT operating in atomic mode.
+ *		Used when NOT operating in atomic mode. A semaphore rather
+ *		than a mutex: it is taken in .send_message() and released in
+ *		.mark_txdone(), which SCMI Raw mode calls from its deferred
+ *		worker, not from the task that sent the message.
  * @inflight: Atomic flag to protect access to Tx/Rx shared memory area.
  *	      Used when operating in atomic mode.
  * @func_id: smc/hvc call function id
@@ -63,7 +66,7 @@ struct scmi_smc {
 	struct scmi_shared_mem __iomem *shmem;
 	struct scmi_shmem_io_ops *io_ops;
 	/* Protect access to shmem area */
-	struct mutex shmem_lock;
+	struct semaphore shmem_lock;
 #define INFLIGHT_NONE	MSG_TOKEN_MAX
 	atomic_t inflight;
 	unsigned long func_id;
@@ -105,7 +108,7 @@ static inline void smc_channel_lock_init(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_init(&scmi_info->shmem_lock);
+		sema_init(&scmi_info->shmem_lock, 1);
 }
 
 static bool smc_xfer_inflight(struct scmi_xfer *xfer, atomic_t *inflight)
@@ -124,7 +127,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
 	else
-		mutex_lock(&scmi_info->shmem_lock);
+		down(&scmi_info->shmem_lock);
 }
 
 static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
@@ -132,7 +135,7 @@ static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_unlock(&scmi_info->shmem_lock);
+		up(&scmi_info->shmem_lock);
 }
 
 static int smc_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
-- 
2.43.0

