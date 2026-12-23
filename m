Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037060;
	b=q6OQHLsnUKP0oQiI2UpDqbfzK8cI5tj/EElBa3NObqaoM0B7dlgPC5OM73ufSIOJuwIv
	 4nufITJI3Lluw3TNT78ry+dyS+SRK1XuhwWyCS39ytkhv5Jqix8lEsk3Ck7hXy+SAZoe+
	 a9GCOWSWKoCbC06AItlCuB7UmhRpgeiRs9KpMXa4vDIs5SpiYiDAPTmcm/OqvxJHWMgAn
	 yyRkMSF9evjDTR5QC984y2t156JKXb/nrjTHd/hG4C7Y3iQIgM8Q4wZPlKujU+Z+cgYXQ
	 KYzwaxLw7jLw9H1FNqxEJTBPsRMXm2ao11B6aOj3VagGhQXHCn4muFQMIsTP5wrseLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UArHuCOQlbJvZ3zv+7gF6oioL6Aq56G+jtKkMF8AbDo=;
	b=bgaHclYml/KyN/NqUwZ2bUzpxB/mG+pOlQ1aOhbrP2d3dDk5sqb3Ga7soTsz+vp+qZCc
	 cK3Q92ojTgGeSTZ8QezBYqP2F1fVde/GYr9xW6Qxeo4RdfMn+E00P3dEL7QVILnyh3BXt
	 VR9jHObdqs9i3P2yqGLf2d4X8n9pTjJS/WpM1HgWymZ3U33JFM/FfDTMaXkj849x3Ec92
	 5cGmKp8PRW3MUihamThzxSnySVcShQPi3c9d3LrtwGH4wFlzjpq08sIIM+OtLr9cTN1+b
	 KM56x52Vp+RJ2//oYe/Wmm6O/P+og6l5xOc3HAtghhAsARHc93R1yDcspV7NBKSr3OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHLr+Rm7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E07606A31A;
	Wed, 23 Dec 2026 14:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHLr+Rm7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320C81F000D9;
	Wed, 23 Dec 2026 14:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037060;
	bh=UArHuCOQlbJvZ3zv+7gF6oioL6Aq56G+jtKkMF8AbDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cHLr+Rm77FVvGMce/J7yMwdS3iotL5KUPSIsd4ZKLtLNV1liey2SeYmBaLbZJSyMe
	 i/TgVZxJ+slX/ngfJ5XYrADBa0DyICPsBuihSPKz4JE8kss5yuCJXeixvGvxOsg52i
	 fz+BYSExWB4dhOFk63hQ0USCSP13hXY5ilPL6TXWgomvFZFev8sVmc172dpzHn/A1/
	 PBup2yV+Oypz/hGNFoywAfKv9bJL8xtozaI9Bar3PkmpH5LUVqCBtBuGxsygC0lrFl
	 iVXcbhtOj2VKt8QaS44tC8fsNkHW7DE6kiDRW7+ghcFemQ3CKx3c5blJsiT4mPgLrf
	 rBKW6k9DFke0Q==
Message-ID: <sashiko-outbox-286297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/16] net: ipa: refactor GSI code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-2-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-2-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:19 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: ipa: ipa_runtime_suspend() latches runtime_error on
  timeout
- [Medium] net: ipa: gsi_channel_trans_last() skips quiesce when newest
  slot is free
- [Medium] net: ipa: missing ordering on pending_id/polled_id in
  gsi_channel_trans_last()
- [Medium] net: ipa: partial suspend rollback stalls RX replenish on IPA
  v4.0+
- [Medium] net: ipa: ipa_suspend() leaves IRQ disabled on suspend
  failure
- [Medium] net: ipa: timed-out transactions leak because NAPI is
  disabled before reset
- [Medium] net: ipa: timeout teardown reprograms active channel and
  frees live DMA rings
- [Low] net: ipa: commit message misstates
  ipa_channel_trans_cancel_pending() scope
--

commit a3c3b95cd9b3c3a1dd60b5fef83d49eb287de250
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: refactor GSI code

This commit introduces struct ipa_dma and struct ipa_dma_ops to separate
transport-independent channel and transaction handling from GSI-specific
code in preparation for IPA v2.x BAM support.  It also adds bounded
timeouts to ipa_trans_commit_wait() and gsi_channel_trans_quiesce(), with
error propagation on the suspend path.

> Two limitations of the bounded waits are accepted for now.  First, a
> transaction that times out during quiesce is left in flight: its
> completion event never arrives once the channel is stopped, and
> ipa_channel_trans_cancel_pending() only covers transactions that
> were committed but not yet issued, so its buffers and DMA mapping
> leak.

[Severity: Low]
Is this description of ipa_channel_trans_cancel_pending() accurate?  In
ipa_trans.c, gsi_trans_move_committed() advances allocated_id (so
committed-but-unissued transactions sit in [committed_id, allocated_id)),
while ipa_trans_move_pending() advances committed_id right before ringing
the doorbell.  ipa_channel_trans_cancel_pending() iterates
[pending_id, committed_id), which are already-issued pending transactions.

> diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
> index 624649484d627..a17404674de7c 100644
> --- a/drivers/net/ipa/gsi.c
> +++ b/drivers/net/ipa/gsi.c

[ ... ]

> @@ -773,20 +776,24 @@ static void gsi_evt_ring_program(struct ipa_dma *gs=
i, u32 evt_ring_id)
>  }
> =20
>  /* Find the transaction whose completion indicates a channel is quiesced=
 */
> -static struct gsi_trans *gsi_channel_trans_last(struct gsi_channel *chan=
nel)
> +static struct ipa_trans *gsi_channel_trans_last(struct ipa_channel *chan=
nel)
>  {
> -	struct gsi_trans_info *trans_info =3D &channel->trans_info;
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
>  	u32 pending_id =3D trans_info->pending_id;
> -	struct gsi_trans *trans;
> +	/* Acquire pairs with the release store in
> +	 * ipa_channel_trans_alloc(); take one consistent snapshot.
> +	 */
> +	u32 free_id =3D smp_load_acquire(&trans_info->free_id);
> +	struct ipa_trans *trans;
>  	u16 trans_id;
> =20
> -	if (channel->toward_ipa && pending_id !=3D trans_info->free_id) {
> +	if (channel->toward_ipa && pending_id !=3D free_id) {
>  		/* There is a small chance a TX transaction got allocated
>  		 * just before we disabled transmits, so check for that.
>  		 * The last allocated, committed, or pending transaction
>  		 * precedes the first free transaction.
>  		 */
> -		trans_id =3D trans_info->free_id - 1;
> +		trans_id =3D free_id - 1;
>  	} else if (trans_info->polled_id !=3D pending_id) {

[Severity: Medium]
Can trans_info->pending_id reorder after smp_load_acquire(&trans_info->free=
_id)
on ARM64 and let gsi_channel_trans_last() miss an in-flight transaction?

Because smp_load_acquire() is a one-way barrier, the plain load of pending_=
id
before it can move after the acquire load.  NAPI remains enabled during
quiesce, and ipa_modem_stop() calls ipa_stop() (only netif_stop_queue())
directly, so ipa_start_xmit() can still run concurrently:

CPU0 (quiesce)                  CPU1 (xmit / NAPI)
gsi_channel_trans_last()
  free_id =3D smp_load_acquire()
    /* observes N */
                                ipa_channel_trans_alloc() -> N
                                NAPI completes N: pending_id =3D N + 1
                                ipa_channel_trans_alloc() -> N + 1
  load trans_info->pending_id
    /* reordered; sees N + 1 */
  trans_id =3D free_id - 1  <-- retired slot N - 1, refcount 0
  return NULL

Similarly, reading polled_id with a plain load after pending_id allows NAPI
to advance both past the stale pending_id snapshot and select an already
retired slot while newer completions are still active.  Ordering the index
loads against the NAPI updates (e.g. pairing release stores on pending_id a=
nd
polled_id with acquire loads in reverse order) would prevent observing an
inconsistent pair.

[ ... ]

> @@ -799,34 +806,55 @@ static struct gsi_trans *gsi_channel_trans_last(str=
uct gsi_channel *channel)
>  		return NULL;
>  	}
> =20
> -	/* Caller will wait for this, so take a reference */
> +	/* Caller will wait for this, so take a reference - unless the
> +	 * transaction was concurrently retired and released (a timed-out
> +	 * commit_wait() can leave one in flight); taking a reference on
> +	 * a released transaction would resurrect it and double-free its
> +	 * TREs.
> +	 */
>  	trans =3D &trans_info->trans[trans_id % channel->tre_count];
> -	refcount_inc(&trans->refcount);
> +	if (!refcount_inc_not_zero(&trans->refcount))
> +		return NULL;
> =20
>  	return trans;
>  }

[Severity: Medium]
Could returning NULL here skip waiting for an earlier in-flight transaction?

Suppose TX transaction T0 at slot 0 is still pending in hardware, and a lat=
er
transaction T1 at slot 1 is allocated and then freed unused (used_count =3D=
=3D 0,
for example on the ipa_trans_skb_add() error path in ipa_endpoint_skb_tx()).
ipa_trans_free(T1) drops T1->refcount to 0 and increments pending_id by 1,
leaving pending_id !=3D free_id true for T0.  gsi_channel_trans_last() insp=
ects
only free_id - 1 (T1), sees refcount 0, and returns NULL.

gsi_channel_trans_quiesce() then returns 0 without waiting for T0, letting
gsi_channel_stop() stop an active channel prematurely or letting
ipa_runtime_suspend() on IPA < v4.0 gate clocks and interconnects while DMA
is still active.  Scanning backwards across active slots rather than checki=
ng
only the newest one would avoid skipping live transactions.

> -/* Wait for transaction activity on a channel to complete */
> -static void gsi_channel_trans_quiesce(struct gsi_channel *channel)
> +/* Wait for transaction activity on a channel to complete.  The wait is
> + * bounded: a transaction that never completes - e.g. a command that
> + * already timed out - must not stall channel teardown; the caller
> + * stops the channel regardless.  Returns -ETIMEDOUT if the wait ran
> + * out, which callers on the suspend path must act on.
> + */
> +static int gsi_channel_trans_quiesce(struct ipa_channel *channel)
>  {
> -	struct gsi_trans *trans;
> +	struct ipa_trans *trans;
> +	int ret =3D 0;
> =20
>  	/* Get the last transaction, and wait for it to complete */
>  	trans =3D gsi_channel_trans_last(channel);
>  	if (trans) {
> -		wait_for_completion(&trans->completion);
> -		gsi_trans_free(trans);
> +		if (!wait_for_completion_timeout(&trans->completion,
> +						 msecs_to_jiffies(1000))) {
> +			dev_warn(channel->dma_subsys->dev,
> +				 "channel %u transaction not completed\n",
> +				 trans->channel_id);
> +			ret =3D -ETIMEDOUT;
> +		}
> +
> +		ipa_trans_free(trans);
>  	}
> +
> +	return ret;
>  }

[Severity: Medium]
Does a timeout here leak TREs, DMA mappings, and buffers beyond the
wedged-modem teardown path?

After gsi_channel_trans_quiesce() times out, gsi_channel_stop() calls
napi_disable(&channel->napi) before ipa_endpoint_teardown() ->
gsi_channel_reset() -> ipa_channel_trans_cancel_pending() runs.  Because NA=
PI
is already disabled, the napi_schedule() in ipa_channel_trans_cancel_pendin=
g()
is a no-op, so cancelled pending transactions are never polled, unmapped, or
freed.

When ipa_setup() fails from ipa_smp2p_modem_setup_ready_isr(), ipa_dma_exit=
()
is not called, leaving tre_avail permanently decremented and trans_info
indices out of sync across later setup retries.  On ipa_stop()/ipa_open()
cycles, gsi_channel_reset() is not called at all, leaking the buffers and
TREs until driver removal.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_power.c b/drivers/net/ipa/ipa_power.c
> index c572da9e9bc46..55278ecffcbad 100644
> --- a/drivers/net/ipa/ipa_power.c
> +++ b/drivers/net/ipa/ipa_power.c
> @@ -124,11 +124,22 @@ static void ipa_power_disable(struct ipa *ipa)
>  static int ipa_runtime_suspend(struct device *dev)
>  {
>  	struct ipa *ipa =3D dev_get_drvdata(dev);
> +	int ret;
> =20
>  	/* Endpoints aren't usable until setup is complete */
>  	if (ipa->setup_complete) {
> -		ipa_endpoint_suspend(ipa);
> -		gsi_suspend(&ipa->gsi);
> +		ret =3D ipa_endpoint_suspend(ipa);
> +		if (ret) {
> +			/* A channel failed to quiesce: undo the
> +			 * partial suspend and keep the device active;
> +			 * powering down now would gate the clocks and
> +			 * interconnects while DMA is still in flight.
> +			 */
> +			ipa_endpoint_resume(ipa);

[Severity: Medium]
Can calling ipa_endpoint_resume() unconditionally here leave RX buffer
replenishment permanently stalled on IPA v4.0+?

ipa_endpoint_suspend() fails fast on the first error, leaving later channels
in GSI_CHANNEL_STATE_STARTED, while ipa_endpoint_suspend_one() clears
IPA_REPLENISH_ENABLED before ipa_channel_suspend() fails.  On rollback,
ipa_endpoint_resume_one() invokes gsi_channel_start_command() on channels
that never entered STOPPED state, gets -EINVAL, and skips
ipa_endpoint_replenish_enable(), starving the RX ring once in-flight buffers
drain.

ipa_endpoint_resume() also calls ipa_modem_resume() unconditionally, queuing
priv->work even when modem endpoints were never suspended or runtime PM is
disabled under pm_runtime_force_suspend().

> +			return ret;

[Severity: High]
Does returning ret directly here poison runtime PM permanently?

On IPA < v4.0, gsi_channel_trans_quiesce() returns -ETIMEDOUT, and on
IPA v4.0+, gsi_channel_stop_command() can return -EIO or -EINVAL.  In
rpm_suspend(), any error other than -EAGAIN or -EBUSY is latched into
dev->power.runtime_error, and this driver never clears it.

Once latched, every later pm_runtime_get() and pm_runtime_get_sync() fails
with -EINVAL: ipa_start_xmit() permanently drops all TX packets, and
ipa_remove() skips ipa_modem_stop(), ipa_teardown(), and ipa_deconfig()
before freeing struct ipa while the netdev, GSI IRQ, NAPI, and workqueues
remain active.  Converting the failure to -EBUSY or -EAGAIN would abort the
suspend without latching runtime_error.

> +		}

[Severity: Medium]
When ipa_runtime_suspend() returns an error during system suspend, does
ipa_suspend() leave the IPA IRQ disabled?

drivers/net/ipa/ipa_power.c:ipa_suspend() {
	...
	ipa_interrupt_irq_disable(ipa);

	return pm_runtime_force_suspend(dev);
}

Now that ipa_runtime_suspend() can fail, pm_runtime_force_suspend()
propagates the error back to device_suspend(), which leaves
dev->power.is_suspended false and never invokes ipa_resume().  Without a
matching ipa_interrupt_irq_enable(ipa) on error, ipa->interrupt->irq remains
permanently masked.

[ ... ]

> diff --git a/drivers/net/ipa/gsi_trans.c b/drivers/net/ipa/ipa_trans.c
> similarity index 78%
> rename from drivers/net/ipa/gsi_trans.c
> rename to drivers/net/ipa/ipa_trans.c
> index ecd9a3b8754f6..7be1eb3eb060b 100644
> --- a/drivers/net/ipa/gsi_trans.c
> +++ b/drivers/net/ipa/ipa_trans.c

[ ... ]

> @@ -595,58 +600,69 @@ static void __gsi_trans_commit(struct gsi_trans *tr=
ans, bool ring_db)

[ ... ]

>  /* Commit a GSI transaction and wait for it to complete */
> -void gsi_trans_commit_wait(struct gsi_trans *trans)
> +int ipa_trans_commit_wait(struct ipa_trans *trans)
>  {
> +	struct device *dev =3D trans->dma_subsys->dev;
> +	int ret =3D 0;
> +
>  	if (!trans->used_count)
>  		goto out_trans_free;
> =20
>  	refcount_inc(&trans->refcount);
> =20
> -	__gsi_trans_commit(trans, true);
> +	trans->dma_subsys->ops->trans_commit(trans, true);
> =20
> -	wait_for_completion(&trans->completion);
> +	if (!wait_for_completion_timeout(&trans->completion,
> +					 msecs_to_jiffies(100))) {
> +		dev_err(dev, "transaction timeout (ch%u, %u TREs)\n",
> +			trans->channel_id, trans->used_count);
> +		ret =3D -ETIMEDOUT;
> +	}
> =20
>  out_trans_free:
> -	gsi_trans_free(trans);
> +	ipa_trans_free(trans);
> +
> +	return ret;
>  }

[Severity: Medium]
When ipa_trans_commit_wait() returns -ETIMEDOUT during ipa_setup() and the
channel also fails to stop, can the unwind reprogram a live channel and free
its coherent DMA rings while hardware still references them?

If gsi_channel_stop() fails, it returns without disabling the IEOB IRQ or
NAPI, and ipa_endpoint_disable_one() only logs the error.  Teardown then
runs gsi_channel_reset() -> gsi_channel_program() on the still-active
channel, gsi_channel_teardown_one() calls netif_napi_del() while NAPI and
the IRQ are enabled and deallocates the event ring, and ipa_probe() unwinds
to gsi_channel_exit_one(), calling dma_free_coherent() on cmd_pool,
tre_ring, and evt_ring while the hardware channel was never stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D2
