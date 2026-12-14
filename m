Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275702;
	b=mBjnhtfIhFgdmI/g6kL5gdouT7qW86DU7yjd86Wo0Ch2xg5dSUOSEiapaW9LScXKlS3G
	 geVnQf3v7BJtroq9LAWUKgIuXBLyCgABq3vi300KO1tQ2PVSscbxUx/bITJmwbZO83yDF
	 5eBANN4pUJD7w+LlWZ0e219hnXynEGLqEowFgm6z0bvE3V9arfwMgCdMW0S67rj03BW9v
	 4bd4xDWQ8o/N2Gm2Cle901WApBvP6DEXy3gbyPcVRQzCGXPCyk9n16ioWwYk33R1Jzql4
	 nrBMKV66emtcCwZHeFDrKVQFNQ7134b3svPfo0wcscI8APHFSstxvqiDQfprVoB6jXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6gCXFSTaZAeBPXykAw1YlC6rxLabqr75z8DtYtYwqKE=;
	b=cyErTXre3NRDtjJTXZeEf5SgNdzoi/Zj5ouDRLdPOdc7o+K1jMQsdbsSP87QeFw9LQlD
	 lThYeW2mNEKSudfmfddBRFRN/jXV8p/9WJY8SPpdAYCVmORpNszyvMoLkw24aO/69BSjp
	 H5+FM7a6ZSKGODSfrdqq3lwxH9Hztwmxbzwkue16B4G+HDKNGv8wZtGmUouhDb9SIYQe6
	 3n9Bko4Q8G764tNSMWhESY5hRfmxB/Q/n5s4WHCJA1Q4XsIKbOsXRsP9iS5rgoJrPDhUP
	 iV7oa7YffeMLEIzIzN7ISIwwmvaPWt8bVhCCi/CbCeMYkTSsLknDRE68Do4muWL9m5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sqw6/kR9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0080606A326;
	Mon, 14 Dec 2026 19:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sqw6/kR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C401F01567;
	Mon, 14 Dec 2026 19:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275702;
	bh=6gCXFSTaZAeBPXykAw1YlC6rxLabqr75z8DtYtYwqKE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sqw6/kR9EPx95EEXgzpwZOq9F0m07pcAyB4V9aJsQkSS5/Ii8Hro3a/gcwqEbCg/P
	 K0NGhw1pwae8+05GtMhFXp18euHMEj3ZExB0dFZoLV7420wo0z8GAUc40ED9mltUho
	 jvacFpKdLyn2wcYMFCJe3w6wI09L0f3FSS13OYUEKZg8HzNQRYQb3eg2r1imaLrHC3
	 fhSzDatrCeL6hi+flRO85SOSPdD7p3vD6CtcE5/QybJK78zwQlXEjYiYVI4jHPMVBU
	 kIwZgUysRgC5vmZTpyQSRQyH0/3BRp6gQ75wc3bErZH+kkznckLgyXfcVzcrq1IGQP
	 V7mxEtZkr7U9w==
Message-ID: <sashiko-outbox-269333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/16] net: ipa: refactor GSI code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-2-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-2-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: ipa: gsi_channel_trans_quiesce() timeout leaks
  DMA/buffers and races PM
- [Medium] net: ipa: gsi_channel_trans_last() lacks barriers and skips
  quiesce on NULL
- [Medium] net: ipa: gsi_channel_trans_quiesce() timeout lets suspend
  gate active DMA
- [Medium] net: ipa: timeout teardown reprograms active channel and
  frees live DMA rings
--

commit 3e543dc9a3aa9ada022a2aef57034f8cbfa7f891
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: refactor GSI code

This commit introduces struct ipa_dma and struct ipa_dma_ops to decouple
common DMA, channel, and transaction handling from GSI in preparation for
IPA v2.x BAM support, renames the shared headers and symbols accordingly,
and adds bounded timeouts to ipa_trans_commit_wait() and
gsi_channel_trans_quiesce().

> diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
> index 624649484d627..589c52d05911a 100644
> --- a/drivers/net/ipa/gsi.c
> +++ b/drivers/net/ipa/gsi.c

[ ... ]

> @@ -773,11 +776,11 @@ static void gsi_evt_ring_program(struct gsi *gsi, u=
32 evt_ring_id)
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
> +	struct ipa_trans *trans;
>  	u16 trans_id;
> =20
>  	if (channel->toward_ipa && pending_id !=3D trans_info->free_id) {
> @@ -799,34 +802,50 @@ static struct gsi_trans *gsi_channel_trans_last(str=
uct gsi_channel *channel)
>  		return NULL;
>  	}
> =20
> -	/* Caller will wait for this, so take a reference */
> +	/*
> +	 * Caller will wait for this, so take a reference - unless the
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
Can gsi_channel_trans_last() miss an in-flight TX transaction and return
NULL prematurely?

ipa_modem_stop() calls ipa_stop() directly without synchronizing against an
in-progress ipa_start_xmit().  In ipa_channel_trans_alloc(), the new slot
is published with a plain trans_info->free_id++ after init_completion() and
refcount_set(&trans->refcount, 1), while gsi_channel_trans_last() reads
free_id twice with plain loads and no acquire barrier:

CPU0                              CPU1
ipa_start_xmit()                  ipa_modem_stop()
  ipa_channel_trans_alloc()         ipa_stop()
    init_completion(...)              ... -> gsi_channel_trans_last()
    refcount_set(&refcount, 1)          reads new free_id
    trans_info->free_id++               refcount_inc_not_zero() =3D=3D false
                                          <-- returns NULL, skips quiesce

On weakly ordered ARM64, CPU1 can observe the incremented free_id before
refcount_set() is visible (skipping quiesce) or before init_completion() is
visible (reading a stale completion state from the slot's previous use).
Pairing smp_store_release() on free_id with a single smp_load_acquire() in
gsi_channel_trans_last() would prevent this ordering race.

Independently, returning NULL on refcount_inc_not_zero() failure only
checks the single slot at free_id - 1.  If an earlier TX transaction is
still pending while a newer unused transaction (used_count =3D=3D 0, such a=
s an
ipa_trans_skb_add() failure) was freed via ipa_trans_free(), its refcount
is 0 and quiesce is bypassed while the earlier transaction is still active.

> -/* Wait for transaction activity on a channel to complete */
> -static void gsi_channel_trans_quiesce(struct gsi_channel *channel)
> +/* Wait for transaction activity on a channel to complete.  The wait is
> + * bounded: a transaction that never completes - e.g. a command that
> + * already timed out - must not stall channel teardown; the caller
> + * stops the channel regardless.
> + */
> +static void gsi_channel_trans_quiesce(struct ipa_channel *channel)
>  {
> -	struct gsi_trans *trans;
> +	struct ipa_trans *trans;
> =20
>  	/* Get the last transaction, and wait for it to complete */
>  	trans =3D gsi_channel_trans_last(channel);
>  	if (trans) {
> -		wait_for_completion(&trans->completion);
> -		gsi_trans_free(trans);
> +		if (!wait_for_completion_timeout(&trans->completion,
> +						 msecs_to_jiffies(1000)))
> +			dev_warn(channel->dma_subsys->dev,
> +				 "channel %u transaction not completed\n",
> +				 trans->channel_id);
> +
> +		ipa_trans_free(trans);
>  	}
>  }

[Severity: Medium]
Does timing out in gsi_channel_trans_quiesce() leak DMA mappings, TREs, and
sk_buff/page buffers for pending transactions?

When wait_for_completion_timeout() expires, ipa_trans_free() only drops the
temporary quiesce reference, leaving the pending transactions with refcount
1 and active DMA mappings.  gsi_channel_stop() then disables the IEOB IRQ
and calls napi_disable(&channel->napi) before ipa_channel_reset() calls
ipa_channel_trans_cancel_pending().

Because ipa_channel_trans_cancel_pending() relies on
napi_schedule(&channel->napi) to drain cancelled transactions, and NAPI is
already disabled, neither dma_unmap_sg() nor ipa_gsi_trans_release() ever
runs before ipa_channel_trans_exit() frees sg_pool and trans_info->trans.

[ ... ]

> @@ -973,9 +992,9 @@ static int gsi_channel_stop_retry(struct gsi_channel =
*channel)
>  	return ret;
>  }
> =20
> -static int __gsi_channel_stop(struct gsi_channel *channel, bool suspend)
> +static int __gsi_channel_stop(struct ipa_channel *channel, bool suspend)
>  {
> -	struct gsi *gsi =3D channel->gsi;
> +	struct ipa_dma *gsi =3D channel->dma_subsys;
>  	int ret;
> =20
>  	/* Wait for any underway transactions to complete before stopping. */

[Severity: Medium]
Can a gsi_channel_trans_quiesce() timeout allow ipa_runtime_suspend() to
gate IPA clocks and interconnects while DMA is still active on IPA < v4.0?

The comment above gsi_channel_trans_quiesce() assumes the caller stops the
channel regardless, which does not hold for suspend on IPA v3.1 and v3.5.1:

drivers/net/ipa/gsi.c:__gsi_channel_stop() {
    ...
	gsi_channel_trans_quiesce(channel);

	/* Prior to IPA v4.0 suspend/resume is not implemented by GSI */
	if (suspend && gsi->version < IPA_VERSION_4_0)
		return 0;
    ...
}

Because gsi_channel_trans_quiesce() returns void and __gsi_channel_stop()
skips GSI_CH_STOP and returns 0, ipa_runtime_suspend() proceeds to disable
GSI IRQs via ipa_dma_suspend() and gate the IPA core clock and
interconnects via ipa_power_disable() while the channel is still running
active DMA.  Propagating the timeout error from gsi_channel_trans_quiesce()
so suspend can abort with -EBUSY would avoid powering down live DMA.

> diff --git a/drivers/net/ipa/gsi_trans.c b/drivers/net/ipa/ipa_trans.c
> similarity index 79%
> rename from drivers/net/ipa/gsi_trans.c
> rename to drivers/net/ipa/ipa_trans.c
> index ecd9a3b8754f6..32f51ba211cde 100644
> --- a/drivers/net/ipa/gsi_trans.c
> +++ b/drivers/net/ipa/ipa_trans.c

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
Can an ipa_trans_commit_wait() timeout during ipa_setup() reprogram a live
channel and free coherent DMA rings while hardware still references them?

When ipa_mem_setup() or ipa_table_setup() returns -ETIMEDOUT, ipa_setup()
unwinds via ipa_endpoint_disable_one() -> gsi_channel_stop().  If the
stalled command channel fails GSI_CH_STOP across retries,
gsi_channel_stop() returns an error without disabling the IEOB IRQ or NAPI,
and ipa_endpoint_disable_one() only logs it.

Unwind then runs ipa_endpoint_teardown() -> gsi_channel_reset(), where
gsi_channel_reset_command() returns early because the channel is not
stopped, yet gsi_channel_reset() still zeros tre_ring.index, overwrites
CH_C_CNTXT_* and CH_C_SCRATCH_* on the live channel via
gsi_channel_program(), and schedules the still-enabled NAPI.

gsi_channel_teardown_one() then calls netif_napi_del() before
gsi_irq_teardown() frees the IRQ and resets/deallocates the event ring
despite gsi_channel_de_alloc_command() failing, after which ipa_probe()
unwinds into gsi_channel_exit_one() and calls dma_free_coherent() on
cmd_pool, tre_ring, and evt_ring while the channel was never stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D2
