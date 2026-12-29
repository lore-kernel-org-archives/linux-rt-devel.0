Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552908;
	b=oFvxFx9C5bCkkwEdM3TF6XcwM3T0+dSn5PokwqypE/J1wfnJWDxcS0eyQs6eaQhwk/vO
	 fGr1fKwJ3LOd8L6HRWXoqWa+V86WNAA0n7cjD4pRicFrEEEjR7zw62o1Xvpxl1M2yoNeL
	 DCGFKDZTdm6gTWdrikHYxT5s6lTew5f1Aq+1G9K0EHzq3oSlXfonzvZNe3h/005kjVaVS
	 YLnuFh5fBKDuvYVjpW9g99ekp7g5u0DaeorWV/okQU0kf5qvc3Z3Dutwv5U3W1JyDNisT
	 OrCzLV2tC4I2orNmWN+DqclDF9AfYpd+R22G9UIe9V/GgJPVMLDhhb/PcEE1BnrYjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
	b=uWX3sL9pAU5/CTa9XnwGYRfk+CMXP9dTLAZwjw1uIrLkIP7JDLYYoAU5MxSKyf4TeENu
	 uujEJ5KuBwgy7bK4yT15WpqVFebzp1AMf26l+n5A6o5Sz3eOJ7he6jMxAL63R5dg7w9Wn
	 Tmsf0OlVOqXcpeLKt4qu8AHLI8jFR/8akfULlWL1lGc5EyQt024rDT1nW6hpkpSBDo1DR
	 vl0/tV9SJyzCqzUHo+Nm0nTXC59Ii34Avud4MbzsE79yzUe1jl4pjgXDw/0ausLg237bV
	 OOmz/+2hTDU3c3JfIGgrRS4oOnczH+KMVKvv5EcudEPXYKWPQ38Xu3wck0+9/np1jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qrq0DW2X;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F604606A697
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F604606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qrq0DW2X
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f23e273f34so2803704b3a.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 06:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552907; x=1799157707; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
        b=Qrq0DW2XQKnTVs1V9TJzVskNOxCIQfO1rx0XSrjBzNEghMBpV1SihYs+c2broZ7p2n
         ywmSHcsWcv/PgQdj31MqMuLmdULaxNTeEHHOdDYnUcbX+bb7VOatD7YnQXa2Q6Ho8MoP
         rOGlLqhONbjPxI/qoEE3laKYTi2+ECKd1Gga4X6uLJUQsB1IwhgbjaRcfoBXz0BOKPmM
         wouCWyI8G08VVX6NmXiz25753t0LRwEVcNEd5+k+SBOxTpAxLIElJr1rF4LzaJd5kftM
         jswBvp2mICUgCj1ZaXHyxU4AI5U5ZS6Xa3H3iX+uG77AOgFPlEK0IGxFvtpaVcToEXzS
         vv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552907; x=1799157707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
        b=cIK8sJY91QKyRoe6KJa7LSfUYaF22Tb2SJmeOLHfMk1b4i4gNDBsv/S46uZhh6tZpR
         25xRKjqWRmXxYr8z5zyQtoAibshMSDnVCG/tQ3a0JrEiRWGsBxcJ4qEpFElTFkbd/43c
         0gE0fwIXSI73+h8ngx3/xcsfC0YPTujpY93yy/cfIxp8IoUHLfJpNkw71+seUADrm/VU
         ZotB3oBeMSNu2OBR0khM0LUReElFjbxZBEn6hZDehqSHRcnsfZwbW2gcMWRKJadaS+od
         Mi1z+TTyTVKINqb3JqLoAFvZePYLQ2QX9OBOoKz+nWOl2zH8DqZ1UkaD6Y9GdZlEHJ7A
         PYRg==
X-Forwarded-Encrypted: i=1; AL+hErGjwe3vFbP0hc179Qh85NUUK8zI4994gVNn7k64x8+mQZAtzM7ZlpVvxCCCOW0y3qLMYGnLvjLQEAcFkkjDPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0GoEAObkAfAdhnMO6+5fY62BaEzn1eYaZpgJskpm7cWPlEOZP
	bPDT+xARp1Kw50+SZrLGdDtIJcQsmJVJxmT2PFswH8s/PgxcSdguJkym
X-Gm-Gg: AZFdTZfPNBlvKGUw5uej3kBhKd4TNJcP5s8Esjtp6xk3x6+A9QIAv9n3bH4sURZA0Kn
	a2O4mCzzZKaSoiTEQvcKnUszamamlRpoXkUZTsDMB3QalfCpQhlvJR4rZ8/VfIhDXTxveA/N2N9
	dDL2VmIdwz0N0IIWTY7KpXWDAjwAaJvmWAk1wIXOaqNgLdnAogQNv4evmKK2QBX4t1N6G97LuAi
	O5wz/nWW4MU2aBf/mwvkCrsgegETNHudJwzWUjBO1/MD6McYg/Xl1AeX8yCe3CaiOdt6CFo+Iuw
	FJ4fVNv7RsFQswHIbCBvwv1WN3zSG1tG5sDtwgVwew3Y9yPzg4479Q5QbYUWqgjy+OuC+f4dNJU
	J9WxCPKTl0q0lI7FpWYXmo4e/Jl6BdFqdk0iw98NKHGUBk79fGcTpzAcFPhaadVUQIPAztYTUdX
	IuzTQ4BBOEBVKKxLwZgvc5Z9Eq29TLoA/uqBKXL8cDse5ROPzBYC3d08UKPy7jqmYJfih383SYb
	2EANeUee+A98mBI3FpZoqD7xyueSXO5yleuOb/kqch6f/VwVVcFTOUZecmUCVnfAb4IUX8wxkPH
	YTSW2G429F3iRYLnJGMQAy7jHff6M72mmvUzZRCHlqKiDn2efAnX1I9aPez44HcDvw==
X-Received: by 2002:a17:90b:448c:b0:3bb:f583:be05 with SMTP id 98e67ed59e1d1-3bbf583ce0bmr13820995a91.40.1798552907386;
        Tue, 29 Dec 2026 06:01:47 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm54299221a91.10.2026.12.29.06.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:46 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: count qdisc transmits in the tunnel recursion level
Date: Tue, 29 Dec 2026 23:01:40 +0900
Message-ID: <20261229140140.755-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <sashiko-outbox-291283@kernel.org>
References: <sashiko-outbox-291283@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 sashiko-bot@kernel.org wrote:
> Does including qdisc_nest in dev_recursion_level() leak qdisc nesting into
> xmit.recursion for lapbether?

> Does returning qdisc_nest from dev_recursion_level() also break IPv6 PMTUD
> and IPV6_MTU on VRF devices with a non-default qdisc?

Yes to both, from reading the code. v2 leaves dev_recursion_level() alone and
adds a separate helper, which only the tunnels use.

> Does raising IP_TUNNEL_RECURSION_LIMIT to 8 on non-KASAN builds break
> tools/testing/selftests/net/nsh_gso.sh and loosen software GSO recursion
> limits?

Yes. v2 keeps the limit at 5. 8 was also too much for the tunnels: with netem
and bridges, only 1.6K of the 16K stack were left. The test cases of
nsh_gso.sh pass with v2.

> Should net_tx_action() also update qdisc_nest around qdisc_run(q)?

Yes, v2 does that. The number of tunnels that can be nested is now the same
with a qdisc that defers the packet.

v2 is "[PATCH net v2] net: count qdisc transmits in the tunnel recursion
level".

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
