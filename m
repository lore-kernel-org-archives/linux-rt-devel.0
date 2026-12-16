Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428653;
	b=JqNPAkyjymw5Q6nOF0PnO09RiqqeOBMzKrvn2obLDUvvT64lpA8g4wy/gWLS3u7Cxknf
	 EaZCvq6IMDc/PFQ30HuTdEQ7xtCCtQS9Ui4/8SRJ1aM2ObfypliANFx8Y8d6dTdbHh1GF
	 e9dV+IRxaqT+vewKhh3lz0coY2Zi0sKeKbA3FbwgsX7JSHfitxaFkwkUsGSCB4Bvibe3T
	 Ih+xN/z9RVKNAVlY++OZAnTciQiMkPMTVP+3XMgIi6Q7qP3vvA9XeryVIA3SNI9n76u9h
	 6RtmQxzC6YRxkJfzgEHRG0dec1Tv4UlH06oyzqbhdTLsgWCV5OGmEFVwKBUzKbTzZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SEfv8dOHOsNVp9fQeqCoDZ83pqBfY2LZWi7Gs06A5dc=;
	b=W+dwhQ54So9ce8HFGiAWXYe2ySzI5YPE7sxqn5aSkm9LiBeT5CnHE9/R9UsLab6qh5dd
	 T6TGlLdUw8JsOQKitlKxe0pLEvPbkUAHSCzXBYS0d9DFrN0BsxbHj3CSCmOaXkbyRBt5z
	 55cHEdpsI9xq6v6vQOYhoH+SUzzaoi7YHpOzoTzVZ7cyV384CGL5KCh6xFrZKuYfZSqCP
	 gEakoErRS8cqrDcgTp6yhPRyQJ/cVbggB3pCtfJ3jcqDbvTgPCpR+fW7N9fLOeMpAahF2
	 0CbBpuPSPbJ6X60kXMocVZkHUlYt1KjAk3FBcu6nZPDBWhhwbWYVk9MepKhZidD7HiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0aAKVxZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858B7606A31D;
	Wed, 16 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0aAKVxZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2F81F00936;
	Wed, 16 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797428653;
	bh=SEfv8dOHOsNVp9fQeqCoDZ83pqBfY2LZWi7Gs06A5dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=0aAKVxZw8IdR6IjocLwgv75Um03vNYpj2ndm5fTJZOBsQ9gJSKwPNgyzC4hCNxPnc
	 P0OcYltYv8Ot2qEnWtIkdx5qvpLlNbn6aJn2jWOk4P3aPqM/DOsDV4ZKjw0TQfuDNI
	 2wqWmkY5lroTHg/A4IXRXqrYcNENQ7y+SqGfQnko=
Date: Wed, 16 Dec 2026 14:38:58 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	Michael Schanne <mschanne@kns.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Todd Leitzel <tleitzel@kns.com>
Subject: Re: [PATCH v4] Revert "uio: use threaded interrupts"
Message-ID: <2026121653-cried-state-b87b@gregkh>
References: <20261125163554.aO63UBKf@linutronix.de>
 <20261216133349.kNtmYUYV@linutronix.de>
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
In-Reply-To: <20261216133349.kNtmYUYV@linutronix.de>

On Wed, Dec 16, 2026 at 02:33:49PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-11-25 17:35:55 [+0100], To linux-rt-devel@lists.linux.dev wrote:
> > From: Michael Schanne <mschanne@kns.com>
> > 
> > This reverts commit f8a27dfa4b82d442af1c0645a5acc70cc97c67f6.
> > 
> > The patch claims to fix the issue with nested interrupts by using
> > request_threaded_irq(). Should an IRQ be nested, then __setup_irq() will
> > overwrite the primary handler, and the submitted uio_interrupt_handler()
> > will not be called (only the threaded handler).
> > On non-nested interrupts, both handlers are installed and work
> > properly. In forced threaded environments, such as PREEMPT_RT, it
> > results in two threads, adding additional overhead.
> > 
> > Therefore revert the change.
> > 
> > Fixes: f8a27dfa4b82d ("uio: use threaded interrupts")
> > Signed-off-by: Michael Schanne <mschanne@kns.com>
> > Acked-by: Chris Packham <chris.packham@alliedtelesis.co.nz>
> > Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> > Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> 
> Greg, could you please apply this one?

Sure, will do.
