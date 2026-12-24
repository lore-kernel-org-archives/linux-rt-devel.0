Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107860;
	b=JFFdVndsuwpyLN7XvlOWT3hEVmQjjuvqLPb5pTvF7QwOlpoHuSdtC40308dOzhCABFzz
	 K2IWwK2AzxvlHJtMJtdVPKNYEwdYlP/NmVdFmAg0gMzsC9JZn3lvuRd2zGULcy8rS3opz
	 KB/Hi8jaGjgVbP1cUUlkmcJ5ExRSwLyPcB8z0YZiejg555s9+W15oBbH4K9lj7Gcd2igj
	 rZueLU4cnBmQ3C3/aGgcLEv4ir9VxC5UhL/GUT5438X1cniWRV0Yto8/kLTJJDhZY8hSe
	 AvnAkeDdxEtN2gy4ouv7mmAL1qkG2kJr7SLrtU8/lQkdztEfq+INds39wX+BSu7p2rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6qYb/SAL437wN2kFwLYNIXTHRV6P5z56PjIVl2a5m68=;
	b=k7tibbwvwRj+nk66ECMMXUZpKl7R2WodrdIvYO7ZQRW9HcJM7BbvovAohZoBXWnrA7oj
	 spiLLs6afn86k+/dz4PCu+EVgghJ7AaC3dvR1ls4WBqK2YQ7qIyYNFA85e637DVMfAH4f
	 uoDse3OuVaBp0lKWOksVqcMo/NqDCQ4+Q8SyGd4CkAulGAuM1FRD5XAsb5S3hbCu/O6RP
	 fmE19snC+HP0zVNHtqtyTwWcFnkipFOel27C2zbNUI82RteTVUZgy0p5xIKZa7HRxZoiw
	 gRwctnlK+9SSvmdxIY9qYKp6gsswF8Ua8QKja3BuXymnPVy2gbNw6QzXVSaeUicTxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUxdHoZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0518B606A31A;
	Thu, 24 Dec 2026 10:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUxdHoZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0CD1F000D9;
	Thu, 24 Dec 2026 10:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107859;
	bh=6qYb/SAL437wN2kFwLYNIXTHRV6P5z56PjIVl2a5m68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VUxdHoZkI5bBq/wGRtRxZs1SbZRy23iaor1QRG9VKj5QsTq4P2LK44kHdBWvFYiyO
	 9UpFqjK+UknWkUpzDlBkW4DLyzDhA7j6QVMQyEG9cXHRQIaOenudO1A9nAfSPUOsKp
	 JtbPORtDQbh8yt3fkOcVQdfqLRPIYpTonnUy8vdCdeG9AE/QrDQ0hTsWSXzYj7XE3a
	 tXRFnpFrJHdGKbvyOY2X5HAH52fToO/W4XxBrgG4skIEaKzy6ySURWmyQsDyUrlMov
	 sxF6SiKwqw/vaulorQrEmPY371gYekRZewOovxWDGpscQApZNqu0A0MerWl3v9zF6z
	 Uj86pvM8z/xLQ==
Message-ID: <sashiko-outbox-287188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] firmware: arm: scmi: optee: Use a semaphore for
 the channel lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Liu" <xin.liu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261224101510.787235-3-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
 <20261224101510.787235-3-xin.liu@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 10:24:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: arm: scmi: optee: semaphore drops PREEMPT_RT
  priority inheritance
--

commit 17e5cd653743dba03ca2dde880cd0fbe14855960
Author: Xin Liu <xin.liu@oss.qualcomm.com>

firmware: arm: scmi: optee: Use a semaphore for the channel lock

This commit replaces the struct mutex protecting each OP-TEE SCMI channel
with a binary struct semaphore so that SCMI Raw mode can release it from
its deferred worker in scmi_optee_mark_txdone().

> diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmw=
are/arm/scmi/transports/optee.c
> index c4e9f4a8242a6..c3854f4fe8809 100644
> --- a/drivers/firmware/arm/scmi/transports/optee.c
> +++ b/drivers/firmware/arm/scmi/transports/optee.c

[ ... ]

> @@ -121,7 +125,7 @@ struct scmi_optee_channel {
>  	u32 tee_session;
>  	u32 caps;
>  	u32 rx_len;
> -	struct mutex mu;
> +	struct semaphore mu;
>  	struct scmi_chan_info *cinfo;
>  	union {
>  		struct scmi_shared_mem __iomem *shmem;

[Severity: Medium]
Does replacing channel->mu with a semaphore cause a priority inheritance
regression on CONFIG_PREEMPT_RT?

On CONFIG_PREEMPT_RT, struct mutex maps to an rt_mutex with priority
inheritance, whereas struct semaphore uses a FIFO wait queue without owner
tracking or priority boosting.

Regular OP-TEE SCMI transfers previously preserved priority inheritance
end-to-end: scmi_optee_chan_setup() requests a dedicated system session
thread, optee_invoke_func() uses mutexes, and sync_cmds_completed_on_ret
completes the transfer synchronously in the caller task.

On platforms sharing one OP-TEE channel across protocols (such as
stm32mp251 sharing channel 0 for clock, reset, and regulator), a
high-priority real-time task blocking in down(&channel->mu) can suffer
unbounded priority inversion if the holder is preempted.

This affects production CONFIG_PREEMPT_RT kernels even when
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Keeping .send_message() and
.mark_txdone() in the same task context in raw_mode.c, or confining the
semaphore workaround to raw mode, would avoid losing priority inheritance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224101510.7872=
35-1-xin.liu@oss.qualcomm.com?part=3D2
