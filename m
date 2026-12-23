Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037072;
	b=ibBgCWyVEr3qrjZMVuXltqHpMeFp5yFwS4xVzZOhGNuNTmmenOyTHZq8drMHZZaovfxD
	 2dQX2BOI+c03QzoC8hi6i4wqt3+p4a7Tj0GPU3YUKlt/nHl38QC9Smp9il1HPmBljQhY8
	 d0nNPlCcYJm7PzL4a0yiH47yFQ4kaFwvsjEY+TiSdk5ABYRtq9pX6B30+kBPrfJ23q8PH
	 KzQTdRidhh99jbaWk1bnzftac0LwKPYyfh0jRw/UQ6YCW8fZiuxtf3+M+H153WF2fZC5I
	 edIUalA0sCpkjwpoy6jrzc6M/HJt2fSgj0wNp9IGCdmxGLeCYmn24v51vVmBVyJU5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wt/C+6DCEKHBFIUreLtjHvLWNau8utLJeoX+87OByMI=;
	b=2czEXa4zvw57SU6PsgVhSWCw7X+pXtYtc/JlI6cC7kyN+wsYGW5Iinn+AYmiPBVk8cYD
	 zRl1eVEUR+Ky6lr2uXpHqIKTK3/NltITtEm/LQMpWebqufrDlokdOp4PNgW0x9wHISFWg
	 PfNDPQhPLHx0tGDfDQW5IRpCVCoi247rpI4KZZHNLMa6ihIKaOARwXMLNX9Ysq+WI8jZQ
	 ZPYCKMUjjLz91eV3MXdgJbrlPPk25Z8x6G94I0WuXUDqqgwAx94GD451ZJViWNZzSVOAp
	 qbRkY26LUv7XmNpUyQ93QFVQuEbXAzAnB/15Gc2K5NihTWx1FADdR1j+OmgJePSRjBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzmw69uH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F42606A6BD;
	Wed, 23 Dec 2026 14:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzmw69uH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82E91F008B0;
	Wed, 23 Dec 2026 14:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037072;
	bh=Wt/C+6DCEKHBFIUreLtjHvLWNau8utLJeoX+87OByMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzmw69uHybKy9BosqNsV9AsmFCsoqmbOiOwSyg0rqa5mv9bPBWnTKmpke4bnfptfL
	 3KNkTscEIpB+Te8+vGt6ddmadlf4r1C4gXvWd9qkWlvjdQHvjJ57p5LwJXtzMNorHs
	 VuPxYJOJIHc4XFrwo9qeg9lcrOb7iJLR5xdvvxm5sxyufpiTjdmTmt1N8510JnlqKj
	 UQw8HJ8KR89lTiUi4841ZNnYvaRK9t/4XbFR+pVjKuicUt9a/L/FKGIBArlf89IgMM
	 zGxz5U00EqJPrqW6z1gYMG+8znW/qCsMMJ60/xts+WYEfcJyrrxSf2u/a3VyMqw4ts
	 u78q9v+UEVldQ==
Message-ID: <sashiko-outbox-286310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/16] net: ipa: add hw config describing IPA v2.x
 hardware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-15-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-15-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: ipa: unsynchronized BAM error recovery, stranding, and
  active pipe reset
- [Medium] net: ipa: v2.x data requires imem interconnect omitted in
  qcom,ipa-v2.yaml
- [Medium] net: ipa: v2.x AP_MODEM_RX status_enable forces high-order
  atomic copies
- [Medium] net: ipa: phantom skb->truesize inflation on v2.x AP_MODEM_RX
  copied skbs
- [Medium] net: ipa: v2.x AP_MODEM_TX emits unused TX statuses discarded
  by AP_LAN_RX
- [Low] net: ipa: verbatim duplication of v2.x tables in v2.5 and v2.6L
  data files
--

commit d442b05aab2dac2a3fcbb3992f5fda25de622460
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add hw config describing IPA v2.x hardware

This commit adds hardware configuration data for IPA v2.5 and v2.6L,
wires up the msm8996, msm8953, and sdm630 DT compatibles, and adjusts
clock setup, pipe validation, suspend interrupts, and sysfs reporting
for IPA v2.x.

> diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/=
ipa_data-v2.5.c
> new file mode 100644
> index 0000000000000..6d6d02a970118
> --- /dev/null
> +++ b/drivers/net/ipa/data/ipa_data-v2.5.c
> @@ -0,0 +1,253 @@

[ ... ]

> +	[IPA_ENDPOINT_AP_MODEM_TX] =3D {
> +		.ee_id		=3D GSI_EE_AP,
> +		.channel_id	=3D 4,
> +		.endpoint_id	=3D 4,
> +		.channel_name	=3D "ap_modem_tx",
> +		.toward_ipa	=3D true,
> +		.channel =3D {
> +			.tre_count	=3D 256,
> +			.event_count	=3D 256,
> +			.tlv_count	=3D 8,
> +		},
> +		.endpoint	=3D {
> +			.config	=3D {
> +				.checksum	=3D false,
> +				.qmap		=3D true,
> +				.status_enable	=3D true,
> +				.tx =3D {
> +					/* v2.x firmware: status generation
> +					 * to the AP LAN consumer only.
> +					 * The vendor stack consumes these
> +					 * statuses as TX completions;
> +					 * this driver discards them
> +					 * harmlessly (its TX completion
> +					 * accounting runs through the
> +					 * channel event path instead).
> +					 */
> +					.status_endpoint =3D
> +						IPA_ENDPOINT_AP_LAN_RX,
> +				},
> +			},
> +		},
> +	},

[Severity: Medium]
Does AP_MODEM_TX need status_enable set to true here (and in
ipa_data-v2.6L.c)?

With status_enable set, ipa_endpoint_status() programs STATUS_EN=3D1 and
STATUS_ENDP=3D2, so the hardware emits a status element to AP_LAN_RX for
every uplink packet.  ipa_endpoint_status_parse() ->
ipa_endpoint_status_skip() then discards every one of them because
STATUS_DST_ENDPOINT does not match AP_LAN_RX, leaving AP_LAN_RX doing
continuous BAM DMA, NAPI parsing, and order-1 page replenishment for
nothing.

If v2.x hardware or modem firmware does not require STATUS_EN=3D1 on
AP_MODEM_TX, setting status_enable to false avoids that overhead.

> +	[IPA_ENDPOINT_AP_MODEM_RX] =3D {
> +		.ee_id		=3D GSI_EE_AP,
> +		.channel_id	=3D 5,
> +		.endpoint_id	=3D 5,
> +		.channel_name	=3D "ap_modem_rx",
> +		.toward_ipa	=3D false,
> +		.channel =3D {
> +			.tre_count	=3D 256,
> +			.event_count	=3D 256,
> +			.tlv_count	=3D 8,
> +		},
> +		.endpoint	=3D {
> +			.config =3D {
> +				.checksum	=3D false,
> +				.qmap		=3D true,
> +				.aggregation	=3D false,
> +				/* Parse the prepended statuses; this also
> +				 * recognizes tag-process (IPA_COOKIE) packets.
> +				 */
> +				.status_enable	=3D true,
> +				.rx =3D {
> +					/* Modem maximum aggregate (63 * 512). */
> +					.buffer_size	=3D 32768,
> +				},
> +			},
> +		},
> +	},

[Severity: Medium]
Won't enabling status_enable on AP_MODEM_RX with a 32 KiB buffer_size
(here and in ipa_data-v2.6L.c) force high-order GFP_ATOMIC allocations
and full-buffer copies on every downlink transfer?

Because status_enable is true, ipa_endpoint_trans_complete() takes
ipa_endpoint_status_parse() -> ipa_endpoint_skb_copy() instead of the
zero-copy ipa_endpoint_skb_build() path, leaving the 32 KiB DMA page to
be freed right after copying.  For modem aggregates up to 32256 bytes,
__dev_alloc_skb(len, GFP_ATOMIC) falls back to order-2 through order-4
contiguous allocations in softirq, which fail under memory fragmentation
and drop whole downlink aggregates (and rmnet ingress deaggregation then
copies each inner packet a second time).

Since aggregation is false and NET_SKB_PAD is already reserved at the
front of the RX page, a zero-copy build_skb() path after parsing the
prepended status header could avoid both the copy and the atomic
allocation.

[Severity: Medium]
Does enabling status_enable on netdev-backed AP_MODEM_RX (here and in
ipa_data-v2.6L.c) also inflate skb->truesize by up to ~32 KiB per
packet?

ipa_endpoint_status_parse() computes extra from the unused tail of the
32 KiB DMA buffer and ipa_endpoint_skb_copy() adds it to skb->truesize,
even though the copied skb does not reference that DMA page and
ipa_endpoint_trans_release() immediately frees it with put_page().  With
aggregation disabled, a single packet inherits the entire unused tail of
the 32 KiB page; when RMNET_FLAGS_INGRESS_DEAGGREGATION is off,
rmnet_map_ingress_handler() passes that skb straight to sockets, filling
default receive buffers after a handful of packets and throttling TCP
downlink throughput.

[ ... ]

> +/* Interconnect bandwidths are in 1000 byte/second units */
> +static const struct ipa_interconnect_data ipa_interconnect_data[] =3D {
> +	{
> +		.name			=3D "memory",
> +		.peak_bandwidth		=3D 1200000,	/* 1200 MBps */
> +		.average_bandwidth	=3D 100000,	/* 100 MBps */
> +	},
> +	{
> +		.name			=3D "imem",
> +		.peak_bandwidth		=3D 350000,	/* 350 MBps */
> +		.average_bandwidth	=3D 0,		/* unused */
> +	},
> +	{
> +		.name			=3D "config",
> +		.peak_bandwidth		=3D 40000,	/* 40 MBps */
> +		.average_bandwidth	=3D 0,		/* unused */
> +	},
> +};

[Severity: Medium]
Can ipa_probe() fail with -ENODATA on valid device trees that omit the
imem interconnect?

Documentation/devicetree/bindings/net/qcom,ipa-v2.yaml allows
interconnect-names to be either [memory, config] or [memory, imem,
config], but both ipa_data-v2.5.c and ipa_data-v2.6L.c unconditionally
list all three paths, and ipa_interconnect_init() calls
of_icc_bulk_get() on all of them.  Either the binding should require
imem for v2.x compatibles or the driver should treat it as optional.

> diff --git a/drivers/net/ipa/data/ipa_data-v2.6L.c b/drivers/net/ipa/data=
/ipa_data-v2.6L.c
> new file mode 100644
> index 0000000000000..a0c76340b0ab4
> --- /dev/null
> +++ b/drivers/net/ipa/data/ipa_data-v2.6L.c
> @@ -0,0 +1,252 @@

[ ... ]

> +/* Endpoint configuration for the IPA v2.x hardware. */
> +static const struct ipa_gsi_endpoint_data ipa_gsi_endpoint_data[] =3D {

[ ... ]

> +/* Clock and interconnect configuration data for IPA v2.x */
> +static const struct ipa_power_data ipa_power_data =3D {
> +	.core_clock_rate	=3D 200 * 1000 * 1000,	/* Hz */
> +	.interconnect_count	=3D ARRAY_SIZE(ipa_interconnect_data),
> +	.interconnect_data	=3D ipa_interconnect_data,
> +};

[Severity: Low]
ipa_gsi_endpoint_data[], ipa_interconnect_data[], and ipa_power_data in
ipa_data-v2.6L.c are a 151-line verbatim copy of ipa_data-v2.5.c.  Could
both ipa_data_v2_5 and ipa_data_v2_6L share those common v2.x tables in
one file so future updates do not drift?

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index bc48970d05d2e..2d49156d77228 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> @@ -664,6 +716,18 @@ static int ipa_firmware_load(struct device *dev)
>  }
> =20
>  static const struct of_device_id ipa_match[] =3D {
> +	{
> +		.compatible	=3D "qcom,msm8996-ipa",
> +		.data		=3D &ipa_data_v2_5,
> +	},
> +	{
> +		.compatible	=3D "qcom,msm8953-ipa",
> +		.data		=3D &ipa_data_v2_6L,
> +	},
> +	{
> +		.compatible	=3D "qcom,sdm630-ipa",
> +		.data		=3D &ipa_data_v2_6L,
> +	},
>  	{
>  		.compatible	=3D "qcom,msm8998-ipa",
>  		.data		=3D &ipa_data_v3_1,

[Severity: High]
Now that IPA v2.5 and v2.6L are enabled here, can BAM error recovery in
bam_poll_work() corrupt the transaction ring, strand transactions, or
reset an active BAM pipe?

When dmaengine_prep_slave_single() fails under memory pressure during
normal TX/RX traffic and sets channel->err_pending, bam_poll_work() runs
dmaengine_terminate_sync() and bam_channel_trans_cancel() without
stopping TX queues, pausing RX replenishment, or serializing against
ipa_channel_trans_alloc() and bam_trans_commit():

CPU0 (TX/RX producer)             CPU1 (bam_poll_work / NAPI)
ipa_channel_trans_alloc()
  free_id++ (used_count =3D=3D 0)
                                  dmaengine_terminate_sync(...)
                                  bam_channel_trans_cancel()
                                    ipa_trans_move_pending(free_id - 1)
                                    ipa_channel_trans_cancel_pending()
                                  <softirq NAPI>
                                    ipa_trans_complete(trans)
                                      ipa_trans_free(trans)  <-- races
  /* still populating sgl/data */

If used_count is still 0 when ipa_trans_free() runs, it increments
allocated_id, committed_id, pending_id, and completed_id a second time,
corrupting the ring pointers; if used_count is non-zero, NAPI unmaps and
frees the transaction while the producer is still populating it.

A producer hitting the err_pending check in bam_trans_commit() after
bam_channel_trans_cancel() finishes and before err_pending is cleared
also returns without calling ipa_trans_move_pending(), stranding the
transaction between committed_id and free_id until RX replenishment
exhausts TRE credits and wedges the channel.

Finally, bam_poll_work() calls dmaengine_terminate_sync() ->
bam_dma_terminate_all() -> bam_chan_init_hw() without quiescing the IPA
hardware engine first, violating bam_dma_terminate_all()'s contract and
risking fatal BAM errors or memory corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D15
