Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119568;
	b=A8P/YhNKqnQHlBz0UQ9GSMzciLxlOH6v+OviPjhxbOuQWxKz/Iq70htqycmyaUr2kJK6
	 VQq2dGph1WkQmiEP0T/rQ6qxPXdb1pe1lCmJsHc0G36Zma0m/gcOV3o0JnUTpBv1qptiX
	 J2w7KWUJSOq+TYLMkTSJpPpx0E4g/k++1I9zyYomZfB+Ke7wKWZynZwtwfL/HXUb6iE18
	 /g1J2XfdU1+C+mL+kfnnRSaMJF5pI1Em1Yu4PS/Up2g8dpCQSFLi3fz30x/xlTX69HevU
	 z6Md1y2rNYgP+SIg9B/f9VG6kyFzjeIcJGOUmLTftfAGhYYznXMX4dRF8N5egEx0J4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nBklFvd4LNdPr0EWjvNd42t7B85d4uVBle7oyMRuqBA=;
	b=On6WBdtRzYzqVUzONTsnkHYtLYry2o5eQimdwdhCi1z7sgRrHvWI0Il1LCGGRoghnK8H
	 xJwhxxcvnMjyIFnCnck1MltRzpUeWzr9ugGzx48QVdNPr6um0c3Ep302vZH3dzMq+QVgI
	 o075UIobP7xuXj6BvzZDEjcgtgAm0/6IdnflP6C5jLaK3YGWjc35CTa5HkEl7YTPXBgEk
	 r1PRIDC84bDppoNt3mQvjt+yZkAM+viBsKwkAoUpX5MQUCC+e6bcsmTxbeunxB3PMJbR7
	 NdOdOU6APOGSY/WIdUCMEQsc0LMG8bcoZufskbWTK7V7xdKvdLVnnS7n7sKY24ZYL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWgZ7rZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801EA606A31A;
	Thu, 24 Dec 2026 13:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWgZ7rZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C2D1F000D9;
	Thu, 24 Dec 2026 13:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119568;
	bh=nBklFvd4LNdPr0EWjvNd42t7B85d4uVBle7oyMRuqBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWgZ7rZnDBFFlDymiPfQLWjOsJ4lxIv15JmENg7we5DECoOrCCs3/twRu3PGiEI7V
	 uAVgJQB/supsMzTENXJ7Zeso119iZIQNuI4KqwTSH4W0tu8ANbEMPQWV8r/u/AnYwm
	 JV6Gzr4XFhhAV0QJKXqHtC8eA/RZIAlt6aUxcBmCiW+HlKHJHU18PVdxkFtucGSB86
	 qyMvh/ZQOySWxEBh5GaVf2425+BILhkUKTNTg03eTBrOr2aG14kxvCED+f+fv0xJZw
	 ra1b91eqPxoWueftV5jo4xPPaxNgyF8mHNz/6NHIbxBd857/x7w/k2Fy1wPY4TlkYx
	 SD2sMCN3zdnmQ==
Message-ID: <sashiko-outbox-287381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/4] mailbox: qcom-cpucp: support multiple regions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sivansh Gupta" <sivansh.gupta@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-mbox-v1-3-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
 <20261224-mbox-v1-3-23822f62502a@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 13:39:27 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] mailbox: qcom-cpucp: unowned or shut-down RX bits left
  uncleared in irq_fn()
- [Medium] mailbox: qcom-cpucp: sequential registration and -EINVAL
  break probe deferral
- [Medium] mailbox: qcom-cpucp: shared RX IRQ fans out to unrelated TX
  regions
- [Medium] mailbox: qcom-cpucp: UAF of controller->chans during devm
  teardown
- [Medium] mailbox: qcom-cpucp: per-controller spinlock and linear scan
  in hardirq
- [Low] mailbox: qcom-cpucp: registering one mbox_controller per TX
  region breaks debugfs
- [Low] mailbox: qcom-cpucp: redundant dev_err_probe() on
  devm_request_irq() failure
--

commit 3ea04160547ffd8752419427d2cada57d496bd11
Author: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

mailbox: qcom-cpucp: support multiple regions

This commit adds support for multiple TX regions sharing a single RX
region in the Qualcomm CPUCP mailbox driver, encoding the region and
channel in the mailbox cell and reference-counting shared RX channels.

> diff --git a/drivers/mailbox/qcom-cpucp-mbox.c b/drivers/mailbox/qcom-cpu=
cp-mbox.c
> index b88ea2527265a..1122ae4b5f295 100644
> --- a/drivers/mailbox/qcom-cpucp-mbox.c
> +++ b/drivers/mailbox/qcom-cpucp-mbox.c

[ ... ]

> @@ -33,90 +37,122 @@ struct qcom_cpucp_mbox_data {

[ ... ]

> +struct qcom_cpucp_mbox {
> +	u64 num_controllers;
> +	struct qcom_cpucp_mbox_controller *controllers;
> +	u64 chan_users[MAX_SUPPORTED_CHANNELS];
> +	void __iomem *rx_base;
> +	// lock for shared RX
> +	spinlock_t lock;
> +};
> =20
>  static irqreturn_t qcom_cpucp_mbox_irq_fn(int irq, void *data)
>  {
>  	struct qcom_cpucp_mbox *cpucp =3D data;
>  	u64 status;
> -	int i;
> +	u64 val;
> +	int i, j;
> +	bool is_owning =3D false, is_handled =3D false, is_channel_handled =3D =
false;
> +	struct qcom_cpucp_mbox_controller *controller;
> +	struct mbox_chan *chan;
> =20
>  	status =3D readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_STAT);
> =20
> -	for_each_set_bit(i, (unsigned long *)&status, cpucp->mbox.num_chans) {
> -		u64 val =3D readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_CMD(i));
> -		struct mbox_chan *chan =3D &cpucp->chans[i];
> -		struct mbox_client *cl;
> -		unsigned long flags;
> -
> -		/*
> -		 * Provide mutual exclusion with changes to chan->cl.
> -		 * Save cl locally and clear the HW interrupt inside the lock,
> -		 * then invoke mbox_chan_received_data() outside the lock to
> -		 * avoid a PREEMPT_RT self-deadlock: mbox_chan_received_data()
> -		 * can call back into mbox_send_message() via scmi_rx_callback()
> -		 * -> mailbox_clear_channel(), which re-acquires chan->lock
> -		 * (converted to an rt_spinlock under PREEMPT_RT).
> -		 */
> -		spin_lock_irqsave(&chan->lock, flags);
> -		cl =3D chan->cl;
> -		writeq(BIT(i), cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
> -		spin_unlock_irqrestore(&chan->lock, flags);
> -
> -		if (cl)
> -			mbox_chan_received_data(chan, &val);
> +	for_each_set_bit(i, (unsigned long *)&status, MAX_SUPPORTED_CHANNELS) {
> +		is_channel_handled =3D false;
> +		for (j =3D 0; j < cpucp->num_controllers; j++) {
> +			unsigned long flags;
> +			struct mbox_client *cl;
> +
> +			controller =3D &cpucp->controllers[j];
> +			spin_lock_irqsave(&cpucp->lock, flags);
> +			is_owning =3D controller->chan_mask & BIT_ULL(i);
> +			spin_unlock_irqrestore(&cpucp->lock, flags);
> +			if (!is_owning)
> +				continue;

[Severity: Medium]
Can this hardirq loop avoid taking cpucp->lock and scanning every
controller for each set status bit?

On every RX interrupt, this runs num_controllers spinlock acquire/release
cycles per active bit just to read controller->chan_mask, and can stall
behind startup or shutdown MMIO holding cpucp->lock on unrelated channels.
Since QCOM_CPUCP_MBOX depends on 64BIT, chan_mask (or a per-channel mask
of owning controllers) could be read locklessly with READ_ONCE() to drop
both the lock and the linear scan in the SCMI RX hot path.

In struct qcom_cpucp_mbox above, placing the 512-byte chan_users array
between controllers and rx_base also puts rx_base on the same cacheline
as the dirtied lock.

> +
> +			if (!is_channel_handled) {
> +				val =3D readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_CMD(i));
> +				writeq(BIT_ULL(i),
> +				       cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
> +				is_channel_handled =3D true;
> +				is_handled =3D true;
> +			}
> +
> +			chan =3D &controller->chans[i];
> +
> +			spin_lock_irqsave(&chan->lock, flags);
> +			cl =3D chan->cl;
> +			spin_unlock_irqrestore(&chan->lock, flags);
> +
> +			if (cl)
> +				mbox_chan_received_data(chan, &val);
> +		}

[Severity: Medium]
Should a shared RX interrupt on channel i be delivered to every TX region
that has opened channel i?

qcom_cpucp_mbox_startup() sets controller->chan_mask for every started
channel, so when two TX regions open the same channel number, an RX
interrupt for one region fans out via mbox_chan_received_data() to the
other as well.  For the SCMI mailbox transport, which registers an
rx_callback on both TX and RX channels, that spurious delivery logs
spurious A2P IRQ warnings during active transfers or feeds stale shmem
headers into scmi_rx_callback() when idle.

>  	}
> -
> -	return IRQ_HANDLED;
> +	return is_handled ? IRQ_HANDLED : IRQ_NONE;
>  }

[Severity: Medium]
Can an unowned or recently shut-down RX bit be left uncleared in
APSS_CPUCP_RX_MBOX_STAT, causing qcom_cpucp_mbox_irq_fn() to return
IRQ_NONE?

APSS_CPUCP_RX_MBOX_CLEAR is only written when some controller has bit i
set in chan_mask, and qcom_cpucp_mbox_shutdown() clears chan_mask and
APSS_CPUCP_RX_MBOX_EN without clearing APSS_CPUCP_RX_MBOX_CLEAR:

CPU0                              CPU1
qcom_cpucp_mbox_irq_fn()
  readq(RX_MBOX_STAT) -> bit i
                                  qcom_cpucp_mbox_shutdown()
                                    spin_lock_irqsave(&cpucp->lock)
                                    chan_mask &=3D ~BIT_ULL(i)
                                    writeq(..., RX_MBOX_EN)
                                    spin_unlock_irqrestore(&cpucp->lock)
  spin_lock_irqsave(&cpucp->lock)
  is_owning =3D 0
  spin_unlock_irqrestore(&cpucp->lock)
  return IRQ_NONE;  <-- bit i never cleared

Because this interrupt is requested with IRQF_TRIGGER_HIGH, an uncleared
status bit either latches a stale message for the next startup on that
channel or storms with IRQ_NONE until the spurious IRQ detector disables
the shared CPUCP interrupt.

[ ... ]

> +static struct mbox_chan *
> +qcom_cpucp_mbox_of_xlate(struct mbox_controller *mbox,
> +			 const struct of_phandle_args *sp)
> +{
> +	struct qcom_cpucp_mbox_controller *controller =3D
> +		container_of(mbox, struct qcom_cpucp_mbox_controller, mbox);
> +	u32 region_num, chan_num;
> +
> +	if (sp->args_count !=3D 1)
> +		return ERR_PTR(-EINVAL);
> +
> +	region_num =3D sp->args[0] >> QCOM_CPUCP_MBOX_REGION_SHIFT;
> +	chan_num =3D sp->args[0] & QCOM_CPUCP_MBOX_CHAN_MASK;
> +	if (region_num >=3D controller->parent->num_controllers ||
> +	    region_num !=3D controller - controller->parent->controllers ||
> +	    chan_num >=3D mbox->num_chans)
> +		return ERR_PTR(-EINVAL);
> +
> +	return &controller->chans[chan_num];
> +}

[Severity: Medium]
Does returning -EINVAL for a non-matching region_num break probe deferral
for clients requesting a later TX region?

qcom_cpucp_mbox_probe() registers each controller separately in a loop
sharing the same fwnode.  In drivers/mailbox/mailbox.c,
mbox_request_channel() starts with -EPROBE_DEFER and overwrites it with
each matching controller's of_xlate() return value.  If a client requests
region k > 0 while only region 0 is registered (or during LIFO teardown),
region 0 returns -EINVAL and callers like arm_scmi's mailbox_chan_setup()
permanently fail probe instead of deferring.

Returning ERR_PTR(-EPROBE_DEFER) when region_num and chan_num are in
range for another controller, or registering a single mbox_controller,
avoids this race.

[ ... ]

> @@ -173,21 +276,35 @@ static int qcom_cpucp_mbox_probe(struct platform_de=
vice *pdev)
>  		return irq;
> =20
>  	ret =3D devm_request_irq(dev, irq, qcom_cpucp_mbox_irq_fn,
> -			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND, "apss_cpucp_mbox", cpucp);
> +			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND,
> +			       "apss_cpucp_mbox", cpucp);
>  	if (ret < 0)
> -		return ret;
> -
> -	writeq(APSS_CPUCP_RX_MBOX_CMD_MASK, cpucp->rx_base + APSS_CPUCP_RX_MBOX=
_MAP);
> -
> -	mbox =3D &cpucp->mbox;
> -	mbox->dev =3D dev;
> -	mbox->num_chans =3D data->num_chans;
> -	mbox->chans =3D cpucp->chans;
> -	mbox->ops =3D &qcom_cpucp_mbox_chan_ops;
> -
> -	ret =3D devm_mbox_controller_register(dev, mbox);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "Failed to create mailbox\n");
> +		return dev_err_probe(dev, ret, "Failed to register irq: %d\n",
> +				     irq);

[Severity: Low]
Is this dev_err_probe() an unintended revert of commit c8235bbe5dd6
("mailbox: Remove redundant dev_err()/dev_err_probe()")?

devm_request_irq() already logs failures via dev_err_probe(), so this
produces duplicate error messages on IRQ registration failure.

> +
> +	writeq(APSS_CPUCP_RX_MBOX_CMD_MASK,
> +	       cpucp->rx_base + APSS_CPUCP_RX_MBOX_MAP);
> +
> +	for (u64 i =3D 0; i < cpucp->num_controllers; i++) {
> +		controller =3D &cpucp->controllers[i];
> +		controller->parent =3D cpucp;
> +		controller->chans =3D devm_kcalloc(dev, data->num_chans,
> +						 sizeof(*controller->chans),
> +						 GFP_KERNEL);
> +		if (!controller->chans)
> +			return -ENOMEM;

[Severity: Medium]
Can allocating controller->chans after devm_request_irq() cause a
use-after-free during devm teardown?

Because devres releases resources in LIFO order, driver unbind (or a
mid-loop probe failure) unregisters the mailbox controllers and frees
controller->chans before free_irq() disables and synchronizes the IRQ.
qcom_cpucp_mbox_shutdown() clears chan_mask without calling
synchronize_irq():

CPU0                              CPU1
qcom_cpucp_mbox_irq_fn()
  spin_lock_irqsave(&cpucp->lock)
  is_owning =3D true
  spin_unlock_irqrestore(&cpucp->lock)
                                  devres_release_all()
                                    mbox_controller_unregister()
                                      qcom_cpucp_mbox_shutdown()
                                    devm_kmalloc_release(chans)
  chan =3D &controller->chans[i]
  spin_lock_irqsave(&chan->lock)  <-- use-after-free
                                    devm_irq_release() -> free_irq()

Allocating controller->chans before devm_request_irq(), as the driver
did previously, restores safe teardown order.

> +		controller->rx_base =3D cpucp->rx_base;
> +		controller->mbox.dev =3D dev;
> +		controller->mbox.num_chans =3D data->num_chans;
> +		controller->mbox.chans =3D controller->chans;
> +		controller->mbox.ops =3D &qcom_cpucp_mbox_chan_ops;
> +		controller->mbox.of_xlate =3D qcom_cpucp_mbox_of_xlate;
> +
> +		ret =3D devm_mbox_controller_register(dev, &controller->mbox);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to create mailbox\n");
> +	}

[Severity: Low]
Does registering one mbox_controller per TX region break debugfs
mailbox_summary output?

mbox_seq_show() keys each section solely on dev_name(mbox->dev) and
prints channel indices 0..num_chans-1, so multiple controllers sharing
the same device produce indistinguishable duplicate sections.  Using a
single mbox_controller with num_controllers * data->num_chans channels
would give unambiguous debugfs output, O(1) of_xlate() lookup, and
atomic registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mbox-v1-0-=
23822f62502a@oss.qualcomm.com?part=3D3
