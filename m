Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108011;
	b=pAm6cmaEQsUkJGOW6yCo/6UXk6w6iFfxP9jemOucAtMMBhf2rOR9Cnd7w4kN240ADrbp
	 1YE9wovb++CfOriG9dJhSgbvSlgzt5a6/6ZO+NPfh4NW41f2MH2qYLcykSzXObgeIZWwT
	 CA9maZfA7A7wyANYvoOQtEwptn8UJGOAU9KzXm9kkb2Pkadp9MvDoxKK+XsqmF8mAtO+S
	 bIetjayGKK1BpfrVY/OZU0XV3AWQJaF+Ton52QjlZyXn194pkp6GTGTjSyhntIo+JMusq
	 6hPJwplD/yfgr1/7DK/t6LwbLSWE0pe6Z+tvtTWvIlkSFOM8auHQN8So9HytpQ0ocrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qkJopjHGoDJ33JdB3aZVt3wmr2AqEB2eLA52N/tOjkg=;
	b=TdPuY/HcEqJT5MvG5lqNJzvzncsgo1bBojLkDFnEV/KzC8aFAy1FaMySovkFkLLkuANv
	 sOvrwE6TCk6N39HdePLpQKV+O+sNBZRBIk8A+mLnAqyR/KaeqzBpDO3jwKYquHA0I1pfB
	 LBflqmRHwi9Z30VM4BQ7gPgofVzHZhF8i7GHZpk/6Tb/Z/nyPpILEmthIDpzjylvPdq0r
	 VTIu796sVGBa8u8E03s08/rsSd2rJ7EzikUQGQtAfBie/6tFXp4jFoQeEVjHRoChF7UcN
	 MmIUntv17tk7VymW5hRWVW4xDbWPmXz/lUHKo2MJ+A3a0aavImUEaMJaTqKgtf+oGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G13ukmaI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96921606A339;
	Thu, 24 Dec 2026 10:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G13ukmaI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410BF1F000E7;
	Thu, 24 Dec 2026 10:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108011;
	bh=qkJopjHGoDJ33JdB3aZVt3wmr2AqEB2eLA52N/tOjkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G13ukmaI9QGFgwAtVnDRhifNC5jFZ/6p6IbkwCNAoHxwVzJlWkz5DxSoduusk4P91
	 7oYdYYN//dVITgwHM8JhvUaC1CxPK4fTjiss2dQZdfiueknsfbliUYgQLiTv0pSSt5
	 pB2h7mxeOXWzTx4c1IOOwyILwhVA4nW+8+hxpIkKzxSnXjgppZ2kekUUV/prfyrs5N
	 IaDwr6wmzQtkz5Hzv8bdbUHDosAHoQFWjGFcUBira8nIPimvQ3tJqobM5QqkGWSLOe
	 TllxUrYjo/xxbIXfpCA+c7UkDTRUGPMH01cJcL3nbWmn6pROA9ToBB5izJik8P6Snb
	 oMeIkHwFq237Q==
Message-ID: <sashiko-outbox-287191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] firmware: arm: scmi: smc: Use a semaphore for
 shmem_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Liu" <xin.liu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261224101510.787235-4-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
 <20261224101510.787235-4-xin.liu@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:26:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: arm_scmi: semaphore shmem_lock regresses latency
  and RT PI
--

commit 155b995d49999923145b69335cde79e63e9c8903
Author: Xin Liu <xin.liu@oss.qualcomm.com>

firmware: arm: scmi: smc: Use a semaphore for shmem_lock

This commit replaces the shmem_lock mutex in the SCMI SMC transport with a
binary semaphore so that SCMI Raw mode can acquire it in smc_send_message()
and release it from scmi_xfer_raw_worker().

> diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmwar=
e/arm/scmi/transports/smc.c
> index d8cc87e777381..8b9680d28de0c 100644
> --- a/drivers/firmware/arm/scmi/transports/smc.c
> +++ b/drivers/firmware/arm/scmi/transports/smc.c

[ ... ]

> @@ -124,7 +127,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
>  	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
>  		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
>  	else
> -		mutex_lock(&scmi_info->shmem_lock);
> +		down(&scmi_info->shmem_lock);
>  }
> =20
>  static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
> @@ -132,7 +135,7 @@ static inline void smc_channel_lock_release(struct sc=
mi_smc *scmi_info)
>  	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
>  		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
>  	else
> -		mutex_unlock(&scmi_info->shmem_lock);
> +		up(&scmi_info->shmem_lock);
>  }

[Severity: Medium]
Does unconditionally converting shmem_lock to a semaphore introduce
priority inversion and latency regressions on normal SCMI transfers?

Cross-task release only happens in SCMI Raw mode, which is an optional
default-n debugfs feature (CONFIG_ARM_SCMI_RAW_MODE_SUPPORT); regular
do_xfer() callers always release shmem_lock in the same task.

On PREEMPT_RT, struct semaphore lacks the priority inheritance and
priority-ordered wakeup of struct mutex.  A SCHED_DEADLINE schedutil
kthread in scmi_cpufreq_set_target() -> do_xfer() -> smc_send_message()
can hit unbounded priority inversion or FIFO blocking on a shared channel.

On non-PREEMPT_RT, down() also drops optimistic spinning and sleeps
unconditionally on contention during synchronous SMC round-trips.  In
addition, down() and up() take raw_spin_lock_irqsave(&sem->lock, flags) on
every uncontended transfer, adding two IRQ-disabled sections per SMC call.

Could the semaphore be gated on CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, or could
Raw mode keep .send_message() and .mark_txdone() in the same task so normal
builds retain a mutex?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224101510.7872=
35-1-xin.liu@oss.qualcomm.com?part=3D3
