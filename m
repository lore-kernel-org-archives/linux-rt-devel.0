Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428037;
	b=lgnZA3lKySnwp6DCM1b1RAcY3TmQUQpckxwLfSg10hWHACm17QvIxoiBE36/vPTQ4HdW
	 uDgJhtr6GfQmHWw8czuk+ZzN8l4SByCvFy+a4x3kEFdZk7807O/cOsPdZx3W2cxswaulf
	 /KE6KeP4rzlamltG2uN2xqLbo8LHx1OcZKKqzsLBfcUn/be1PDBzEIkjBWBv0IipE2wQW
	 APxlhSw8w+UlngBI3mwIAJkXguPf5iIJOsWucafVd2zV1Ws9By4EDG6iErs3iQINKzgiv
	 a3UsMA5odS6V/z3SgFZ5IXLXO9kETWSymJ6NbHP9ZnWzwtyWv1lTmDpdkkV7VuGyD2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428037;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JH/cBTKByKFoBlcjJe956eEFLJZNNxFWmJlen55plw4=;
	b=qPdF7jf1joR8z0jyJf4BXBEHN5O583d1WMBs6yaXJcvac1Lbls0Jti6Z/GXifcZEfP5H
	 UAnfpSsANBT8J/Ehxnr9DF1Ube7Ons0+AbiiVAT9sJA2ifY1K/R8s5tRWdxf7bguc8lPd
	 ixm4tYGJAWFoYhJhKfSwNX0iIyfWZPtkYajDcsQkZqtHdJMUXPVNGXm9Qb5FbJheqeXJL
	 UqOVFDzVIuu7qiT5vCv5D10cEc8aNkgZ3wu4U9t5VDfiUqQ+7693Z2Bzej22b/0LiJNvB
	 D/RCRfaGCAWZFGZ+K0cXDhm/1EkisCo1sIW3L4cQh04rsP+kD+IEg16bzVURXpZ2beg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giv0DUyk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UHrFEG+Q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F60C606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 13:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F60C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giv0DUyk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UHrFEG+Q
Date: Wed, 16 Dec 2026 14:33:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797428031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JH/cBTKByKFoBlcjJe956eEFLJZNNxFWmJlen55plw4=;
	b=giv0DUyk5I6If/HTRxrwLDOcgepq8CUEsrX2ZhS+R63N+jgK0hkNpk983kk7H2K2Y98oL7
	IXfjAiTVLtiIKRnq/obl9349csVWuROB2LzJY+e4ShViq5+cQAxgBTUt418QX7DP8KSxZ1
	IfigQZk/qraLRjuFLUN0fMm+xrSzYczNXtUSgm/b3W1zMwIctuJUYMqn8C743kOE8m5/gm
	6Z50jBKr8aBv6ZIhyqHwMs4YTgTOHNHUogly4tNU0yk77NZy+emPHX+YHe/Ky0Xx1CA872
	EzESPZfyAc3qlLpic0TgoGfDzt6Ha9DkVfQ+Ozx6WNNfM5YOnDswrG/ZTdimrw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797428031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JH/cBTKByKFoBlcjJe956eEFLJZNNxFWmJlen55plw4=;
	b=UHrFEG+QljXGjp5oqhEVxCB1g/MOMk3sUdtvTzoJrg2Zl6sfPQp7Ob2+wDvlrLNEG5VgdE
	bQRwLyMQw1N1BQAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michael Schanne <mschanne@kns.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Todd Leitzel <tleitzel@kns.com>
Subject: Re: [PATCH v4] Revert "uio: use threaded interrupts"
Message-ID: <20261216133349.kNtmYUYV@linutronix.de>
References: <20261125163554.aO63UBKf@linutronix.de>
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
In-Reply-To: <20261125163554.aO63UBKf@linutronix.de>

On 2026-11-25 17:35:55 [+0100], To linux-rt-devel@lists.linux.dev wrote:
> From: Michael Schanne <mschanne@kns.com>
> 
> This reverts commit f8a27dfa4b82d442af1c0645a5acc70cc97c67f6.
> 
> The patch claims to fix the issue with nested interrupts by using
> request_threaded_irq(). Should an IRQ be nested, then __setup_irq() will
> overwrite the primary handler, and the submitted uio_interrupt_handler()
> will not be called (only the threaded handler).
> On non-nested interrupts, both handlers are installed and work
> properly. In forced threaded environments, such as PREEMPT_RT, it
> results in two threads, adding additional overhead.
> 
> Therefore revert the change.
> 
> Fixes: f8a27dfa4b82d ("uio: use threaded interrupts")
> Signed-off-by: Michael Schanne <mschanne@kns.com>
> Acked-by: Chris Packham <chris.packham@alliedtelesis.co.nz>
> Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Greg, could you please apply this one?

Sebastian
