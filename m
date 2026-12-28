Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444302;
	b=Ae6KKq819ROHAdofV+59pLhsVgoIlicKE//+t7yykJ9niba2pFGCuAFmWIJ4WF10V80m
	 cF7bAje5qFWoIZ0ppyb1ya0Gu417FVx8z7xzLzjBA/8HTqXbkMZtzniP4hqdhTKeG/hWs
	 MZwStz8ig1z8ZmzZKmse59/nXVN3tgULaoTLbl9JuySEH8Mjji9iUnWLRQ328if8r9zlR
	 0tPHPsg53T0iZdZ4xJcnrbpvTxqX2/8JUNec7qIQFsliCN3TAxNyg+jbb7fRt3ZIm+0SR
	 Y5uEO6eXRzB9fuUj8UvLloLzqpUgR202GsMqH9Vc5iGUz0LfinzzyhVFWTQlgwBZoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
	b=hhVkaaLsnT3CbFFbN/NshTJQ6ve6NKzZB4UJMKxKfwxImWCK017xJV2Q3xVMgtsgQlxq
	 YXk2fC6/okTOebCgvbM6zpxAE71YU9ihdj48qj2hGWrXWDcS/Z77jU9/nIScnQ2eS/ocL
	 82WKWYrVFWhL9zxJttag1sJuzICL/vnywadXDx6ltA08sYXxn+pi04Y0F08MYGDi65mbb
	 x8SnzScusWdjyVmqH6R1fw9GRrV/vPhmTBgg58H9JEaKJLRBm/IEmql93sd+3yCBZpjIc
	 Q1LIlXCVis1xjXLMqMI2VQsm3sOCJdf4iwFnOPqs16Wuw4n4R8qJ8Ql5/Pl3SVtXD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkyYD4Nr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e1NHelti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AFD606A682
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AFD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkyYD4Nr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e1NHelti
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxXg3241533
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8QQkclNX1mz
	PGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=; b=bkyYD4NrQP/aXCxW2NiSXe3/bc9
	CcwfGko44AcxJoAvpbK8R+dMLI7K//V+hm1YS5Rm1Jhy8qJkc+ojOGdYdgArUHBK
	ohoQ6IkzuF67hTCaMUIDTcJMyjFjRnGFUZH+syXZXq9eI46O1vxFBZJl90n8K9rR
	gXiF2uvO70Gzd4LjKVocNXcTi+qFhAjJAauiY2dFKcH8qqsQpPEQWIurVFaRwpau
	fyCdpAJLGPGunmrVj87esIkYNZb+RqLnZPvLvJ7GcEkvd1jCGXQ+bHQKAXQDBAjv
	GqmcpVFCN/tpN7aqLP5EI4CXQx0tfmNDAQjyxirIiCTQYtD7pqtXUxRQrKg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmhts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:41 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2aaf759e8so836542b3a.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 27 Dec 2026 23:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444301; x=1799049101; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
        b=e1NHeltiHv2hwo4OiT1D0DjtYkWLVjIk7N7iGnABhD2DR0I2T1PLEL5guDEVTjUjVE
         UtmrqAZJ8F6p9s2vRwq2y+UrV/3J9aeULLzIEfOGCMTHFpv8hetEiOGRk2wFaPy/PeJ5
         dcJBi6mT+tGpI0wlW/amS7AcoV/SXLNOBSHGh7Q3KpiJye9/u0Gzc6GZ+dPsoqYMXzDk
         woash7QCsuTUFfRDKFEWjq9KT4F5uDeY08HtU0E8p3QnyITtFxjk52PyoVryAZhy1yzX
         2VlzgepgSlzEiOZPuCdfrvBq4n3CTgtHTBUW9qfivX4EQURnShC79/Hsiuvm69iPXwmQ
         b9CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444301; x=1799049101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
        b=yhe3ZLzKno3VaG+stOr+aAOJoJYqbs+lOrEI3qxKzWcnV37cKSMUCpEf31XM/mKGWf
         /S/SswS1yV9iqfSqLB3dSBhUHB78jNcnbrOZYf2bwV19u6qNgvHsoUe7jtUuWJZtzR2f
         xj/RLAM5XnlG2AUn2fTTPb/VAHGWeI7AgCrMYVRT1p7o4yqsCMUHb8Lw52LOcGFwfZSo
         fqISvPWRKp4G58lCgRubthnHn9ex8tJCXVl+QCFFPcFEXvQxuasQeohKX9HpnMYfV0Jg
         hYj6Tyb0sf1iinD2quXMwNXOIJcSy36Wdbm/UAATccTCGbIwUIOHH/WbhCoxjAwBCY7M
         TtOQ==
X-Forwarded-Encrypted: i=1; AL+hErFYa24kicg333qGJnPgCLIGgFL2otuCvg13xp7Tb0ofBF7V62Fh2RHXrbPDjlkr4owApgK5iQwheo1oIr2MVg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF8bvBb/SO3lnjaS5xhs76yuWMe8Tsfz+GlMsZ7M0QmEFpBLOSc
	cFdHYcRW63eKIkzq1TldNfILVfkqXQ80xGNduVn8QnwRGkTH0HNBdiEKpGUqJJWyp/fQQQM9T1w
	sM3Xwx8zP6AnD6FHWTTrgOiLNjcwXofx7J+0Hddwmciy9aET9I/1AjKmu8UbD7XeMZzahxA==
X-Gm-Gg: AZFdTZfGsoihC981AwkMzJ+GwVPV2woAFNJYt2xe3I9EwAXyroEAT222u11lBmWjX0x
	7MlruH1NI2LiqQElBfIvC+plUFCEuNFbLOKKCh829FTKP58LgY7sbSZqgebgm2huavJcWitS1Wg
	r8Zhypt+OzX2O2Jwd82yaxNkOv9Gbqjq6kMf63EINCj5FU3YR4nCC6B0jMGf+t8oT9537tYmThM
	xrlGA2kIjBH+HaFIZgm9m8gxC/bPJZX+wnmdqjTeztNEV/LsZ8wy/ar0tTloZDbNJ8QyknUMZb/
	Ek8c/Si/PR1S7ePsWH8H8UvhT7vIAUK9T4WYuA3FbN9GYLrkboNVjf+iHRX86Hxqw1fnxbRF36z
	0W3WAEj7BKhrqAb8y+VdnW3/DFFKMtFSjsn54+jf3A7yzf6Dt0QoQGQ8/HzJAaEp+5FHq6hE0cI
	utk+w=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr14460019a91.10.1798444300627;
        Sun, 27 Dec 2026 23:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr14460001a91.10.1798444300138;
        Sun, 27 Dec 2026 23:51:40 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:39 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 2/4] firmware: arm: scmi: mailbox: Use scmi_chan_lock for chan_lock
Date: Mon, 28 Dec 2026 15:51:14 +0800
Message-ID: <20261228075119.171128-3-xin.liu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b32150d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=qYjGkt_71eyILH-5Dk0A:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: lFXSC4jSxkWGpr1PBQ5VE0G58AlLZ5oa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX/fF0IW0kqpoY
 gBTzM4TWRvdvqm+bd5eU7csNL3Yfvyzw8u3V0xmwy2Du8/cAYFtm0uOGGDrHBdP3YHwn2cdm93o
 Gy3QF/HuklDXN8rWOCHAIu84oxcuScU=
X-Proofpoint-ORIG-GUID: lFXSC4jSxkWGpr1PBQ5VE0G58AlLZ5oa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX+HwJh3YMUs6w
 3vpgQWwFXNGpMJIL6YInGp0R0/12+bawKGLF9GS5IEM7A0484jxcdTZLEQfdFqRdkZk1FyJN08q
 KifXEN6sNUOECB8vd2GodS7RE/iEYa5Dw/wkSvlQoqibW1uDzaZdp3a0H73fwOq08uR7cFr/jkH
 RR31VSm6I7HXrMqmj4ScBWhTK9gPhkMm2HIqL+E6J1N2NFkUCI99BX2LSaclIo3rp8TgOOeZ3Vz
 K4i7Gk9bnqDa9DiLVR1PvY+3RPM+R5xeNn23b7hg6JtqcD0KU6CCu9YCLmxaGoznP5Pebo97C3u
 M0YAjk/E6iJ9pP0zowYFpq5BWTAblS1bqmlvnrfI+Co/ZTfOGhYnUSRlwfnPJ6XSn1KX/Unng77
 v8n2aWwJcPuCb1Qp5GIY6zDKgG8uje7r7FO8a5IGcqMYlkz6qDNxFmJjMUsV3PMs4zy9y3/Io6H
 IOSWH9oB2kKfgecLywA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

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

Fix this by using struct scmi_chan_lock for chan_lock: it is a binary
semaphore, which may be released from another context, when Raw mode
support is built in, and stays a mutex otherwise.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..2b83dbf58818 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -35,7 +35,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct scmi_chan_lock chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +221,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	scmi_chan_lock_init(&smbox->chan_lock);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +300,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	scmi_chan_lock(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		scmi_chan_unlock(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +320,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	scmi_chan_unlock(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0

