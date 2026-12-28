Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444314;
	b=0Y+of+wI6WayAQ8C1OTas5kw3tjXnRv4foCwHdTHX/OiZ+k0Ih2fUzfn6HpO+zu6uqB9
	 yycU1DU0dUyYzGrmBZ1CpaxJlsjpFciL3vcgMO/1h1vZbBkge8CtDwUSmiW0KA6tjreaL
	 XNWSqHoUCTlBTF0IVliJjqMinB1HSfYXdajW7SgNXgEF/Rn/5eOMQXXFprVU5XwQvsGCJ
	 HfxdNm4zoeLbiry7CIHFsJLdQXAdlqJsYCqOXP+T5YzWkh0lnLPPmPc0uMKsugxl6Hnxk
	 C+ZvWUjY8G676dabH0w45rfNT0DCkB/Xp8cdsuDFsVhrz/5YdyE39AECL1nIC+zdbjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
	b=p5smxjtLxqvqlbPlQVNKdr70AzCuJrjQLIEZ+0CncrLMbwRhdqh9HI4bBuFf7/W/X6Cy
	 882xlumqauIDHqmq95YqOf/nfYUo6kr2gz3NwboXerPhzX/m6AF3DcQZMeV0a/1XoOmII
	 +PyxO+HWsN2IiC9iiDU+J6QWNzjsdJ7fFKfFHWaJ75KsX1wG2Ki9cWJ+K9ndIuqKWZKn7
	 nJTGo1Q/R2k0yBQ0MBp4uZyvtmz1UopiQc+O2WOLua52ZdoGkxLHPAYtY+P8DnqOCcBf6
	 2F8JlncZQBiMAeXn4RAVoeQV69e2/UTgQssdZG/DyhHs969jb0RmYL+ervlioE9p5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEOpFWLY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CAF606A693
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69CAF606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEOpFWLY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7ppNU152422
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=93p+eaudFQT
	ECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=; b=X2TPgmfP1D0A8CQmhtMCl7wyyHR
	G7n703UFLOHOSs57J6/7mx3Ky/37wGIRc6OpTJA/cIP/OUlkpbVwMqoIZQfOimg2
	+Ob1qa+uf3tiXd3Iml1rPwRJc/zGYkWP9cocpCBBnvnvmJ4e6rP8UVw8b0cJ0pqo
	eNJ+2iDLHWHLvGPmvvLKE15ep/uL6px/hrJVWZszbxbq/5DQwPeKpJ7ShzWJBSEt
	7UWpv3L9BMDairWGJdaPpw+SIjF9mfvZCU9WLs2UBW/mF0Jy4TUH8dHltds9yz1R
	nFzF6LM5Bs/fQ6PKY9I72+PB3sUIVG406gtr9BDK9J/1t7Ik6UtwWMD6IXw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ymeg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:51 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so5646049a91.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 27 Dec 2026 23:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444296; x=1799049096; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=iEOpFWLYA16ME81R1l9eKezzJOfrx7NB6r1DMhQ0fiViqZpfV3VLdL2qv/tWGOtOmA
         aatANwyjFpbEf2ybbSWz6RVbTsS6zQ9Ua6OgD3yMSGbpJawtHMzWLK7zoeBr27aWSsjL
         g3IXPbaVG8WWzk/j7BrD94fd4Hsx93zrZ3JM9X2SgdodSqElrJeiB+ZcfNFhhhZ80Hz2
         9DEkgU4ofTck5U8t4nofpehslz+LwdQbzbKW0AYTXPq54au+/XzCpcUsvsuXUP+ydwtc
         Gf4IzmKu9qO4vqV/JgoWeV/r57D/XDBDApDV9+fcQCUxgqwISZS4kuDJ1FLRw4v6WReI
         uzUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444296; x=1799049096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=mVio4b+dkRfiU1iS+c3gDJUdFuAHn/5GaeWmq9k6w1L+NAwKpjByas7nx+mDML13PJ
         bT5wOc0egVq+xuqgDcMMK2mSDAnQ3Sy2ei3pFtJi5dFAFvPTBnY6fHK89g34gdCNWYrs
         Y2PphH4mkvCwe8CqWnWwmY6E+s9hXB0ujLPZZaH5GVA6GTQj4cQ5UeEg+5T58/gZ0Tbw
         tLPDo9JYYtzY9QzsQu1GCbmM7jVBQGUos5glm0HeLLQOAbftE6/k2EC2A+/lvgCUWkFw
         jmjfuAAdKMS1SS86y+iEZM+eO99d9cZ2DSaQ1h4jjbmB8o6xJC3HtJyggo6g9AlB2zKd
         IyJA==
X-Forwarded-Encrypted: i=1; AL+hErFQWqDNRx+NzQqAT3iX0LBQEVuHJUXEmd13FTnYbxRzr2LBhqOIfsSj69wfG9LdsdllTd+GHB9gqMg3Tu4WxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8Fjhz1gw5HRfjYNNQy/GxmO6GWID6EWzfoTbuBZsWHNdDBIg8
	/0HYj5oPmeD5gTALYdA1HmUpiBl02yzJl/fJ72lLehljJyWhxcauI1MNZ+3XJOiM1a5lV6DEwvv
	4qwm3H+6GuEN9g0iEdwq8VBxB2AE6X/lkgA/tSp9UCGWHDH1VJwrOCfHXek/R4e/he1PWnA==
X-Gm-Gg: AZFdTZc1qDQaiw1ZAOt5vyJMXUPkGjNGHcU9M/SwaqzCK+NgihNiA55Td92OCA+1hP9
	8FZKK0BH+NzGGAhTB5t1/+0+oOQ9ptqUtn0dGZGEmYO8efOxA5wtCS8vfEjl0XDTbnHMqheltv6
	22RMMr4ux6jTX7Pv0sFH5jHa2KTLm5qrbW/55RuJhcjWaJnRjOHbK0Rl+UpKCLZtSC/SZVrLRCl
	v5daRSCxpM+ZRW3Ucj+JE12+jEbLtwwFSy+jBgYUDcl6uHjBn18aFSjr0KUM1QzUvLLwpxV8jzf
	bcMrfvwU9g3cgtvjfzw0RMVOEULGDnoeL+W4k3Yx6CkN/68chiAkTjlIz6HAgTmc7JaWaixBUxt
	qATfZMuoZTp4wNrbiNLG66STbrzkOc9J+/BFlUcSO153Oy+lIpNKw4QfZviSNZvvruV25XZSCIO
	m7JEI=
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201203a91.38.1798444295567;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201187a91.38.1798444295072;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:34 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 1/4] firmware: arm: scmi: Add a channel lock that Raw mode can release
Date: Mon, 28 Dec 2026 15:51:13 +0800
Message-ID: <20261228075119.171128-2-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX3Hnb8b54Gagq
 mvrjz2JpReh/CGXEq8+yPdoDFabd0KDYe2t7/fmbsWu6/xG4D6w51dVMVxtTwsOR+8o+JFeK9f3
 XGHqQdDo4A5KPoYx1S1u1zxWJWitNFs=
X-Proofpoint-ORIG-GUID: 8-cyyz9MD6nTcR2rqxJEsAQwmzTQteJ6
X-Proofpoint-GUID: 8-cyyz9MD6nTcR2rqxJEsAQwmzTQteJ6
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b321518 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=b3IeZw3AGro1JLqqQAgA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX/NnqLHnxenkW
 lfPQFmWOTI2CRZgpkO7gdBpE9+f4jxiu7QVaulOSLeWr4iYVHQlXbYAwtg2Q/Dv1AlvXSZKgXU9
 4jZdQbbRjkWfQgV75pjGBGaZIiRE60tySNDinAZRDwe/6g4M42KyfoP9mJFU3aEw4WH8PzyVm/i
 1b+XMwUt/l0OxtHPIbnlnN+SNbx45N9/1L23d2janGy+dlg1SdI1E3ImZ46QlbmwUE7sP2B0gFU
 r2xOUWFrlVCdvA4wiryHGyykL/EWDMbshKzlfUwL0kZeIKRZrAI5N2kL+eZ3z4TDhRruQd6O4c3
 bzKeUcFHEkG58Lb1SsVzTjJIC1FylzZTSIfWO3VMRguR/JvE/QoxOJC6ln51RT7P5Coa+S+tUDc
 6Osa+pa15oxAVmvMIO46u1Iye7JkgwneNss2ThmkZvORYkgnIF5r0v6B+L6jbDVjRN0qR0KIjM5
 BaP4AwJ+YJmVjDRYzyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

The mailbox, OP-TEE and SMC (non-atomic) transports take a mutex in
.send_message() and release it in .mark_txdone(). SCMI Raw mode calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it: on PREEMPT_RT this
can leave the writing task blocked for good on an rtmutex it owns
itself, and CONFIG_DEBUG_MUTEXES warns about it otherwise.

Add struct scmi_chan_lock and its helpers for those transports. When
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled the lock is a binary
semaphore, which may be released from another context; otherwise it
stays a mutex, so production kernels keep lockdep coverage and priority
inheritance on PREEMPT_RT for regular transfers.

Raw mode is meant for testing and debugging only, so kernels built with
it give up lockdep coverage and priority inheritance on these channel
locks, also for regular transfers when
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX is set.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/common.h | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/firmware/arm/scmi/common.h b/drivers/firmware/arm/scmi/common.h
index cdd6f887fae7..f6a9cfb54576 100644
--- a/drivers/firmware/arm/scmi/common.h
+++ b/drivers/firmware/arm/scmi/common.h
@@ -18,9 +18,11 @@
 #include <linux/hashtable.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/refcount.h>
 #include <linux/scmi_protocol.h>
+#include <linux/semaphore.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,56 @@ static inline void scmi_xfer_async_response_disarm(struct scmi_xfer *xfer)
 	scmi_xfer_async_response_arm(xfer, NULL);
 }
 
+/**
+ * struct scmi_chan_lock - Lock held by a transport across a whole transfer
+ *
+ * Some transports take a channel lock in .send_message() and release it in
+ * .mark_txdone(). On the regular transfer path both calls are made by the
+ * task doing the transfer, so a mutex is used, keeping lockdep coverage and
+ * priority inheritance on PREEMPT_RT.
+ *
+ * SCMI Raw mode instead calls .mark_txdone() from its deferred worker, so the
+ * lock is released by a task other than the one that took it, which a mutex
+ * does not allow. When Raw mode support is built in, a binary semaphore is
+ * used instead; Raw mode is only meant for testing and debugging.
+ *
+ * @sem: Binary semaphore, used when Raw mode support is built in
+ * @mutex: Mutex, used otherwise
+ */
+struct scmi_chan_lock {
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+	struct semaphore sem;
+#else
+	struct mutex mutex;
+#endif
+};
+
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+#define scmi_chan_lock_init(__l)	sema_init(&(__l)->sem, 1)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	down(&l->sem);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	up(&l->sem);
+}
+#else
+#define scmi_chan_lock_init(__l)	mutex_init(&(__l)->mutex)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	mutex_lock(&l->mutex);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	mutex_unlock(&l->mutex);
+}
+#endif
+
 void scmi_xfer_raw_put(const struct scmi_handle *handle,
 		       struct scmi_xfer *xfer);
 struct scmi_xfer *scmi_xfer_raw_get(const struct scmi_handle *handle);
-- 
2.43.0

