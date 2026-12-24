Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119301;
	b=goLih8MjxUbce9TMZODSNTH40Xb0U03j29zICgzswNXTDaVzlDJ5m23YjA+SuhGtpSyA
	 wLm7QUxmcYnr5tLa3uNkEySqbr9UAODc4lLlifhvf0sZrbMNaxjApnRXRcLzcmZRXL7de
	 4dafJto4KHuTCG914Mbmm72VB+l45OMgD4zMpl/anF/AogNf7SlILoKmMATASXU7mhHeR
	 p9NnhTOiHUB+xC6MIKy23W9yVPnzLvbAllG+3Co82sLEnVrIEW961ueZXSojdKq04VJfj
	 Urn1dGN36yydd3szJoVd26km6qQHLRmLM4xA305QXFEyNPp0C4HDiUxiJVBNfBZlxXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HI5brJ6CAfh79v4Ds9X3PzwsYDq+p4ZYbSuPMf7VSB0=;
	b=EOGqB+Q9Va5t8Tnm1g3Bk/ZASAT+BQ9b3bAQ7Z3mgvBbdIcACURmltM57tu5iXBBcD6h
	 dxznaQ2SvGfD9W/ggLmsQuY4eUznEwXxzv+Dvjh0GqM7aOGOo41/A4v7dujm5nB3ZGZpR
	 buF0ok9eKdnGtFYu8qR6NPEdGugfHp753YsRLgahZZCnhLTCI2ix+6x4I8PUgGjW7Xb/I
	 qavW4icm9rYcs5T1xWjLbItmDqNZc65DKNYRlKnhR1P0/AZAU6qD2iAkKaQj062BvYKaW
	 YOAuvdWFWQkjZcKnl1oCtJVvVw470cR5LDVuumqSBL2+WOSTHUpe9GHaIywYzeRjwYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eckGQ6Bh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336FD606A31A;
	Thu, 24 Dec 2026 13:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eckGQ6Bh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F291F000D9;
	Thu, 24 Dec 2026 13:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119300;
	bh=HI5brJ6CAfh79v4Ds9X3PzwsYDq+p4ZYbSuPMf7VSB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eckGQ6BhV3Jd6e//Z84I8/WhWieCzmBVDCFFId0F5/6KGJL4jIDsggRu2aomBPyW3
	 5vu4Fq5QgFDFdO6nLtqYbNYHQwh4WVlBp5KQWRgmM6knLgGGRklSkkzz/yvlPT4AWo
	 VoIGQLxGG98y/Ic0v8zIOnlVBe0454tAWrtmQ45SwjQbs1w9N6l2MHx5wpGTlJLuMe
	 /8h8V5oNv8xEYCXOvdlj22sQUho5ve6/3hIFcN6Mkt/TNOzjzh61X8JPIJk1Mclx3A
	 I97jbphH1K8jdjnn99ZVy5jgJryoDHbrBkMIYY8uBq/Q3nva84laik+so/2wwqAtFe
	 D+dkkaPp6DUdA==
Message-ID: <sashiko-outbox-287377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/4] dt-bindings: mailbox: qcom-cpucp: add channel
 and region encoding macro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sivansh Gupta" <sivansh.gupta@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-mbox-v1-2-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
 <20261224-mbox-v1-2-23822f62502a@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 13:35:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: qcom-cpucp: bit-packed cell ABI instead of
  multi-cell #mbox-cells
--

commit 70bc7de1c6be78ec94990c2c5faf06c15f003cf2
Author: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

dt-bindings: mailbox: qcom-cpucp: add channel and region encoding macro

This commit adds include/dt-bindings/mailbox/qcom-cpucp.h with shift, mask,
and encoding macros to pack a CPUCP mailbox channel and TX region into a
single specifier cell, and adds the header to MAINTAINERS.

> diff --git a/include/dt-bindings/mailbox/qcom-cpucp.h b/include/dt-bindin=
gs/mailbox/qcom-cpucp.h
> new file mode 100644
> index 0000000000000..8961d9e3ff9e8
> --- /dev/null
> +++ b/include/dt-bindings/mailbox/qcom-cpucp.h
> @@ -0,0 +1,11 @@
> +/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
> +
> +#ifndef __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
> +#define __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
> +
> +#define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
> +#define QCOM_CPUCP_MBOX_REGION_SHIFT		8
> +#define QCOM_CPUCP_MBOX_CHAN(region, channel) \
> +	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))
> +
> +#endif

[Severity: Low]
Should this encoding use a second #mbox-cells cell instead of locking a
software bit-packing layout into a new dt-bindings header?

QCOM_CPUCP_MBOX_CHAN() packs two independent coordinates (TX region and
channel) into one cell using arbitrary shift and mask values rather than
hardware-defined IDs.

Allowing #mbox-cells to be 1 or 2 (as in
Documentation/devicetree/bindings/mailbox/arm,mhu.yaml), with 1 cell
defaulting to region 0, preserves compatibility with existing DTBs and avoi=
ds
adding a permanent ABI header.

Even if the single-cell bit-packed ABI is kept,
Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml is not updat=
ed
in this commit or later in the series to reference or include
dt-bindings/mailbox/qcom-cpucp.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mbox-v1-0-=
23822f62502a@oss.qualcomm.com?part=3D2
