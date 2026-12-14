Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275715;
	b=KBBR0ZaSpXWQy0R2358HyqhFP2xwxCFguED8y+6DsUswgZLm3VgdEWF3almvqNRTjGhZ
	 DAMkz8ukDG7ssFzoeuAv2dzYCq/v7neuAD2HNZuUdh0g1kef52ngIVNpXlJ3aCtmScYDF
	 4kjJariVB+ddZqHOtcDnIcFCSfU6GAb0Iw9bHRveAPFHY2CCQkgW/bFimfXNKJ+VTAvc0
	 kpjQuUNdyPwP5znIM1jFwnN4Uw0Mv2mZhDVzW2iNUfyj/qyMNYzWscQVCMyuvObdbACon
	 E2CyRdN90QfHs7HwC3PEoKlybqNcuNL85a5tK/ffrlaLLegdK2VMlu4lwhbg6KMjXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KCg7D1S9BqiWvQgAS0885mswqAd9NIvUMjpjxyKiwKQ=;
	b=PRPlHLiKVLR6ClFZSr+WH9/cw9pbN4eimEdBJqQ9OvgE4ycAgE/mrLU4DmUL5sDjCzlV
	 09c2M5ErX8eWhZOKtrLfnv5Io4igizpOCxI5iz0ME79/DC+CKfyZ1/G9oqAdEQ6+p76/j
	 iQiEmwnx2YexMU9jL445c0fMvhz63PnMUPkq2qBQyn7DOgdGaJfOZUQoTxKJ/Q7c7cnFi
	 gJgU+Hmy++NlOmzt24GFYgn+vBAtnrLLf4gLCPwdNzJeKb0K4i1403vl7nLMxB7e5eglk
	 ZAenar4RPl51KKOQaSJwIB5uSYnVHjssMQx+7obAYFm9+U5SrmMVtZtcoCqwqnoWrhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M69DfAVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C53260A2611;
	Mon, 14 Dec 2026 19:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M69DfAVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F421F0156B;
	Mon, 14 Dec 2026 19:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275715;
	bh=KCg7D1S9BqiWvQgAS0885mswqAd9NIvUMjpjxyKiwKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M69DfAVMbgr9r54rVrLZgrlYTtsAHWVgsv+QVmwRhoZpeaLj76gsIHvVqXeQJTYn/
	 BVCh88qdxoco78hhVSJY/psowKo6GQO4s/sIdH4mOlXmwhw1WhMLnoVa+rksIyeuT/
	 Wr3OwGV7E6o27zN7dIOGTtJbfCIW+FhWLboGEhHeuVW2rlcCa9eOLLpqLfIsAynwFC
	 ecSME7BQqKl2exKD6x5hMD4LZWYUYxrvDQ0j0nl9HnG0JJ6K6Q4Uhv4NTB++WGPU5+
	 yIsjbvT2F1Vhmmp0F0O5eKgL7IVIVm8tIvXD4gI5fhvgCM8z9A9Fw8L32dM2WT1ubJ
	 e5E2QklwRjujw==
Message-ID: <sashiko-outbox-269346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/16] net: ipa: add hw config describing IPA v2.x
 hardware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-15-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-15-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: ipa: bam_poll_work() error recovery causes BQL BUG_ON and
  races
- [Medium] net: ipa: link failure when QCOM_IPA=3Dy and QCOM_BAM_DMA=3Dm
- [Medium] net: ipa: v2.x AP_MODEM_RX status_enable forces high-order
  atomic copies
- [Medium] net: ipa: v2.x AP_MODEM_TX emits unused TX statuses discarded
  by AP_LAN_RX
- [Low] net: ipa: ipa_v2_pipe_count_check() checks channel_id and only
  warns
--

commit dde0af35bf8a69fb6cd19385605db919a5380bd7
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add hw config describing IPA v2.x hardware

This commit adds configuration data and device tree compatible matches for
IPA v2.5 and v2.6L hardware, updates COMP_CFG and suspend interrupt handling
for v2.x, validates v2.6L pipe counts, and exposes v2.x version and MAP
offload strings in sysfs.

> diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
> index f644dbe9242e9..acb603e26a759 100644
> --- a/drivers/net/ipa/Makefile
> +++ b/drivers/net/ipa/Makefile
> @@ -7,7 +7,7 @@ IPA_REG_VERSIONS	:=3D	2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11=
 5.0 5.5
>  # Some IPA versions can reuse another set of GSI register definitions.
>  GSI_REG_VERSIONS	:=3D	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
> =20
> -IPA_DATA_VERSIONS	:=3D	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
> +IPA_DATA_VERSIONS	:=3D	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5=
.5

[Severity: Medium]
Does building with CONFIG_QCOM_IPA=3Dy and CONFIG_QCOM_BAM_DMA=3Dm fail to =
link
vmlinux with undefined references to bam_dma_poll() and
bam_dma_set_config()?

In commit "net: ipa: add support for using BAM as a DMA transport", bam.o is
linked unconditionally into ipa.o and calls bam_dma_poll() and
bam_dma_set_config().  In include/linux/dma/qcom_bam_dma.h, those
declarations are guarded by IS_ENABLED(CONFIG_QCOM_BAM_DMA), which is true
when QCOM_BAM_DMA=3Dm.  Unlike QCOM_AOSS_QMP, CONFIG_QCOM_IPA in
drivers/net/ipa/Kconfig is missing a "depends on QCOM_BAM_DMA ||
QCOM_BAM_DMA=3Dn" dependency (or IS_REACHABLE() in the header).

> diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/=
ipa_data-v2.5.c
> new file mode 100644
> index 0000000000000..dc7e358eb9a51
> --- /dev/null
> +++ b/drivers/net/ipa/data/ipa_data-v2.5.c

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
> +					 */
> +					.status_endpoint =3D
> +						IPA_ENDPOINT_AP_LAN_RX,
> +				},
> +			},
> +		},
> +	},

[Severity: Medium]
Does setting status_enable =3D true on IPA_ENDPOINT_AP_MODEM_TX (here and in
ipa_data-v2.6L.c) emit TX status elements that AP_LAN_RX always discards?

ipa_endpoint_status() programs STATUS_EN=3D1 and STATUS_ENDP=3D2, so hardwa=
re
writes a 32-byte status element to AP_LAN_RX for every uplink packet routed
to MODEM_LAN_RX.  In ipa_endpoint_status_parse(), ipa_endpoint_status_skip()
sees STATUS_DST_ENDPOINT !=3D endpoint->endpoint_id and skips every entry,
causing continuous wasted BAM DMA transfers, NAPI status parsing, and 8 KiB
page replenishment churn on AP_LAN_RX.

Unless v2.x hardware or modem firmware requires STATUS_EN=3D1 on AP_MODEM_T=
X,
setting status_enable to false here would avoid this overhead while keeping
status_enable on AP_LAN_RX itself.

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
Can setting status_enable =3D true with a 32 KiB buffer_size on
IPA_ENDPOINT_AP_MODEM_RX (here and in ipa_data-v2.6L.c) force high-order
GFP_ATOMIC copies and inflate skb->truesize on every downlink frame?

In ipa_endpoint_trans_complete(), status_enable diverts every completed
buffer to ipa_endpoint_status_parse() -> ipa_endpoint_skb_copy() instead of
zero-copy ipa_endpoint_skb_build().  Large QMAP aggregates up to 32256 bytes
exceed PAGE_SIZE, forcing order-3 or order-4 GFP_ATOMIC allocations and
full-buffer memcpy() in NAPI softirq before freeing the DMA page, which is
prone to drops under memory fragmentation.

In addition, ipa_endpoint_status_parse() passes unused space from the
soon-freed 32 KiB DMA page as extra to ipa_endpoint_skb_copy(), which adds
it to skb->truesize.  Because the copied skb does not retain the DMA page,
small packets get charged up to ~32 KiB of phantom truesize, inflating
sk_rmem_alloc and shrinking TCP receive windows.

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index a29c416d901fc..59afb9f365a3d 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> +	for_each_set_bit(endpoint_id, ipa->defined, ipa->endpoint_count) {
> +		u32 id =3D ipa->endpoint[endpoint_id].channel_id;
> +
> +		if (id > channel_id)
> +			channel_id =3D id;
> +	}
> +
> +	if (channel_id >=3D pipe_count)
> +		dev_warn(ipa->dev, "channel %u out of range (hardware has %u pipes)\n",
> +			 channel_id, pipe_count);
> +}
> +
>  /**
>   * ipa_config() - Configure IPA hardware
>   * @ipa:	IPA pointer
> @@ -551,6 +590,7 @@ static int ipa_config(struct ipa *ipa, const struct i=
pa_data *data)
>  	int ret;
> =20
>  	ipa_hardware_config(ipa, data);
> +	ipa_v2_pipe_count_check(ipa);

[Severity: Low]
Should ipa_v2_pipe_count_check() validate endpoint_id rather than
channel_id, and return an error from ipa_config() on a mismatch?

Per-pipe MMIO registers such as ENDP_INIT_CTRL and ENDP_INIT_CFG are indexed
by endpoint_id, not the BAM channel_id.  Because ipa_v2_pipe_count_check()
only logs a warning and ipa_endpoint_config() marks all IPA_ENDPOINT_MAX
endpoints available on versions below v3.5, probe continues into
ipa_endpoint_setup() and writes out-of-range pipe offsets that can spill
into adjacent register blocks.

[ ... ]

> @@ -663,6 +703,18 @@ static int ipa_firmware_load(struct device *dev)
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

[Severity: High]
Enabling these IPA v2.5 and v2.6L compatibles activates the BAM transport
added in commit "net: ipa: add support for using BAM as a DMA transport".
Can bam_poll_work() error recovery trigger a BQL BUG_ON() and race with live
TX/RX producers?

On IPA_ENDPOINT_AP_MODEM_TX, if dmaengine_prep_slave_single() returns NULL
under memory pressure or dmaengine_submit() fails, bam_trans_commit() jumps
to err: and sets channel->err_pending before updating trans->byte_count or
calling gsi_trans_tx_committed() and gsi_trans_tx_queued().  bam_poll_work()
then calls bam_channel_trans_cancel(), which promotes transactions up to
free_id - 1 (including the failed transaction and any unqueued batched TX
transactions) to pending and cancels them.  When NAPI invokes
bam_channel_update() -> gsi_trans_tx_completed(), trans->byte_count -
channel->compl_byte_count underflows u32 and hits BUG_ON() in
dql_completed().

bam_poll_work() also runs without stopping the netdev TX queue, disabling RX
replenishment, or serializing against ipa_channel_trans_alloc() and
bam_trans_commit():

CPU0 (bam_poll_work)              CPU1 (TX/RX producer)
bam_channel_trans_cancel()
                                  ipa_channel_trans_alloc()
                                    /* advances free_id */
  ipa_trans_move_pending(...)
  ipa_channel_trans_cancel_pending()
                                  ipa_trans_skb_add() / bam_trans_commit()
  <NAPI>
    ipa_trans_free()  <-- use-after-free / DMA-unmap race

Finally, bam_poll_work() calls dmaengine_terminate_sync() ->
bam_dma_terminate_all() -> bam_chan_init_hw() on an active BAM pipe without
stopping the IPA hardware engine first, violating bam_dma_terminate_all()'s
contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D15
