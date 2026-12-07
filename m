Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643896;
	b=G5xB6gEppEP7SUMUyQbvK3mXSN1pYMbeXgg/B4BLVgeiWnNDi28JyRYs/p3PgjU2jim/
	 Vo8IDMtzb2Tj27Rw1zymNDfeSsKkyKEBkerUZcV3qj1K9B1fulQRfIw977VVwPF1CBNwc
	 qEOHhS3tJpktx23PKPlscZHg53sRsCl2fmEtJFn9hi/Wn4G/1Ozol5MhruBnn72+DDVFu
	 ZYONgb+LrNjoZpO41jFPY4S3Ok+7TrcXG7jyRMHOhxz3ZzFXiMH76HWH8O1jI6JN3tZfz
	 EHwOwEV8rLJQbumT+9L6M74hQBHbH/ZHpejfpnmkuL7n4tJwiUc/J5/4mAI9A2ogbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643896;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hgOWPD1F4S6ar7VoA2f9ybPUzkoH9PB3oCgjHjAEFqM=;
	b=41yAKYOVlJzFyW/jZqP7jLpgI6NvjOw4GysToPJ0O8xeWWVxBusBsZ55paIBHTot74o3
	 6w2Pw77g6ypliuAPbWtOh/Kz5ahqNMLZPe5OROByd2pgnYSLIj4/rDrJbORC7CSZE8PHT
	 69ZXTqrNy8/XQbDH7l1K/5U7QwhjRch6mJRxg+DD0tRhr5k50lLSo83PjmKqobwJcAMmZ
	 Zge8wHwNwtHyE7m2WjFcPhqlpH3x/LVr1xf2oH+oE8zAHIbivzMySJDpI0ElF4GUZCWrd
	 6DkSCCls9ezp7bKwsKdXOcFaPQ9kFBifSAgx0JEkDhg9VURqw6mk0HPRPvc+P/b6Jew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1m0chtvg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bo7bDowy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDC3606A31F
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 11:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1m0chtvg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bo7bDowy
Date: Mon, 7 Dec 2026 12:44:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796643893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hgOWPD1F4S6ar7VoA2f9ybPUzkoH9PB3oCgjHjAEFqM=;
	b=1m0chtvgCM0cFrKApxgkoUn09/pqV3rVIm9QHsDl9Vwgw/QI60AuooluBRUfOH4tGPySYR
	aERheRQtLkGwEIgpWga1ILTkHj9BR6A892scqRoRn4pzwHuwNbFsVcQOUs9lo2kroLj9Td
	FftTsKuGyEmz71jIUZICw82xCvk7T0PFhjwlQ/RL9zbVMeZjYEhMmzPiPIViA+QbcqhY5A
	hg18Dei4j1SMFR8scshGXERZ3m+FaLmGxHDnevKMeVqTZaiDWdAgwd/LLWwKIGoBz/LKu8
	UFgHUJtTKDWTbyV/cN0pDT0P5Cg182g1HG2F7oFpHM+RtiWIdR3imyRNI0QJMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796643893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hgOWPD1F4S6ar7VoA2f9ybPUzkoH9PB3oCgjHjAEFqM=;
	b=bo7bDowy7zIZWgBD4F9UgNfkC0L/tdawutPTbH38io50wpLsAHCf7w7pA348JYzVE8jE4l
	S4BvvBzcFdxL5EBQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com,
	gregkh@linuxfoundation.org, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <20261207114451.qL-sLis6@linutronix.de>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>

On 2026-12-05 18:22:47 [-0500], Xinsheng Zhu wrote:
> req_done() explicitly disables local interrupts around
> usb_gadget_giveback_request(). The completion callback may acquire
> spinlocks, which become sleeping locks on PREEMPT_RT and cannot be
> acquired with interrupts disabled.
> 
> Use spin_unlock() and spin_lock() around the giveback, following
> the locking pattern introduced in commit 8d63c83d8eb9
> ("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
> and commit 09bf21bf5249 ("usbip: Fix locking bug in RT-enabled kernels").
> This keeps interrupts disabled during the giveback on non-RT kernels
> without explicitly disabling them on PREEMPT_RT.
> 
> Require ep->lock to be held when calling req_done(),
> ep_end_in_req() and ep_end_out_req(). Acquire the lock in the
> previously unlocked EP0 completion paths to protect both request
> removal and endpoint statistics updates.
> 
> pxa_ep_dequeue() drops ep->lock after finding the request but
> before removing it from the queue. A concurrent completion may
> retire and free the request in this window. Keep ep->lock held
> across the request lookup and removal.
> 
> Remove the now unnecessary pflags parameter from the completion
> helpers, update their kernel-doc and add lockdep_assert_held()
> to req_done() to check its locking contract.

Looks reasonable. Was this tested on real hardware?

> Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
