Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065976;
	b=4k1o855I9DXvVsaBupKF7+lcZpyMsfllAe8LmQr2DJdrcSgopHeMv+1GV7WERCWMNo1g
	 3K5xy/BIHzPCnug3zZQHKrkIHy2y5sscsQlQyYeOzRR8N36317u/mHorVxk40XMBiz59c
	 G1IUz/ca62cwI3/EfkQhkuJuc/8LpbTM7DMau6MWdQeokMYadEz5aJljl+WsxUuNzUSV7
	 4ky1SUBxGwfoGCB/EoX5h7ekZlVeBSWT+J2Y2C6jRoPY5Y8of/RWp/hvxPjkZ3GlkG7X8
	 MdRvcdmd9qeYd2ixH4xTxCJfY6a3rB/sds8YCS0/DCbSbOUIFhDnF5iFtdFCK2BZNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tpFsgyeiZdDMm6VMjI/+ZpFdFFPFsexDnx3mkXxAvbs=;
	b=ATkULS2Jl2gZUp1m7qyWr99cxNIUYwFxQke3bAnagWNJum7O6UVf2ta1JUjf277Bn1AS
	 r3og4WrnJ18xC6Afqhe8aYwYR+aWgKSoyLs1PflaWTNrYkq9rUQRX+mZm3czaBsgTIo9g
	 kguWczjjBTlynZQSIwXV1A3KCV2mcLEJnz3VHR7dOWrm1EI/mWI6WrfLS03z/ug8/eiYk
	 ZOgjdfS42ngBxRMYKY8rN+JZrnnFWLzkcNEzVnWSN9lDhMhHubYHeRRl8JbM5cgBLWItE
	 x3jHsR8UhwnOFl7Kc/X9CVDtHKbUXLgJIwCXG8x4jey7voDvplxpnuTMn/3eD1LJh7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eWihdWnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C16606A31D;
	Sat, 12 Dec 2026 08:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eWihdWnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D8A1F01562;
	Sat, 12 Dec 2026 08:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797065975;
	bh=tpFsgyeiZdDMm6VMjI/+ZpFdFFPFsexDnx3mkXxAvbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eWihdWnQzHHJ4nfu47Yk+jxU/QyZ3Nw3Px/0J2lD7ArPrfI7cHphH978XoOyT6e3T
	 2auG93cZuW8etA+jE17qL4tZZA8F9BZmWLhTTWbiGpzVyggwdld57LPey1QY+30RI+
	 r0nUGgywUP1FmakhBc5ZyRg/E2S+7/KMfvkKYoGc=
Date: Sat, 12 Dec 2026 09:59:33 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	linux-kernel@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH 0/3] Hi6421v600: Make IRQ chip access RT safe
Message-ID: <2026121222-handiness-petty-9989@gregkh>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>

On Sat, Dec 12, 2026 at 04:51:15PM +0800, ShanShanZhang wrote:
> The Hi6421v600 PMIC IRQ chip callbacks run with the genirq interrupt
> descriptor raw spinlock held.  A static-analysis report identified the
> driver's private spinlock in that context, but source inspection shows
> that the private lock is only the outermost problem: the parent regmap
> and the Hisilicon SPMI controller also use sleeping spinlock_t locks on
> PREEMPT_RT.
> 
> Convert the SPMI controller transfer lock to a raw spinlock, select a
> raw lock for the PMIC's fast-io regmap, and replace the redundant
> private driver lock in the IRQ chip with regmap_update_bits().  The
> patches are ordered so the bus becomes atomic-safe before the regmap,
> and the regmap becomes atomic-safe before the child IRQ chip relies on
> it.
> 
> Base commit: c283b6cbdd9c ("Merge tag 'char-misc-7.4-rc7' of
> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc")
> 
> ShanShanZhang (3):
>   spmi: hisi-spmi-controller: Use raw spinlock
>   mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
>   misc: hi6421v600-irq: Use regmap update bits
> 
>  drivers/mfd/hi6421-spmi-pmic.c      |  3 ++-
>  drivers/misc/hi6421v600-irq.c       | 32 ++++-------------------------
>  drivers/spmi/hisi-spmi-controller.c | 12 +++++------
>  3 files changed, 12 insertions(+), 35 deletions(-)
> 
> -- 
> 2.43.0

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
