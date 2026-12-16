Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440732;
	b=ilAU6eF0X0cdW4JgDc7q8foaHoRCWcxA3ZvHONQiifmslcxSwnGF2SwBNvQ4Lr/ZRs8t
	 up2b9B6ST2zj2ZqPl/equy4xr1kNEUFriRRZn+dQEN23mGjNmxLmBONzDuPSBwt9sbdJ9
	 O8YrBpXJACxuiAdGFKwRcKDfLvh7/TvjJbLCY89w+gh8Qo+LXWT5ql2GyGKZaLT2C9nTg
	 Tm7C899JBHpmFqhAxQxUWy87gLHugHg0wuozN+0yENRGcQNrlQyxdQ1TAP+sr4l7V4sUO
	 VxEwTL9tInNZH8bhmLGzHV8I0HF3QT/5Is0JK6heBZCADDkdfrYwFCT3z5bnovsoBJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440732;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	b=eHh/eq5qH1xVfGd22cKP3FAkF8IJK06vOli1rIIwmQAEtQ+6bWXqKcKerBeCtkRzTt+L
	 0kT+Yxt67X9exI9VXnRI39lD+iT/+n/b0bYlxixLH3hIDrGSlvoyGXooOzE6GxxPdEMy2
	 wHoMOEx4raGcuy5NVZPpFwT3GPKCd/XgoErj/CQr5GePjETD48lrt5hfI3a1b3/uGOrJ8
	 qnLXGa1BknYhM1UXTd2wU5ZN1zvdnaXp+30mrln9q3wrdeiaQ0RKJF9/eTMyoxHNS08ok
	 32oF7ZPwJHBWUNNs0Wb44BsK7eaQXFLV4BuK1BEksd0vr7FfosMM28vEjZjjeiji71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC90F606A320
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D8C1F0156D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440732;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=flkTZqO3LlBIkAWbchrQLskKzXerWT56b9EAHPesU0dt2HteMJaKaBlhNzhQg7xsL
	 dXsI6sSDRofrr1VSIkmMCVa+Vie6J1ijDTgPGtt14UjnTTxoLs+LE9eXCJYTeB7KOt
	 qxBxKR4mbjBMnKhT5SZ/sL3oe4H8dzGjx5obttSw3gyOhGkLF7xHJhzaCKqjymz7/I
	 nI/p/37SDNLmmQbRzrCC5YiUclf1znq2fkFDjmdH20/wsQFY2WuNPWl/UGrHdZUfgh
	 b6Qkeetu3lG69dPPqVWGZ4xmRLqEtj1lZB6EY5VYpmPnwwYQTi42LMoySvdj0us3zN
	 ww7yUXiHZ6x3g==
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1833368a12.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:05:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPi5XI7ZrqpDyyN0AoaA8twhkkRb9TA46U3/xyIwb3Kn7dakO9+lTfGJCe1O5cEkBuIkEppTmsTEl5wdyqpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqbvpaQq4SciELFIwiUlNXRmLv97mmb8fvkLW8WsHHqWvjht08
	9YUhvjpjxFQh7YTvyYoqlbTBqLrtuZzJklmGJQWi2g3xxsd54jHrehoWIHn+2wmg2O/2gR2Fwa2
	GdqJNewW0xCgIcGu/MPrUnRAVPJQK8zc=
X-Received: by 2002:a17:907:7290:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c5675187cc7mr237574566b.24.1797440731570; Wed, 16 Dec 2026
 09:05:31 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com> <ayLEDoS37zHr3qJ6@linux.dev>
In-Reply-To: <ayLEDoS37zHr3qJ6@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 09:05:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOEGUYt-StE43ej6zdA4Gvrwm1RF2QxrkZwOWi2pcKSIl3JpjhTXyNv_E
Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> > while locking the swap cluster.
>
> Yes, shmem_replace_folio don't need IRQ disabling and even
> __folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
> this cleanup after 7.5-rc1.

Thanks for checking. I agree this should be done after 7.5-rc1.
