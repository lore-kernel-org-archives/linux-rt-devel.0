Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487108;
	b=hkJkdQNgGN/ZiotAusWjgzkYR8UFoBVS2dEroUCXq0y01irMUGOWPZ1llqpB+J/ksoi8
	 kGXYjIZd3JqMg7tswZJwgcLocGNZK9mCbTf/VG3ELqFucrRxT9WzML3HyaXoaeK2l1W79
	 P4Rg5U290qFjxukHFZB/7tcmD9PcQ2j8h5txgM+M58wCSu1x4Sniz3p8KFnRQwhYHEanW
	 jHqo4fIiiVeF+BgQMWvdtXq+wKWwQE8pEyz3olx+eZ76rrGZHGtTyQfcS7YSXDLIYvpNN
	 nAP1hvdBBxv8r3/6Q5Lz17kzB6S9Ps9G8BnR9G1XE4bQgZR2iX26mhFBeeB9nRsUO3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
	b=kP/Fdxs9tGCkvNKijxkMZq+yOBidC3XGfvTCrvXkjNTJxl+DlcDtxeacFgNTEnL0D+iz
	 rDCzv/frfQZqpXr6J4NSjfPqfiRy4H0FuqKTo7YaEOORgmL4RmIlMuoMGDPJK7m2NpTA1
	 fKNB6nJr/gYJaqbr0jP3IPii1xD4kcXUvcXxA82MlzaFfWbjUxuUuhzGTlZXzBZrDSjeF
	 8CGSKAJAmIv8Us/+q3vOI4QU8v2h8sEn7m0IXbWjbqoYdwQA5LXxgDZ6rueiuL+PMqScD
	 7avdUE2jH8tKfZiL8AvM1b3WBLOqYdpt9hx265TlkXKuNmr1ZQTn19PIU1LgOxomELQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=fkxvHgYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA104606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 05:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA104606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=fkxvHgYs
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680c3a138dcso9919d50.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 21:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487107; cv=none;
        d=google.com; s=arc-20260327;
        b=gB5B4hJmZw/W/GgftPcjHA07ZIcLu5FcrV0WUBVnHhsbBlTdspn1CSwOuHOyUNnmJA
         FbjAB5mBkQxIaO2wyuOOPM7KcFooTEo1w14X5W6wWXoYjvBBfQ+ZqEea0HQGiDrdJipa
         d1uer5pSyvZMi46BjDo4aSMiWerX7lQTx63QCSXiO/4q9JjRyjp+iCH5+z9kAnHvL2Qr
         ak5msIk6Xop5TqZn3LXp91HxrBtkRR4+rAp27iE+BZssprNJeiYPvGM48wYh2bTgX7II
         7ZqFC/Ji8z6b1nboLMZ6QEdnDOxwqxia/0YzpomarA2QQVkfXPpNIRpbfX2tUsdW38E7
         zaYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
        fh=942yInp6yb4IlpNTeYFM4I4gphJrEsqMXEf9+gG0lig=;
        b=sL7yUKFoyGGd2CbD1Ipy7hWX2UG+AgHvp5uA3EobVkNkUvZti3C3btqFVgQghNa0Lu
         +clGBypu3K4PL+4ztYsbaRa93zrVYJfqq6lonUzT+4EV/VsSy2cUGavpFXH8A+uC78VL
         U8WJDiq62Pya9ZuHM+2QpLAm4hX0oaoFPMSIgLaghd3ffqb8AdjiBAKyP9i2aZCuW6Aw
         vFJeu7Q/k+IKRrHglITRZrpJKgNAnpwG+51i5e5wuPs7M8U+3N2TSWQ0LTG3V4yJ1sZx
         1ftLF4cccccNI4dRZas246g1DfAbhiz6WMLOx+TSCVK5Xb5dSRIb5miS3WF4uRT9Bg2K
         vegA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797487107; x=1798091907; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
        b=fkxvHgYsMf3Si3TJYxiCZR+hX0u6cxshIlmzxiAzcyPM+cDltVtz5BI9mYreXFzELS
         EdtlOjW/1nk+beeGb/yN4p8lovCk5zaMXCqqWzZe5Llfa46hfZ2J1/WIR8zYrnQEqatc
         wbDXVfHN7Cg8yJchLAXbuhg8Y4ViCfmfhcs6A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487107; x=1798091907;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
        b=gLjBMBC0BwM9EPXGq0H6xZNJnZj1W/c1DkjM44wLUvj6NqIH1IOV4B3gYeiW2H8Su4
         eOu8Ms3WxGm8KsuoF4NRbjM3baaluFD4eUdSbSJY486WBwivJtXugV9GJNMw9dAqfBBf
         tjmAZ1g6AxFWSkWcncgmPUfcdm93K7/XDbkYSVoJrtwqsi0+hHO98C+kGTb9Wcq7KAi7
         86xl5gOy8CD5R5p16lK7k9uRRbasU+lypZGL5r0uAex1Dutlx7afzgunwgk9n+Du0Mbe
         09RYLFuCgWFUcIdW9B16t2LefES0753MljLK8X2WwdjTRuxJiPxhZLiAaQNH/uj397xb
         nqTg==
X-Gm-Message-State: AB4q+uGmb1ndJNEQTjfUgeZWY+w7u1BkMPOOSgottrOdC5mw9kkot84e
	g+cvIyt8BvQK6jattHXnbqx7OE+uxb17A550uc4rdLT/sucVyLax8YLgzbMn/WFgU28pqHlyOlT
	k1VOBuQlnrqK1gBqgLPLHXmxQGoqT7LFZty6fO0oQiquMjr5IweCX2ss=
X-Gm-Gg: AZFdTZd57zYQfSworUDcMouyG5wTxqy2oC4h09LFzHlnJMu44xbUUCEDUNdGNJ8VLFX
	SKgYDSNiaeKFzifqlti7u3PEToKW3akJQE6i/jp/F9MRXeGpQSGZKudxjKD3L12xrhVLoQsUi1t
	utSfBO8MEgaqtnjTVIfSwIaYG2LAyWoMUxYU3g4sCZHU+Ywg0CQpZj+B7hJt2LmrAmJMeTfWAQ6
	DqRO+JrkzIfpgnXw2htP1CgBzEIEw8OC8eWu4eqvCgJFQ3f2Bdi+xxTfK0KG/F12x7kVZP/ecAY
	Q6Enil5XZA/XsTY8ajClnOBiuKREIoxWX5ldZrdjGGdeEy6/z0qoCt8wiv7WUYEcroUwiGUaCR3
	hvrNq7DH//vD1SKrElcqsRIV+ZeVlAr7z6aQ/YM33L+Xj9jkoMBWHu6C8m0GjM5HFe7niho5NtL
	vmubXUlXPmiEc1wHl5PeJr6bWFmw46d6fhBJQLv6mhB2cKb53GCfanEAsX4lPZJpRF7cGBRDI8h
	mKzopR4PGyOKAQc0z0Z9us64DPcgQU46E3y7h3UXZBRjM0z2TFygwzBXQ==
X-Received: by 2002:a05:690e:1248:b0:67d:e4c3:d850 with SMTP id
 956f58d0204a3-680bd5b6bb2mr307243d50.80.1797487106788; Wed, 16 Dec 2026
 21:58:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 00:58:26 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 00:58:16 -0500
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 16 Dec 2026 21:57:58 -0800
In-Reply-To: <sashiko-outbox-273933@kernel.org>
References: <20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com> <sashiko-outbox-273933@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 17 Dec 2026 00:58:26 -0500
X-Gm-Features: Aa3M54q-iK36hRBmuoWER5Ip26uefIXEGr6HQGXRWEdQ7eVeUsnEbt-f_zTBuUE
Message-ID: <CAFaZ9erEfgrxnxK-wzUPvP8at25uJKg_jgoR-oPkPEaWExL3EQ@mail.gmail.com>
Subject: Re: [PATCH net v5] ipv6: bound routing header recursion
To: sashiko-bot@kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 21:21:44 +0000, Sashiko wrote:
> - [High] ipv6: egress recursion checks ignore ipv6_rthdr_recursion depth
> - [Medium] net: task_struct lookup in lwtunnel_input() hurts cache
>   locality

Thanks, both were right.

v6 keeps the routing-header depth in struct netdev_xmit next to the
transmit depth, and dev_xmit_recursion() checks their sum, so the
lwtunnel, BPF and noqueue device guards see both. The IPv4 and IPv6
tunnel transmit guards also check the sum while a routing-header
handoff is active, and keep their transmit-only limit otherwise.
Routing-header receive still leaves the transmit counter alone, so
dev_recursion_level() keeps its meaning for socket output.

In a guest, a routing-header chain forwarded into nested IPv6 tunnels
delivered on base and v5, and v6 dropped it at the combined limit.

v6: https://lore.kernel.org/r/20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com

pw-bot: cr

Best,
Dickson
