Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646041;
	b=cDhP6G7K0pFuT8qPTH2JeUTeTFifLDSdT2mGfO0HhflwO+3avqTzX0PEB1Jy3zgisAPK
	 nMKDWuXF2/b85kU4FQs1EObY2q8yO9x+9pe5T1aWTD/KCZuU9CKTwKHPqxeVQalpSog39
	 VM4o1v+nhI6ZGAEvHr5ibgreOhMaElO7UUzWnjMeGswUXSJrcR2YK96xXA6Gjk7ubna7x
	 1Ub/7mVm3q7/Jb6RNry+3MSvJRiF2afbDyOu24qYyVEyYvJV/SyaSuaGqGv2Ihx6FLXS3
	 J+N6DXwqz8ROc+JixoMgyRpaw1hSs0iBRrSYeQWUdjxcQDuonspeiAPnj/yo17qDqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646041;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4tf5w6UvxqWRi9hYWx74MoaegL684FFlKWBlM22vnnY=;
	b=augXJpZ/CNysatLuVwi9Jnk4tzgd5JXH89dlxJ6czQEgXRkCIV+L4+koH9w/9U3e6cI7
	 nDnKC8hBveFukM5Ol+dSO96ZcOFBflSA2UBNUpSPG+ebt9ogjQrkceYb2tP8RndrrpbCN
	 uZL5PLxbwOn6P6Z14mwPLyeTquIyksF3MtsJRJ/y4Q2QOsyfPpWug9ZV8XT/lzqntb0u0
	 ib4XlCw/i8qXCV2XyYt2fY9RE2io4z4ml21LN0wWHJSccawuUv6WZnS75MjVZ7SGDx3Wo
	 SJ3O8Rh5z9TqRb46qfSGndRHKxlLbqG8RSpODMxQLTeN3FVJv0JfMWE4pjFUWj7ia3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MCoB2+wS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C9C606A31D;
	Mon,  7 Dec 2026 12:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MCoB2+wS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6F71F00936;
	Mon,  7 Dec 2026 12:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646041;
	bh=4tf5w6UvxqWRi9hYWx74MoaegL684FFlKWBlM22vnnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MCoB2+wSva79ngrPC4QIwfRRIDYtuP21T9d7tAn9t28NOGJty8qZ8OBS65Oy2LaOS
	 wmnxUNakhI98iY7bHGH8VbxC5F3BmSnhmmlJPsNKHKF3X8k50APfQMyF2hk3r7fOuU
	 OWyoaFl94320h5c3/iI8kquVqd8NBMEfqO0HsIDE=
Date: Mon, 7 Dec 2026 21:20:39 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <2026120724-unworldly-frugally-36c1@gregkh>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>

On Sat, Dec 05, 2026 at 06:22:47PM -0500, Xinsheng Zhu wrote:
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

How was this tested, on real hardware?

> Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> ---
> Changes in v4:
> - Require ep->lock to be held on entry to req_done(),
>   ep_end_in_req() and ep_end_out_req().
> - Move lock acquisition to the previously unlocked EP0 completion
>   paths to also protect endpoint statistics updates.
> - Remove the locked parameter from the completion helpers.
> - Add lockdep_assert_held() to req_done().
> - Update the corresponding kernel-doc and call sites.
> 
> v3: https://lore.kernel.org/r/20261205214738.93588-1-xinsheng.zhu.ny@gmail.com
> 
>  drivers/usb/gadget/udc/pxa27x_udc.c | 84 ++++++++++++++---------------
>  1 file changed, 42 insertions(+), 42 deletions(-)
> 
> diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
> index 9fd079cb65c6..32285d66393e 100644
> --- a/drivers/usb/gadget/udc/pxa27x_udc.c
> +++ b/drivers/usb/gadget/udc/pxa27x_udc.c
> @@ -650,16 +650,15 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
>   * @ep: pxa physical endpoint
>   * @req: pxa request
>   * @status: usb request status sent to gadget API
> - * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
>   *
> - * Context: ep->lock held if flags not NULL, else ep->lock released
> + * Context: ep->lock held with spin_lock_irqsave().
>   *
> - * Retire a pxa27x usb request. Endpoint must be locked.
> + * Retire a pxa27x usb request. Temporarily release the endpoint
> + * lock around the completion callback and return with it held.
>   */
> -static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
> -	unsigned long *pflags)
> +static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)

No __must_hold()?

>  {
> -	unsigned long	flags;
> +	lockdep_assert_held(&ep->lock);

Why?  Shouldn't __must_hold() catch this?

>  
>  	ep_del_request(ep, req);
>  	if (likely(req->req.status == -EINPROGRESS))
> @@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
>  			&req->req, status,
>  			req->req.actual, req->req.length);
>  
> -	if (pflags)
> -		spin_unlock_irqrestore(&ep->lock, *pflags);
> -	local_irq_save(flags);
> +	spin_unlock(&ep->lock);

So you have a function that releases and then grabs the lock?  That's an
anti-pattern, I'm amazed that a LLM generated that :(

And no irq issues?

>  	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
> -	local_irq_restore(flags);
> -	if (pflags)
> -		spin_lock_irqsave(&ep->lock, *pflags);
> +	spin_lock(&ep->lock);
>  }
>  
>  /**
>   * ep_end_out_req - Ends endpoint OUT request
>   * @ep: physical endpoint
>   * @req: pxa request
> - * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
>   *
> - * Context: ep->lock held or released (see req_done())
> + * Context: ep->lock held with spin_lock_irqsave().

Again, __must_hold().  Seems LLMs don't know about that either :(

thanks,

greg k-h
