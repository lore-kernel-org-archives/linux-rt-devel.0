Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373339;
	b=sYIiX909DT0yKCWZFzcmUZljB3r+JywjI69QLChlMvBhYrhd+Qho2E2fVTfFoKeRD/G0
	 quM6KhGu1bslwAqs9oc2nBaGRHYC6OO3BzyiO3mSU4UKFa7R1eR51u+6hctPPPZ+1PWuD
	 Qccbt+exBMlcv5OR0b3ZwyQEwEjEKACmXQMV8lsOoWaktN2JGcE9T8M/DN59g0Zt82Y+D
	 4kpKn02i5enIVISbaoIiwrnw7P7T3hd9943cvGsXJJm9ha2sg+d3vzCyXx4OZ5FzkWXJO
	 8B6LtcJMPS0LaIpeVGI0DvOyNcTYxkgOIucQaOn1RFOV/2CoPffFs1J5nUzsoKILnBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373339;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JzXYxYBfHBR57zkg7Zx0olLXRD77jY4ddk86HPA9eQk=;
	b=WbX4VBGMZfFT+UFgJSxOFHP9WdBYbXbq3WuhmYhY1Ibm5IwUyy1OIMbRls/Dl30fww5A
	 sZ+E20eMmoTcSm82J2rKUuvThj5va8SXFo/56waHHSlT0tjP4Nu6zsVtCe1gP4+CjgiuV
	 8vl7IFSrmMJemso836AeIhGOvdeutSXmtFBtHI3wQxuHgE+F8xscNXm2y8kuZyl+YOY6J
	 XYafaVTq2xpy7fdHm12/zoE3dbiqkxnu5r1FKFde1S5zIErjSSU1+kag2eMBtFRk6X07b
	 vG9tQivw/xNqTsmE1Z4CI+v318YlUfMyXUV93EUah/VPKcGBQzGzfIfz9BPyS/dYhFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n227ZIa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092A2606A329;
	Sun, 27 Dec 2026 12:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n227ZIa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE731F000D9;
	Sun, 27 Dec 2026 12:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798373338;
	bh=JzXYxYBfHBR57zkg7Zx0olLXRD77jY4ddk86HPA9eQk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n227ZIa3eByBiBggwZ+0lQrLTwGZe/Ndfl1ZZgCB13zP4C+ASCkZWwtSEppo85QyR
	 6zrzfsbot/cjnwtPI+d/aVoGXHHs7nNjEiGf75k0WmKFV2GKSREon9EC9S8HlzzqIL
	 6vWYNz4LrP1IYNLpnbYz3yXzY4R13+gmikKxY808vEe+NC/hAoTHjPBJNVCt9i3jaL
	 IGNKlCLpaxxrVtwiQ2AiHgMXW2FXOJT8GUjnfiDHqzkcKlIVVe2RZdoghsVf+r+nae
	 e4zhOjjzbFAUCq/xYb6P47oMVmtuYCiZsF6S1Q6f9Ujj66Tm8lD+hLvcGAvxHDi/9O
	 IioqJXzAbXnfw==
Subject: Re: [PATCH net v2 3/3] dpaa2-eth: disable BH around the one-step Sync
 frame Tx
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, vadim.fedorenko@linux.dev, netdev@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Date: Sun, 27 Dec 2026 12:08:57 +0000
Message-ID: <179837333722.179043.7481019839818947125@kernel.org>
In-Reply-To: <20261223115247.1345122-4-sashal@kernel.org>
References: <20261223115247.1345122-4-sashal@kernel.org>
X-sashiko-severity: High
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

Critical: 0 (1) · High: 2 (5) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message says the patch fixes the deadlock on the
  software portal's spinlock with QMan before 5.0.
- [High] The commit message says disabling BH stops a softirq Tx on the
  same CPU from overwriting the per-CPU frame descriptor array and SGT…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  __dpaa2_eth_tx() mishandles a partially enqueued multi-FD (software…
- [High] This problem wasn't introduced by this patch, but the one-step
  Tx worker is never quiesced on interface stop or device removal.
- [High] This problem wasn't introduced by this patch, but the single-
  frame QBMan enqueue wrappers report success when nothing was enqueued.
- [High] This problem wasn't introduced by this patch, but the one-step
  worker updates BQL state without any Tx queue serialization.
- [High] This problem wasn't introduced by this patch, but
  dpaa2_eth_hwtstamp_set() publishes priv->tx_tstamp_type =…
- [High] This problem wasn't introduced by this patch, but
  dpaa2_eth_enable_tx_tstamp() writes a 10-byte originTimestamp directly…

--

dpaa2-eth: disable BH around the one-step Sync frame Tx

This patch disables BH around the __dpaa2_eth_tx() call made by the one-step
timestamping worker, dpaa2_eth_tx_onestep_tstamp(). The aim is to stop a
softirq Tx on the same CPU from corrupting the per-CPU frame descriptor array
and SGT cache, or from deadlocking on the software portal lock with QMan
before 5.0. It also addresses lockdep and cant_migrate() reports from the
same path.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> index a0d644365c7f6..440a1541730a1 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> @@ -1546,7 +1546,9 @@ static void dpaa2_eth_tx_onestep_tstamp(struct work_struct *work)
>  		 * when clean up during transmit failure.
>  		 */
>  		down(&priv->onestep_tstamp_lock);

[Severity: High]
This is a pre-existing issue, but can this worker block forever in down(), or
run on freed memory, when the interface is stopped or the device is removed?

dpaa2_eth_tx() queues the skb and schedules the work:

	skb_queue_tail(&priv->tx_skbs, skb);
	queue_work(priv->dpaa2_ptp_wq,
		   &priv->tx_onestep_tstamp);

The driver doesn't appear to have a matching cancel_work_sync() or
flush_work(), and nothing purges priv->tx_skbs.

The normal release of onestep_tstamp_lock is the up() in
dpaa2_eth_free_tx_fd(), which runs from Tx confirmation. Once
dpaa2_eth_stop() has disabled the DPNI and called
dpaa2_eth_disable_ch_napi(), no more confirmations are processed.

If one Sync frame is unconfirmed at that point and another is queued, the
worker sleeps in down() with no timeout. Would destroy_workqueue() in
dpaa2_eth_remove() then never return?

If the work is instead still pending and the semaphore is free, the worker
can run during or after these frees in dpaa2_eth_remove():

	free_percpu(priv->fd);
	free_percpu(priv->sgt_cache);
	free_percpu(priv->percpu_stats);
	free_percpu(priv->percpu_extras);
	...
	fsl_mc_portal_free(priv->mc_io);

	destroy_workqueue(priv->dpaa2_ptp_wq);

Can __dpaa2_eth_tx() then use priv->fd and priv->sgt_cache after they have
been freed?

dpaa2_eth_sgt_cache_drain(), called from dpaa2_eth_stop(), also walks every
CPU's SGT cache without excluding the worker.

> +		local_bh_disable();

[Severity: High]
The commit message says a softirq Tx can "deadlock on the software portal's
spinlock with QMan before 5.0". Is that deadlock closed for the other users
of the same portal lock?

The BH disable covers this call site, but qbman_swp_enqueue_multiple_direct()
in drivers/soc/fsl/dpio/qbman-portal.c still takes the lock with:

	spin_lock(&s->access_spinlock);

CAAM and dpaa2-eth both get their portal from dpaa2_io_service_select(cpu),
so they share the same per-CPU lock. The CAAM path predates this patch, and
it can be reached from process context with BH enabled:

xfrm_output_one()
  spin_unlock_bh(&x->lock)
  x->type->output()
    esp_output()
      crypto_aead_encrypt()
        aead_encrypt()
          dpaa2_caam_enqueue()
            dpaa2_io_service_enqueue_fq()
              qbman_swp_enqueue_direct()
                qbman_swp_enqueue_multiple_direct()
                  spin_lock(&s->access_spinlock)

If a hardirq arrives while that lock is held, and softirq dpaa2-eth Tx runs
on irq exit, can the softirq spin forever on the lock its own CPU holds?

The memory-backed variant, qbman_swp_enqueue_multiple_mem_back(), already
uses:

	spin_lock_irqsave(&s->access_spinlock, irq_flags);

Could the direct variant do the same, so that every caller is covered? The BH
disable here would still be needed for the per-CPU FD array and SGT cache.

[Severity: High]
Does local_bh_disable() protect the per-CPU frame descriptor array and SGT
cache on PREEMPT_RT?

With CONFIG_PREEMPT_RT_NEEDS_BH_LOCK unset, which is the default,
__local_bh_disable_ip() in kernel/softirq.c takes no per-CPU lock:

	if (IS_ENABLED(CONFIG_PREEMPT_RT_NEEDS_BH_LOCK))
		local_lock(&softirq_ctrl.lock);
	else
		migrate_disable();

	/* Required to meet the RCU bottomhalf requirements. */
	rcu_read_lock();

The section stays preemptible, so this sequence looks possible on one CPU:

worker
  __dpaa2_eth_tx()
    fd = (this_cpu_ptr(priv->fd))->array;
    starts building the descriptor

higher priority threaded interrupt preempts the worker
  NAPI or NET_TX
    dpaa2_eth_tx()
      __dpaa2_eth_tx()
        overwrites the same priv->fd array

worker resumes
  enqueues the overwritten descriptor

The same preemption can race on this update in dpaa2_eth_sgt_get(), handing
one SGT buffer to two frames:

	sgt_buf = sgt_cache->buf[--sgt_cache->count];

net_dev->lltx is set, so HARD_TX_LOCK takes no lock, and the driver has no
local_lock for this state. The ordinary ndo_start_xmit() path has the same
exposure and predates this patch.

Would a local_lock_t taken with local_lock_nested_bh() around the per-CPU Tx
state in all Tx paths be needed, in addition to this BH disable?

>  		__dpaa2_eth_tx(skb, priv->net_dev);

[Severity: Critical]
This isn't a bug introduced by this patch, but does __dpaa2_eth_tx() free a
frame descriptor that hardware already owns when a software TSO frame is only
partially enqueued?

qbman_swp_enqueue_multiple_direct() can accept fewer frames than requested:

	num_enqueued = (s->eqcr.available < num_frames) ?
			s->eqcr.available : num_frames;

If the ring then stays full, dpaa2_eth_enqueue_fq_multiple() returns -EBUSY
until the retry budget runs out. This loop in __dpaa2_eth_tx() can then exit
with 0 < total_enqueued < num_fds and err == -EBUSY:

	while (total_enqueued < num_fds && retries < max_retries) {

The error branch ignores total_enqueued and cleans up only fd[0]:

	dpaa2_eth_free_tx_fd(priv, NULL, fq, fd, false);
	netdev_tx_completed_queue(nq, 1, fd_len);

Will the later Tx confirmation for fd[0] free the same TSO header and SGT
buffer a second time?

The descriptors from total_enqueued onward are never cleaned up. The last one
carries is_last_fd, so does this also leak the skb, along with those
descriptors' buffers and DMA mappings?

The full fd_len has been completed at this point as well, so later
confirmations can over-complete BQL and reach the BUG_ON() in
dql_completed().

One-step Sync frames use a single descriptor and are not affected.

[Severity: High]
This is a pre-existing issue, but can a Sync frame be counted as sent when
nothing was enqueued?

qbman_swp_enqueue_multiple_direct() and qbman_swp_enqueue_multiple_mem_back()
return 0 when the ring is full. The single-frame wrappers in
drivers/soc/fsl/dpio/qbman-portal.c, qbman_swp_enqueue_direct() and
qbman_swp_enqueue_mem_back(), treat that as success:

	if (ret >= 0)
		ret = 0;
	else
		ret = -EBUSY;

On the QDID path, dpaa2_eth_enqueue_qd() then reports one frame:

	if (!err && frames_enqueued)
		*frames_enqueued = 1;

That path is used when the DPNI version is below 7.9, or when
dpaa2_eth_update_tx_fqids() fails to read the Tx FQIDs.

__dpaa2_eth_tx() then takes the success branch without retrying or freeing
the frame. This leaks the skb and its DMA mapping, and the BQL bytes are never
completed.

For a one-step Sync frame, no confirmation arrives to release
onestep_tstamp_lock. Would every later Sync frame then block in this worker,
and destroy_workqueue() hang on removal?

The wrappers are shared with other callers, including CAAM, whose -EBUSY
retry loop is defeated in the same way.

[Severity: High]
This problem wasn't introduced by this patch, but what serializes the BQL
update in __dpaa2_eth_tx() between this worker and ndo_start_xmit() on
another CPU?

__dpaa2_eth_tx() calls netdev_tx_sent_queue(), which ends up in dql_queued()
with a plain read-modify-write:

	dql->num_queued += count;

The driver sets net_dev->lltx, so HARD_TX_LOCK takes no lock, and the worker
bypasses the qdisc. priv->tx_skbs holds Sync skbs queued from every CPU, so
the skb's queue_mapping may belong to a different CPU than the one running
the worker:

CPU0 (worker)                     CPU3 (ndo_start_xmit)
__dpaa2_eth_tx()                  __dpaa2_eth_tx()
  netdev_tx_sent_queue(nq)          netdev_tx_sent_queue(nq)
    num_queued += count               num_queued += count

If one update is lost, can the confirmations later exceed num_queued and
trigger this check in dql_completed()?

	BUG_ON(count > num_queued - dql->num_completed);

The enqueue failure path has a related race, because its
netdev_tx_completed_queue() call can overlap NAPI completion for the same
queue on another CPU.

Disabling BH covers only the local CPU. Taking __netif_tx_lock() in the
worker alone would not help either, since ndo_start_xmit() doesn't take that
lock with lltx set.

[Severity: High]
This is a pre-existing issue, but can this call reach a NULL
priv->dpaa2_set_onestep_params_cb the first time one-step mode is enabled?

dpaa2_eth_hwtstamp_set() publishes the mode first and sets up the callback
afterwards:

	case HWTSTAMP_TX_ONESTEP_SYNC:
		priv->tx_tstamp_type = config->tx_type;
		break;
	...
	if (priv->tx_tstamp_type == HWTSTAMP_TX_ONESTEP_SYNC)
		dpaa2_ptp_onestep_reg_update_method(priv);

The Tx path is not stopped and shares no lock with this handler. Between the
two steps, another CPU in dpaa2_eth_tx() can see HWTSTAMP_TX_ONESTEP_SYNC and
queue a Sync skb.

The worker then gets to dpaa2_eth_enable_tx_tstamp(), where
ptp_correction_off is still 0 and doesn't match offset1:

	if (priv->ptp_correction_off == offset1)
		return;

	priv->dpaa2_set_onestep_params_cb(priv, offset1, udp);

There is also no memory ordering between the two stores in the handler.
Should the callback be initialized before tx_tstamp_type is published, with
suitable ordering?

[Severity: High]
This isn't a bug introduced by this patch, but can
dpaa2_eth_enable_tx_tstamp() write past the end of the packet data for a
short Sync frame?

dpaa2_eth_ptp_parse() sets the originTimestamp offset to the end of the PTP
header:

	*origintimestamp_offset = (u8 *)hdr + sizeof(struct ptp_header) - base;

dpaa2_eth_enable_tx_tstamp() then writes 10 bytes there:

	*(__be16 *)(data + offset2) = htons(origin_timestamp.sec_msb);
	*(__be32 *)(data + offset2 + 2) =
		htonl(origin_timestamp.sec_lsb);
	*(__be32 *)(data + offset2 + 6) = htonl(origin_timestamp.nsec);

The only length check is in ptp_parse_header(), and it covers just the
34-byte header:

	if (ptr + sizeof(struct ptp_header) > skb->data + skb->len)
		return NULL;

With 34 to 43 bytes of PTP payload, some or all of the write lands past
skb_tail_pointer(). For ordinary UDP and AF_PACKET SOCK_RAW senders this
stays in unused tailroom.

>From reading the source, and not reproduced, a crafted 106-byte AF_PACKET
SOCK_DGRAM payload could put the tail at offset 250 with skb->end at 256.
This needs arm64 with a small skb head, meaning no CONFIG_HYPERV_NET,
CONFIG_WLAN or IP tunnel options.

Would the last 4 bytes then overwrite the start of skb_shared_info, including
nr_frags?

Could the length be checked for sizeof(struct ptp_header) + 10 bytes before
the frame is queued for one-step timestamping?

> +		local_bh_enable();
>  	}
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223115247.1345122-1-sashal%40kernel.org
