Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275705;
	b=wx9XGYWruSwyNuCaB1tBoMZyZt21CSeLs4SLJgvUwgqyjw+QgG6oMD1xAqNKBBVy+M1X
	 dUpFF8HYX4esHuZJIZReecrZuH1JiRGlxC4sV9ao6/ZEUxupDbSrMPEDG5bsg623Y0Fcr
	 9ey4yfwy6LVjDpOsz0r10PhWrHtIA0Ula3Y7vjrO35XCHISHSwgrbM96R8/G7nPyaNDXX
	 sDTVYybZ7sn8/bk1Sgz0Dr5sEXTiKfKF2cSfn2k9syiA3OtgJGoCE/PpwZiitJ0CP6YmH
	 hZ6YQ56+WhspGt1M7JC71D0EHepfkJgqY/FmLqyrW8xgndjxraou5aZ4wvVMys3jTUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4HMzn5OdnWu8zYAYl0jGF6v7gyfuS9onXRniCImomNE=;
	b=tD7eLfTgvlQ98SW3lUDRXugWn5LKkS+cIMMwUnkXtQV3hN4pcLYecRFvP9MuVHxxct+G
	 tXWeTC9J+WlHw6avH3jpDVUL5KZe3QznVjO9JvkVTxshCALmB+2dei2kHo1zqKV8z5juD
	 2FjtWzLH5iKi7kJKky//3KUfLpEXWMs1nbwiO5x3zMffyhrjlupN67bX3oVF3n3bRuIax
	 Uw2OTtMfmlToPGyPfNqYJb3ZwfYOePZb+OdYMNXPAXF0Sq7zuJJNiJ2c2iWud9GRVCjGI
	 aykNRID08ls/H7yWGVloHx3Z7xQ3y4zjnRRYyI4CKUMYTpmhTxHRO1wxa7FjIJ/uT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv6rAU+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE44606A684;
	Mon, 14 Dec 2026 19:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv6rAU+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF5FB1F01567;
	Mon, 14 Dec 2026 19:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275705;
	bh=4HMzn5OdnWu8zYAYl0jGF6v7gyfuS9onXRniCImomNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mv6rAU+BZJdEzkxfPhiIsXSNAzvf9JtAzkDrNkJZZpTFHbwmMzX8MnPAJmM3tNamp
	 MTVQ483bYihQDTwbc7jJK7flL/BTIKeqmP5NsMpiN5aRlyUPHTbgTTnccM3JbUAHJ+
	 5m8TGCh5Cv1OmsKRpbzgV2tUcecbzQHhuWyvkrV7lS1TdFIoHDDhqOFZiM+qM0kDDe
	 wk1wi+EWCtRyjb1AVIYLyithnnSMBFsngwbSnevlTLcymi4/q9Ckcjcw8eapQb/jR6
	 jM0KSp37GTcGbE0arPzwtJCFmqgHoaWFNDms4Yv8V/AXVHX2LFUDeU2+bBoCrD4fBQ
	 +QRaRIWG2YZWQ==
Message-ID: <sashiko-outbox-269338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/16] net: ipa: add support for using BAM as a DMA
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-7-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-7-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:04 +0000

Thank you for your contribution! Sashiko AI review found 21 potential
issues to consider:
- [High] net: ipa: undefined BAM_DMA_PREP_IMM_CMD in bam_trans_commit()
  breaks build
- [High] net: ipa: bam_suspend() does not sync BAM tasklets or NAPI
  before power-off
- [High] net: ipa: bam_rx_result_callback() sets cancelled before
  dma_done
- [High] net: ipa: bam_channel_stop() misses NAPI sync, causing netdev
  UAF
- [High] net: ipa: unlocked committed_id update in bam_channel_stop()
  and cancel
- [High] net: ipa: TX cancel triggers BQL underflow BUG_ON in
  dql_completed()
- [High] net: ipa: bam_poll_work() error recovery races live TX/RX
  submissions
- [High] net: ipa: bam_channel_update() calls netdev_completed_queue()
  per packet
- [High] net: ipa: missing release/acquire ordering on
  trans_info->committed_id
- [High] net: ipa: BAM cancel races with NAPI polling and advancing
  committed_id
- [Medium] net: ipa: missing QCOM_BAM_DMA Kconfig dependency breaks
  vmlinux link
- [Medium] net: ipa: bam_channel_trans_quiesce() skips polled TX check
  on TX channels
- [Medium] net: ipa: bam_channel_suspend() omits TX batch flush before
  quiescing
- [Medium] net: ipa: bam_trans_commit() issues orphaned SGL fragments
  after error
- [Medium] net: ipa: bam_trans_commit() error path ignores poll_disabled
  and races flag
- [Medium] net: ipa: data race on polled_id in
  bam_channel_trans_quiesce()
- [Medium] net: ipa: bam_trans_commit() sets RX trans->len after
  dmaengine_submit()
- [Medium] net: ipa: bam_trans_commit() submits each SG fragment
  individually
- [Medium] net: ipa: bam_poll_work() polls every 2 ms, defeating BAM
  runtime PM
- [Medium] net: ipa: bam_channel_stop() races with RX replenish on ring
  indices
- [Medium] net: ipa: bam_teardown() disables NAPI before cancelled
  transactions drain
--

commit eab16e1cf3e2b91e981cad94f4d0d06b7d3ef270
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for using BAM as a DMA transport

This commit adds the BAM DMA transport backend for IPA v2.x using the
dmaengine API and a 2 ms polling workqueue, and updates GSI and IPA
transaction cancellation so cancelled transactions retire through each
transport's channel_update() path.

> diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
> new file mode 100644
> index 0000000000000..b9ffe12c19214
> --- /dev/null
> +++ b/drivers/net/ipa/bam.c
> @@ -0,0 +1,834 @@

[ ... ]

> +/* Retire transactions whose DMA completion callbacks have run */
> +static void bam_channel_update(struct ipa_channel *channel)
> +{
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +	struct ipa_trans *trans;
> +	u16 trans_id;
> +
> +	/* Nothing to do if there are no pending transactions */
> +	if (trans_info->pending_id =3D=3D trans_info->committed_id)
> +		return;
> +
> +	trans_id =3D trans_info->pending_id % channel->tre_count;
> +	trans =3D &trans_info->trans[trans_id];
> +
> +	/*
> +	 * Retire in order, and only once the DMA completion callbacks
> +	 * have run (they finalize the RX residue and cancellation
> +	 * status; the engine marks a descriptor complete before the
> +	 * tasklet runs the callbacks).  Cancelled transactions are
> +	 * retired without waiting: no callbacks will run for them.
> +	 */
> +	if (!smp_load_acquire(&trans->dma_done) &&
> +	    !smp_load_acquire(&trans->cancelled)) /* pairs with release stores =
*/
> +		return;

[Severity: High]
Can bam_channel_update() observe stale dma_done or cancelled flags from a
previous ring cycle on weakly-ordered CPUs?

ipa_channel_trans_alloc() clears the reused slot with memset(), and
ipa_trans_move_pending() updates trans_info->committed_id with a plain store
(on command channels, before any dmaengine call).  Here bam_channel_update()
(and gsi_channel_update() in drivers/net/ipa/gsi.c) reads committed_id with=
 a
plain load and indexes trans via pending_id, so there is no address
dependency ordering dma_done or cancelled after committed_id.

On ARM64, the polling CPU can observe the new committed_id together with a
stale true flag from the prior cycle and prematurely unmap and free an acti=
ve
transaction while it is still being submitted.  Pairing smp_store_release()
on committed_id in ipa_trans_move_pending() with smp_load_acquire() in
bam_channel_update() and gsi_channel_update() would close this.

> +	/* For TX channels report what this completion represents up the
> +	 * network stack before marking the transaction complete.  (For RX
> +	 * channels the received byte count has already been recorded in
> +	 * trans->len by the DMA completion callbacks.)
> +	 */
> +	if (channel->toward_ipa)
> +		gsi_trans_tx_completed(trans);
> +
> +	ipa_trans_move_complete(trans);
> +}

[Severity: High]
Does retiring only one transaction per bam_channel_update() call break BQL =
on
TX channels?

bam_channel_poll() invokes bam_channel_update() on every iteration because
ipa_trans_move_polled() immediately advances completed_id to match
pending_id, so gsi_trans_tx_completed() calls netdev_completed_queue() once
per packet instead of once per NAPI completion batch.  Calling
dql_completed() per packet clears dql->prev_ovlimit on intermediate
completions before inprogress reaches zero, preventing BQL limit growth and
stalling TX throughput to roughly two MTU packets per polling interval.

Advancing across all consecutive completed transactions in
bam_channel_update() and calling gsi_trans_tx_completed() and
ipa_trans_move_complete() once for the last one would match the BQL contrac=
t.

[ ... ]

> +		/*
> +		 * A commit failed on this channel (flagged from
> +		 * softirq): terminate and retire in-flight transactions
> +		 * as cancelled.  Must run in process context -
> +		 * terminating may sleep, and the cancel takes the
> +		 * mutex.
> +		 */
> +		if (channel->err_pending) {
> +			channel->err_pending =3D false;
> +
> +			dmaengine_terminate_sync(channel->dma_chan);
> +			bam_channel_trans_cancel(bam, channel);
> +		}

[Severity: High]
Can err_pending recovery in bam_poll_work() race with live TX and RX
submissions and cause a use-after-free?

When bam_trans_commit() fails, it leaves TX and RX producers running while
bam_poll_work() resets the BAM pipe and cancels transactions up to free_id:

CPU0 (producer)                   CPU1 (bam_poll_work / NAPI)
ipa_channel_trans_alloc()
  trans->used_count =3D 0
  free_id++
                                  bam_poll_work()
                                    dmaengine_terminate_sync(...)
                                    bam_channel_trans_cancel(...)
                                      ipa_trans_move_pending(trans)
                                      trans->cancelled =3D true
                                  bam_channel_poll()
                                    ipa_trans_complete(trans)
                                      ipa_trans_free(trans)  <-- frees slot
bam_trans_commit(trans)                                          under prod=
ucer
  dmaengine_submit(...)           <-- UAF / ring corruption

If ipa_trans_free() runs while used_count is still zero, it also
double-increments committed_id, pending_id, and completed_id.  If the
producer already mapped the buffer, NAPI unmaps and frees the SKB or page
while descriptors referencing it are still being submitted.

> +		bam_dma_poll(channel->dma_chan);
> +	}
> +
> +	/*
> +	 * Re-arm under the mutex: suspend/teardown set poll_disabled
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
Does polling every channel every 2 ms defeat bam_dma_poll()'s idle skip and
BAM runtime PM?

Enabled RX channels always keep buffers posted on bchan->desc_list, so
bam_dma_poll() never treats them as idle.  Every 2 ms it takes bchan->vc.lo=
ck,
reads and writes BAM MMIO registers, and calls pm_runtime_resume_and_get()
followed by pm_runtime_put_autosuspend(), refreshing last_busy and keeping
BAM's 100 ms autosuspend timer from expiring while IPA is awake.

[ ... ]

> +static void bam_teardown(struct ipa_dma *bam)
> +{
> +	mutex_lock(&bam->mutex);
> +	bam->poll_disabled =3D true;
> +	mutex_unlock(&bam->mutex);
> +
> +	cancel_delayed_work_sync(&bam->poll_work);
> +	bam_channel_teardown(bam);
> +}

[Severity: Medium]
Can bam_teardown() disable NAPI before all cancelled RX transactions finish
draining, leaking pages and DMA mappings?

During ipa_teardown(), ipa_endpoint_teardown() calls bam_channel_reset(),
which marks up to 249 posted RX transactions cancelled and schedules NAPI
asynchronously, and then bam_teardown() immediately calls napi_disable().
Because bam_channel_poll() retires at most one 64-entry budget per call and
__napi_poll() forces napi_complete() without repolling once
NAPI_STATE_DISABLE is pending, up to 185 cancelled transactions per RX
channel never reach ipa_trans_complete().

bam_channel_exit_one() then frees the transaction array without calling
dma_unmap_sg() or releasing the RX pages.

[ ... ]

> +	if (channel->toward_ipa) {
> +		if (trans_info->pending_id =3D=3D trans_info->free_id)
> +			return;
> +
> +		trans_id =3D trans_info->free_id - 1;
> +	} else {
> +		if (trans_info->polled_id =3D=3D trans_info->pending_id)
> +			return;
> +
> +		trans_id =3D trans_info->pending_id - 1;
> +	}

[Severity: Medium]
On TX channels, shouldn't bam_channel_trans_quiesce() still check
polled_id !=3D pending_id when pending_id =3D=3D free_id?

Unlike gsi_channel_trans_last(), the channel->toward_ipa branch returns
immediately when pending_id =3D=3D free_id even if bam_channel_update() alr=
eady
marked the last TX transaction complete while bam_channel_poll() has not yet
finished ipa_trans_complete() and ipa_trans_free().  bam_channel_stop() can
then return while TX DMA unmapping and SKB freeing are still running in NAP=
I.

[ ... ]

> +	if (!refcount_inc_not_zero(&trans->refcount))
> +		return;
> +
> +	if (!wait_for_completion_timeout(&trans->completion,
> +					 msecs_to_jiffies(1000)))
> +		dev_warn(channel->dma_subsys->dev,
> +			 "channel %u transaction %u not completed\n",
> +			 trans->channel_id, trans_id);
> +
> +	ipa_trans_free(trans);
> +}

[Severity: Medium]
Is there a data race on trans_info->polled_id when
bam_channel_trans_quiesce() calls ipa_trans_free() concurrently with NAPI?

bam_channel_trans_quiesce() runs in process context while bam_channel_poll()
is still active on another CPU:

CPU0 (bam_channel_trans_quiesce)  CPU1 (bam_channel_poll)
refcount_inc_not_zero(&T0)
wait_for_completion_timeout(&T0)
                                  ipa_trans_complete(T0)
                                    complete(&T0->completion)
                                    ipa_trans_free(T0) (ref 2 -> 1)
                                  ipa_trans_complete(T1)
                                    ipa_trans_free(T1) (ref 1 -> 0)
ipa_trans_free(T0) (ref 1 -> 0)       trans_info->polled_id++
  trans_info->polled_id++         <-- data race / lost increment

Because polled_id is a plain u16 updated without a lock, a lost increment
leaves it permanently behind pending_id and causes later RX quiesce calls to
wait 1000 ms on an uncompleted buffer.

[ ... ]

> +	if (trans_info->committed_id !=3D trans_info->free_id) {
> +		struct ipa_trans *trans;
> +
> +		trans =3D &trans_info->trans[(trans_info->free_id - 1) %
> +					   channel->tre_count];
> +		ipa_trans_move_pending(trans);
> +	}

[Severity: High]
Can calling ipa_trans_move_pending() here and in bam_channel_stop() without
producer exclusion corrupt trans_info->committed_id?

Neither function synchronizes with active producers (for example,
ipa_modem_stop() calls ipa_stop(), which only calls netif_stop_queue() rath=
er
than netif_tx_disable(), while ipa_start_xmit() can still be in flight).  If
bam_trans_commit() and bam_channel_stop() or bam_channel_trans_cancel() run
ipa_trans_move_pending() concurrently, the non-atomic
delta =3D trans_index - trans_info->committed_id + 1 can underflow once the
other thread advances committed_id past trans_index + 1, jumping committed_=
id
ahead by up to tre_count - 1 unallocated slots.

> +	mutex_lock(&bam->mutex);
> +	ipa_channel_trans_cancel_pending(channel);
> +	mutex_unlock(&bam->mutex);
> +}

[Severity: High]
Can cancelling a failed or batched TX transaction trigger a BQL BUG_ON panic
in dql_completed()?

On a failed non-command TX commit, bam_trans_commit() jumps to err: before
calling gsi_trans_tx_committed(), leaving trans->byte_count at 0.  When
bam_channel_trans_cancel() moves it to pending and bam_channel_update() cal=
ls
gsi_trans_tx_completed(), trans->byte_count - channel->compl_byte_count
underflows to nearly 4 GiB and panics at
BUG_ON(count > num_queued - dql->num_completed) in dql_completed().

Batched TX transactions (ring_db =3D=3D false) were also never reported via
gsi_trans_tx_queued(), so moving them to pending here without calling
gsi_trans_tx_queued() trips the same BUG_ON when retired.

[ ... ]

> +	if (trans_info->committed_id !=3D trans_info->free_id) {
> +		struct ipa_trans *trans;
> +
> +		trans =3D &trans_info->trans[(trans_info->free_id - 1) %
> +					   channel->tre_count];
> +
> +		if (channel->toward_ipa)
> +			gsi_trans_tx_queued(trans);
> +
> +		ipa_trans_move_pending(trans);
> +		dma_async_issue_pending(channel->dma_chan);
> +	}

[Severity: Medium]
Can bam_channel_stop() race with an active RX ipa_endpoint_replenish() and
double-increment committed_id?

ipa_endpoint_disable_one() calls ipa_endpoint_replenish_disable(), which on=
ly
clears IPA_REPLENISH_ENABLED without waiting for an already-running
ipa_endpoint_replenish() holding IPA_REPLENISH_ACTIVE to exit.  If
bam_channel_stop() runs after ipa_channel_trans_alloc() increments free_id
(with used_count =3D=3D 0), it advances committed_id past that uncommitted =
slot;
if ipa_endpoint_replenish_one() then fails and calls ipa_trans_free(), the
!trans->used_count path increments committed_id a second time past free_id.

[ ... ]

> +	bam_channel_trans_quiesce(channel);
> +
> +	return dmaengine_pause(channel->dma_chan);
> +}

[Severity: High]
Does returning from bam_channel_stop() without disabling or synchronizing N=
API
allow a net_device use-after-free during ipa_modem_stop()?

Unlike gsi_channel_stop(), bam_channel_stop() leaves channel->napi enabled
and bam->poll_work running, and bam_dma_poll() does not check bchan->paused.
During ipa_modem_stop(), unregister_netdev() does not stop channel->napi
because it is attached to bam->dummy_dev, and free_netdev() runs right after
clearing endpoint->netdev:

CPU0 (ipa_modem_stop)             CPU1 (bam_poll_work / NAPI)
ipa_stop() -> bam_channel_stop()
  dmaengine_pause(...)
                                  bam_dma_poll() -> vchan_complete()
                                    napi_schedule(&channel->napi)
unregister_netdev(netdev)
priv->rx->netdev =3D NULL
free_netdev(netdev)
                                  bam_channel_poll()
                                    ipa_endpoint_skb_build()
                                      netif_receive_skb(netdev)  <-- UAF

[ ... ]

> +static int bam_channel_suspend(struct ipa_dma *bam, u32 channel_id)
> +{
> +	struct ipa_channel *channel =3D &bam->channel[channel_id];
> +	int ret;
> +
> +	/*
> +	 * Drain, pause, then wait for NAPI: after ipa_power_disable()
> +	 * turns the IPA clocks off, no code may write to the IPA or BAM
> +	 * registers or hand packets to the endpoint layer.
> +	 */
> +	bam_channel_trans_quiesce(channel);
> +
> +	ret =3D dmaengine_pause(channel->dma_chan);
> +
> +	napi_synchronize(&channel->napi);
> +
> +	return ret;
> +}

[Severity: Medium]
Should bam_channel_suspend() flush batched TX transactions before calling
bam_channel_trans_quiesce(), as bam_channel_stop() does?

If ipa_endpoint_skb_tx() commits with netdev_xmit_more() and a subsequent
packet in the batch is rejected before ringing the doorbell, unissued
descriptors remain in vc.desc_submitted with committed_id !=3D free_id.
bam_channel_trans_quiesce() then waits 1000 ms on free_id - 1 which was nev=
er
issued to BAM hardware, stalling suspend with a warning and leaving the
descriptors stranded across suspend and resume.

[ ... ]

> +static void bam_suspend(struct ipa_dma *bam)
> +{
> +	/*
> +	 * Stop polling: the clock and power are going away; retiring
> +	 * descriptors after the clocks are off would hand transactions
> +	 * to the endpoint layer.
> +	 */
> +	mutex_lock(&bam->mutex);
> +	bam->poll_disabled =3D true;
> +	mutex_unlock(&bam->mutex);
> +
> +	cancel_delayed_work_sync(&bam->poll_work);
> +}

[Severity: High]
Can BAM tasklets or channel NAPI still run after bam_suspend() returns and
ipa_power_disable() turns off IPA clocks and interconnects?

ipa_runtime_suspend() calls ipa_endpoint_suspend() (bam_channel_suspend())
before bam_suspend().  Because bam->poll_work is still running during
bam_channel_suspend(), its final run can schedule both vchan_complete and
dma_tasklet:

CPU0 (ipa_runtime_suspend)        CPU1 (bam_poll_work / softirq)
bam_channel_suspend()
  dmaengine_pause(...)
  napi_synchronize(...)
                                  bam_poll_work() -> bam_dma_poll()
                                    vchan_cookie_complete()
                                    tasklet_schedule(&bdev->task)
bam_suspend()
  cancel_delayed_work_sync(...)
ipa_power_disable(ipa)
                                  vchan_complete() -> napi_schedule()
                                  dma_tasklet() -> bam_start_dma()
                                    writel(..., BAM_P_EVNT_REG)  <-- uncloc=
ked

bam_suspend() does not synchronize the DMA channels (bchan->vc.task and
bdev->task) or call napi_synchronize() afterward, so completed transactions=
 can
still reach the endpoint layer and dma_tasklet() (which does not check
bchan->paused) can write BAM_P_EVNT_REG after power-off.

[ ... ]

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
> +	bam_rx_result_callback(arg, result);
> +	/* Pair with the acquire loads in bam_channel_update() */
> +	smp_store_release(&trans->dma_done, true);
> +	napi_schedule(&channel->napi);
> +}

[Severity: High]
Can setting trans->cancelled =3D true in bam_rx_result_callback() before
smp_store_release(&trans->dma_done, true) corrupt a recycled transaction
slot?

bam_channel_update() retires a transaction as soon as either dma_done or
cancelled is true, and the callback holds no extra reference on trans:

CPU0 (bam_rx_last_result_callback)  CPU1 (bam_channel_poll)
bam_rx_result_callback()
  trans->cancelled =3D true
                                    bam_channel_update()
                                      sees trans->cancelled =3D=3D true
                                    ipa_trans_complete() -> ipa_trans_free()
                                    ipa_endpoint_replenish()
                                      ipa_channel_trans_alloc() (reuses slo=
t)
smp_store_release(&trans->dma_done,
                  true)             <-- corrupts new active RX trans

On an RX DMA error, NAPI can free and reallocate the ring slot before
dma_done is stored, causing the store to mark a freshly posted RX buffer do=
ne
so NAPI unmaps and frees its page while BAM is still DMA-ing into it.
trans->cancelled =3D true is also a plain store racing with
smp_load_acquire(&trans->cancelled).

[ ... ]

> +		if (opcode !=3D IPA_CMD_NONE) {
> +			len =3D opcode;
> +			dma_flags |=3D BAM_DMA_PREP_IMM_CMD;
> +		}

[Severity: High]
Does BAM_DMA_PREP_IMM_CMD break the build whenever CONFIG_QCOM_IPA is
enabled?

BAM_DMA_PREP_IMM_CMD is not defined anywhere in the tree;
include/linux/dma/qcom_bam_dma.h only defines BAM_DMA_PREP_CMD, and
drivers/dma/qcom/bam_dma.c only checks BAM_DMA_PREP_CMD.

[ ... ]

> +		desc =3D dmaengine_prep_slave_single(channel->dma_chan, addr, len,
> +						   direction, dma_flags);
> +		if (!desc) {
> +			dev_err_ratelimited(trans->dma_subsys->dev,
> +					    "BAM prep failed: channel %u, %u bytes, flags 0x%lx\n",
> +					    trans->channel_id, len, dma_flags);
> +			goto err;
> +		}
> +
> +		if (direction =3D=3D DMA_DEV_TO_MEM) {
> +			/* RX: the result callbacks account for the residue */
> +			desc->callback_result =3D last_tre ?
> +				bam_rx_last_result_callback :
> +				bam_rx_result_callback;
> +			desc->callback_param =3D trans;
> +		} else if (last_tre) {
> +			desc->callback =3D bam_trans_callback;
> +			desc->callback_param =3D trans;
> +		}
> +
> +		desc->cookie =3D dmaengine_submit(desc);

[Severity: Medium]
For non-command transfers, can bam_trans_commit() call
dmaengine_prep_slave_sg() once per transaction instead of preparing and
submitting each scatterlist entry individually?

bam_prep_slave_sg() already handles multi-entry scatterlists in a single
struct bam_async_desc.  Calling dmaengine_prep_slave_single() and
dmaengine_submit() in a loop performs O(nr_frags) GFP_NOWAIT allocations,
vc->lock spinlock round trips, and virt-dma completions for every fragmented
TX skb when NETIF_F_SG is enabled.

[ ... ]

> +	if (!channel->command) {
> +		trans->len =3D byte_count;
> +		if (channel->toward_ipa)
> +			gsi_trans_tx_committed(trans);
> +	}

[Severity: Medium]
Can setting trans->len after dmaengine_submit() cause an RX length underflow
or overwrite the received byte count?

If bam_channel_stop() runs while an active RX ipa_endpoint_replenish() is
between dmaengine_submit() and trans->len =3D byte_count, bam_channel_stop()
issues the descriptor while trans->len is still 0.  If
bam_rx_result_callback() runs before trans->len =3D byte_count,
trans->len -=3D result->residue underflows to near 4 GiB (causing out-of-bo=
unds
reads in ipa_endpoint_status_parse() or skb_over_panic()); otherwise
trans->len =3D byte_count overwrites the received length with the full buff=
er
size.

Initializing trans->len before submitting descriptors, as done for command
channels, would avoid this.

> +	/*
> +	 * Mark pending and issue the queued descriptors.  Like the GSI
> +	 * transport, batching-committed transactions are issued with the
> +	 * batch's last transaction or when TRE credits run out.
> +	 */
> +	if (!channel->command &&
> +	    (ring_db || !atomic_read(&channel->trans_info.tre_avail))) {
> +		if (channel->toward_ipa)
> +			gsi_trans_tx_queued(trans);
> +
> +		ipa_trans_move_pending(trans);
> +		dma_async_issue_pending(channel->dma_chan);
> +	}

[Severity: Medium]
If bam_trans_commit() fails partway through a multi-fragment TX scatterlist,
can the next TX packet issue the orphaned fragments and corrupt the frame?

When dmaengine_prep_slave_single() or dmaengine_submit() fails on fragment
i > 0, fragments 0..i-1 remain queued in vc.desc_submitted without
end-of-transfer or callbacks while cleanup is deferred to bam_poll_work().
Because bam_trans_commit() never checks channel->err_pending on entry, the
next softirq TX packet queues its descriptors behind the orphaned fragments
and calls dma_async_issue_pending(), causing BAM hardware to transmit the
truncated fragments concatenated with the next packet.

> +err:
> +	/*
> +	 * Descriptors submitted before the failure are orphaned.
> +	 * Cleanup (terminate + retire as cancelled) may sleep and takes
> +	 * the mutex, and a commit can fail in softirq, so flag the
> +	 * channel and let the polling work clean up; the transaction
> +	 * stays pending until then.
> +	 */
> +	channel->err_pending =3D true;
> +	schedule_delayed_work(&channel->dma_subsys->poll_work, 0);
> +}

[Severity: Medium]
Can this error path re-arm bam->poll_work after bam_suspend() or
bam_teardown() has already cancelled it?

schedule_delayed_work(&channel->dma_subsys->poll_work, 0) does not check
bam->poll_disabled or synchronize with bam->mutex.  During bam_teardown(),
cancel_delayed_work_sync(&bam->poll_work) runs before bam_channel_teardown()
disables NAPI, so an in-flight bam_channel_poll() -> ipa_endpoint_replenish=
()
-> bam_trans_commit() hitting err: can re-arm poll_work to run after
bam_exit() and kfree(ipa) (use-after-free); during runtime suspend, an
in-flight replenish_work can likewise re-arm poll_work after
ipa_power_disable().

Also, if (channel->err_pending) { channel->err_pending =3D false; ... } in
bam_poll_work() is a non-atomic check-then-clear that can lose a concurrent
error flag set here.

[ ... ]

> +	ret =3D -ENODEV;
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
Does calling bam_dma_set_config() here and bam_dma_poll() in bam_poll_work()
break linking vmlinux when CONFIG_QCOM_IPA=3Dy and CONFIG_QCOM_BAM_DMA=3Dm?

drivers/net/ipa/Kconfig has no depends on QCOM_BAM_DMA || QCOM_BAM_DMA=3Dn,=
 and
include/linux/dma/qcom_bam_dma.h guards both declarations with
IS_ENABLED(CONFIG_QCOM_BAM_DMA), which is true when QCOM_BAM_DMA=3Dm.  Buil=
t-in
ipa.o then fails to link against symbols exported only from qcom_bam_dma.ko.

> diff --git a/drivers/net/ipa/ipa_trans.c b/drivers/net/ipa/ipa_trans.c
> index 32f51ba211cde..3e02268092ee4 100644
> --- a/drivers/net/ipa/ipa_trans.c
> +++ b/drivers/net/ipa/ipa_trans.c

[ ... ]

> @@ -664,18 +673,24 @@ void ipa_channel_trans_cancel_pending(struct ipa_ch=
annel *channel)
>  	if (trans_id =3D=3D trans_info->committed_id)
>  		return;
> =20
> -	/* Mark all pending transactions cancelled */
> +	/*
> +	 * Mark all pending transactions cancelled.  They retire in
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

[Severity: High]
On BAM channels, can ipa_channel_trans_cancel_pending() race with active NA=
PI
polling and chase an advancing committed_id, cancelling live DMA buffers?

Unlike GSI, BAM leaves NAPI enabled across bam_channel_reset() and
bam_poll_work() error recovery, and neither caller synchronizes NAPI before
cancelling.  On an active RX channel during err_pending recovery:

CPU0 (bam_poll_work)              CPU1 (bam_channel_poll)
ipa_channel_trans_cancel_pending()
  trans[T0]->cancelled =3D true
                                  ipa_trans_complete(T0)
                                    ipa_endpoint_trans_complete(T0)
                                      ipa_endpoint_replenish()
                                        bam_trans_commit(T_new)
                                          dma_async_issue_pending()
                                          committed_id++
  while (++trans_id !=3D committed_id)
    trans[T_new]->cancelled =3D true  <-- cancels live DMA buffer
                                  ipa_trans_complete(T_new)
                                    dma_unmap_sg() / put_page()  <-- DMA UAF

Because the loop re-reads live trans_info->committed_id on every iteration,
it marks freshly submitted RX buffers as cancelled so NAPI unmaps and frees
their pages while BAM hardware is still DMA-ing into them, and continuous
replenishment can livelock bam_poll_work() while holding bam->mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D7
