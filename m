Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089308;
	b=jI+gT4nxkA3NA1SA82xgC4SW8yIQxOqeOICvqUlkuj5RsEF8yA/019Nfrrv9DZhj6UgZ
	 bf/teb+k4dQHJRJkU4ODpzPHVKfOXm5SgnbRhhASa24bxBR31xQV4qlT0JxMa0McLKRk9
	 I4RVOSfyQ+Xtr3YsDr0GsT+0zga8Dqhmai08cRQxDymZUECLv4U2V4D3l5rlzD3Fg2bIS
	 T3CsIvYyXzBsKho6vOcCF1t3ZOA+mIb90s4XbSplpp/7/62xo+5pSh/FX5mK8NlnoyX5/
	 G0Dj0YhMmLE3GhLWm4duRFpvYO9GHhq8aZG+vd6ZNRE6fApyzcDfPef91xhULxqFsNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
	b=tKzzwX+o3fM/mSsccASrAUcB2lmYe0GwLs+JALg5F/44qgKGHRFOCRDHc6Ed1Go90b9E
	 cwPGm7puEARtUfPJS/cwTH9HBtSC7hEUCS/FR/hgo7hBCR0fCtGwAwZGXVxgFFgQy8oqY
	 a60xT8VajyvosMqh3gVd//k0s2TGYhAvYXOpIgUkWUVaxzWqJhGkZaeRY3RyuWoLhleDa
	 GXQWGjTodxLn7brN4/XjK8ZKICXplfmW/yFwrpaFRjC+CVe6u9g9vq+/kv58UhAugUNeU
	 76SvKsUj3/OGqEolezR29EMUyIYQcNOzeVkh+2IMVYg6xFCTqjavfr2kSmwg6y4cYwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UEOlHzYd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKmkh4T9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240C4606A325
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240C4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UEOlHzYd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKmkh4T9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58cMi191005
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 15:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=; b=UEOlHzYdTaLHv/ZM
	cUdH7lJA/o3FOPCZHYLpZrTbRP69gRPOR3xwXIVuZs2nGBojGjuyTNuMatWzxIlV
	3yfaDjBSr3JqUeolk+YOlwI/Dw/H59l4SkAIamGrwA9TDWcwPaKVLM2Le1s5tHB8
	TENRsSYPCHsJKpadTby9fd1AKz8KPLYbYTt79xtEWd/kQ+dCAbz3Hp6zuLqsPy6T
	/S/r5yGvGHEPy8Sz12+w2ToYyC1vK0/WM6UTVUwT8iyTEceSIO3jDWWx/KVX5e/8
	YSGLENedF4M8OgkA0ZN9n4GDh9zdO3t+dClRkqT+2foSrI7c66baZjym0GoNcuCs
	gF9K9A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrgy9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 15:28:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so218079185a.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 07:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089306; cv=none;
        d=google.com; s=arc-20260327;
        b=FdM14YseVk0jQsdCXU2TPxSpIVXPNu/YQcag7UaSImo74QhO9/7OJdX40oQGM//xna
         HAGU4GFfF+50KtnrXsTYUwAGCvGiklsvY6PXaOLp7QDslJlWmP+I6WOaB1bqyZzepaHC
         vAKE1joLM6O294qSr6Cv8jxRcUdBonvEWs0O7ULVroIqPawEotxLVcPLyKT0hkwQ7nUl
         aKJVfvYwMEpvfp2OsR+Z+uo0dPx+fMIOdYBIu1L4LSQpJmOiCKUjtnvifN9psH4rmuD+
         VjoUEjfojsWcCFOVnjJd9z31XgZQQ87hWc9wWFxN54qRlsyfNO8uFXBaioRhsPJco2DG
         WysA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
        fh=yP5hxjIp/SzmQOstItMi/899NDOFpjEfcMsFo0VMsD4=;
        b=KsmkberXern/xp9JcpAD0TymOdLHgI9+0JGV/p2Fn8DkVXgw1Ro8CFFGqT6CRYjmR1
         NBkYquNAxdVcgFn6BEd/zMXrveZ/kK6VWOOAKdHVR7FTrwroSrG9KoMatsANtk4/ToEp
         aKdwfrO1XBlLDhc9JD9dCwItQ3FsmXrL9VGFIg7iYkl+XCt74npL8dqX5+Q0d866c+7x
         G1YuGUIKjVeWxN4ITy08nmAHUjsJ/KjUKmSW+VDY0mNw1n2RhO6+b+PxEXQpTkv137rX
         n+75NZqrxKrev766Xcyy40M1q/i2YoPVkwzNyRlKp6x5LSJSUZzrFu0ewt3YqWi51Erp
         ZqMg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797089306; x=1797694106; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
        b=RKmkh4T9yAbWxg8HMjU3TPcVFNKZmug6spCpKepKfMu3h6NqYjxUb6CXiy/nkFQ8K3
         /w2gFypxS4G4vChU1U+TNmXfncK3Y/zGHTW9FgMSG7+nRfX+m9MjeXcWYg3b4mRXJZEA
         xHE1k5jrztAJ2Q4lZABHJ5MorfZWBy+mHne9iNIuRycXsjh4LxUNBSBIR+hWAWwEfSlL
         iAc+KR14sMidxQGNPg0gZxqGCJ642AtwKplKr6ebY8XhJBUe/Mh82Oc7YZUSLKEuXyQz
         PdbYnPbSzdklmlQPchxgRjmAdsWc1IzuwRHM8JX/lWmteO0skWJbsrmHTJz2rMxeWMS3
         MPHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089306; x=1797694106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
        b=LbCw+b1IqZ+3sNhV+q2NjxohkmLh5C+SvJpz2aauMyR3SjZralNJkOSl2NZKDu3kKR
         5Enn0lvHFJs3YU8+66A6lLRAB3hRi7rF56cVuPmBy8tdLgchTJLSQArgTbH8U2Fnp8IG
         mAz/TEnq1bRF0cCRSRs6ymPNAs77zqWXpJMxbQTUf0AXnkPBw3AmF9NuUUGOgloZRLX0
         0uFEGERk+wmk3oh48rtrOTygjHk/050suJmV1XFIxqkL2LNdRSDWmmhfoEq3g3WsfNao
         dwX2v6PCLEdGlo8+gukHExnUfFn0jbDJbSjOfoEtxlggkBCmQMIs/dMfiJTzmMx0luBy
         YJWw==
X-Forwarded-Encrypted: i=1; AL+hErGffxiAwFKAfJehQDU8yEflOq0AXyGiC3GQW4vHnxWaLE7EaTkcHCn1di6kga0FzJ1DtYIBqMcvJmhjjMOGww==@lists.linux.dev
X-Gm-Message-State: APuU4Z8k8pJ0sebUr7oD+Q3McdnLY6hZaflBHSgOYVoGK7vUzOnoEyPI
	Zwo5DzcV0RbUkrl7VIcmNs8wQqc2rBgTwwfWEpEZankPEIb4H60fqtgIOA07pk5+g/p4wXJjMLw
	AQnydG//Rp+wsu/1vJABwbw4YZhQfw9rxl5xtxWteRHftzfh6NPUXQgg5Nqftyu24T2CfYtG5e1
	7JbaUGmSrKpsBfhEg+POgdzQPX5lLlDOc+EypIz1oH7izm
X-Gm-Gg: AZFdTZexCtCu7KWEXAnhNV/nbRqza+ljWVEUnueFNdAa+52nJIOgDZq7IXU1cmOK+GD
	Of28SrvhSk3GBg8tENqZtAPxrvQcSelOfU9Of9jC4wPQGQKJz+p3er63kAtmydqcVuJxUBkpFvS
	6X9hrx4qbOUuVdzPESUUZdMA+MnDqjEREdC0gMDBAC5Rjjzbh0opyczxgCrANoVnxLLr/LwdJ0L
	Vf6GXUfrO0bH149FwOaPNv8bIGg/oPOP5kYUL/M2ZMx0asLjLReD3w2IfulfDPX0Lz2yHZskc6Z
	cbUhWdpuKkmHTRXgKcszKrCO6t9Gid/eDZ3C/Ws=
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr427442685a.5.1797089306187;
        Sat, 12 Dec 2026 07:28:26 -0800 (PST)
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id
 af79cd13be357-94af86ad47amr427438585a.5.1797089305778; Sat, 12 Dec 2026
 07:28:25 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 16:28:14 +0100
X-Gm-Features: Aa3M54pgYz-K5_u3w0ezN-NbV9psae66a5oshfY1q_PsX3pVCkXUrcNER51eKwc
Message-ID: <CAFEp6-0joH1Sx61Yu3fuZRGXaf0NMmvFzBDbgVkicJLt2cH9VA@mail.gmail.com>
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        M Chetan Kumar <m.chetan.kumar@intel.com>, netdev@vger.kernel.org,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev,
        baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfX/fUvwzl8LRJ5
 1hoHVBpTnQDZ/rI9UwSuI/7ajgoHPOkzZOO3qCaTi5Z2R/7HGuKJKpMD/2CX21mJyWTa8eC8EMV
 XJMRUjJiucNTQmUhnNChld7Rx5fOob8QMHTiJBIG4HSPqWE/4s2J9c+Y4l6qfpWw5JseunDo82u
 DWzfr4rm3UQJah2ey0Cdf5hyKpDXIYa2IhNAMrYOB5tgvxQbcl6+qtDgl51/AlJ1tMS8Oy7KeJx
 7FtBex8EXkz2ew+EB7RH5oG82rFi4Iy1YvvK6ARaSCbWYScSbmn1ujK40Zp2Kd7PNA38sPpdBpj
 h/o0U5pg7+oWIATafDY8m4FEDHVeLP9KpmQ6Bq5WMGHK4MYN9imxXYlCip64J+s2xEuXH+JjJuu
 ex/yajhH5FY+etGuGm3mrZ5WBrjCpTOqMZDQDkWDrbKxTvu8atYpp0q289X1Bqq8rsyGAqxn0XE
 hfitfXf9H1HijM+NopQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d681a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=IH-Ra-Sn6dRAjHPFhk8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 1M4ahR9ePp3c-IdsrpPCYp4-i9DNCdHF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfX5DayohOG+hAp
 0u/zBaih6mOw0nN7J+giXox+WN2kH7ROc4CwvWm6US0SzXARbLlpyRelBpB1SR495DSBmF4My2B
 el9vFA04FCFezhhN+VcN+iDM/5agnow=
X-Proofpoint-ORIG-GUID: 1M4ahR9ePp3c-IdsrpPCYp4-i9DNCdHF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120061

Hello,

On Sat, Dec 12, 2026 at 11:15=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> Five hrtimer callbacks post work to the IOSM task queue:
>
>   ipc_imem_startup_timer_cb()
>   ipc_imem_td_update_timer_cb()
>   ipc_imem_fast_update_timer_cb()
>   ipc_imem_td_alloc_timer_cb()
>   ipc_imem_adb_timer_cb()
>
> hrtimer callbacks run in hardirq context on PREEMPT_RT.

That statement is already incorrect according to the documentation:
https://docs.kernel.org/core-api/real-time/differences.html#timers

What is the problem/issue you're trying to solve? Have you read the code?

Regards,
Loic


> They call
> ipc_task_queue_send_task() with wait=3Dfalse, which reaches
> ipc_task_queue_add_task() and takes q_lock with
> spin_lock_irqsave().  q_lock is a plain spinlock_t, which is a sleeping
> lock on PREEMPT_RT.
>
> Use a raw spinlock.  The critical section only updates the queue index
> and element and is short.  The hrtimer callers use asynchronous posts,
> so none of the reported paths waits for completion inside the timer
> callback.  Existing synchronous callers remain in sleepable contexts.
>
> Fixes: 3b575260cb86 ("net: iosm: bottom half")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
>  drivers/net/wwan/iosm/iosm_ipc_task_queue.c | 6 +++---
>  drivers/net/wwan/iosm/iosm_ipc_task_queue.h | 2 +-
>  2 files changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/ww=
an/iosm/iosm_ipc_task_queue.c
> index 069075481825..70f12252160c 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> +++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> @@ -92,7 +92,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>         /* tasklet send may be called from both interrupt or thread
>          * context, therefore protect queue operation by spinlock
>          */
> -       spin_lock_irqsave(&ipc_task->q_lock, flags);
> +       raw_spin_lock_irqsave(&ipc_task->q_lock, flags);
>
>         pos =3D ipc_task->q_wpos;
>         nextpos =3D (pos + 1) % IPC_THREAD_QUEUE_SIZE;
> @@ -121,7 +121,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>                 result =3D 0;
>         }
>
> -       spin_unlock_irqrestore(&ipc_task->q_lock, flags);
> +       raw_spin_unlock_irqrestore(&ipc_task->q_lock, flags);
>
>         if (result =3D=3D 0) {
>                 tasklet_schedule(ipc_tasklet);
> @@ -180,7 +180,7 @@ int ipc_task_init(struct ipc_task *ipc_task)
>         /* Initialize the spinlock needed to protect the message queue of=
 the
>          * ipc_task
>          */
> -       spin_lock_init(&ipc_queue->q_lock);
> +       raw_spin_lock_init(&ipc_queue->q_lock);
>
>         tasklet_init(ipc_task->ipc_tasklet, ipc_task_queue_handler,
>                      (unsigned long)ipc_queue);
> diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h b/drivers/net/ww=
an/iosm/iosm_ipc_task_queue.h
> index df6e9cd925a9..2413773575a0 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
> +++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
> @@ -44,7 +44,7 @@ struct ipc_task_queue_args {
>   * @q_wpos:     First free element of the input queue.
>   */
>  struct ipc_task_queue {
> -       spinlock_t q_lock; /* for atomic operation on queue */
> +       raw_spinlock_t q_lock; /* for atomic operation on queue */
>         struct ipc_task_queue_args args[IPC_THREAD_QUEUE_SIZE];
>         unsigned int q_rpos;
>         unsigned int q_wpos;
> --
> 2.43.0
>
