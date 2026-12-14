Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275707;
	b=C1MTRkzfvH8rh7atTNvb7YZiFyM70YsWZKpD9HY59lhZ9IImFz0ZANYIwfy7t80rg72y
	 O7eHCrkDNnpxnjC61KWuLAkoDq6WGt23VDoSaEsBnMcZoQYkRrvBi5QbIlLyakmbdUjoE
	 jnj5JP5RIxSnpkoIAYjaeo7IUXodNd3y+Yp8YKDAvO0l4uRRfQJHeQ+aPPHFYkZjx+rrS
	 IycB0rfsvD4LvI8O4Qn+Xektbw+p2MYkfP1p1Iv4DkddhCHNf0+7MLAbkYFzQ2RXMdBDN
	 n66c+LvUzZGjKf0KmdSEqA0ZW6famoQWzEbf9Cryqc635tkhyNZKN4qg7wyiQ7SY59Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1OUHDDUubgfY+qkdNpsCuOIEBb5s7joRFGY/Kw1ois=;
	b=q2kZpbZYztTDUPt0XLMIdDc8QmLPM7xWhMNsoiEX0iC2sqAsUcyTnOciPUafL1OYbxlG
	 xW2x/+bAxaEJj3sBlP4F7zlozti8lrWOoiMisMVnzd5br0z0o2IgxfDQJ/D3zNtlHjuvd
	 dfAK7ypO552218smFFy7lRAmVbucOA1L6vdxeZl8NIy/Mefmk9S0teHdj6v23B6F4IOPL
	 8k9lWRoyCpGrHcwxtKv+t+bjS4Ub8yc5LYTvRSYMstwO9IwYhUSxyEm9Lkh/7n/FTQ5P9
	 vORAFWrAsBjRqHM3S8PoRS4e0sRR2VVpzw0RCrZQF1UIH5gpSYhRdXZh+vcI+uVO6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC1AD3Zp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA68E606A327;
	Mon, 14 Dec 2026 19:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC1AD3Zp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203C81F01574;
	Mon, 14 Dec 2026 19:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275707;
	bh=g1OUHDDUubgfY+qkdNpsCuOIEBb5s7joRFGY/Kw1ois=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jC1AD3ZpyPFGaKWepGoHArkVqQTjFXG+nACilG6btctxDh/3/JEbkaf97vHHHgrLH
	 3Yp6bQhn1SseeAKeImZPNIOAdIUfbqI4M58FQgftYv7CISNDacc92iXXR8MCk1Iqsu
	 CT1HXcR844klS0Utlfg9Oawvmey3o9CBQa4a4en1fnmK2RxqAXRXYTiBHECFKXgqj4
	 4cNili5PtShMOAER/FXvLzWPgpauR0ZvIEGhxSIWBgujeoe8YXeq1QwSI6OpySUM7u
	 P7KG1SX7+l1Xqi6vsRB9pjAu/+3pOLctGCEY/fQYrPtv7AekBAnLul2sYsQZULtYw3
	 5DjZGxAYnQmGg==
Message-ID: <sashiko-outbox-269340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/16] net: ipa: add support for IPA v2.x endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-9-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-9-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: ipa: swapped v2.x 48-bit tag decoding in
  ipa_status_extract()
- [Medium] net: ipa: TX pipe used for ROUTE_FRAG_DEF_PIPE on v2.x
- [Medium] net: ipa: incomplete RX status bounds checks in
  ipa_endpoint_status_parse()
--

commit a4498c1495d676e4ea3b5423d292804c50eae7ea
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x endpoints

This commit adds IPA v2.x endpoint handling for status decoding, tagged
transfers, aggregation workarounds, filter map setup, and register
programming.  It also fixes ipa_endpoint_init() to fail with -EINVAL
when ipa_endpoint_max() returns zero.

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index eff6d9770de64..ece8ffa97f2d2 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c

[ ... ]

> @@ -156,46 +163,85 @@ static u32 ipa_status_extract(struct ipa *ipa, cons=
t void *data,

[ ... ]

>  	case STATUS_TAG_LOW32:
> +		/* IPA v2.x: word 5 is the full 32-bit time of day, and the
> +		 * 48-bit tag is in word 3 bits 16-31 (high) and word 4 (low).
> +		 * This is not the v3+ tag split shifted one word earlier:
> +		 * v2.x uses words 5 and 6 for entirely different fields
> +		 * (time of day; router and NAT), so the tag placement is
> +		 * specific to v2.x hardware.
> +		 */
> +		if (version <=3D IPA_VERSION_2_6L)
> +			return le32_to_cpu(word[4]);
>  		return le32_get_bits(word[4], GENMASK(31, 16)) |
>  			(le32_get_bits(word[5], GENMASK(15, 0)) << 16);
>  	case STATUS_TAG_HIGH16:
> +		if (version <=3D IPA_VERSION_2_6L)
> +			return le32_get_bits(word[3], GENMASK(31, 16));
>  		return le32_get_bits(word[5], GENMASK(31, 16));

[Severity: High]
Does ipa_status_extract() invert the low and high parts of the v2.x
48-bit status tag?

On IPA v2.x, word[3] bits 31:16 hold tag_f_1 (the low 16 bits) and
word[4] holds tag_f_2 (the high 32 bits, matching
IPA_IP_PACKET_TAG_FMASK_V2 in drivers/net/ipa/ipa_cmd.c).  Here
STATUS_TAG_LOW32 returns word[4] and STATUS_TAG_HIGH16 returns word[3]
bits 31:16, while ipa_endpoint_status_tag_valid() checks IPA_COOKIE
against tag_high16 and (tag_low32 >> 16), which compares word[3] bits
31:16 and word[4] bits 31:16 instead of word[4].

As a result, pipeline sync status packets carrying IPA_COOKIE in word[4]
never match the cookie check and are delivered to rmnet_ipa0 as corrupt
RX frames, while ordinary tagged downlink packets matching those two
halfwords are dropped.

For v2.x, STATUS_TAG_LOW32 should combine word[3] bits 31:16 with
word[4] bits 15:0 shifted left by 16, and STATUS_TAG_HIGH16 should
return word[4] bits 31:16.

[ ... ]

> @@ -1591,6 +1712,16 @@ static void ipa_endpoint_status_parse(struct ipa_e=
ndpoint *endpoint,
>  		if (endpoint->config.checksum)
>  			len +=3D sizeof(struct rmnet_map_dl_csum_trailer);
> =20
> +		if (ipa->version <=3D IPA_VERSION_2_6L &&
> +		    (len > resid || length > buffer_size)) {
> +			u32 word0 =3D le32_to_cpu(*(__le32 *)data);
> +
> +			dev_err_ratelimited(dev,
> +					    "invalid RX status length %u (resid %u, word0 0x%08x)\n",
> +					    length, resid, word0);
> +			break;
> +		}
> +
>  		if (!ipa_endpoint_status_drop(endpoint, data)) {

[Severity: Medium]
Can ipa_endpoint_status_parse() still underflow resid on IPA v3+ or read
past the receive page?

Gating len > resid on ipa->version <=3D IPA_VERSION_2_6L leaves IPA v3+
unprotected against resid -=3D len underflow and out-of-bounds page walks
if a status length exceeds resid.

In addition, total_len is not validated against buffer_size - NET_SKB_PAD
on entry (bam_rx_result_callback() can underflow trans->len), and
length > buffer_size ignores the NET_SKB_PAD + IPA_STATUS_SIZE prefix,
letting ipa_endpoint_skb_copy() read past the end of the page.

Validating total_len <=3D buffer_size - NET_SKB_PAD on entry and checking
len > resid for all IPA versions avoids both issues.

[ ... ]

> @@ -1665,8 +1801,19 @@ void ipa_endpoint_default_route_set(struct ipa *ip=
a, u32 endpoint_id)
>  	val =3D reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
>  	val |=3D reg_bit(reg, ROUTE_DEF_HDR_TABLE);
>  	/* ROUTE_DEF_HDR_OFST is 0 */
> -	val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
> -	val |=3D reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		/* Stock v2.5/2.6L: fragments go to the AP's modem TX pipe
> +		 * and the default route does not retain the header.
> +		 * ipa_endpoint_default_route_clear() passes endpoint_id 0,
> +		 * which also clears the fragment pipe.
> +		 */
> +		if (endpoint_id)
> +			val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE,
> +					  ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id);
> +	} else {
> +		val |=3D reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
> +		val |=3D reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
> +	}
> =20
>  	iowrite32(val, ipa->reg_virt + reg_offset(reg));

[Severity: Medium]
Should ROUTE_FRAG_DEF_PIPE point to an RX consumer pipe instead of
IPA_ENDPOINT_AP_MODEM_TX?

IPA_ENDPOINT_AP_MODEM_TX is a unidirectional AP-to-IPA TX producer pipe
(toward_ipa =3D true, DMA_MEM_TO_DEV in bam_channel_init_one()) with no RX
ring or buffer replenishment, so unmatched IP fragments routed there
cannot be delivered to the AP and are dropped or trigger exceptions.

Gating ROUTE_FRAG_DEF_PIPE on if (endpoint_id) also conflates
ipa_endpoint_default_route_clear() passing 0 with a valid RX endpoint ID
of 0.  Encoding endpoint_id (an RX consumer pipe such as
IPA_ENDPOINT_AP_LAN_RX) avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D9
