Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373336;
	b=L09b1HwIU48L01xZ2n5jJoM7x/1AgznxkoX2m4m/kqWsclqUGdRD1h+Av4fPTk7wTfS1
	 oSU7oYyNTJL1YhjhP4JWFbu5wU/KX1DqXhwhLLRXb5T9A2LmM1c3UjuepSw0QT/APMXkj
	 ViF2+nJyh0k9dIp8lMzbPeqggvBc8WYY7npEmxYA+hSO/zh4JblEGyV08XVwDXmzU0jSE
	 QLDogaT93s9bDhPREFxBkgMGvev0JEMjsp1tfAjZybgZjzB5vboTNzj1ZZ2WsUp7uHqDJ
	 mpH2Yg4B08Ov+dhocsrl1DEkz48g9g8GojZ30kos+MDHDYyrnWE6gly7o9L7xRdzQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373336;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r75tb4uifc5xNTTUKXEYQiyQn4kDhoevvyEfBIcwL40=;
	b=rDvjFtbpYUD2BJPqzZWFsxQRm16ExEKOwZhPZFup9eYiijiB5CjvyhxnfJxn1Lg8M0Ay
	 NEz3o7PiOV6RthPbNXwKtjZgn9zhAVTvAXM0mR4V7ozKrCHFyA8RoPWMkv5s3MAASPNPj
	 I1qPgTtE9LatvCpwrAgiT/NpA85cJiGPyiMLUmmPnNpJMOfz9Qs+VkNW2gV+lQ8KLGBGK
	 GkicTNGz4EsfeZ/vcitSMTQNxR3+KcZiJemi0VMjf5RwQDWeajpnNRGW/Xdll8o8sZH6K
	 /tjfJIzL+ae2MMJYizVrF+VxqnNOzfAATy5Zi+MzubjWElYpafieOm1neCXiVlaumMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYhY1uFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A2B606A31A;
	Sun, 27 Dec 2026 12:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYhY1uFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D121F000D9;
	Sun, 27 Dec 2026 12:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798373335;
	bh=r75tb4uifc5xNTTUKXEYQiyQn4kDhoevvyEfBIcwL40=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LYhY1uFbxZOGNrUTELxYaKWJ2VUE2Lz3qSQqmfSVUWoZ5Kys3g02pJZq7rHUClQIc
	 Kp3EdlDHjFdA8EDFjeyUPJzTQki7tCc/AAelCbegWSY0vahr9ULY7J6xytmEQUapLj
	 44q0nxlPjuDOdUWa6cRIFA8P8alzOdo8Wlz1hye5q90nhxhn7A91pe8r6NXTMxjJMe
	 292APQK4Ky+FpAG8atf6zdHkmL3BAhbFMzA+A7tNRDKcCQv8zlf/Rg9Vj6sL+fTRZe
	 DH/8LrNZzGYJqnSQ1x4EEX0e/ybX7Jebd36J6tVxMQbW4vHSUgT7/wGeDAfUWfmk9W
	 0Dir6AU0BbFWg==
Subject: Re: [PATCH net v2 1/3] dpaa2-eth: release the one-step timestamp lock
 on Tx error paths
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, vadim.fedorenko@linux.dev, netdev@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Date: Sun, 27 Dec 2026 12:08:54 +0000
Message-ID: <179837333439.179043.7695548070280868126@kernel.org>
In-Reply-To: <20261223115247.1345122-2-sashal@kernel.org>
References: <20261223115247.1345122-2-sashal@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comments describing who releases onestep_tstamp_lock are
  stale after this patch.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  __dpaa2_eth_tx() mishandles enqueue failure for software TSO frames…
- [Critical] This problem wasn't introduced by this patch, but at this
  commit dpaa2_eth_tx_onestep_tstamp() calls __dpaa2_eth_tx() from a…
- [High] This problem wasn't introduced by this patch, but
  onestep_tstamp_lock is a struct mutex that is locked in one context…
- [High] This problem wasn't introduced by this patch, but in QDID
  enqueue mode a full enqueue ring is reported as a successful…
- [High] This problem wasn't introduced by this patch, but the one-step
  timestamp worker is never quiesced before the resources it uses are…

--

dpaa2-eth: release the one-step timestamp lock on Tx error paths

This patch makes __dpaa2_eth_tx() release onestep_tstamp_lock when a
one-step PTP Sync frame is dropped because skb_unclone_full() or building
the frame descriptor fails. Previously the lock stayed held on those exits
and the next Sync frame blocked the dpaa2_ptp_wq worker forever.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> index 7c18de041e904..8520e22c7a34a 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> @@ -1400,6 +1400,7 @@ static int dpaa2_eth_build_gso_fd(struct dpaa2_eth_priv *priv,
>  static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
>  				  struct net_device *net_dev)
>  {
> +	bool onestep = skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC;
>  	struct dpaa2_eth_priv *priv = netdev_priv(net_dev);
>  	int total_enqueued = 0, retries = 0, enqueued;
>  	struct dpaa2_eth_drv_stats *percpu_extras;

[Severity: Critical]
This is a pre-existing issue, but can a softirq transmit on the same CPU
overwrite the per-CPU descriptor while the one-step worker is using it?

dpaa2_eth_tx_onestep_tstamp() calls __dpaa2_eth_tx() from a workqueue
worker with BH enabled, and __dpaa2_eth_tx() builds the descriptor in
per-CPU storage:

	fd = (this_cpu_ptr(priv->fd))->array;

The device sets net_dev->lltx = true, so no Tx lock serializes the two
senders. If the softirq runs between the descriptor build and the enqueue:

worker
__dpaa2_eth_tx()
   builds fd[0] for the Sync frame

softirq, same CPU
dpaa2_eth_tx()
   __dpaa2_eth_tx()
      builds fd[0] for another frame
      priv->enqueue()

worker
   priv->enqueue()   <- enqueues the other frame's descriptor again

Would Tx confirmation then unmap and free the other frame's buffer twice,
while the Sync skb leaks and onestep_tstamp_lock stays held?

The per-CPU SGT cache used by dpaa2_eth_sgt_get() is exposed in the same
way.

This appears to be resolved later in the series by "dpaa2-eth: disable BH
around the one-step Sync frame Tx".

[ ... ]

> @@ -1521,6 +1522,9 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
>  
>  err_build_fd:
>  	dev_kfree_skb(skb);
> +err_unclone:
> +	if (onestep)
> +		mutex_unlock(&priv->onestep_tstamp_lock);

[Severity: Low]
This isn't a runtime bug, but should the comments describing who releases
onestep_tstamp_lock be updated for this new release site?

The comment in dpaa2_eth_tx_onestep_tstamp() in dpaa2-eth.c still says:

	/* Lock just before TX one-step timestamping packet,
	 * and release the lock in dpaa2_eth_free_tx_fd when
	 * confirm the packet has been sent on hardware, or
	 * when clean up during transmit failure.
	 */

When skb_unclone_full() or the descriptor build fails, the lock is now
released directly in __dpaa2_eth_tx() instead.

The onestep_tstamp_lock comment in struct dpaa2_eth_priv in dpaa2-eth.h
also mentions release only through the Tx confirmation queue. A later patch
in the series, "dpaa2-eth: use a semaphore for the one-step timestamp
lock", rewords that comment from mutex lock to semaphore, but neither
comment mentions the new release site at the end of the series.

[Severity: High]
This is a pre-existing issue, but is a struct mutex the right type for
onestep_tstamp_lock, given that it is locked in one context and unlocked in
another?

For every one-step Sync frame that is sent and confirmed:

dpaa2_ptp_wq kworker
dpaa2_eth_tx_onestep_tstamp()
   mutex_lock(&priv->onestep_tstamp_lock)
   __dpaa2_eth_tx()

NAPI poll
dpaa2_eth_tx_conf()
   dpaa2_eth_free_tx_fd(priv, ch, fq, fd, true)
      mutex_unlock(&priv->onestep_tstamp_lock)

A mutex has to be released by its owner and can't be used in softirq
context. The worker can also call mutex_lock() on a mutex it still owns if
a second Sync frame is queued before the first is confirmed.

The mutex_unlock() added here is fine on its own, since it runs in the
kworker that took the lock.

This appears to be resolved later in the series by "dpaa2-eth: use a
semaphore for the one-step timestamp lock".

>  
>  	return NETDEV_TX_OK;
>  }

[Severity: Critical]
This isn't a bug introduced by this patch, but does the enqueue failure
path in __dpaa2_eth_tx() handle software TSO frames that use several frame
descriptors?

The retry loop can end with err == -EBUSY after only some of the
descriptors were accepted, because the enqueue ring is small and retries is
not reset on progress. The error branch then does:

	if (unlikely(err < 0)) {
		percpu_stats->tx_errors++;
		/* Clean up everything, including freeing the skb */
		dpaa2_eth_free_tx_fd(priv, NULL, fq, fd, false);
		netdev_tx_completed_queue(nq, 1, fd_len);
	}

This handles only fd[0] and ignores num_fds and total_enqueued.

If total_enqueued > 0, the hardware already owns fd[0]. Can its SGT buffer
and TSO header be unmapped and freed or recycled while still in flight, and
then freed again on Tx confirmation?

If total_enqueued == 0, do fd[1] to fd[num_fds - 1] leak their SGT buffers,
TSO headers and DMA mappings? The skb would leak as well, since
dpaa2_eth_free_tx_fd() frees it only for the descriptor with is_last_fd
set.

The full fd_len is also reported as completed here. Can later confirmations
of the accepted descriptors then hit this check in dql_completed() in
lib/dynamic_queue_limits.c?

	BUG_ON(count > num_queued - dql->num_completed);

[Severity: High]
This is a pre-existing issue, but can the same permanent worker hang still
happen in QDID enqueue mode when the enqueue ring is full?

qbman_swp_enqueue_direct() and qbman_swp_enqueue_mem_back() in
drivers/soc/fsl/dpio/qbman-portal.c both do:

	if (ret >= 0)
		ret = 0;
	else
		ret = -EBUSY;

The underlying qbman_swp_enqueue_multiple_direct() and
qbman_swp_enqueue_multiple_mem_back() return 0 when the ring has no free
entry and nothing was submitted, so a full ring is reported as success.

dpaa2_eth_enqueue_qd() then reports one enqueued frame:

	if (!err && frames_enqueued)
		*frames_enqueued = 1;

__dpaa2_eth_tx() takes the success path for a frame that never reached the
hardware, so neither the -EBUSY retry nor the new error labels run.

Does this leak the skb and its DMA mapping? For a one-step Sync frame, no
Tx confirmation would arrive to release onestep_tstamp_lock, and the
dpaa2_ptp_wq worker would block on the next Sync frame.

This mode is used for DPNI versions below 7.9, or when
dpaa2_eth_update_tx_fqids() fails to read a Tx FQID.

[Severity: High]
This isn't a bug introduced by this patch, but what stops the one-step
timestamp worker before the resources it uses are torn down?

dpaa2_eth_stop() disables the DPNI and NAPI without cancelling or flushing
priv->tx_onestep_tstamp and without purging priv->tx_skbs.

If the worker enqueues a Sync frame after the DPNI is disabled while
another Sync skb is still queued, can device removal hang like this?

dpaa2_eth_tx_onestep_tstamp()
   __dpaa2_eth_tx()          <- confirmation never arrives
   mutex_lock(&priv->onestep_tstamp_lock)   <- next skb, blocks forever

dpaa2_eth_remove()
   destroy_workqueue(priv->dpaa2_ptp_wq)    <- waits for the worker

There also seems to be a use-after-free window in dpaa2_eth_remove(), since
the workqueue is destroyed only after everything else is released:

	free_percpu(priv->fd);
	free_percpu(priv->sgt_cache);
	free_percpu(priv->percpu_stats);
	free_percpu(priv->percpu_extras);
	...
	dpaa2_eth_free_dpio(priv);
	dpaa2_eth_free_dpni(priv);
	...
	fsl_mc_portal_free(priv->mc_io);

	destroy_workqueue(priv->dpaa2_ptp_wq);

If the worker is running in that window, can __dpaa2_eth_tx() use the freed
per-CPU areas and the released DPIO state?

The unlock added by this patch doesn't cover the hang, because the frame
was enqueued and only its confirmation is missing. The rest of the series
doesn't appear to change this either.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223115247.1345122-1-sashal%40kernel.org
