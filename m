Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037064;
	b=hBHfcUgFcd46ntIQU3tGE3XTVRTDcH5HEJVuYSEIhzRA3leOUULOIEEyNthGN7f2OzCB
	 CD2JZatZBlJ7hEHPLSnDcx+SCCG239BToIwcp7ATfvlYhgYpG9vIZjlZVJEccbmPAHGes
	 6+romsNFq5eX39NNEZ+C7vOyWmJ2rHK1+dHAmEn0JbVzBYSwmULusYhbvryPwWB84B91f
	 CaTaljo+kkJb6kraPJhcez1ftVtHal58v9hrwN6vtPr6h5j6K9ITs28zHmW88ip8j6fAm
	 2oJ/6YNHN4aiNE6KUmvErFrGpScFgRfBaXA64r9gGjlwU1dRLUzWH37dnxSEAmWEzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v5csWu9QkU3buGphhtNUsFi//EY5b2HYEeh6SqBO1eM=;
	b=y9hug+EQgGTi6igK7DkPiHcOkIEf126Zu8KUCNMKetOTdNula45oxn3guamOr+vxG7tR
	 vJntEIdD6mcnfnpJ3DbvTQctj7P+GBfZ3z8Rb1qNINXHIiqhTT9bhyxMRLF0HXxXy+9V+
	 HY/lFQ/qKsTB0bJCB8c1YtMyPsv5OO6SbatwBpzegX1T0vk2eIsTGrnwF3dboTbIQM/4v
	 uc+WA48jk4hnjozwdqDU+wEP/g6HxUJSjp/IbLN2w/A+0qMyTBtYD3vtVKONAY6o868Nz
	 UqnRwGDj3f2YeYoH51u/zNU9GKVz/KdBWfU9jrO+ee8OVYWNp3/fwaiGu8TVQVMLLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDOOTPdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61CF606A695;
	Wed, 23 Dec 2026 14:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDOOTPdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DD041F000DD;
	Wed, 23 Dec 2026 14:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037064;
	bh=v5csWu9QkU3buGphhtNUsFi//EY5b2HYEeh6SqBO1eM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aDOOTPdAV6X8fFD1n7n24VF4kYYl34DMDEbrZ6JufrVFE2SU7QgY/eMJiwYAW9YNE
	 R9DoV+vTR9nBzIWDeVBZ3sHgvke2JIOB6f73NzIIdbQg7G99U9SEi1vAHPLG2qkeK5
	 MBR5qUZ0AryDxF07YruA3+m/V63tpzW8mS8zWd29LKhCwtX+XCABmlOs267iawNTrx
	 5QZLEop5vq7vnGpLcYqUElInRM+m1/+WAGF3NcoHlx9vLC2RECXu4F/mKeuJjmaSqq
	 o9Q7bNEgatHvJ51gD4M6N3A6kt3a5U1K+cTTR4pzM4zqK/qy4EZfZjOcVRJ4fhhkYw
	 CZlOT01ywm0xg==
Message-ID: <sashiko-outbox-286302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/16] net: ipa: add support for using BAM as a DMA
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-7-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-7-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:23 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] net: ipa: undefined BAM_DMA_PREP_IMM_CMD in bam_trans_commit()
  breaks build
- [High] net: ipa: bam_trans_commit() early cancel strands transactions
  and stalls
- [High] net: ipa: lost NAPI wakeups across bam_channel_stop() and
  bam_channel_start()
- [High] net: ipa: bam_channel_flush_batched() races active TX/RX
  producers on free_id
- [High] net: ipa: bam_poll_work() err_pending recovery races producers
  and NAPI
- [High] net: ipa: bam_poll_work() races with channel stop, suspend, and
  reset
- [High] net: ipa: bam_rx_last_result_callback() races on ring slot
  reuse and polled_id
- [High] net: ipa: bam_suspend() omits dmaengine_synchronize() before
  napi_synchronize()
- [High] net: ipa: bam_channel_update() calls netdev_completed_queue()
  per packet
- [High] net: ipa: BAM stop and suspend race NAPI replenish and TX xmit
- [Medium] net: ipa: missing QCOM_BAM_DMA Kconfig dependency breaks
  built-in BAM support
- [Medium] net: ipa: bam_setup() fails to clear poll_disabled set by
  bam_teardown()
- [Medium] net: ipa: bam_channel_flush_batched() issues partial
  descriptors on error
- [Medium] net: ipa: bam_channel_trans_quiesce() races with NAPI on
  polled_id
- [Medium] net: ipa: TOCTOU on poll_disabled re-arms bam_poll_work()
  after cancel
- [Medium] net: ipa: bam_poll_work() 2 ms polling defeats BAM idle
  bypass and runtime PM
- [Medium] net: ipa: bam_trans_commit() submits each SG fragment
  individually
- [Medium] net: ipa: ipa_channel_trans_cancel_pending() races with NAPI
  polling
--

commit d47e1eedbe3e13b36796df16fab8ce0ae27f0f6e
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for using BAM as a DMA transport

This commit adds a BAM dmaengine transport backend for IPA v2.x in bam.c,
along with polling-based descriptor retirement, RX residue handling, and
updates to the shared transaction cancellation and endpoint stop/suspend
paths.

> diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
> new file mode 100644
> index 0000000000000..3a875b55a5340
> --- /dev/null
> +++ b/drivers/net/ipa/bam.c

[ ... ]

> +/* Retire transactions whose DMA completion callbacks have run */
> +static void bam_channel_update(struct ipa_channel *channel)
> +{
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +	struct ipa_trans *trans;
> +	u16 trans_id;
> +
> +	/* Nothing to do if there are no pending transactions.  Acquire
> +	 * pairs with the release store in ipa_trans_move_pending().
> +	 */
> +	if (trans_info->pending_id =3D=3D
> +	    smp_load_acquire(&trans_info->committed_id))
> +		return;
> +
> +	trans_id =3D trans_info->pending_id % channel->tre_count;
> +	trans =3D &trans_info->trans[trans_id];
> +
> +	/* Retire in order, and only once the DMA completion callbacks
> +	 * have run (they finalize the RX residue and cancellation
> +	 * status; the engine marks a descriptor complete before the
> +	 * tasklet runs the callbacks).  Cancelled transactions are
> +	 * retired without waiting: no callbacks will run for them.
> +	 */
> +	if (!smp_load_acquire(&trans->dma_done) &&
> +	    !smp_load_acquire(&trans->cancelled)) /* pairs with release stores =
*/
> +		return;
> +
> +	/* For TX channels report what this completion represents up the
> +	 * network stack before marking the transaction complete.  (For RX
> +	 * channels the received byte count has already been recorded in
> +	 * trans->len by the DMA completion callbacks.)  Skip transactions
> +	 * never accounted at commit (trans_count =3D=3D 0): a commit that fail=
ed
> +	 * partway leaves the slot zeroed, and reporting it would underflow
> +	 * the cumulative byte counts.
> +	 */
> +	if (channel->toward_ipa && trans->trans_count)
> +		gsi_trans_tx_completed(trans);
> +
> +	ipa_trans_move_complete(trans);
> +}

[Severity: High]
Should bam_channel_update() retire all consecutive completed transactions in
one batch instead of one per call?

Because bam_channel_poll() calls ipa_channel_trans_complete() on every
iteration and ipa_trans_move_polled() advances completed_id by one each tim=
e,
retiring a single transaction per call invokes gsi_trans_tx_completed() ->
netdev_completed_queue() once per TX packet.  That violates the BQL contract
requiring netdev_tx_completed_queue() at most once per completion round: wh=
en
three or more TX packets complete in one polling interval, intermediate cal=
ls
clear dql->prev_ovlimit before inprogress reaches zero, preventing dql->lim=
it
from growing past roughly two MTU packets and capping TX throughput.

Both gsi_trans_tx_completed() and ipa_trans_move_complete() already compute
cumulative deltas over a range, so advancing across all ready transactions =
and
reporting them once per update would avoid this.

[ ... ]

> +static void bam_poll_work(struct work_struct *work)
> +{
> +	struct ipa_dma *bam =3D container_of(to_delayed_work(work),
> +					   struct ipa_dma, poll_work);
> +	u32 channel_id;
> +
> +	for (channel_id =3D 0; channel_id < bam->channel_count; channel_id++) {
> +		struct ipa_channel *channel =3D &bam->channel[channel_id];
> +
> +		if (!channel->dma_chan)
> +			continue;
> +
> +		/* A commit failed on this channel (flagged from
> +		 * softirq): terminate and retire in-flight transactions
> +		 * as cancelled.  Must run in process context -
> +		 * terminating may sleep, and the cancel takes the
> +		 * mutex.
> +		 */
> +		if (channel->err_pending) {
> +			/* Best-effort: the pipe may still be active in
> +			 * the IPA engine, and bam_dma_terminate_all()'s
> +			 * contract asks callers to quiesce it first (a
> +			 * pipe reset under an active engine risks a
> +			 * fatal BAM error or corruption).  Quiescing IPA
> +			 * from here would mean tearing down the channel
> +			 * and netdev; the descriptors are orphaned by
> +			 * the failed commit anyway, so reclaiming them
> +			 * is the lesser risk.
> +			 */
> +			dmaengine_terminate_sync(channel->dma_chan);
> +			bam_channel_trans_cancel(bam, channel);
> +			/* Clear only once cleanup is done: the commit path
> +			 * bails while this is set, so it must stay set until
> +			 * the orphaned descriptors are terminated and the
> +			 * transactions cancelled.
> +			 */
> +			smp_store_release(&channel->err_pending, false);
> +		}

[Severity: High]
Can this err_pending recovery path race with active TX/RX producers and NAP=
I?

When bam_trans_commit() fails, it sets channel->err_pending without stopping
the TX queue, disabling RX replenishment, or disabling NAPI.  Since
channel->err_pending is checked only inside bam_trans_commit(), producers
continue calling ipa_channel_trans_alloc() (advancing free_id with
used_count =3D=3D 0) while bam_poll_work() terminates the pipe and
bam_channel_trans_cancel() sweeps free_id into pending and schedules NAPI.
If NAPI retires a slot the producer still owns, ipa_trans_free() either
double-increments the ring counters on used_count =3D=3D 0 or unmaps and fr=
ees
the SKB/page underneath the producer, risking DMA use-after-free and
double free.

In addition, clearing channel->err_pending after bam_channel_trans_cancel()
calls napi_schedule() lets NAPI retire cancelled RX transactions and invoke
ipa_endpoint_replenish() while err_pending is still true; bam_trans_commit()
then cancels each new RX transaction without advancing committed_id until
tre_avail hits zero, permanently wedging the RX channel and leaking those
pages and DMA mappings.

> +
> +		bam_dma_poll(channel->dma_chan);
> +	}

[Severity: High]
What serializes bam_poll_work() against bam_channel_stop(),
bam_channel_suspend(), and bam_channel_reset()?

poll_work stays running across interface stop and until after
ipa_endpoint_suspend() and ipa_endpoint_teardown() have already called
bam_channel_suspend() and bam_channel_reset(), without any lock coordinating
them.  If err_pending recovery runs alongside stop, suspend, or reset,
bam_channel_trans_cancel() and bam_channel_flush_batched() race on
committed_id and BQL accounting, and dmaengine_terminate_sync() ->
bam_chan_init_hw() resets and re-enables a paused BAM pipe while
bchan->paused stays set.

Separately, bam_poll_work() reads channel->err_pending with a plain load
rather than smp_load_acquire() to pair with the smp_store_release() in
bam_trans_commit().

> +
> +	/* Re-arm under the mutex: suspend/teardown set poll_disabled
> +	 * under the mutex before cancelling, so a racing arming cannot
> +	 * survive the cancel.
> +	 */
> +	mutex_lock(&bam->mutex);
> +	if (!bam->poll_disabled)
> +		schedule_delayed_work(&bam->poll_work,
> +				      msecs_to_jiffies(BAM_POLL_MS));
> +	mutex_unlock(&bam->mutex);
> +}

[Severity: Medium]
Does polling every initialized channel every 2 ms defeat bam_dma_poll()'s
idle check and prevent BAM runtime autosuspend?

Enabled RX channels (and paused RX channels after bam_channel_stop()) keep
posted buffers on bchan->desc_list, so bam_dma_poll() never takes its
empty-list early return.  Every 2 ms it runs pm_runtime_resume_and_get(),
acquires bchan->vc.lock twice, accesses BAM registers, and calls
pm_runtime_put_autosuspend(), refreshing BAM's last_busy timestamp so its
100 ms autosuspend timer cannot expire while IPA is awake.

Skipping stopped or paused channels and only polling when BAM interrupts are
unavailable would avoid this overhead.

> +
> +static int bam_setup(struct ipa_dma *bam)
> +{
> +	int ret =3D bam_channel_setup(bam);
> +
> +	if (ret)
> +		return ret;
> +
> +	schedule_delayed_work(&bam->poll_work, msecs_to_jiffies(BAM_POLL_MS));
> +
> +	return 0;
> +}

[Severity: Medium]
Does bam_setup() need to clear bam->poll_disabled under bam->mutex?

bam_teardown() sets bam->poll_disabled =3D true.  If ipa_setup() fails after
ipa_dma_setup() and unwinds through ipa_dma_teardown(), a later retry from
ipa_smp2p_modem_setup_ready_isr() calls bam_setup() with poll_disabled still
true, so bam_poll_work() runs once and never re-arms, halting BAM completion
polling.

[ ... ]

> +	/* Take a reference for the caller's wait, unless the transaction
> +	 * was concurrently retired and released (a timed-out
> +	 * commit_wait() can leave one in flight); inc_not_zero avoids
> +	 * resurrecting it and double-freeing its TREs.
> +	 */
> +	if (!refcount_inc_not_zero(&trans->refcount))
> +		return 0;
> +
> +	if (!wait_for_completion_timeout(&trans->completion,
> +					 msecs_to_jiffies(1000))) {
> +		dev_warn(channel->dma_subsys->dev,
> +			 "channel %u transaction %u not completed\n",
> +			 trans->channel_id, trans_id);
> +		ret =3D -ETIMEDOUT;
> +	}
> +
> +	ipa_trans_free(trans);
> +
> +	return ret;
> +}

[Severity: Medium]
Can ipa_trans_free() in bam_channel_trans_quiesce() race with NAPI on
trans_info->polled_id?

CPU0 (bam_channel_trans_quiesce)    CPU1 (bam_channel_poll)
refcount_inc_not_zero(&T0->refcount)
wait_for_completion_timeout(&T0)
                                    ipa_trans_complete(T0)
                                      complete(&T0->completion)
                                      ipa_trans_free(T0) (ref 2 -> 1)
                                    ipa_trans_complete(T1)
                                      ipa_trans_free(T1) (ref 1 -> 0)
ipa_trans_free(T0) (ref 1 -> 0)         trans_info->polled_id++
  trans_info->polled_id++  <-- data race

trans_info->polled_id is a plain u16 updated without locking.  A lost
increment leaves polled_id permanently behind pending_id, causing later idle
RX bam_channel_trans_quiesce() calls to wait 1000 ms on a posted RX buffer
and fail suspend with -ETIMEDOUT.

[ ... ]

> +static void bam_channel_flush_batched(struct ipa_channel *channel)
> +{
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +	struct ipa_trans *trans;
> +
> +	if (trans_info->committed_id =3D=3D trans_info->free_id)
> +		return;
> +
> +	trans =3D &trans_info->trans[(trans_info->free_id - 1) %
> +				   channel->tre_count];
> +
> +	if (channel->toward_ipa)
> +		gsi_trans_tx_queued(trans);
> +
> +	ipa_trans_move_pending(trans);
> +	dma_async_issue_pending(channel->dma_chan);
> +}

[Severity: High]
Can bam_channel_flush_batched() sweep uncommitted transactions via free_id
while TX or RX producers are still active?

ipa_channel_trans_alloc() increments trans_info->free_id with
trans->used_count =3D=3D 0 before the caller maps buffers or commits, and B=
AM
never advances allocated_id.  Both bam_channel_stop() and
bam_channel_suspend() call bam_channel_flush_batched() before NAPI is
disabled or synchronized (so NAPI-driven ipa_endpoint_replenish() can still
be allocating and committing RX slots), and ipa_modem_stop() calls ipa_stop=
()
which uses netif_stop_queue() rather than netif_tx_disable() (so
ipa_start_xmit() can still be running).

If bam_channel_flush_batched() advances committed_id past an uncommitted sl=
ot
whose mapping later fails, ipa_trans_free() hits the !trans->used_count path
and increments committed_id a second time, corrupting all ring indices.  If
it races a concurrent bam_trans_commit(), the non-atomic update in
ipa_trans_move_pending() can underflow and jump committed_id ahead by up to
tre_count - 1 slots, and unlocked gsi_trans_tx_queued() corrupts BQL
counters.

> +
> +static int bam_channel_stop(struct ipa_dma *bam, u32 channel_id)
> +{

[ ... ]

> +	ret =3D dmaengine_pause(channel->dma_chan);
> +
> +	/* Stop NAPI before returning: the caller may clear endpoint->netdev
> +	 * and free the netdev right afterwards, and a NAPI run racing that
> +	 * would touch the freed netdev in ipa_endpoint_skb_build().  GSI
> +	 * disables NAPI in its stop as well.  Only disable it if it is
> +	 * actually enabled: on this kernel napi_disable() spins forever on a
> +	 * NAPI that is not enabled (see bam_channel_teardown_one()).
> +	 */
> +	if (channel->napi_enabled) {
> +		napi_disable(&channel->napi);
> +		channel->napi_enabled =3D false;
> +	}
> +
> +	return ret;
> +}

[Severity: High]
Can completions or err_pending cancellations lose their NAPI wakeup while a
channel is stopped?

bam_channel_stop() pauses the channel and disables NAPI without calling
dmaengine_synchronize() or preventing bam_poll_work() from polling or
terminating the stopped channel.  Any descriptor that finished just before
halt (or an err_pending cancellation while stopped) calls napi_schedule()
while NAPI is disabled, so the wakeup is silently dropped.

When the interface comes back up, bam_channel_start() re-enables NAPI and
resumes the channel without calling napi_schedule().  Those transactions st=
ay
unretired, keeping gsi_channel_trans_idle() false so
ipa_endpoint_replenish_enable() skips replenishment, leaking their RX pages
and DMA mappings and permanently stalling RX if no descriptors remain in
hardware.

[ ... ]

> +static int bam_channel_suspend(struct ipa_dma *bam, u32 channel_id)
> +{
> +	struct ipa_channel *channel =3D &bam->channel[channel_id];
> +	int ret;
> +
> +	/* Block new commits before touching the counters, exactly as
> +	 * bam_channel_stop() does: a racing commit would otherwise
> +	 * advance committed_id concurrently with the flush below (a
> +	 * non-atomic update).  Cleared by bam_channel_resume().
> +	 */
> +	smp_store_release(&channel->suspending, true);
> +
> +	/* Issue transactions committed for batching (not yet in hardware)
> +	 * so the quiesce below can wait for them, exactly as
> +	 * bam_channel_stop() does.
> +	 */
> +	bam_channel_flush_batched(channel);

[Severity: Medium]
If channel->err_pending is set from a partial commit failure, will
bam_channel_flush_batched() here (and in bam_channel_stop()) issue orphaned
descriptors to hardware?

When bam_trans_commit() fails partway through a multi-SG or batched commit,
earlier descriptors remain in desc_submitted without DMA_PREP_INTERRUPT or a
completion callback, and trans sits in [committed_id, free_id) without
trans->cancelled set while cleanup is deferred to poll_work.  Flushing
without checking channel->err_pending pushes those partial descriptors into
live BAM hardware and marks the unsubmitted failed transaction pending,
causing bam_channel_trans_quiesce() on TX to stall 1000 ms and fail suspend
with -ETIMEDOUT.

[ ... ]

> +static void bam_suspend(struct ipa_dma *bam)
> +{
> +	u32 channel_id;
> +
> +	/* Stop polling: the clock and power are going away; retiring
> +	 * descriptors after the clocks are off would hand transactions
> +	 * to the endpoint layer.
> +	 */
> +	mutex_lock(&bam->mutex);
> +	bam->poll_disabled =3D true;
> +	mutex_unlock(&bam->mutex);
> +
> +	cancel_delayed_work_sync(&bam->poll_work);
> +
> +	/* Wait for any NAPI the final poll scheduled to finish before the
> +	 * clocks go away; a NAPI run after ipa_power_disable() would touch
> +	 * unclocked registers and hand packets to the endpoint layer.
> +	 */
> +	for (channel_id =3D 0; channel_id < bam->channel_count; channel_id++) {
> +		struct ipa_channel *channel =3D &bam->channel[channel_id];
> +
> +		if (channel->dma_subsys && channel->napi_enabled)
> +			napi_synchronize(&channel->napi);
> +	}
> +}

[Severity: High]
Does bam_suspend() need dmaengine_synchronize() before napi_synchronize()?

CPU0 (ipa_runtime_suspend)          CPU1 (vchan_complete tasklet)
bam_suspend()
  cancel_delayed_work_sync()
  napi_synchronize(&channel->napi)
ipa_power_disable(ipa)
                                    bam_rx_last_result_callback()
                                      napi_schedule(&channel->napi)
                                    bam_channel_poll()  <-- clocks off

bam_chan_process_done_locked() completes descriptors through
vchan_cookie_complete(), which schedules the asynchronous vchan_complete
tasklet rather than running client callbacks inline.  Without
dmaengine_synchronize() to drain that tasklet first, napi_synchronize() can
return before the tasklet schedules NAPI, letting bam_channel_poll() run
after ipa_power_disable() gates clocks and interconnects.

On SoCs where bam_dma_irq() fires, its unsynchronized dma_tasklet can also
call bam_start_dma() without checking bchan->paused after power-off.

[ ... ]

> +/* RX: subtract the DMA residue (bytes not received) from trans->len;
> + * on failure the residue is undefined, so mark cancelled and let the
> + * endpoint layer drop the uninitialized buffer.
> + */
> +static void bam_rx_result_callback(void *arg,
> +				   const struct dmaengine_result *result)
> +{
> +	struct ipa_trans *trans =3D arg;
> +
> +	if (result->result =3D=3D DMA_TRANS_NOERROR)
> +		trans->len -=3D result->residue;
> +	else
> +		trans->cancelled =3D true;
> +}
> +
> +/* RX, last descriptor: account for the residue and mark the DMA data
> + * final (intermediate descriptors complete first, so trans->len is
> + * final here); let NAPI retire it.
> + */
> +static void bam_rx_last_result_callback(void *arg,
> +					const struct dmaengine_result *result)
> +{
> +	struct ipa_trans *trans =3D arg;
> +	struct ipa_channel *channel =3D
> +		&trans->dma_subsys->channel[trans->channel_id];
> +
> +	/* Hold a reference across the stores below.  NAPI can retire and
> +	 * free this transaction as soon as cancelled is set and recycle the
> +	 * slot, so the dma_done store could otherwise land in a freshly
> +	 * allocated transaction.  inc_not_zero: the transaction may already
> +	 * be gone (cancelled and retired without a callback running).
> +	 */
> +	if (!refcount_inc_not_zero(&trans->refcount))
> +		return;
> +
> +	bam_rx_result_callback(arg, result);
> +	/* Pair with the acquire loads in bam_channel_update() */
> +	smp_store_release(&trans->dma_done, true);
> +	napi_schedule(&channel->napi);
> +
> +	ipa_trans_free(trans);
> +}

[Severity: High]
Can holding an extra refcount in bam_rx_last_result_callback() still race
with ring-slot wrap-around and polled_id updates?

CPU0 (vchan_complete tasklet)       CPU1 (bam_channel_poll)
refcount_inc_not_zero(T) (1 -> 2)
bam_rx_result_callback(T)
  T->cancelled =3D true
                                    bam_channel_update() retires T
                                      ipa_trans_free(T) (ref 2 -> 1)
                                    ... 8 more RX completions +
                                        ipa_endpoint_replenish() ...
                                    ipa_channel_trans_alloc()
                                      reuses & zeroes slot T (ref=3D1)
                                      posts new RX page to BAM
smp_store_release(&T->dma_done, 1)
ipa_trans_free(T) (ref 1 -> 0)  <-- frees active RX page during DMA

ipa_channel_trans_alloc() gates slot reuse only on tre_avail (tre_count -
tre_max is 7 on IPA v2.x RX channels) without checking trans->refcount, so 8
subsequent completions and replenishes wrap free_id onto slot T and let CPU0
corrupt and put_page() a newly posted RX page while BAM is DMA-ing into it.

Even without wrap-around, if CPU0 drops the last reference in
ipa_trans_free() concurrently with CPU1 freeing the next transaction in NAP=
I,
both execute unlocked trans_info->polled_id++, risking a lost increment that
breaks later RX quiesce.  Also, bam_rx_result_callback() writes
trans->cancelled =3D true as a plain store before dma_done is published, ra=
cing
with smp_load_acquire(&trans->cancelled) in bam_channel_update().

[ ... ]

> +	if (smp_load_acquire(&channel->stopping) ||
> +	    smp_load_acquire(&channel->suspending) ||
> +	    smp_load_acquire(&channel->err_pending)) {
> +		smp_store_release(&trans->cancelled, true);
> +		return;
> +	}

[Severity: High]
When bam_trans_commit() returns early here, what retires the cancelled
transaction?

Setting trans->cancelled without calling ipa_trans_move_pending() or
napi_schedule() leaves the transaction invisible to bam_channel_update(),
which stops when pending_id =3D=3D committed_id.  Even if
bam_channel_flush_batched() runs afterward, it only calls
dma_async_issue_pending() and never schedules NAPI, and any commit arriving
after the flush never has committed_id advanced at all.

As a result, bam_channel_trans_quiesce() stalls for 1000 ms and aborts
suspend with -ETIMEDOUT, ipa_trans_commit_wait() times out instead of
returning -ECANCELED, and the transaction's SKB/page, DMA mapping, and TRE
credits remain stranded (draining tre_avail to zero on RX if
ipa_endpoint_replenish() keeps looping).

[ ... ]

> +		if (opcode !=3D IPA_CMD_NONE) {
> +			len =3D opcode;
> +			dma_flags |=3D BAM_DMA_PREP_IMM_CMD;
> +		}

[Severity: High]
Where is BAM_DMA_PREP_IMM_CMD defined?

This breaks the build whenever CONFIG_QCOM_IPA is enabled because
drivers/net/ipa/Makefile unconditionally compiles bam.o, while
include/linux/dma/qcom_bam_dma.h only defines BAM_DMA_PREP_CMD and
bam_prep_slave_sg() in drivers/dma/qcom/bam_dma.c only recognizes
BAM_DMA_PREP_CMD.

> +
> +		/* Immediate commands are each a complete BAM transfer (never
> +		 * batched), so mark every command descriptor end-of-transfer;
> +		 * only the last one carries the callback.
> +		 */
> +		if (last_tre || channel->command)
> +			dma_flags |=3D DMA_PREP_INTERRUPT;
> +
> +		desc =3D dmaengine_prep_slave_single(channel->dma_chan, addr, len,
> +						   direction, dma_flags);

[Severity: Medium]
For non-command transfers, can bam_trans_commit() submit the whole
scatterlist with a single dmaengine_prep_slave_sg() call instead of looping
with dmaengine_prep_slave_single()?

bam_prep_slave_sg() already accepts a full scatterlist and sets EOT/INT on
the last descriptor.  Preparing and submitting each fragment separately
performs a GFP_NOWAIT allocation and takes vc->lock per fragment on
fragmented TX skbs, and adds mid-loop allocation failure points that orphan
earlier fragments and trigger a full channel termination.

[ ... ]

> +	smp_store_release(&channel->err_pending, true);
> +	if (!READ_ONCE(channel->dma_subsys->poll_disabled))
> +		schedule_delayed_work(&channel->dma_subsys->poll_work, 0);
> +}

[Severity: Medium]
Is this lockless check of poll_disabled safe against bam_suspend() and
bam_teardown()?

CPU0 (ipa_start_xmit)               CPU1 (ipa_runtime_suspend)
bam_trans_commit() err:
  err_pending =3D true
  READ_ONCE(poll_disabled) -> false
                                    bam_poll_work() retires error
                                    bam_suspend()
                                      poll_disabled =3D true
                                      cancel_delayed_work_sync()
                                    ipa_power_disable(ipa)
  schedule_delayed_work(poll_work)  <-- runs with clocks off

Because ipa_modem_suspend() does not stop or synchronize the netdev TX queue
during system suspend, an in-flight commit failure can pass the READ_ONCE()
check before cancel_delayed_work_sync() completes and then re-arm poll_work
after ipa_power_disable().  Using disable_delayed_work_sync() and
enable_delayed_work() in bam_suspend(), bam_resume(), and bam_teardown()
would close this window.

[ ... ]

> +	for (i =3D 0; i < bam->channel_count; i++) {
> +		struct dma_chan *dma_chan =3D bam->channel[i].dma_chan;
> +
> +		if (dma_chan) {
> +			struct dma_device *dma_dev =3D dma_chan->device;
> +
> +			ret =3D bam_dma_set_config(dma_dev, &ipa_bam_config);
> +			break;
> +		}
> +	}

[Severity: Medium]
Does drivers/net/ipa/Kconfig need "depends on QCOM_BAM_DMA || QCOM_BAM_DMA=
=3Dn"
alongside the existing QCOM_AOSS_QMP dependency?

Both QCOM_IPA and QCOM_BAM_DMA are tristate.  With CONFIG_QCOM_IPA=3Dy and
CONFIG_QCOM_BAM_DMA=3Dm, IS_REACHABLE(CONFIG_QCOM_BAM_DMA) in
include/linux/dma/qcom_bam_dma.h evaluates to false, so bam.o builds against
the inline stubs and bam_dma_set_config() here unconditionally returns
-EOPNOTSUPP at probe.

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index 09cfe169c1995..a57a5d1ac7b0d 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c
> @@ -1854,6 +1854,12 @@ void ipa_endpoint_disable_one(struct ipa_endpoint =
*endpoint)
> =20
>  	if (!endpoint->toward_ipa) {
>  		ipa_endpoint_replenish_disable(endpoint);
> +		/* Wait for a replenish already underway to finish before
> +		 * stopping the channel: it commits (advancing the transaction
> +		 * counters) and would otherwise race the stop's counter
> +		 * updates.  Mirrors ipa_endpoint_teardown_one().
> +		 */
> +		cancel_delayed_work_sync(&endpoint->replenish_work);
>  		ipa_interrupt_suspend_disable(ipa->interrupt, endpoint_id);
>  	}
> =20
> @@ -1875,6 +1881,13 @@ int ipa_endpoint_suspend_one(struct ipa_endpoint *=
endpoint)
> =20
>  	if (!endpoint->toward_ipa) {
>  		ipa_endpoint_replenish_disable(endpoint);
> +		/* Wait for a replenish already underway to finish before
> +		 * suspending the channel: it commits (advancing the
> +		 * transaction counters) and would otherwise race the
> +		 * suspend's counter updates.  Mirrors
> +		 * ipa_endpoint_disable_one().
> +		 */
> +		cancel_delayed_work_sync(&endpoint->replenish_work);
>  		(void)ipa_endpoint_program_suspend(endpoint, true);
>  	}

[Severity: High]
Is cancelling endpoint->replenish_work sufficient to quiesce RX replenishme=
nt
before bam_channel_stop() and bam_channel_suspend()?

ipa_endpoint_replenish() is also invoked directly from NAPI softirq via
ipa_endpoint_trans_complete(), and NAPI is not disabled or synchronized unt=
il
the end of bam_channel_stop() / bam_channel_suspend().  Since
ipa_endpoint_replenish() only checks IPA_REPLENISH_ENABLED once on entry, an
in-flight NAPI replenish can keep allocating and committing RX transactions
concurrently with bam_channel_flush_batched() (corrupting committed_id and
ring counters if a mapping fails), drain remaining TREs into stranded
cancelled slots, or re-arm replenish_work from try_again_later after
cancel_delayed_work_sync() returns.

On TX, ipa_modem_stop() calls ipa_stop() which only uses netif_stop_queue()
rather than netif_tx_disable(), leaving a similar race with an in-flight
ipa_start_xmit().

> diff --git a/drivers/net/ipa/ipa_trans.c b/drivers/net/ipa/ipa_trans.c
> index 7be1eb3eb060b..40bfc650a9ad1 100644
> --- a/drivers/net/ipa/ipa_trans.c
> +++ b/drivers/net/ipa/ipa_trans.c

[ ... ]

> @@ -668,18 +683,23 @@ void ipa_channel_trans_cancel_pending(struct ipa_ch=
annel *channel)
>  	if (trans_id =3D=3D trans_info->committed_id)
>  		return;
> =20
> -	/* Mark all pending transactions cancelled */
> +	/* Mark all pending transactions cancelled.  They retire in
> +	 * order through the transport's channel_update() operation,
> +	 * which retires cancelled transactions without waiting for DMA
> +	 * completion.  The counters must not be advanced here as well:
> +	 * a concurrent update() would then compute deltas against a
> +	 * pending_id that moved underneath it.
> +	 */
>  	do {
>  		struct ipa_trans *trans;
> =20
>  		trans =3D &trans_info->trans[trans_id % channel->tre_count];
> -		trans->cancelled =3D true;
> -	} while (++trans_id !=3D trans_info->committed_id);
> =20
> -	/* All pending transactions are now completed */
> -	trans_info->pending_id =3D trans_info->committed_id;
> +		/* Pair with the acquire loads in the update operations */
> +		smp_store_release(&trans->cancelled, true);
> +	} while (++trans_id !=3D trans_info->committed_id);
> =20
> -	/* Schedule NAPI polling to complete the cancelled transactions */
> +	/* Schedule NAPI polling to retire the cancelled transactions */
>  	napi_schedule(&channel->napi);
>  }

[Severity: Medium]
Can ipa_channel_trans_cancel_pending() race with active NAPI polling when
called from bam_poll_work()'s err_pending path?

CPU0 (bam_poll_work)                CPU1 (bam_channel_poll)
ipa_channel_trans_cancel_pending()
  trans_id =3D pending_id (5)
                                    bam_channel_update()
                                      sees trans[5].dma_done
                                      advances pending_id to 6
                                    ipa_trans_complete(trans[5])
  smp_store_release(
    &trans[5].cancelled, true)
                                      if (trans[5]->cancelled) <-- drops

bam_poll_work() calls bam_channel_trans_cancel() while channel->napi is sti=
ll
enabled and running without bam->mutex.  Marking a slot that NAPI has alrea=
dy
retired as cancelled causes ipa_endpoint_trans_complete() to drop a validly
received packet or ipa_trans_commit_wait() to return -ECANCELED for a comma=
nd
that succeeded.

In addition, pending_id and committed_id are read with plain loads here
instead of snapshotting committed_id once with smp_load_acquire().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D7
