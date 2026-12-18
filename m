Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597333;
	b=n9gFdh/sOBbO4MOQfCVAvgbekLqvtuJmw1icW1TzW3/E38665uCfeykfrhDc9kluGdCA
	 gdgIgPgHRGN6RU+B9K+Ak7x2cpYw2arqq41ZWLHqmc3oZaBuIVOsISTrOAWDaYsZEtcKy
	 8Nza2FBvB4lIVYyiWT5ox0iMUp90vPX3Bp0mPKHFzn2/X6z6SOrEWVZz9187zVAGDdt/c
	 RIDHpIlZMZvC8zUfRnZ76oedJw0vZYkEjM1PVIi/B+vldAP8e2d8yOSoNWfmRFW+bExbR
	 gvsd4KNSbxd8UbsdUbmCQQTgaFg2UyYtgb7o3CamCc36T9mfWWu3SaKcJuT3EllquKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CRst1wnvoc7MLwnQpOVUw8EusMy6/f6UKZzlQSo8+hc=;
	b=VDxCGGJUnnuCc5QH/9xOJAhKnZwvo7zxMWJfeMpA90JAEoP8qL1CMSjLk0YzE+P9tFWp
	 CpCWPcP/MR6XyMxOskkAoI5CdYMLk1CSLtXYD3JnMctDCDem5nVOj9tAqLsMtdfLPA9JS
	 0YfktiQgZzt2kcLVU6hn+W2VPBqhPltMQRNKfKUsIB+bHCUp1X2Dkh8KETeXvRGOt9z9L
	 7mDT+6zc227fgdVydpORns+RN2A2jo1ji5cjXdDzLvjLO+i8BAHansB291FiLcvlDbBSM
	 4gRR89nSxrLMQqzKH6O7N2s1MeFmUPN/e/u3r8nqo1DMRUCMdjwpj/gDt2H+FzD5enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSUHgX6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAD8606A32F;
	Fri, 18 Dec 2026 12:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSUHgX6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9EA91F000D9;
	Fri, 18 Dec 2026 12:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597333;
	bh=CRst1wnvoc7MLwnQpOVUw8EusMy6/f6UKZzlQSo8+hc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iSUHgX6nhLI/Yy0LzVkH02Ymj5tDmZAPZZbjdZAFHCjKaDb8e2HoZmxPFe5tZD/Ox
	 HCWNCIjMBbnIHhXvr+RumOeUUyIFtSCDNcZOGCJ5YeLbP03i+m5S8+Y45uJVpP+ik2
	 nJaK7lihJ1ojgwNQX5Ngve9KLi4J1d9iQZBIODwWJhG9B1tLs/F9RPcwTlb7e3tgEN
	 FhQRmlOeYuvu34nH6A9OZqXRHhKSC+o4e0nI4kzKpnwvC+W5vAYGYBm4I1ImPkfXOY
	 vRs85PeQh8Xcsfuouhp6metA/glo10VRs7rhw6BhIgLcphMuXSO6Z0WmQ0ZBBbTeMv
	 QfsS0MFYHfI9g==
Date: Fri, 18 Dec 2026 12:35:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayUnQHCBBqsf8IdM@gremlin>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <ayPyoqXi8Z_zhnge@gremlin>
 <aySY0jrZGreL6wat@PC-Lenovo>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aySY0jrZGreL6wat@PC-Lenovo>

On Fri, Dec 18, 2026 at 10:25:19AM +0800, Wandun Chen wrote:
> I have no problem with you disagreeing with my design or even
> rejecting my patches. But I don't think the sarcasm are necessary.
>
> Can we please stick to the technical discussion?

I'm sorry excuse me? There's no sarcasm here, what on earth are you talking
about?

I maintain mlock.c, I and my co-maintainers specify the requirements for
changes to this code. You do them or stuff doesn't get merged. Simple.

I did a technical review of your v2.

Several points I raised on that technical review were not addressed in v3.

So why should we bother to review your code if you don't actually listen to
the review?

Sending a new revision in -rc7 is already annoying, but even more so given
the cycle we just had [0].

Have a re-think, an empathy check, and try to respect the time of
over-stretched kernel reviewers, please.

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/
