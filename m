Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107326;
	b=EcjmcGn21/6QEwNuuXXjBawxYGsLsdkPu9KoSSgXRHcP06F2SDcNS2CDZWSpjiVA+oVP
	 ciTwCu/RRRinP8KSTmEWDOXbD8tBH0J6V9oxTbnXW6hOLUGevs7fVdNrvFR3ALB/YhXEd
	 efp3DIwrJMJQBfypVqDGpC+/ydYdeqtb0O6mdFcG4PNX+mddSgdFFu82HRcxcnvDF0tks
	 F4awqKZ2vfz5pqDd2gOcNV6bBzEmCu2MWop5zRJ7QgNWHBsLJnlPUqrUVQE7krDDAsI+Y
	 DTIWZZ55Tn0jmiFCb5w7IQcBeoTv9d5c0MB4vJT3hWymUc/3MBANdiq2GXNEI8opVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
	b=VSI04b0cKMNda6zPYFaqlsbfYY6HFrxpxmrq6FEv/8WQNiYcAZy280bcfGZxLWmqSosG
	 HjHHxbz1fkThVpnxgFSXiYZzDEie5BUcxMKg8jpS4nTUazvu90+2uvmzmCvAA37/sfipD
	 JCEx8rikdvHhCJa8/vKE5BmK1byiOYU9G3zS8mWCJ2+W6PjH0TSNwCX1VgOAcE5Yw0fsl
	 N4df2vCgJCR2H86q0DMc+66uR0J/UhEWlevAMKGg54pUUoc74DTxBPn8tKT0qSpUOXg28
	 ++RtQ8gErhnn9jDcAS9ZQtjqqE2afx2na9/Mo/cDMJ2VDeZVEbr9pUT9BfPi75ctCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud7ZwVcF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NkxqyyK0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8740D606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8740D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud7ZwVcF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NkxqyyK0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93dmX143049
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2Z
	ffG3sCVs=; b=Ud7ZwVcFvemf5LJptqDoxJBSEszj3NU+rclrjCkt+Lv4+gFBi6A
	C4LWrGpBgMQRRjwaNhF3MkjJY8eoxHSvWYio074WEtHV2c7cJGDpUrD8MfDZnRI8
	G++ilLlNjWuU/ykVyvSNcWom0lzPQ8Lu5Nb0hKQvT5uQpsZDb4fA1XDym/zy0WjY
	cCwyWnZFmuA5LnE7ohB5eJLPWXAV0FReTRhfaIQmksLPv9LFfug8jM/vRs/leApv
	McdQeulH2yVw83IjkakmhOW2g3z+NgYNEeDbOoSpUY0/YkZgXujVzL2En9T8BAsm
	rtTatElBg9kgc9TUF0IQ43JviIVNzg/Ocaw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2jbtj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 10:15:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso24589365ad.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 02:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107323; x=1798712123; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
        b=NkxqyyK0e3CxgpvQSuIy3JZ4V/j1sloM+xgxE6sC1oUVvNh4q9VrYm0iSBzLlGbpED
         XW3WbRPf4VX2GNMzjKdXCi2vk6bhRCENI+rF3KZDD9qRcqNNKOBJ7gZzA7pK8nf8eoQv
         ClLr658HTr07+1uFFNjaFCtyzF+CR4rP6g03+50X/wAD1mR9ue45tyrXdskd+ZCLwlDE
         EpwJNOVYV4jiiJt8DnWNDTbmNJXRIzEa/mlOq1fU2rKiW6CHfb70PPQrwTgnyUL5Pktc
         60OYGOjFY810taZkil2DGqm+NZ4YReS4hsBpsxGdHScetFqD/E9zQ/A4owOoTlCHuPM0
         udrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107323; x=1798712123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
        b=z8MoKitZ1KcsawVpxU0gSpqYM7x6tDsLW+Uy6mXtGnz3OGwPXbdZgp5nWsGQNTlLt2
         IUkfxTJg6L/uZWada/sEXxoUuWOorePIoPurdlh8DNP51GPUMrTn4FszgZGqd+HIgXge
         MJkGmMoAIttwAEXL8N0ZxN4VsqhWa24URvCvsny6xLvYaQHtRA14EE8o+5wdRkv4aaD/
         AlkpFIS6HoKunZ+yEi0YpQOF1S6wqdqqktmH8EvfVqtd0+qlOADQgbWHh6BvKbVHrk4G
         g/klZ6YwWmfYymd1OZ5EjuVlm3uRsv5mP6RoIXH1bR9In4MkshYBGhmpP8swUIRP2F2j
         S+iA==
X-Forwarded-Encrypted: i=1; AL+hErGtqdrdUGPsQUUeXTWJYCxShmbpo5YoVSXc8AIrXS32WmHLvV2JcQJs9BquUkCTtFnCG1w6x7DuhaHEVfI2ew==@lists.linux.dev
X-Gm-Message-State: AB4q+uHbLLX9n7luxeqY92YqM6maaZd4GAytknMsrfDR87TLTQDixgse
	vSgAwGOmOf6PtaK6bLGP7H6PLdIWEiuCpOF6wnXi3NRaKknymV4VsWuAa03mxxleXrzk/vuHNwB
	nS1k5+ThlbLHT39w3IGP0foQpKhIQwicqV3NpRxzZ8XnM3oiDZ3RjEfmyRBhvPdmR7tJwRQ==
X-Gm-Gg: AZFdTZdal2lhaNfvoXEQF9K4pXnKmSZRymqs1xdyyKEjcdOW7JoOafB274U6zm0Rh42
	UctZ5fixE84KuVhp7JEiqZUA5z9w9/3GmqqNQtrxrDnSbDws/NdaZ+Y5IZNcBMTsTd6cREP57cV
	7533QSOwS94zPVAVTBtE4KNvsIuQlLv5lPdYd2bYaXZFfZlB/hd/pw981OAg7m/jR77nwx8d2pd
	nhv2DtPfpW3XAGyz5TmarXXd3VJGmNN86YoK562n3apI9MDDRfFWvKNZrbqW/akEY4Ek0Ala+Sn
	Mfzdm5RbHGvxukrYW0PrM/zXvBDKA3XV7KbRIepEletBc4sDM2quMJ/E1jG/jLM5OUkRPt3zUjw
	Dv/NQnITr7pY+y98CD+S4q7heXlH5sKf9NnFD3kyU4u/LTHTxlpaoJ+xgZkJr6DTifZEqrmN1SU
	im5CE=
X-Received: by 2002:a17:902:db07:b0:2f7:2f2e:4280 with SMTP id d9443c01a7336-2f7723d8ff1mr66080055ad.56.1798107323124;
        Thu, 24 Dec 2026 02:15:23 -0800 (PST)
X-Received: by 2002:a17:902:db07:b0:2f7:2f2e:4280 with SMTP id d9443c01a7336-2f7723d8ff1mr66079725ad.56.1798107322571;
        Thu, 24 Dec 2026 02:15:22 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:22 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] firmware: arm: scmi: Fix Raw mode channel lock release on PREEMPT_RT
Date: Thu, 24 Dec 2026 18:15:05 +0800
Message-ID: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX0OTl/yYmDCYU
 ub7I9HGIJhsvPHhY5pW2iTaCSQe4HbLKnZQOvvDV3jdWqk3HvVwtHCjwU1yKshaJh6FE4p2MTPl
 oYsTkmMnhlx/XxApp1WfRI80GWTe1kb+pwI10Wfg3ug5raACMT/jli3WZY+/J0tZmc64q+hkveS
 dQYE7UoxwP6AEm7Lt4PvSh5bAM5K6UsSGxRTJaiU0EPy29F3UBZtQh5S2Ks6HosYdRXDhfMo8Ll
 pPjWiHb6R6zBgzHOYaabDB9Malbb0qAIAmvl+TqAQEfRI+G3mraBpIzV5rgFFe+OGnchUVQEoaX
 mHV4L4K+FvTIFukKEJu5RCr/TYZOoKT5gsjIbE/3gM8Dw+hdmS4zLyfzznm1J3UkOyVg/6WqnHX
 +WIDjIA8KiDpQOC6Fz9V7mIf0vhAiK3+5nu6GFJbtahe1fxOGK9huSX/y0+/uRxQ9Mzua4auYOf
 74NT8laq8cL22CVwPAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX72gxvWSAbTfu
 djwHAf0oT9zluVw1L4ptbovLJeyz2pCTCSYoLaR9CjtjsxPq6msu/8Zjthrmc+RLSdoiLOH3/5R
 Lc22d7InHKYKK9qNR9LMXaiL9XWd1Lk=
X-Proofpoint-GUID: q_q9RM31-SxrE-jP93mu-WcWuxuAKOqK
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cf0bc cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=Rrgid8c2OMFFLz05GL4A:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: q_q9RM31-SxrE-jP93mu-WcWuxuAKOqK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1011 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

The mailbox, OP-TEE and (non-atomic) SMC transports all take a channel
lock in .send_message() and release it in .mark_txdone(), and all use a
mutex for it. That is fine on the regular path, where both calls are made
by the task doing the transfer. SCMI Raw mode, however, calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it.

On PREEMPT_RT this is a real hang: when one task writes two Raw messages
back to back, before the worker has released the lock taken for the
first one, the second .send_message() blocks on an rtmutex that the same
task still owns, the rtmutex code prints "rtmutex deadlock detected" and
the task never returns. On a Qualcomm Hamoa (x1e80100) board with the
mailbox transport (CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y) two BASE
PROTOCOL_VERSION commands written back to back from one task are enough:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

The subshell is left in rt_mutex_schedule with the WARN shown in patch 1.
The commands never read the replies, so after a few runs Raw mode also
logs "RAW[0] - Buffers exhausted. Dropping report."; that is expected and
unrelated.

Without PREEMPT_RT the same sequence does not hang, but the release by
the worker is still wrong, and CONFIG_DEBUG_MUTEXES reports it (also
shown in patch 1).

This series takes the smallest route: one patch per transport, replacing
the mutex with a binary semaphore, which may be released from another
context. The cost is that the lock is no longer tracked by lockdep and
gets no priority inheritance on PREEMPT_RT; on the Raw path the lock is
not released by its owner anyway, so PI could not work there. The PCC and
virtio transports hold no lock across .send_message() and .mark_txdone()
and are not affected.

This is sent as RFC because the root cause is arguably in Raw mode: its
.mark_txdone() call from another task breaks an assumption that three
transports make. An alternative would be to keep send, wait and
.mark_txdone() of a Raw transfer in the same task (for instance by moving
the send into the worker), which would leave the transports alone but
changes how Raw mode reports send errors. Feedback on which way is
preferred is welcome; I can respin either way.

Tested on a Qualcomm Hamoa IoT EVK with the mailbox transport and Raw
mode with COEX, on PREEMPT_RT unless noted:
- next-20261221 without this series: the two writes above hang at the
  first try ("rtmutex deadlock detected", trace in patch 1, untainted
  kernel);
- next-20261221 with this series: the two writes 20 times in a row
  complete, nothing left blocked, no WARN; SCMI cpufreq keeps working;
- next-20261221 without PREEMPT_RT, CONFIG_DEBUG_MUTEXES=y: without this
  series the two writes 20 times do not hang, but the first release in
  mailbox_mark_txdone() from scmi_xfer_raw_worker() triggers
  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current()); with this
  series there is no warning;
- the same three changes on a v7.0 based PREEMPT_RT kernel (before the
  arm/ directory move): without them the two writes hang on 5 out of 5
  boots, and a loop that opens, writes, reads and closes the Raw message
  file per message hits it within its first 100 messages; with them the
  two writes 20 times, the loop for 10000 and 100000 messages, and 200
  bursts of four vendor protocol messages after each of three boots
  complete, cpufreq and the downstream memlat devfreq driver keep
  working, and a 2 minute cyclictest run under CPU and GPU load that sets
  a DDR floor through Raw mode passes.

Build tested on next-20261221: arm64, W=1, mailbox, SMC with atomic mode
off, OP-TEE as a module. Not tested on OP-TEE or SMC hardware.

Xin Liu (3):
  firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
  firmware: arm: scmi: optee: Use a semaphore for the channel lock
  firmware: arm: scmi: smc: Use a semaphore for shmem_lock

 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 drivers/firmware/arm/scmi/transports/optee.c   | 16 ++++++++++------
 drivers/firmware/arm/scmi/transports/smc.c     | 15 +++++++++------
 3 files changed, 29 insertions(+), 18 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

