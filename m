Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444292;
	b=qguk6olGekDhc/RoYr1Awql3XtlfJZzNtk9QJ9WHHB1Gb1aUmxV6mUUGjIejoR6n/UmM
	 nDKXHi0UzTXk+tym/8G66iSJBYkBSuCeb15/La9NJW0YlEof9dSw/4f+SfTDMFL5dAFKt
	 03BpOtlb7XRp1sUpiWoyP1MsfqdOwmCx0iTyhV91fSwzqkayvQ00U2E1Ke/Z618cFeZcg
	 O0bcPmkH5maLUO/Du0UuoQ0mZyx564UdtQBG5eMASdslpsrb2ZJgEa/j1gSeW3oJJx2vj
	 jnPK+HSou/27oViVeAGgdNuDjUyPV+8FKcSZnEJG4TLj5KuznL92QXYW7OzDhu/NPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
	b=K3IhDEfesp7X5+hEBljxDDyyeGtbtpUg/G3V7ry3/odSvKtk+dM47ateSt5eOG4+EiyN
	 6603KYkawUARWr50nbv4ViDF/StkGnuPFR6obm7SoV1mgjbihpawA4C/1p2qlz38D8sus
	 +Be5EsMcw+6F1lC1eWRUuRdtu3W/hVUDxmjKifxCcODiZS0jEOQvnz9bEy6hY+v6Pcg3R
	 R+diXBukuGkdzFDduMJX5rOeThSKwtH0e5uI3husIc32sPEDNiSSr6X/73VY+7/ZkKwGJ
	 EyiFanvcloLTHci3NW9fLnbQk0UBSOHTqRdecMqUt6WQXdzJz6zKcMeMedUJ8xm4r5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOi+6qge;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vj1wknZ0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76308606A31F
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76308606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOi+6qge;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vj1wknZ0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pNfC2618512
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBD
	HhhRxq8U=; b=EOi+6qgehuGExjP8fUzDhx0eT+1EctzJxjs/UQHJ4D28KequdjW
	68jwIWVRXaYDyh163nL5WVoZ1ye9fCRMqOLebQ4wn0nFkyyv5qH/KVPEbb/u53ur
	MJTZ6VP61D99xLAac7G8i5PJEFdjZaoFMdveZGsSfWV6/Ut21Z1m7CkO6YzmcnHC
	xAtM58on6tlwoLpH8iCpoYCTzw5uwr+9DtwoctxI8tyj2dtappk8Jp0EOkYFApqK
	UU35tTkW3N7cyGz0ccmHD+9rEuR+IvhT95LQAyijkSzZyjfidgTddF5PUnqUvi4W
	l9v35KFnpAA0vsaWnM/t8tRsdkt7pF6Kxbg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vcpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so4603908a91.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 27 Dec 2026 23:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444291; x=1799049091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
        b=Vj1wknZ04ZMcmWDmUVA4iEicxPIHp9XgT545v9GyE5G+nAasCOQLfUSUg8f0s/L5AP
         MbPJc8If8szfld5mLOdZBnhfccjowth7EWwERu9OJg/C9uC7PUrgAJ70n3uqSjQsISbp
         65DLB0n+P1tcWrlnrhuHYF6kqH/ajXPg81UYxo+HNiwyaqYmHJesIy64QR9KTrenLG04
         dUu+hrDU6Djvs66XLNBPWd01MePhIZCRQoRPTnLLijPG81gN0Ly+eWQpVq+8a3CIIY/7
         pJSw7zJ2GIZSnGI4b6n8ngr+zPC1q4bfqHD65EWAzfVUxSo0LCLKRRwih4dEKHGdA0vI
         f4qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444291; x=1799049091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
        b=iG+8Ou+MIy3azMCKlzh8fvJ1UqXrVLZbe3KMFqzQBeSMa1pCOZTc/kk7RGZ5pJ4C1K
         pDEQOxvdzbQXCcNt102JdhO8JY3H/kVbqa4+pJLpsY+0CSLkd/1i4YHNfEf2F8t5OFn5
         1swLIQNl6zTTpYjUDMi5AZcrSSk5DDvpBv9F8DKZsGzE40v5J3aQr97IYUlRW9RujMUi
         Ew8eDHNWotMF1KJjea+yuZTr/FkWF7zEJl15hFm/wjLcFzVEgxjl/NB5VntAbic74hO9
         h3B0WJ+Hq01idM7/+vUo+u5ClwoLgF5IJ321HQQ9kQmGQZWf+LrWEJLo85qc8Ti2huNw
         INgw==
X-Forwarded-Encrypted: i=1; AL+hErEve0mPcS9knsaWBgGCwyqpZfvv+73pH/8vQJRBnmnRlza0i1wP/7Ret8kP4KK4qgSrK+WLl+0DNM9pGo/yJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEu7t2XsiJ9+IPLWBT40TOTu1BD/QNKKRpuGS7wlNk26N0gOGsX
	ywwsJfCqoF+5933A8bR0Z804h14d4LSzPZyTArAUxM+/VXN2yT+HFex3GCDOCURHcjSZaF8Fkq2
	xvNvhJWp9sFry9Nz1A61aQdbba+C9xO2/hrJE7mkiQ1Ox4BgSRb5Ko1VDJS1Etvow3QG0IibtnP
	Xzng==
X-Gm-Gg: AZFdTZfjAbKrI7vcDoDWkihqOD3DhCtVm/yO9igcouJUcrgdpxLlPuIrK1dIFprIrnU
	8PVt6MR7CbSPpN2AOP2Eibb88BMZqE++5mOeARiH/mvGpdPXUpzeT2IGr8D3kEHsRF7ZfgJAlTb
	Ek1B7SwmDUqphOS5njIFWvyO8FKWm0d0wVYL4gJEgAQbybz7Ai18SBhyGw2YV2ZHYZPnG6DJVqc
	2cHdnL0XMmHyrCDDEiJMtvnR3EqPPEJW3Znt7XeDn3M6E+2zyMRPfhrJzDyVWCPfjwPQ63tnXd4
	ODfm9GuveumerYqvneeXrge3Da5vlPo3cYPACSwJjLTsiyujjMsIVG77mypx8WVp1eDyCVoBN4o
	G2HDnPQ1yc1TgHKc3sPKfR7MR1geqbHtHXGjJ3iGrkLcq5oyJFShaEs/6kGTJdTMJpElElkmesv
	HeuHY=
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr12134128a91.30.1798444290559;
        Sun, 27 Dec 2026 23:51:30 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr12134109a91.30.1798444290030;
        Sun, 27 Dec 2026 23:51:30 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:29 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 0/4] firmware: arm: scmi: Fix Raw mode channel lock release on PREEMPT_RT
Date: Mon, 28 Dec 2026 15:51:12 +0800
Message-ID: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b321503 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=xMbRct2yWI54knKK2E8A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX65PSKL4nwkr9
 sQ6OcgEeLRX20FAXZCL3kND+xMHZbNcjwb8wnTb865TMwguMAWvNTGvOTUQBt98LEPYhIbMoq+S
 M1CMA4TDhtDxR52s6ZxQM+lZ5Do17d/8ogl+Lx4xaG8FURTtsEGY+BPjm2pEkbihX4B1/VfDhWl
 uE581Jycw/W+yZn/Z0j9ueudmISCZ4lWVnY8jelrRzED0ql4+ug5U/pVl/n2w19h7I4QPUWsTr+
 6/L8344r4yfm0GjL1uZWXaRa82rd7jsiq7mAvUBSaomvgSR5I3GOtMuU6Gwb0WQ4WEC+Yow5tpZ
 SdSJVs/P/MEVTn4xKZBCS6/v3LIMuMPX9CiKY/uZjLanCzI9EV8E0NVvgcN0182LMdA3afKVBAc
 gZrewPt93+VliP/pJdB8CjQ2N233zB0Ic30ibl6LNJMoYU+pbX130qeQ8ZEtUl0HK5F6PXF/4oV
 La6gXVy+jvbLymNnY/Q==
X-Proofpoint-GUID: B5fjHkDjaIK9-kRA1dS-GuB8t7DjNouK
X-Proofpoint-ORIG-GUID: B5fjHkDjaIK9-kRA1dS-GuB8t7DjNouK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX3fqISjXOtqg9
 fPoM51xCE29XrosG8NYzjlqeoLYH+IWYnZImOs0bv3upp67cs7QBofZEdpS8idiLKQ4F0Mhuh/N
 +8P9KQfuvBDL3caZps4hoovHopck/nk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

The mailbox, OP-TEE and (non-atomic) SMC transports take a channel lock
in .send_message() and release it in .mark_txdone(), and use a mutex
for it. SCMI Raw mode calls .mark_txdone() from its deferred worker,
scmi_xfer_raw_worker(), so the mutex is released by a task that does
not own it. On PREEMPT_RT a task writing two Raw messages back to back
then blocks for good on an rtmutex it owns itself ("rtmutex deadlock
detected"); without PREEMPT_RT, CONFIG_DEBUG_MUTEXES and lockdep warn
about it. Details and traces are in patch 2.

As suggested by Cristian, v2 keeps the mutex, with lockdep coverage and
priority inheritance on PREEMPT_RT, for kernels built without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, and uses a binary semaphore only when
Raw mode support is built in. Raw mode is meant for testing and
debugging, so on such kernels the channel lock gives up lockdep
coverage and priority inheritance, also for regular transfers when COEX
is enabled. Patch 1 adds the lock type and its helpers to common.h;
patches 2-4 convert the three transports.

Tested on a Qualcomm Hamoa IoT EVK (mailbox transport), next-20261221,
on PREEMPT_RT unless noted:
- Raw mode with COEX, without this series: two Raw writes back to back
  from one task hang at the first try;
- Raw mode with COEX, with this series: the same two writes 20 times in
  a row complete, no WARN, SCMI cpufreq keeps working;
- the same two tests without PREEMPT_RT, with PROVE_LOCKING: without
  this series, the first two writes trigger "lock held when returning
  to user space!" for smbox->chan_lock; with it, 20 runs give no
  lockdep report;
- Raw mode disabled, with this series, PROVE_LOCKING: the channel lock
  is still a mutex (the transports' instructions are identical to the
  unpatched ones), and lockdep tracks it without reports. Priority
  inheritance could not be exercised there: this platform only has the
  perf protocol, and cpufreq uses its fast channels.

Build tested on next-20261221: arm64, W=1, with and without Raw mode,
with and without PREEMPT_RT, SMC with and without atomic mode, OP-TEE
built-in and as a module. Not tested on OP-TEE or SMC hardware.

Changes in v2:
- Drop the unconditional mutex to semaphore conversion: use a semaphore
  only when CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled and keep the
  mutex otherwise (Cristian, Sashiko)
- Add struct scmi_chan_lock and helpers shared by the three transports
- Link to v1: https://lore.kernel.org/arm-scmi/20261224101510.787235-1-xin.liu@oss.qualcomm.com/

Xin Liu (4):
  firmware: arm: scmi: Add a channel lock that Raw mode can release
  firmware: arm: scmi: mailbox: Use scmi_chan_lock for chan_lock
  firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
  firmware: arm: scmi: smc: Use scmi_chan_lock for shmem_lock

 drivers/firmware/arm/scmi/common.h            | 52 +++++++++++++++++++
 .../firmware/arm/scmi/transports/mailbox.c    | 10 ++--
 drivers/firmware/arm/scmi/transports/optee.c  | 12 ++---
 drivers/firmware/arm/scmi/transports/smc.c    |  8 +--
 4 files changed, 67 insertions(+), 15 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

