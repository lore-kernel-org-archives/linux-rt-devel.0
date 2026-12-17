Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516619;
	b=ngNAHs4uUnwCyW0g082S7MKEnN0jFYHt04XPa8plOzO6Hv2BLuMzJpYsbXdkeRhpEiCE
	 /ySoXYkMf2P276SnEZFsk2qglaiVe8Gal1bms2cFLWOo69dE1DD94NsZX79PH2I4PtLWp
	 jUOZBAjEFLn4R10tRKqg5tv6tD6NC90/zfOQnJ7hUwS8bo0jJdlnbTSblpFGSuVwQxbRv
	 pXeSfwy7kYDM64rQQMMAsFhfUS39rhmbvQCFvm6ptr8L1XZyndvYXvsvZOGHlC+1F2Lfs
	 61OVprjLw7hqRufLWcDiz6v2IGq20TK5/q2SZZU/qp2ezdxWnSZDNoA5ihkfadfYm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516619;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FO7K/St2xfPden3HYulJspCETaqnWX2AniRZeTbyV34=;
	b=oDmLtai6pmjVE5C5I6tuc495G+/HZ2B25sy+wtoAVWiGxeYmwW6mZ/TamT9R3l2jYeFf
	 a8IfAXn3IdKGEKYGXAW286wooyn8qIOKoCfdCRf96E3z8M09JvkVOsnYnKDLM6MvzxMZg
	 k6FtS9QCtBQazmri+HN6wFfTNh6uq31+sqZPQNwDYTA8lE0eDuZDaVYtd5hhBLrQCn3+K
	 nWJgikHmw2z1+NN1gRTJS7G3YtU/NyaQGPUtqbCAufYtUVoBy2tby35Q4iDnfaI95smdF
	 Vd1K9GRY0vH5DeIL4XQQfd10MvpAXYgEC1zhpULDbuU/zrKkj2Ig76T/sbkz/biNvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="1Oe5V/Yd";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=decv7jgO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B4A606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 14:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1Oe5V/Yd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=decv7jgO
Date: Thu, 17 Dec 2026 15:10:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797516616;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FO7K/St2xfPden3HYulJspCETaqnWX2AniRZeTbyV34=;
	b=1Oe5V/YdHTwx7nKN+GId+3SpWdIyoW+oJHM6Dj3qaESbM6Ap1x2uUW6gU92dYl38qi4lq6
	1sRlWn3/uh1sAc9al9HiEtoaFuq2BM+dOBWtz+QaiWgEbNu4v7QU87w2fU/jy4sNQRSBOZ
	PDJshjZfiiuYKFy0b6RT5k8A0Dw8vijuyoKLI3Mhy/GGdUYJCXKzweaWiaZ16ksZFEnBJf
	JItHtuBffgcwE/e2x3HI6nBbPpq5CfgSQkW7ValoB6O8ZV6tGOvyhsDJHfHlFDgtFAxdky
	xgwzauhFPhgkeRtgkLzFowRpqJ5rDrGY2H+2KKS4VNjXU74YuA+a2TvNJ16RRQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797516616;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FO7K/St2xfPden3HYulJspCETaqnWX2AniRZeTbyV34=;
	b=decv7jgOtj/PlyjFTZ74VBj2Z5l/fhZcK/HkvomvVQvYxxfryJuLBjcmNQG89KKG023g7n
	HlTztklftP7PI8Bg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Lukas Beckmann <lbckmnn@mailbox.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <20261217141014.yUYAtdbC@linutronix.de>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261213184619.GA2106@sol>

On 2026-12-13 10:46:19 [-0800], Eric Biggers wrote:
> Thanks.  It's annoying that x86 kernel-mode FPU is non-preemptible
> (compared to arm64 where it's preemptible), even on PREEMPT_RT.  And of
> course the vast majority of users of hashing in the kernel don't pass
> lengths that run into this.  But sure, I guess we do need to limit
> these, due to the use cases you mentioned.  It's been done for some of
> the algorithms already, but others including SHA-* have never had it.

This could be made preemptible but it has not been because there was no
need so far. What we have is "just" to delay the restore until the
return to userland.

> Do you think 4 KiB is the right number (3.1 =CE=BCs at 1235 MB/s SHA-256,=
 or
> 11.0 =CE=BCs at 370 MB/s SHA-256)?  Some of the existing code uses 4 KiB,=
 but
> I think it was fairly arbitrary, and it doesn't really account for how
> fast these algorithms actually are when acceleration is available.

4KiB is usually chosen because the crypto code does also scatter/ gather
page walk which bounded by page size. During the page walk we need to be
able to sleep (on PREEMPT_RT) so we ended up dropping the FPU between
each page.

> - Eric

Sebastian
