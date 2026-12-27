Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373337;
	b=A2naZOJqm/Z5xCTz/nESHgRE3kNtWepw8rx3m8Ez+NSWZULXqwBha9dDI3SwVqv1Zaim
	 v4LU2h45KSVVM65n5WvVYMiH7UYMyS+FemCgtoljMp14tzytRVSUt0qxpJaaaXL2pAefb
	 Rfu7Z+kiUAw1mtzgIdXKeTuXlf9yupYzH0dbQ/x5FJwIZiObM09M6twxwODNDJBcsxjem
	 pDt/jc1I4VEKi5tZ48VkgMP0PAE2ZHHiKdmPXgaQBJt8bA/M3XngsPSjwvlwi5yCpHV8Z
	 advrNbpPd1Ej+rzKju/GfjH+YVuKgvd4LfpjitMGGjxBkVNhUHtmzU3m/4X2J+Ie4Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373337;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1XlJjbKnwZYVBHgQJkY4LWzkebIfupFwLFKdTKWJMDo=;
	b=hn7PjaHlRIZzEg+wea5wwhw7NnAtJvT8Cbwpj15Qp0lPnaDHybuR5NIEzsLd4tnhc+tJ
	 6HF5CisaC+ps7jG7x/2mO0yP3fkdLYKmQnU4Ifb962VB4HHIOr8cryKitZQT5rBs9NiR1
	 sZdH6simzEFHuxbJB79DzqAg+gtzvauOElReNeMmMKTkM8TAw5c6emk/7BsC7maN4EUF5
	 P4DSU85QVG3m8oODTEacqm7Ac7hITorT8332j91Mlyiey/wo4wjLCce28E8K3vzRMRIys
	 FOFenWuR9xo/niX5p/PKl+ea76Td2B94yhXcE1UkL/3RJF93O1YJaN2abyCNqRqJynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh6p2Qx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D386606A32C;
	Sun, 27 Dec 2026 12:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh6p2Qx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEBD1F000D9;
	Sun, 27 Dec 2026 12:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798373337;
	bh=1XlJjbKnwZYVBHgQJkY4LWzkebIfupFwLFKdTKWJMDo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qh6p2Qx4OUb1aSZuBIjBpPVk5MVbj2LV7GhqjjyDFOcJdVF9CHBPUcSqKUd0kDokB
	 uUlwiKS6Rh0BIr00aVvvdxWfQe9lXYG/ywF4cOxthL9wi2S2e42l2HLk6cHtUE47JY
	 /TeikeoM653ZaYnYBPZu0XfezNPgsiIoOCewdGKh9mAUff+7cjc315/64fJGxhNq/R
	 7r7nrS1acCzVqdjWBdk5V1A7mBm3Z4ERFFxgFa6WqRdzFOGu6FbRJsgQo2lsmIX9p8
	 Ky3zGgDMfKtxMyzzWu9VR9q+7dPTXkne1TFya7KQSmlQusEKInt3sCOfH5pJZyCjWe
	 SDSqrJN5bpMjA==
Subject: Re: [PATCH net v2 2/3] dpaa2-eth: use a semaphore for the one-step
 timestamp lock
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, vadim.fedorenko@linux.dev, netdev@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Date: Sun, 27 Dec 2026 12:08:55 +0000
Message-ID: <179837333580.179043.17224137923684587272@kernel.org>
In-Reply-To: <20261223115247.1345122-3-sashal@kernel.org>
References: <20261223115247.1345122-3-sashal@kernel.org>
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

- [Low] Two comments describing where onestep_tstamp_lock is released are
  incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  dpaa2_eth_tx_onestep_tstamp() still calls __dpaa2_eth_tx() from a…
- [High] This problem wasn't introduced by this patch, but a one-step
  Sync skb that is also GSO takes onestep_tstamp_lock and never releases…
- [High] This problem wasn't introduced by this patch, but the stop and
  remove paths never quiesce the one-step worker, purge priv->tx_skbs,…
- [High] This problem wasn't introduced by this patch, but the QDID-based
  enqueue path reports success when no frame was submitted.
- [High] This problem wasn't introduced by this patch, but
  dpaa2_eth_remove() frees everything the one-step worker uses before it…
- [High] This problem wasn't introduced by this patch, but the one-step
  worker updates BQL accounting concurrently with normal transmitters on…
- [High] This problem wasn't introduced by this patch, but
  dpaa2_eth_hwtstamp_set() publishes one-step mode before the callback…
- [High] This problem wasn't introduced by this patch, but
  dpaa2_eth_enable_tx_tstamp() writes the 10-byte PTP originTimestamp…
- [High] This problem wasn't introduced by this patch, but the one-step
  Sync path reads and writes the PTP header through linear skb pointers…
- [Medium] This problem wasn't introduced by this patch, but
  dpaa2_eth_enable_tx_tstamp() writes the hardware frame annotation and…
- [Medium] This problem wasn't introduced by this patch, but a failed
  single-step configuration is recorded as successful.

--

dpaa2-eth: use a semaphore for the one-step timestamp lock

This commit converts onestep_tstamp_lock from a mutex to a semaphore
initialized to 1. The lock is taken in a dpaa2_ptp_wq worker and usually
released from the Tx confirmation NAPI poll on another task, which a mutex
does not allow.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> index 8520e22c7a34a..a0d644365c7f6 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> @@ -1241,7 +1241,7 @@ void dpaa2_eth_free_tx_fd(struct dpaa2_eth_priv *priv,
>  			shhwtstamps.hwtstamp = ns_to_ktime(ns);
>  			skb_tstamp_tx(skb, &shhwtstamps);
>  		} else if (skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC) {
> -			mutex_unlock(&priv->onestep_tstamp_lock);
> +			up(&priv->onestep_tstamp_lock);

[Severity: High]
This is a pre-existing issue, but can a one-step Sync skb that is also GSO
take onestep_tstamp_lock and never release it?

In drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c, dpaa2_eth_tx() queues
Sync skbs to the worker without checking skb_is_gso(). For a GSO skb,
dpaa2_eth_build_gso_fd() marks each FD as DPAA2_ETH_SWA_SW_TSO, and the up()
in dpaa2_eth_free_tx_fd() sits inside this condition:

	if (swa->type != DPAA2_ETH_SWA_SW_TSO) {

The next Sync frame would then block the dpaa2_ptp_wq worker in down()
forever, and destroy_workqueue() in dpaa2_eth_remove() would hang.

The normal stack does not generate such a packet, but it looks like a packet
socket using PACKET_VNET_HDR can build one when the interface is configured
for HWTSTAMP_TX_ONESTEP_SYNC.

Would it make sense to keep skb_is_gso() skbs out of the one-step path in
dpaa2_eth_tx()?

>  		}
>  	}
>  
> @@ -1524,7 +1524,7 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
>  	dev_kfree_skb(skb);
>  err_unclone:
>  	if (onestep)
> -		mutex_unlock(&priv->onestep_tstamp_lock);
> +		up(&priv->onestep_tstamp_lock);

[Severity: High]
This isn't a bug introduced by this patch, but can the token also be lost
when __dpaa2_eth_tx() is told a frame was enqueued and it was not?

In drivers/soc/fsl/dpio/qbman-portal.c, qbman_swp_enqueue_multiple_direct()
and qbman_swp_enqueue_multiple_mem_back() return 0 when the enqueue ring is
still full:

	if (!s->eqcr.available) {
		spin_unlock(&s->access_spinlock);
		return 0;
	}

The single-frame wrappers, qbman_swp_enqueue_direct() and
qbman_swp_enqueue_mem_back(), turn that into success:

	if (ret >= 0)
		ret = 0;
	else
		ret = -EBUSY;

dpaa2_eth_enqueue_qd() then sets *frames_enqueued = 1, so __dpaa2_eth_tx()
neither retries nor calls dpaa2_eth_free_tx_fd().

For a one-step Sync frame, up() is never called and the worker blocks on the
next Sync frame. For any other frame, does this leak the skb and leave its
BQL bytes uncompleted?

This applies when dpaa2_eth_enqueue_qd() is in use, which is the case for
DPNI versions before 7.9 and for the fallback in
dpaa2_eth_update_tx_fqids(). dpaa2_eth_enqueue_fq_multiple() maps 0 to
-EBUSY and is not affected.

>  
>  	return NETDEV_TX_OK;
>  }
> @@ -1545,7 +1545,7 @@ static void dpaa2_eth_tx_onestep_tstamp(struct work_struct *work)
>  		 * confirm the packet has been sent on hardware, or
>  		 * when clean up during transmit failure.
>  		 */
> -		mutex_lock(&priv->onestep_tstamp_lock);
> +		down(&priv->onestep_tstamp_lock);

[Severity: High]
This is a pre-existing issue, but what wakes this down() if the interface is
stopped while Sync frames are still queued?

The stop and remove paths in dpaa2-eth.c do not quiesce the worker, purge
priv->tx_skbs, or recover an outstanding token. With Sync frame A in flight,
the worker holding B in down(), and C still on tx_skbs:

dpaa2_eth_stop()
    dpaa2_eth_wait_for_egress_fq_empty()
    dpni_disable()
        A is confirmed, dpaa2_eth_free_tx_fd() calls up()
        the worker wakes and enqueues B on the disabled DPNI
    dpaa2_eth_wait_for_ingress_fq_empty()
    dpaa2_eth_disable_ch_napi()
        B is not confirmed
        the worker dequeues C and blocks in down()

dpaa2_eth_remove()
    dpaa2_eth_free_dpni()
    destroy_workqueue()
        waits for the blocked worker

Can device removal hang in destroy_workqueue() here, with the skb for B and
its DMA mapping leaked?

>  		__dpaa2_eth_tx(skb, priv->net_dev);

[Severity: High]
This isn't a bug introduced by this patch, but is it safe for
dpaa2_eth_tx_onestep_tstamp() to call __dpaa2_eth_tx() with bottom halves
enabled?

__dpaa2_eth_tx() builds the frame descriptor in per-CPU storage:

	fd = (this_cpu_ptr(priv->fd))->array;

It also uses the per-CPU statistics, and the per-CPU SGT cache through
dpaa2_eth_sgt_get(), with no exclusion.

If a softirq or preempting transmitter on the same CPU enters
dpaa2_eth_tx()->__dpaa2_eth_tx() before the worker enqueues, it can
overwrite the first descriptor. Could the worker then enqueue the other
frame a second time, leading to a double DMA unmap and double skb free,
while the Sync frame and its semaphore token are lost?

The later patch in this series, "dpaa2-eth: disable BH around the one-step
Sync frame Tx", resolves this.

[Severity: High]
This is a pre-existing issue, but can the worker reach this call after
dpaa2_eth_remove() has freed the resources it uses?

There is no cancel_work_sync() or flush for priv->tx_onestep_tstamp in the
driver, and tx_skbs is never purged. In dpaa2-eth.c, destroy_workqueue() is
the first synchronization with the worker, and it comes after the frees:

dpaa2_eth_remove() {
	...
	free_percpu(priv->fd);
	free_percpu(priv->sgt_cache);
	free_percpu(priv->percpu_stats);
	free_percpu(priv->percpu_extras);
	...
	dpaa2_eth_free_dpio(priv);
	dpaa2_eth_free_dpni(priv);
	if (priv->onestep_reg_base)
		iounmap(priv->onestep_reg_base);

	fsl_mc_portal_free(priv->mc_io);

	destroy_workqueue(priv->dpaa2_ptp_wq);
	...
}

If work is pending when the device is removed or unbound, __dpaa2_eth_tx()
could use the freed per-CPU data and fq->channel->dpio.

It could also reach dpaa2_update_ptp_onestep_direct(). onestep_reg_base is
not cleared after iounmap(), so would the NULL check there let the writel()
go to an unmapped address?

[Severity: High]
This isn't a bug introduced by this patch, but what serializes the worker
against normal transmitters on the same Tx queue?

The worker calls __dpaa2_eth_tx() outside the qdisc path, and
dpaa2_eth_netdev_init() sets net_dev->lltx, so no Tx queue lock is held.
Both senders reach:

__dpaa2_eth_tx()
    netdev_tx_sent_queue(nq, fd_len)
        dql_queued()
            dql->num_queued += count;

tx_skbs and the work item are shared by all CPUs, so a worker on one CPU can
send a Sync skb whose queue_mapping selects a queue that another CPU is
using. If the two updates race, one increment is lost.

With CONFIG_BQL, could the Tx confirmation poll then hit this check in
dql_completed() in lib/dynamic_queue_limits.c?

	BUG_ON(count > num_queued - dql->num_completed);

Normal transmitters do not take onestep_tstamp_lock, and disabling bottom
halves in the later patch does not exclude senders on other CPUs.

[Severity: High]
This is a pre-existing issue, but can the worker call a NULL
dpaa2_set_onestep_params_cb the first time one-step mode is enabled?

dpaa2_eth_hwtstamp_set() in dpaa2-eth.c publishes the mode before the
callback is set, and does not take onestep_tstamp_lock:

dpaa2_eth_hwtstamp_set() {
	...
	case HWTSTAMP_TX_ONESTEP_SYNC:
		priv->tx_tstamp_type = config->tx_type;
		break;
	...
	if (priv->tx_tstamp_type == HWTSTAMP_TX_ONESTEP_SYNC)
		dpaa2_ptp_onestep_reg_update_method(priv);
	...
}

If a Sync frame is sent on another CPU between those two steps,
dpaa2_eth_tx() sees one-step mode and queues it. ptp_correction_off is still
0, so dpaa2_eth_enable_tx_tstamp() goes on to call:

	priv->dpaa2_set_onestep_params_cb(priv, offset1, udp);

Should the callback be initialized before tx_tstamp_type is published, with
suitable ordering between the two stores?

[Severity: High]
This isn't a bug introduced by this patch, but can
dpaa2_eth_enable_tx_tstamp(), called from __dpaa2_eth_tx(), write past the
end of a truncated Sync message?

It stores the 10-byte originTimestamp right after the 34-byte common PTP
header:

	*(__be16 *)(data + offset2) = htons(origin_timestamp.sec_msb);
	*(__be32 *)(data + offset2 + 2) =
		htonl(origin_timestamp.sec_lsb);
	*(__be32 *)(data + offset2 + 6) = htonl(origin_timestamp.nsec);

The only length check on this path is in ptp_parse_header() in
net/core/ptp_classifier.c, and it covers just the common header:

	if (ptr + sizeof(struct ptp_header) > skb->data + skb->len)
		return NULL;

With 34 to 43 bytes of PTP data, the stores go beyond the packet. In most
configurations they land in unused tailroom.

With a small MAX_HEADER, for example without WLAN or the tunnel options, it
looks like a frame from a packet socket can place the last bytes over
skb_shared_info. That layout was calculated from the source and not
reproduced.

Could dpaa2_eth_tx() check that offset2 + 10 is within the packet before
accepting it as a one-step Sync?

[Severity: High]
This is a pre-existing issue, but is the PTP header guaranteed to be linear
on the one-step path?

The driver advertises NETIF_F_SG, and neither dpaa2_eth_tx() nor
dpaa2_eth_ptp_parse() in dpaa2-eth.c calls pskb_may_pull().
ptp_parse_header() compares against skb->len, which includes paged data, so
its check passes when the header is in a page fragment.

dpaa2_eth_ptp_parse() then reads stale bytes beyond skb_tail_pointer():

	*msgtype = ptp_get_msgtype(hdr, ptp_class);
	*twostep = hdr->flag_field[0] & 0x2;

and dpaa2_eth_enable_tx_tstamp() writes the originTimestamp there, not into
the fragment that is transmitted. In the same small-head configurations as
above, can that write also reach skb_shared_info?

If the skb is cloned, skb_unclone_full() copies it to a linear skb and the
second parse sees the real header. Can that mismatch trigger the "Bad packet
for one-step timestamping" WARN_ONCE()?

A UDP socket using MSG_MORE and requesting hardware Tx timestamps appears
able to build the non-linear layout once one-step mode is enabled.

[Severity: Medium]
This isn't a bug introduced by this patch, but is a DMA sync missing between
dpaa2_eth_enable_tx_tstamp() and the enqueue in __dpaa2_eth_tx()?

The build functions in dpaa2-eth.c, such as dpaa2_eth_build_single_fd() and
dpaa2_eth_build_sg_fd(), map the buffers first. After that,
dpaa2_eth_enable_tx_tstamp() writes to the mapped memory:

	faead->ctrl = cpu_to_le32(ctrl);
	...
	fas->status = cpu_to_le32(DPAA2_FAS_PTP);
	...
	*(__be16 *)(data + offset2) = htons(origin_timestamp.sec_msb);

There is no dma_sync_single_for_device() before the frame is enqueued. On a
non-coherent or bounce-buffered mapping, could the hardware read stale
annotations or a stale originTimestamp?

The ls1088a and ls208xa device trees mark the fsl-mc node dma-coherent, so
ordinary mappings on those parts would not be affected.

[Severity: Medium]
This is a pre-existing issue, but is a failed single-step configuration
recorded as successful?

dpaa2_update_ptp_onestep_indirect() in dpaa2-eth.c returns void and only
warns once on failure:

	if (dpni_set_single_step_cfg(priv->mc_io, 0, priv->mc_token, &cfg))
		WARN_ONCE(1, "Failed to set single step register");

dpaa2_eth_enable_tx_tstamp() caches the new offset regardless:

	if (priv->ptp_correction_off == offset1)
		return;

	priv->dpaa2_set_onestep_params_cb(priv, offset1, udp);
	priv->ptp_correction_off = offset1;

If the firmware command fails, later Sync frames with the same offset take
the early return. Would the hardware then keep the wrong correction offset
until the offset changes?

>  	}
>  }

[ ... ]

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> index 8f6db8f69d431..978346d2519fa 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h

[ ... ]

> @@ -623,12 +624,12 @@ struct dpaa2_eth_priv {
>  	struct sk_buff_head	tx_skbs;
>  	/* The one-step timestamping configuration on hardware
>  	 * registers could only be done when no one-step
> -	 * timestamping frames are in flight. So we use a mutex
> -	 * lock here to make sure the lock is released by last
> +	 * timestamping frames are in flight. So we use a semaphore
> +	 * here to make sure the lock is released by last
>  	 * one-step timestamping packet through TX confirmation
>  	 * queue before transmit current packet.
>  	 */

[Severity: Low]
This isn't a runtime problem, but could this comment in struct
dpaa2_eth_priv in dpaa2-eth.h, and the one above down() in
dpaa2_eth_tx_onestep_tstamp() in dpaa2-eth.c, describe all of the release
points?

This one mentions only the Tx confirmation queue. The one above down() names
only dpaa2_eth_free_tx_fd().

When skb_unclone_full() or building the FD fails, __dpaa2_eth_tx() releases
the semaphore directly from its err_unclone and err_build_fd exits, without
calling dpaa2_eth_free_tx_fd():

	err_build_fd:
		dev_kfree_skb(skb);
	err_unclone:
		if (onestep)
			up(&priv->onestep_tstamp_lock);

> -	struct mutex		onestep_tstamp_lock;
> +	struct semaphore	onestep_tstamp_lock;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223115247.1345122-1-sashal%40kernel.org
