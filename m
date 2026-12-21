Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853388;
	b=QlioMnzd2aWYQXb3TshiWkit1BBpye4n40wudZ0Q9GYVlguH9vD9DMyhA4OqshHW3f1Z
	 mvu4qvMMrbmIyTSKvnkyLRu5Nk5mZDMRS2/oNk3q7xe74WBrSy2TwdG7c+NoduRtI7tqz
	 enJH59UygBQL4UJk2ZOeeBcfyAQn04CyEcMQBrBDUELA80/c72uMjtv+8c0LOAxQ9hyja
	 ApVlGKmPcfhGGj06t5BL6L58h0cfZD8RXw3H6rfiEntmEDSeuk4FKcYV0gHSpbaRchn7J
	 KAvDGMDXlB/aGaVcWzPmj/k279w3t7Qs1rlxVy+QZf5VNGfgcTCXbh5LsYMauMrW+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853388;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=w7VvacIUqXfrAo2n3FBw8nhTwbGWrv8DtuDkkLqAQ4M=;
	b=WRrwK3sv3T3uCJFqwo7NPFARLzRnoEWl/bv3dmXn8kJmKr6g20wI3NtGj1oOyPOa4h+j
	 FRZf/WsFBoPUEGz3sKgqVdJxApYrss039087uWKbmwr5mNOTtH4n2GxAePtjIgvYJJyxc
	 m2Xs9KgUYkYlpnb2L+j0yLHSQ9aZINU2sHoS8nrUg+ORXAgp2oyi9aRt/Ingi5Kt/Z80X
	 yPVn37OV2/tQWapyTZxcPOu99yZrohCEltN1elFAzgU9KpM67ez0uav9nMJz65L8TEmXc
	 xnj+3uoC778sPv01+WsGENCA6kYU5mWOMGdeT3VbBjrT8STEVYbrQKDRB66GfoANYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MC41CJWj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=suEHfhUn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E7E606A332
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 11:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E7E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MC41CJWj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=suEHfhUn
Date: Mon, 21 Dec 2026 12:43:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797853384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=w7VvacIUqXfrAo2n3FBw8nhTwbGWrv8DtuDkkLqAQ4M=;
	b=MC41CJWjn1bEg7nzf0aIl0MJtC3BXB4snq3yUU5gvQc0Kl+Eeh9ePFmnGj69KF37qMMUJj
	OLxdv9EglqeeKqeJkfIuTE1wjdIMeVMV6wrHM+JnALif87wYSkqH6og41yxryUC9xJRKfO
	UMVHv+2O5hW3dzdp95qoyEXjD6aMO2ywIaMKRkVdNQaSP5rhGorMbTzfQVZ3pWilW+r0TQ
	32ImAVU+g0nHBhj+igYY6Axhyt6KBEDjpdFUTR5XelNudAg8lWImbYi6MpETAX99uEicyE
	o3dbtuRXvhr2Jq2n0rXt8RbRS7ZZIpfOkSgVnjB24Np5Hs173u0ltxzcF9tcuA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797853384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=w7VvacIUqXfrAo2n3FBw8nhTwbGWrv8DtuDkkLqAQ4M=;
	b=suEHfhUnVSzNSP1e0691ypE+KEGOAb5a6wXzPgw9GfRKaTRK1WuKqK2MWBIb/U2PbPSjGi
	x+cGZ2osVLiPaoAg==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: bigeasy@linutronix.de, frederic@kernel.org, john.ogness@linutronix.de,
	clrkwllms@kernel.org, rostedt@goodmis.org
Cc: Zixin Wang <w1355457260@gmail.com>, corbet@lwn.net, wagi@monom.org,
	atomlin@atomlin.com, linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <aykQx6J7LONT-M67@lx-t490>
References: <20261201092418.804018-1-w1355457260@gmail.com>
 <axbrtasNDcyFrK6G@lx-t490>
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
In-Reply-To: <axbrtasNDcyFrK6G@lx-t490>

Hi,

On Mon, 07 Dec 2026, Ahmed S. Darwish wrote:
>
> On Tue, 01 Dec 2026, Zixin Wang wrote:
> > v7 -> v8:
> >   - Set CONFIG_RCU_NOCB_CPU to expectation enabled and severity low,
> >     as suggested by Ahmed S. Darwish.
> >   - Add a four-CPU PREEMPT_RT CPU isolation example, as suggested by
> >     Ahmed S. Darwish.
> >   - Drop the Reviewed-by carried over from v6, since the patch has
> >     changed since that review; please re-review.
> >
>
> Thanks a lot for incorporating all the feedback.
>
> Reviewed-by: Ahmed S. Darwish <darwi@linutronix.de>

For the people at "To:", will this be merged somewhere?

I have some patches I'd like to submit on top.

Thanks!
Ahmed
