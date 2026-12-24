Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110068;
	b=2TP/CGoZoIfh0XHXyoBu1yutnA0jGj6SBc1KrzOzjYwDRzW5nVpzusChAARw0t0LSFNU
	 C5T836X3Opr7uX+aKmk2ME9pSMCkPc7tygNOMrDjM5+nMAtT6ztMSBnaNVgkPmbdKNoz4
	 8kG/vZw6fdB8oZCL8Q/PaBi+ZiZpV2SmmuWyZ1IVjZPPqWvpCxsbf60sMv8AOhr46iTUY
	 sMekYjfc6ZF+I8VVDWypSPP5xe81H1vXgoqrPAd8vvXzBLG3brcHH0onaTx5wXp0X7RC0
	 eQtmFz/GijqsubGEgIBRPCW+8X2lJSIJ8iVAgEpJOyO16B2lBBK+pQc+9PkI9e1uwWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
	b=JFrZHIPDeKBmv0h3W7e2s/yPWbBNKHTDg3offhCtfz1zv0dE58JBxxZk/dbIrh2kixtv
	 MPXNAYlFdk1bDwz7mLg+31dKitwzGq73/PtrTF12tqI/T37LE3k9iXzzL2tYh9BSxaahX
	 Af7l70ohkrWuh+hh5iMF0jc3PS2QlH9MbMnDqdZD1c7gRk223Rk4ytZ3g6hX3G1aARM4w
	 +FgVuDBseagfufzkmMk/5a9a6ZQz+rKA0LacuRQXlo9jPaJcmU4E2PIxqGCE5lS9EuLfU
	 VxDwllR2Xd7QmNpXIBXJRXth3RrLVYRIlJ+keZZc3dQ6DkCN2Ejzq/NLyhvKYdctUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4R0XwJa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E46D606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 11:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E46D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4R0XwJa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOAR6WD2364888
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 11:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c9ed3SnLIZt
	Cy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=; b=BwRAWVyfp/u7tpoAWobscWOtDcv
	R40uTaIk1rEy460H8BCBSh3yIKTHgcGQijUnpcr9z6o3mIqvjC/las9vQtgxAXdi
	fp1zRZxgv6fmIt1skfoQRtQKFCz74ET68r8xJTTgawd2dcUBio+XW3TTmYSGbUBq
	veAjQg8u/6tFXXgWcTaqCI+hUWbrL4yKDD/uAf7TG5HRvw2Cs7iHpfrpq3xPg77P
	T34XXpNuOeXb4Cdjkd+e116OZgyljkJ/9d71SAFnz7JU9XyIFCIPyKs0yOXjJWVq
	DKP0/KYBiLSsRbNh7M2MdNmqRhEBsE4XS3EcIwCdB7uC714L4dSruu8iluA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndg2mj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 11:01:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7b17fa68bso9931545ad.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 03:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798110067; x=1798714867; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=P4R0XwJaVnIqQ5Nqu2JyKBFTlckHKn/za+7c8T0uJVnKi6v/oEE/6qkLk0eI7sNN21
         /O4J3esUhnODPzHb3WhRJCQyFb01aToVGeb48ldeCbTov25tcQdcs1zibKF4tznsJv1i
         tMmgq+o5y2zLYSt0KoF5K8sqeaglrpa4UAJGAW/8WHmupYdBah/cztWcPMcIpBsioaeW
         O1Y0XtwbHQi/L03AHc+z4PM9vJg6wbOti7lIFmri7X600N9cw5s6PaASDzY5QKj4XNaG
         PX7xQkrmWGiFBtwgVCchPwBtkJm/M1rAb1KTosJkac0uRuZIwSHJo3rTYwiqM5lE0Ev0
         enzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110067; x=1798714867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=m3y1zF7qcJFRUBIC7ygB1cn1n/awjSQZNuqaXxIR7zJMyDMOlUPCH1iVq+EefHgidY
         YNmhmPGwN5n8ibnO+lpRxdeJqu3VMtIuB5zjMwiEfSd72TxEQZ7+BdZY+Awlw3RogjYB
         QmPWOyHD0mbXlKsrIIGVc3R+vlgS+LEUULtw2AWizPXda9upDSqtpYKl3RdrW8YwFJuQ
         1U/v4pvyfBpFNSci6npVfDAlf75GopFymfDbb5XaLJ78EIA+i+xWZDA8ZyD98gpFJbju
         PYDxxe6z2tmX17DRVq6f6gFHfkEBx4h9J6ryF7N4zfWZsc08L0jAd4H5khluYVzVMEWJ
         YAiA==
X-Forwarded-Encrypted: i=1; AL+hErF3f7Z97l1geiWIW4/dbOQnfuG0zR/vysPhs8HhtxpecqjH3yT4QkkEu+JjsIbVqigBKCAMDpX/fBJQRFyO3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFH3sVDxoa387Dx4qQxopyz9KS/iTTK0DhYG0RiXpprIUAZ2qjF
	v62R82AoSfiUed5ObdSUhP6uwa6iWI7RTa5BpWMeaA95hz6s+YCdN3dbdSByE89JrWeJUaGtO8K
	o3T47TmwQ/VDEec8FSFUwZTtZg4qadt5u6FdzJUF+rbHd3i31qlhi+V/wAgh9HLS+RxXY0g==
X-Gm-Gg: AZFdTZdVoGbGTC/Tf2tHMoh4WMQmsaIEyF78wbgViYzLqki53EGhCTE4TlBQaLpeyIA
	2WNo11M3Pxxvt8OTxrb/DSgoPfU9W8U/CyvT3iRJFuAUnB1daujtrE0x+v9qE1Ul3NLEFfwZyK6
	KM/uSZ/mgU3h6VFDSxZmbtPStkWTHH5nS5BnFi0O8KjQB/ziVI8nVntN2oadTEkRmw2MTrMgEcT
	a13jmbL/BpPcmIf6dcOzXZ/poaQI3OdSsr4Ql/vCSlhEnypALwuxyh/XKDl4yMg70raqyFY7g29
	nqWufIMELTcoFSqqx/xUgHeespxEow2cMlr2wMSLSbl/vmVrNfVAs4+CARWAt1IbuLYVnay70MY
	d6dQFhpEfUs5/ot3q96sxdNbPaWWl0nWkW6fn3+18w0vaANuRqrV5FigSOMcAKl+Fh3yj9Ghsv5
	VcyOo=
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70239155ad.25.1798110066703;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70238815ad.25.1798110066171;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm106783915ad.70.2026.12.24.03.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:01:05 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 19:00:55 +0800
Message-ID: <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-287187@kernel.org>
References: <sashiko-outbox-287187@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX4nyDYxCJZvBD
 HzjUN+N6egCvlPipLPYpS2rki/v23usHkU+pWq4OId8AZxI9igYhfziTAgq6HjfiEjgf69WD1lN
 oz650CdzZA1yz7T3WRMO81IYZMwjURs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfXxZ/GHcPdPRfs
 TrEBYD7mFX7yfMvf+kYAudMwdmR9qJHlLCIOKC/wQub77lXDAr/W+MWtuYj/42PsvPGuvBBkoOu
 F5wgOL3SEangjSKnrITflQbobLiYY15vXehRY+CKf/unIlt38XNlpiS5mHWXaJOu2FU54+ocTNF
 +X9WXVFFuWa1ozLMfC9C19YSYykcoIB9G2aPBXsXQ8o1VYAM91gFWql8oynkx+nKcq7GTBO3dRX
 4zzjHGqNyYVn87Z3ukNMblmf1yCydbVW7VzocHefFRvnlPtIefe8UKLYlZBAlEXzqYivRHIyF/T
 LEzdmBLPwZpoX0+Yjz7e1Cv+idAE4F8Umbu0fQgaxD1dR4bhGjNvej0YyShurEwjsfpVApuN7yf
 t5Z6N+DwynhrOBqTz44Wgi/04eEkuMMJl/03rWKqgaViAMoHCZH1XZbgyz1KPD7csnYSpYPQxfG
 ApMoJlxI1t9LWzKXdPQ==
X-Proofpoint-GUID: szOCsj2NM8UacqiSAqZ8WHgbFW_A9RoB
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2cfb73 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=7gAuxjhtCFJPv6JdQp4A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: szOCsj2NM8UacqiSAqZ8WHgbFW_A9RoB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240043

On Thu, 24 Dec 2026 10:23:37 +0000, sashiko-bot@kernel.org wrote:
> Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
> and locking latency for normal SCMI mailbox users?
>
> Without priority inheritance, a normal-priority holder preempted before
> mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
> for higher-priority callers on a shared channel, such as the
> SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).
[...]
> All SCMI mailbox users pay these regressions even when
> CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
> and release chan_lock in the same context, or keeping struct mutex for
> normal transfers, would avoid this.

Agreed. The semaphore takes priority inheritance and priority-ordered
wakeup away from every regular transfer, also on kernels without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, only to accommodate Raw mode. The same
applies to the OP-TEE and SMC patches, so I will drop the per-transport
approach.

(Adding Sudeep, Cristian and arm-scmi, who were not on this reply.)

For v2 I am looking at fixing it in Raw mode instead: let
scmi_xfer_raw_worker() also do the .send_message(), so that send, wait
and .mark_txdone() of a Raw transfer all run in the worker and the
transports keep their mutex. write() would then only queue the transfer,
which matches the intent described in raw_mode.c of not leaving the
write syscall pending; today it already blocks on chan_lock (and
deadlocks on PREEMPT_RT) for mailbox, OP-TEE and SMC while a previous
Raw transfer is in flight.

The side effects I can see:
- a send failure can no longer be returned by write(); it would have
  to be reported through the errors entry or the kernel log;
- today Raw transfers are already serialized per channel on mailbox,
  OP-TEE and SMC; with a single worker they would be serialized per
  instance, and on virtio and PCC they would lose concurrent transfers;
- a pending delayed response would delay the next send, unless the
  delayed-response wait is split out of the worker.

Cristian, Sudeep: would that direction be acceptable, or would you
prefer another way to keep the lock acquire and release in one task?

Thanks,
Xin
