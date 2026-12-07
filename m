Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646127;
	b=bSS1UnawL7tJv5qQqMMnqGRhCxTsO30KQJJGyYhUJNj0OAweLSEVoEHmSEn70GPHSFD2
	 +yYIT5MyOPbKrZY4Yx5pMs9Z+0LWcT9phLtY4L5KJKR6/BNOpPJR7mfyedvoFxeQpDaVb
	 O0QE4Xy3mJN5SpkWCdZRhxgkfwCCYSsthztX7jdglCrJX6JjK10GgV+FRUpsLOmJeI+EV
	 RvROulOy7ovumwFnUkbOkUttCJh+b4vEuKy69XKFJKug7N8zCt4t51opxjMwIpmua8VlB
	 J2FzSs6tRvrUaAjSbxY/h0IZIioVvXvmSjDwSAAy3ZI0DCxPt3vVN6fUIikQXUPiI9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646127;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vfrd/InV3xkZfv7rDPCGUKYrHXTy/4M3foo/RQr4qeQ=;
	b=41kIM5C2qOtuAGP8Vb04tzyoX3wyc10qRSJjUvg9f+j4ZBGmGPGIiWts2IcF7sKRoleE
	 /sTOCKrt8VHMgAsFLYS9vwxWgOIPBbaaJ0xl1CyrlUBoRg6nlhFcjvadkm/3TrkOfapWj
	 3EQ6qTfVJsbHHTtFWCdLqpw8+TUr7loyjqwYc9T2WzDtibyb+bZPWPBLC7nf3qYSX/NiB
	 yUESPEk0CP1ckTcjEPc/wT3/tzKeUoUwwBgPa6wnak+onkl0ZsN5MB/NMA+VFn/8ir35E
	 PUtycEZBigt+VcnYFXcELV8JEz+tWr49UNwfFVWC+rgpSiGSUZUPe8IT1yZeEdIxOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ySUjqOC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3EF606A332;
	Mon,  7 Dec 2026 12:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ySUjqOC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6861F00A12;
	Mon,  7 Dec 2026 12:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646126;
	bh=vfrd/InV3xkZfv7rDPCGUKYrHXTy/4M3foo/RQr4qeQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ySUjqOC7wf+PZRZVbwGGWO/Se6m+1WRA9P1wacEItrOpifxXjjS8rgU6rAPUvwCdS
	 FJI/nhgxolGHCH0/UbPl8Df6TPlvKtTzRgg7D124hzEmjHkGLesuDOPdlf9hKRLvu9
	 E0H0dERPRI9ra9n4ju+dJcP5FVEzrnExG4hmReF4=
Date: Mon, 7 Dec 2026 21:22:04 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <2026120724-appliance-resident-91e6@gregkh>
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
> 
> Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

What about this patch:
	https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com

?
