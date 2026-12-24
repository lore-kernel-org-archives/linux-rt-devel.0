Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107331;
	b=SmwF6PhvXpXY6qGnUi3JazPJGBgOkRBKDLi6MuQYMF/sFrWSwaihnNcQA6o8/DPhvWPE
	 ZJpenoliKAlCa4hZCIsUE/5RDd9OB06Rj9QA3Dto2H7Ea8D07IpgsL9cywC5xHTyNcpvT
	 3GWgdFsHEgwIgGe/o2GHr0S+tHxN5yabTfZa0OIqZrnYpWguMdAafpIX7n8yZMT+Gi9fB
	 x+Qabn6ipAKhUr0fWAOACpYTnZJGgomXFxMFRh/s7f42uxYyYKT6U1NHQ+3pctIh7bUEQ
	 oWrpntjbfofAnNYF+5p+tY0JIA5DD7AjP/Ne2I2ocTP8VASf+P5CLR0nElj68mljfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
	b=c9c+tMhw614DL/JQr1ix4esG708UGMl5FnnyyKM1LuxfoucRWYKpKCz148VufwhjjZza
	 D/YgcuPb63OJ1MfWau0j2ABNizP+gGbSuUj+ByyvOx0pb0zjkaqDfAvuFHKIW+bCOKN3N
	 mCdCnWHZjDAfapE6mEZJ2IyX7FOg/AA8nDtl5ZDMh9nk6LTxAjQyccmkIUoqG6M52UxBI
	 HXOK1rFLgARN/UxpnV9BawPy9m1kG3Xh3wRLHLquQ1qr2h+SiZU/qFByVB4+ctg4QdeEq
	 0c3OWxp/OPkqgXcdWI2w5J+dUEcmmWN3tNcS0OA8GS+5z+uxdvV+Umn3HTy1JhYrrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZVKfrYyF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4211A606A31F
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4211A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZVKfrYyF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93gqe2756246
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Rkixsbh4Aqc
	fmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=; b=DlvA0cWY8eI+TvKDcbFuJFHUcWl
	YesDJAuubIx6cM47p8yfMuNKiPdkNFWj/Fmcw1DNxWOMGtLVA5OYiJQz4PjpfaOw
	Rii+rgtaALOVTJZvsstmZFgbJSs26CXf6imqp5nJB5rksPqO+F+Gs1dqqKrI85cA
	6J4QnzKGTDyiuSgaFRi/u4ifWLVw3oQNCju8FJSaxYaWa8SFZBBSLf7slif9hUYL
	i/iTApt+gPgt2rSSUptBGz/+qoWXETIyzL8M/MweNE1mvzfFce8wdvtLsaZjljGz
	20DkmDwDsbMsLr5H5952YUxb9JG4ddGHT/UZ2BFl1Avvk5IwCuAr5VWqW7A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw723f1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso2774389a91.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 02:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107328; x=1798712128; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=ZVKfrYyFETfVfgzf/4+ieQf8DWUwE35r0YO0gP5OH5eMdVlrIttQW8g0n8SgYgwaYA
         wybL0+302m1hPupAa5wf7S1fBMxMyf+Y9ubiQ67f7GezSxKLETs5pjaQNc6kzzwMOs1k
         P4mcy8xHCiMARDZnSiS1LCNz795WpWlwv6lN5Kq40WSvu6dPYlVB5bcugIrAkkWzEUH4
         VFcuA4AP0sUaVkudYrTrZdx5q46lhxaoshH+oW+7zLxDi3jPwOyH/1nH2KT08dbyA2rF
         z0xzufLMUUd05C/GCaKpzl03t69VKzYKMmlJmzpX/BXbpYIKD60LrI8opKvve6PdWxKH
         PyAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107328; x=1798712128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=PIsikg7azQmaEdedQZygA/nLjutx1GBPmwygwVYZisNm+lzBQJM/6AkvcclXUNbdMP
         PgUM5BjW6+Z4da8WT8GRiImscypiAt+ABImjkNiIhk/wc/hvJ3YLUsLxfHjeyQtX3Vus
         Bh1HQ1dM2N/nnbgcJtIWJN8shMI3pB7K2AKHK6VrBAy4gXL3FvECFa1WEajE8pb6KCKp
         7xPCh7VC07mxHBy6nIaD+ofsqh+rgBh62xLSOfGgq3Bu+cgPDW0flWoYtMV94OFBb8en
         /+QYYmXsMLgPMDwwn4NA7in3FTmur44js1fiMZnXNwVTPlUSRA5oGGYaO2jSPgRFAGld
         ztbw==
X-Forwarded-Encrypted: i=1; AL+hErEfOZoIgEFmU8zXSthDi6YSX+4sirQIdnQl6Ze99BkpBEnIf75/nhGuaMrmUBPe0wG/hL8EiYF7dUuwRABxZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3kAkdkgS1rORBTuOuUVe0qcfAMYMLuGHXeJFTVjl/Q3DCEhxH
	JbcPrcCJsRCDCZ6MLdP6kNAoqr9QWW7QKaj4kD/gbntGQoAoMJI1OSE41pifb91icjNHUwP7ovy
	1JFRIR98QXOwO+88gs0cnhigR70c5D8Y+4nBVh1tq/mYzpSL882TMnQe1/AIhaDOmMDlfRw==
X-Gm-Gg: AZFdTZcz0COm6jpMxWp+NKCNdMuB0sHt67fPw3K6gM4xD1xMM0F0hCJRBqd2UeT/Xgh
	p0kDslJDMJxQ40JKhB4R2jwBRS9vmh9NkD5YgmnXATt5m6W16i1c/IhLFVc4e3BeskatAM3KHY0
	PAUnsW7uRhhQ5uM0+Y/ncGzrK5xLKmzCYQzxBQ9XD8/mASCuQBi40PifqsgnDB0IOftr0rP0l/w
	i3Ms2taQTK3JzlMKf4zargmPclLnQKAX898xeSyl7L96Sjd3JyrU0ZaByL1TiQhzmNVUz1NXQOP
	d1L3xunWTpS4wYwG+tiQW5vUsit+m/xQ1svJxVvv7dXCezkXJbRMhbH/J0BNz1TWt+zjIMj3ctF
	WjZdFqGAvGOa4RlDVugm015IIRXf00ph59Yjnt3OxC93s78yLBTI13IsDCK2xgLO5bVkd8FXYE0
	281o8=
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73432305ad.34.1798107328108;
        Thu, 24 Dec 2026 02:15:28 -0800 (PST)
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73431995ad.34.1798107327606;
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 18:15:06 +0800
Message-ID: <20261224101510.787235-2-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-GUID: fpoKntQOUIl5xFF7cJ0gbHCfHzzBmMEp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX0quhDBVCvJxv
 nO4OTi9LiUIhFWHkhCbxBW9QSJEYSAJmEYgDzmwlBHj7BXSsLZlglbxbRchjchIUCuMoLJe2Wm2
 sbi5NdPRiDBr3qUACw5EZmYXqPtjuhY0XoiPoPnT0sfPgfchcs1NzOsgTvMLx5RIFa7jn1wPrbx
 BmWgKmhUhaK4xVB2W/zyKGt0g9bbcVnDr5KFRq+NK2AB/GLmn5+x4iGK2JjMNP8h+q7rJu2CB5n
 aSp/Fh5BlGp6NNIv4MAt+Wb2gfNcD16De3yA/dM5eEn/iIQr/ZjWiAgzf7/v1ejyVU8Rzct30tO
 XUkzXbp1wWnPUy5/J16YtS+CRbH+D3ccpVCllJMCdBall+or7U7uLKOiZURFXmtSi6lc/N1Q+ns
 bGvEw0+N6Fr/S7SQfuZ8Wx+Hu4xhVv4SnBYMi0z+lMZx4ovXNcUg6wTvI+M3lTQaiOsKoEz0DXS
 WN8dL748JUDVOO14+2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX5Fj+SKmmkjFP
 bLQDE2qJWlRvgt4kY9LCmcDoMW+tVb1oryaFFuAdfyFed7lL5r2r3Rt3eS58umCA6U1KESXUpOo
 ZaEG98wJ9yjEWCnR32UQrKpT7iFMJRs=
X-Proofpoint-ORIG-GUID: fpoKntQOUIl5xFF7cJ0gbHCfHzzBmMEp
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cf0c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=GsLh-GQzOUoLrTaVa2AA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

chan_lock is taken in mailbox_send_message() and released in
mailbox_mark_txdone(). On the regular transfer path both run in the
same task, but SCMI Raw mode calls .mark_txdone() from its deferred
worker, scmi_xfer_raw_worker(), so the mutex is released by a task that
does not own it.

On PREEMPT_RT, where the mutex is an rtmutex, a task that writes two Raw
messages back to back, before the worker has released the lock taken
for the first one, then blocks on a lock it owns itself. On a Qualcomm
Hamoa IoT EVK with CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y, two BASE
PROTOCOL_VERSION commands written from one shell:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

trigger:

  WARNING: kernel/locking/rtmutex.c:1698 at __rt_mutex_slowlock_locked.constprop.0+0x158/0x188, CPU#2: sh/1003
  rtmutex deadlock detected
  CPU: 2 UID: 0 PID: 1003 Comm: sh Not tainted 7.4.0-next-20261221 #1 PREEMPT_{RT,(full)}
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Call trace:
    __rt_mutex_slowlock_locked.constprop.0+0x158/0x188 (P)
    rt_mutex_slowlock.constprop.0+0x60/0xe8
    mutex_lock+0x58/0x64
    mailbox_send_message+0x2c/0x7c
    scmi_dbg_raw_mode_common_write.isra.0+0x2cc/0x4c0
    scmi_dbg_raw_mode_message_write+0x20/0x2c
    full_proxy_write+0x70/0xac
    vfs_write+0xd4/0x43c

and the writer never returns.

Without PREEMPT_RT the same sequence does not hang, as the second
mutex_lock() just waits for the worker, but the release is still done
by a task that does not own the mutex. With CONFIG_DEBUG_MUTEXES=y:

  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current())
  WARNING: kernel/locking/mutex.c:1009 at __mutex_unlock_slowpath.isra.0+0x240/0x404, CPU#9: kworker/u55:0/148
  CPU: 9 UID: 0 PID: 148 Comm: kworker/u55:0 Not tainted 7.4.0-next-20261221 #2 PREEMPT(full)
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Workqueue: scmi-raw-wait-wq-0 scmi_xfer_raw_worker
  Call trace:
    __mutex_unlock_slowpath.isra.0+0x240/0x404 (P)
    mutex_unlock+0x54/0x60
    mailbox_mark_txdone+0x28/0x38
    scmi_xfer_raw_worker+0x9c/0x234
    process_one_work+0x18c/0x2ec

Fix this by using a binary semaphore for chan_lock: it serializes the
channel in the same way and may be released from another context.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..6f0f008930fb 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -12,6 +12,7 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -25,7 +26,10 @@
  * @chan_platform_receiver: Optional Platform Receiver mailbox unidirectional channel
  * @cinfo: SCMI channel info
  * @shmem: Transmit/Receive shared memory area
- * @chan_lock: Lock that prevents multiple xfers from being queued
+ * @chan_lock: Lock that prevents multiple xfers from being queued. A semaphore
+ *	       rather than a mutex: it is taken in .send_message() and released in
+ *	       .mark_txdone(), which SCMI Raw mode calls from its deferred worker,
+ *	       not from the task that sent the message.
  * @io_ops: Transport specific I/O operations
  */
 struct scmi_mailbox {
@@ -35,7 +39,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct semaphore chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +225,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	sema_init(&smbox->chan_lock, 1);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +304,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	down(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		up(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +324,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	up(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0

