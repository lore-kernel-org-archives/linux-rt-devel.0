Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107818;
	b=IymiyZtzkk9L/qOky1zeNRA34EH8whtAXQYHSWRjuemHILmnxypyCKKe5K7LDZhYU3sY
	 SRlkfpybKVePDrWonPhomRY2RfzQFrFv0vgEsw1F+k9nxrFql2Ntflmz5x0B0PEc7DjAM
	 Kc2tXPdedawp2kEzaaFMWb3YWSiNCqNNWiZLtIbE1a+SsIFsmnVaNi/PkLtBj4z9IRtye
	 mQJ4phLip/rhEoXKEfB13v0oVDuxsNLCwv0PrXcgZzCRxZ5haLHhTd+LFAWMSeZsIu5Qg
	 c3sYSZyHQM5mNN1Be56hOv4tEIJkq3w5oXitAuRHmWfWOy1BGhr1OVH37wlVWIC8bpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gXdHFyKRuwO8WsF2hq3yh9ptmsr4UW01VNJHOymGQmg=;
	b=cBIQFsDoaqh3mSWfDaSHJhspjWO1TfPxF2uueZE/jyhCq4uPw1UGFDF9dgtkevafqr83
	 KkwrvHLSHGW1JU0bLM26TdJrpUmFXSODEoToUQmPS+dT+7YWMynDxc6aJ51WCOG/VQ5Xm
	 0Vh4tPzydCANFPka9RjWyzZX57Pg9ZTsXH6RK1uLBEMmHvUF013ZwEq47zGa3zJkCIIb8
	 1oO+loI2MAX9fGaMs/wxGXqmri6kIE188nIBQjeKz4V7lfqubCItenm340E4hFOAX8gwo
	 y97TZJ7AYl9DRBCwH/8oP5khJnIsaQDpKwC0cm7xqIJcZdrL7YFVjspdezNXAJ2Tg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxU6wmJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96235606A31A;
	Thu, 24 Dec 2026 10:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxU6wmJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D3C1F000DC;
	Thu, 24 Dec 2026 10:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107818;
	bh=gXdHFyKRuwO8WsF2hq3yh9ptmsr4UW01VNJHOymGQmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bxU6wmJxh70NljmuEucJbF22lwCEACan03ylc1izjejIRbVHnFWcvkdL3l3QBy45F
	 kKYwS9rTR8ESinSJtmyBf5f3TqW5KDFuAsjAvDWCi/LSrs913SRhV1TaUB2qA13iO7
	 ytzCGUvqOH2FeeguNqeNr1KqzKlmHJgxg1foufR+D6tOJcfgi8sk/Jx9/JGcByzqhL
	 SACRFM7RUG+dEavY+Xu+DM3IJTWC2Ov7gdBuEy4dEqeQjcO/RQtaLsLYA9A49UXMV+
	 UmTFvSJPTtujoLNMLeIPEhwyzU0JQycFzyVLvOlAe5wDxeigV0qicbOid3rXLuuVRw
	 DyZZmh5IMWqxw==
Message-ID: <sashiko-outbox-287187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore
 for chan_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Liu" <xin.liu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261224101510.787235-2-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
 <20261224101510.787235-2-xin.liu@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 10:23:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: arm_scmi: semaphore chan_lock drops PREEMPT_RT PI
  and fast path
--

commit 2fffa6fb8cac00600baf8213f65c4fcdc98f7c7a
Author: Xin Liu <xin.liu@oss.qualcomm.com>

firmware: arm: scmi: mailbox: Use a semaphore for chan_lock

This commit replaces the mutex chan_lock in struct scmi_mailbox with a
binary semaphore so that SCMI Raw mode can release it from its deferred
worker context.

> diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/fir=
mware/arm/scmi/transports/mailbox.c
> index b12bd07c2867c..6f0f008930fb5 100644
> --- a/drivers/firmware/arm/scmi/transports/mailbox.c
> +++ b/drivers/firmware/arm/scmi/transports/mailbox.c

[ ... ]

> @@ -25,7 +26,10 @@
>   * @chan_platform_receiver: Optional Platform Receiver mailbox unidirect=
ional channel
>   * @cinfo: SCMI channel info
>   * @shmem: Transmit/Receive shared memory area
> - * @chan_lock: Lock that prevents multiple xfers from being queued
> + * @chan_lock: Lock that prevents multiple xfers from being queued. A se=
maphore
> + *	       rather than a mutex: it is taken in .send_message() and releas=
ed in
> + *	       .mark_txdone(), which SCMI Raw mode calls from its deferred wo=
rker,
> + *	       not from the task that sent the message.
>   * @io_ops: Transport specific I/O operations
>   */
>  struct scmi_mailbox {
> @@ -35,7 +39,7 @@ struct scmi_mailbox {
>  	struct mbox_chan *chan_platform_receiver;
>  	struct scmi_chan_info *cinfo;
>  	struct scmi_shared_mem __iomem *shmem;
> -	struct mutex chan_lock;
> +	struct semaphore chan_lock;
>  	struct scmi_shmem_io_ops *io_ops;
>  };

[Severity: Medium]
Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
and locking latency for normal SCMI mailbox users?

Without priority inheritance, a normal-priority holder preempted before
mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
for higher-priority callers on a shared channel, such as the
SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).

Semaphore waiters are also woken strictly FIFO rather than by priority,
down() and up() unconditionally disable hard IRQs via
raw_spin_lock_irqsave() even when uncontended, and non-RT polled
transfers lose mutex optimistic spinning.

All SCMI mailbox users pay these regressions even when
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
and release chan_lock in the same context, or keeping struct mutex for
normal transfers, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224101510.7872=
35-1-xin.liu@oss.qualcomm.com?part=3D1
