Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157514;
	b=NWzSTDLNbehjYGrJdlpkb4Qap2VOpMEw4Snj4ODsdAn540EDK5AX6Wi999w/9faSixwx
	 JO0Uot3GWedn2hwkjBezXt4ouzP/ps2c+wjIdqhzc2c4g3boq0fjtu2iUeOttfVoaOJ4i
	 156A5BLJCiFe1sCm9HGJTrfxCc2HNWMJy5+lXW0DOdCnKiSOt1hZw2m0U1ZE8ejsc3KNp
	 sVdeY/dJnlhauFf0uEqzsqTd5Mj79PsyIbnYSy3vRtSFj9aPH4lweZY+MxNVo8NHOB/Qr
	 tBJNRum5ZxSWh14OxrJZ07ol8s0MnLyrnhk54smvZVnyGOc5WulZ/5AJjL/GQT+R/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157514;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CQETpcwv6NO1Exa0DsmqeC/LysGlq2NMV73ttHuz3+A=;
	b=ypiqW+ZrQxkjVo/iKE2sP9nETyhEGSiU2cF2Cek3+wrPRMrbdpT0ggulwQRkQYkmyQwF
	 ZMS9TmmBsvjExfHJn+3Q3i57Q3hPeJJyqc/94SxFLGWmyBMxWlvsMZbo1fGdQ+od+neoR
	 Nny79+doKh0VRpN7PysFRbNWn6oMc9sHkF56RzlSxUflDrxedeNs+NcYLcBOi4YDNguar
	 r0GGhz45C1sjeXQs7ZO4OxA7jJRu+FaWTq2tZIFgDbriET2cKkHNor9C+bhHsNzqK4q6J
	 SwUewEkufIjt9cjrBveoSoUzevyBqvJxbmUs5987xzHCLHd4O+8AtT018pFWep3kbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzN5UE1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBF8606A327;
	Sun, 13 Dec 2026 10:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzN5UE1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74101F00936;
	Sun, 13 Dec 2026 10:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157514;
	bh=CQETpcwv6NO1Exa0DsmqeC/LysGlq2NMV73ttHuz3+A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dzN5UE1I/UQroiXLEUBCe/8JAezDNfmdiaWm+W67dDPpfb3kZ8DS04+PXLuXCZDf7
	 wYWkYcnEeTFpwNWBKg4HhYH5eWaEw5XKAT8cmYHu8nTKVJd4hGuO1H9RTFoZ62n2FQ
	 uoicLksP7i9kAcmDABUj+lDlk5Nvu8yo27dPQUJfW4CtrzlBhzWBOFvMWeO9QjQsLz
	 qTD/XF2m/oNDwAJXxnQGCJJDjFYcw6QEMCf0UuHT2dq3Udo/0UUKVfcYecoaKQtjbv
	 NEjQswYx/ZD6dC0b7UGBYDQTYx9iZylei3M6v5Buf1KkBKz0LK69n8KATXc8O2zMOf
	 c2l2OTPUYGA4w==
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
From: netdev-bot+sashiko@kernel.org
To: shanshanzhang711@gmail.com
Cc: loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
 johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 m.chetan.kumar@intel.com, netdev@vger.kernel.org, bigeasy@linutronix.de,
 clrkwllms@kernel.org, rostedt@goodmis.org, linux-rt-devel@lists.linux.dev,
 baijiaju1990@gmail.com
Date: Sun, 13 Dec 2026 10:25:13 +0000
Message-ID: <179715751324.3136.15271730474186708804@kernel.org>
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch rests on a false premise.
- [Low] After the patch, q_lock is a raw_spinlock_t taken with
  raw_spin_lock_irqsave().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but teardown never
  cancels adb_timer, even though its callback ipc_imem_adb_timer_cb() is…

--

net: wwan: iosm: Use raw spinlock for task queue

This patch changes q_lock in struct ipc_task_queue from spinlock_t to
raw_spinlock_t. The reason given is that five IOSM hrtimer callbacks run
in hardirq context on PREEMPT_RT and post work through
ipc_task_queue_add_task(), which takes q_lock.

> hrtimer callbacks run in hardirq context on PREEMPT_RT.  They call
> ipc_task_queue_send_task() with wait=false, which reaches
> ipc_task_queue_add_task() and takes q_lock with
> spin_lock_irqsave().  q_lock is a plain spinlock_t, which is a sleeping
> lock on PREEMPT_RT.

[ ... ]

> Fixes: 3b575260cb86 ("net: iosm: bottom half")

[Severity: Medium]
Is this accurate for these timers? ipc_imem_init() sets up all five of
them with plain HRTIMER_MODE_REL:

drivers/net/wwan/iosm/iosm_ipc_imem.c:ipc_imem_init() {
    ...
	hrtimer_setup(&ipc_imem->startup_timer, ipc_imem_startup_timer_cb, CLOCK_MONOTONIC,
		      HRTIMER_MODE_REL);
    ...
	hrtimer_setup(&ipc_imem->adb_timer, ipc_imem_adb_timer_cb, CLOCK_MONOTONIC,
		      HRTIMER_MODE_REL);
    ...
}

On PREEMPT_RT, __hrtimer_setup() moves every timer that lacks
HRTIMER_MODE_HARD to soft interrupt expiry:

kernel/time/hrtimer.c:__hrtimer_setup() {
    ...
	 * On PREEMPT_RT enabled kernels hrtimers which are not explicitly
	 * marked for hard interrupt expiry mode are moved into soft
	 * interrupt context for latency reasons and because the callbacks
	 * can invoke functions which might sleep on RT, e.g. spin_lock().
	 */
	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !(mode & HRTIMER_MODE_HARD))
		softtimer = true;
    ...
}

So on RT these callbacks run in softirq context, where taking a
spinlock_t is allowed.

The other asynchronous poster, ipc_msi_interrupt(), is registered as a
threaded handler in ipc_acquire_irq():

		rc = request_threaded_irq(pdev->irq + i, NULL,
					  ipc_msi_interrupt, IRQF_ONESHOT,
					  KBUILD_MODNAME, ipc_pcie);

Does any caller of ipc_task_queue_add_task() actually run in hardirq
context on RT? If none does, the conversion doesn't fix anything. The
Fixes: tag would then send an unneeded lock type change to stable.

Should this patch be dropped, or resent with a different justification
and without the Fixes: tag?

> diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> index 069075481825e..70f12252160c1 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> +++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> @@ -92,7 +92,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>  	/* tasklet send may be called from both interrupt or thread
>  	 * context, therefore protect queue operation by spinlock
>  	 */
> -	spin_lock_irqsave(&ipc_task->q_lock, flags);
> +	raw_spin_lock_irqsave(&ipc_task->q_lock, flags);

[Severity: Low]
This isn't a bug, but the comment in ipc_task_queue_handler() still
names the spinlock_t API:

		/* Set invalid queue element. Technically
		 * spin_lock_irqsave is not required here as

Should it be updated to match the raw_spinlock_t conversion?

>  
>  	pos = ipc_task->q_wpos;
>  	nextpos = (pos + 1) % IPC_THREAD_QUEUE_SIZE;
> @@ -121,7 +121,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>  		result = 0;
>  	}
>  
> -	spin_unlock_irqrestore(&ipc_task->q_lock, flags);
> +	raw_spin_unlock_irqrestore(&ipc_task->q_lock, flags);
>  
>  	if (result == 0) {
>  		tasklet_schedule(ipc_tasklet);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch.
ipc_imem_adb_timer_cb() is one of the callers listed in the commit
message, though: is adb_timer ever cancelled on teardown?

ipc_imem_cleanup() cancels only four of the five timers:

drivers/net/wwan/iosm/iosm_ipc_imem.c:ipc_imem_cleanup() {
    ...
	hrtimer_cancel(&ipc_imem->td_alloc_timer);
	hrtimer_cancel(&ipc_imem->tdupdate_timer);
	hrtimer_cancel(&ipc_imem->fast_update_timer);
	hrtimer_cancel(&ipc_imem->startup_timer);
    ...
	if (test_and_clear_bit(FULLY_FUNCTIONAL, &ipc_imem->flag)) {
		ipc_mux_deinit(ipc_imem->mux);
    ...
	ipc_task_deinit(ipc_imem->ipc_task);

	kfree(ipc_imem->ipc_task);
    ...
}

With MUX_AGGREGATION, ipc_mux_tq_ul_trigger_encode() arms adb_timer
from the tasklet with a 500 us timeout during UL traffic. Queued tasks
can also re-arm it until tasklet_kill() runs in ipc_task_deinit().

The only other cancel of adb_timer is the ipc_imem_hrtimer_stop() call
on the flow control command path in ipc_mux_dl_cmds_decode_process().

Suppose adb_timer fires after ipc_pcie_remove()->ipc_imem_cleanup() has
started freeing things. Could it hit any of these?

  ipc_imem_tq_adb_timer_cb()->ipc_mux_ul_adb_finish(ipc_imem->mux) on
  the mux freed by ipc_mux_deinit(), since ipc_imem->mux is never
  cleared.

  ipc_imem_adb_timer_cb()->ipc_task_queue_send_task()->
  ipc_task_queue_add_task() taking q_lock in the freed ipc_imem->ipc_task,
  then calling tasklet_schedule() on the freed tasklet.

  An hrtimer that is still linked in the per-CPU timer queue but lives
  inside the ipc_imem freed by ipc_pcie_deinit().

Would it help to add hrtimer_cancel(&ipc_imem->adb_timer) to
ipc_imem_cleanup(), after traffic is stopped and before the mux and
task queue are freed?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212101511.82121-1-shanshanzhang711%40gmail.com
