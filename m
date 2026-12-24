Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119337;
	b=y6qhhL2GKU4E8yxXzmjLfh5ZAQ+QVOHEap09mgkwjV6YLJtDnRV82tOkg+iwg6k+tkRs
	 ufQXsyFYFus9CtUMev0W8JNe8RSjy+J+Ov/Asi5pa1QTJMve6M+FZ+pdVet1FEUCqxOr+
	 cOFHFybVsoSGfCE5FVhRq/GCvy418o4ScPagTAzeATSyXUV9hisA5zHXfnqSOA/AFvcx0
	 EW7Tnb26MfALpieKYhOuEJyybq1IzOGeIrIEBCZPoXLl655Zuz8uL9IjIFqaLQGQuIzZT
	 ac1WhEnLnTXh8tUYFA0jXMcc+AYB0IrStYwpHDf6gcwSStcfSEgwI2I+1v4Z6HpLbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8tpy6m70XToWrx1mVtRJK5iHE4K4c0cW/EOqixrZsKA=;
	b=YBtZXcM5F5MQjaaXTszJ/a8vqAlRCAlIiFO/vDIj7vckzYIccyZQcWWYR+d6YZ8TUTve
	 bAwg1ZPnfiUgbkbBP7IGIxaD/yoEwCKuKg2yIq+rESyJvj+ji15hWDlbABrzAxpUB4lgl
	 mZ/rkLdt2PUzkTqFQbTGhZJfyBf1M+A6bhaGro06dngW+S/TkswtTEHpqPUiwqWDeFZ0J
	 j6Z0ctRvOo8l/P6UNmtRGxa4OewA8bf3sLHJs5qPAPFgN9WB+YNRMQJ0uNbX7bAVlOnsI
	 ZUzaOVD5vAx27OvEkQLYa0xPwqHTnZFn7QKLYtieN1LMC7xLuDkmZD/kmGQYw907Syw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l82YGmVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5AE606A31A;
	Thu, 24 Dec 2026 13:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l82YGmVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A7A1F000D9;
	Thu, 24 Dec 2026 13:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119337;
	bh=8tpy6m70XToWrx1mVtRJK5iHE4K4c0cW/EOqixrZsKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l82YGmVloZmNY+NRcKcJFeMP/1SzvFm1cRor0qKyZnQVERKKjio3tLEiBKakvC0eL
	 PmPNNHFY1HlVaXm6p5Vvj0KRlNaWaFPdYz+ETEO5qDtRY47IiJmNZzXIJm+SGG0Hri
	 4eT/ChVYNvxbzscxDwfZCKtBsxmkvyiBaNbJnPsvK50lzepTT3968m8H0XEzvu5/VE
	 h2kicutVqnzJYXTqCrM08EyHSxnCj/dX7Zay3roipYVGkc0RNq4GQoRoEkWOmvXA6K
	 dkULyk5TuDHAV+aBHpLf4mT5knYqEaF3bzQz40BjT3DLha1RH6g7/FnQxaW2ItRsOo
	 7q1q5zYv+Eh5g==
Message-ID: <sashiko-outbox-287378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/4] dt-bindings: mailbox: qcom,cpucp-mbox: support
 multiple regions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sivansh Gupta" <sivansh.gupta@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-mbox-v1-1-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
 <20261224-mbox-v1-1-23822f62502a@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 13:35:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mailbox: bitfield-packed #mbox-cells instead of
  2-cell specifier
- [Medium] dt-bindings: mailbox: ambiguous TX region base and RX
  encoding in #mbox-cells
- [Low] dt-bindings: mailbox: misuse of positional reg items and missing
  narrowing
--

commit 1f5b8f4a5d2d560a6884e72c9e025abcc8f10ccc
Author: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

dt-bindings: mailbox: qcom,cpucp-mbox: support multiple regions

This commit updates the qcom,cpucp-mbox devicetree binding to allow up to
seven TX register regions after the shared RX region and documents a
bitfield layout in the single mailbox specifier cell to select both the
channel and TX region.

> diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.ya=
ml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
> index 2185920e1b5d2..9f27fe9c0cf3a 100644
> --- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
> @@ -29,14 +29,20 @@ properties:
>            - qcom,x1e80100-cpucp-mbox
> =20
>    reg:
> +    minItems: 2
> +    maxItems: 8
> +    additionalItems: true
>      items:
>        - description: CPUCP rx register region
> -      - description: CPUCP tx register region
> +      - description: 1 or more CPUCP tx register region(s)

[Severity: Low]
In JSON Schema and dtschema, items is positional, so the second entry only
describes reg[1] rather than multiple regions.  Saying "1 or more" in its
description also restates schema count constraints and leaves reg[2..7]
undescribed under additionalItems: true.

With a fixed upper bound of 8, enumerating all 8 entries under items with
minItems: 2 (and dropping maxItems and additionalItems) would document each
slot cleanly, or items[1] could describe only the first TX region alongside
a property-level description.

This also widens reg to 2..8 entries across all listed compatibles, even
though they all fall back to qcom,x1e80100-cpucp-mbox whose existing users
have only two regions.  Should if/then blocks narrow reg for compatibles
that only have a single TX region?

> =20
>    interrupts:
>      maxItems: 1
> =20
>    "#mbox-cells":
> +    description: |
> +      One cell encodes the channel in bits [7:0] and the TX region in
> +      bits [31:8].
>      const: 1

[Severity: Medium]
Should #mbox-cells use a two-cell specifier (enum: [1, 2]) instead of
packing channel and TX region into bitfields of a single cell?

Bitfield packing locks a software encoding into the devicetree ABI, caps
channel IDs to 8 bits, and does not provide forward compatibility with
existing kernels anyway: fw_mbox_index_xlate() in drivers/mailbox/mailbox.c
rejects any specifier with non-zero bits [31:8] with -EINVAL.

Allowing enum: [1, 2] (as in arm,mhu.yaml, with one cell defaulting to the
first TX region and two cells passing channel and TX region separately)
keeps backwards compatibility for existing single-region nodes without
bit-packing.

[Severity: Medium]
Is the TX region value in bits [31:8] a 0-based index into the TX regions
(0 mapping to reg[1], up to 6 for reg[7]) or a 1-based index into reg?

Existing DTS consumers such as arch/arm64/boot/dts/qcom/hamoa.dtsi pass
plain channel numbers with 0 in bits [31:8], so leaving the base and valid
range unspecified risks off-by-one mismatches between DTS and driver.

The description also does not state what bits [31:8] should hold for
RX-only specifiers (mbox-names =3D "rx"), given there is only one shared RX
region at reg[0].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mbox-v1-0-=
23822f62502a@oss.qualcomm.com?part=3D1
