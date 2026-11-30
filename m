Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052234;
	b=FRubLNVG56+nH/p0Y5rnTjMwMl9VIzuMT1Jtbf5CwPWfHdVWxymMiu67cpI7e5idEed6
	 xQKSB2BXC5jc7WhVp7FyfluCy0suLpIVqfldv/6XA4ziDxffh+SXtSdJZ+IaLLKgpPqXm
	 g83ZptPzcLaONmqHVKTwsh3JiOEo5bH5YRRaFcYCPOo4tf+smVR3IN35Ws8gx5fzyBkzh
	 C5mUJ/nSx+CXMTlBYtAyEpO2DF0JBvsGMjp9QKadoYRzrF04+HAZtW9/jUSKKNuRmh9co
	 q7ng8JkfnMDZrcCzesiPgbAw3sdJjnPnubWiSLViibNHPX2KY4oeuVFwiKwUZh4AMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052234;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=B1qBNyw/FlKm7o7oAYTCu0sssFQ3N/EbRH9X9FwAUuc=;
	b=gSFq2gvpxB9FhvBqq0/5EK70hBOyCFQ4BMarbCzPI5ViAVSCzEc3zrlXwgFOb/tw/dvq
	 xRGc3x2dt35fOZpCfmKTS/IIoryWEc/zzGTK7yMlyYEKW0/XJKslAKBah1BoFefZGofgL
	 yXW3Jp63Mkx6QRWu1jyPYZTPjn0WqHMEhw3HVRgjFRqtpuH4B9ANqByc9Tx5mOyAi3bnl
	 6Kq02PRgO6S7aTnOGL9aUqpl9dGjYcJfp+SdxNowcftP5jmWmNDLOhEcN1sAdvh2Blg37
	 pUW2djaNfpUxK7XOUlzrPP5nyWlUi4m//4X3Q5ANfORstVNuMxlIAMwAuvSWpldvYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0tvWkfiu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cSYVDreS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D53A606A320
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 15:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D53A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0tvWkfiu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cSYVDreS
Date: Mon, 30 Nov 2026 16:23:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796052232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B1qBNyw/FlKm7o7oAYTCu0sssFQ3N/EbRH9X9FwAUuc=;
	b=0tvWkfiulDXE6T8fN8A4NFIjTNPS1ZMaUy4QB8P7lze6tjjaosdb5JlrK9pZpDV9HMBFsg
	RIhlXe+euSJ5hH3/OV4dnQHOpjCobhNKtj+bn8e1EEP7KnWh5ygTb/4GSY3o0oBfaeV+Ct
	eo0EzqaHIm1zye7U+4tr6EqxKvH9flCdKqGBG6/DhT6fcEfolywrZ4dV5zxCwZffQzLDiF
	aT/wn++J4PRaQG5ca5CZ8XkDelxJbNrOaYIGdT/XDsfawzdHXtf1kcohKWedcFMJPllEte
	NL4OlFJnTjpJc+W9byRsF53wyPQVQeqj5iXXrlPU8Phmbqr+/lz+Hzx1m3J+eQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796052232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B1qBNyw/FlKm7o7oAYTCu0sssFQ3N/EbRH9X9FwAUuc=;
	b=cSYVDreSpmF5/kpu5trlMxT6Q1HqmPuQMynHMTAJ/sRv2bCP8fr1bH+52szIvnLb8hDLQC
	1HgYGmUZ1S+f1LBw==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: Zixin Wang <w1355457260@gmail.com>
Cc: linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de, frederic@kernel.org,
	john.ogness@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, corbet@lwn.net, wagi@monom.org,
	atomlin@atomlin.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] Documentation: real-time: Add runtime tuning guide
Message-ID: <aw2VBdwgmYWvwnN5@lx-t490>
References: <20261126114102.615558-1-w1355457260@gmail.com>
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
In-Reply-To: <20261126114102.615558-1-w1355457260@gmail.com>

Hi Zixin,

On Thu, 26 Nov 2026, Zixin Wang wrote:
> +
> +CPU isolation
> +=============
> +
> +CPU isolation and the parameters that control it, including
> +``isolcpus=``, ``nohz_full=``, and ``irqaffinity=``, are documented in
> +Documentation/admin-guide/cpu-isolation.rst.  That guide covers the
> +housekeeping model, managed interrupts, and the limitations of CPU
> +isolation; use it together with the build-time options in
> +Documentation/core-api/real-time/kernel-configuration.rst.
> +

It's nice that we're linking to the official docs.  I would also advise
adding a small real-world example related to PREEMPT_RT.

That is, mention that on a system with 4 CPU cores, a common PREEMPT_RT
setup would be to set CPU #0 as the housekeeping CPU, and CPUs 1-3 as the
"isolated" CPUs intended for real-time tasks.  Then the kernel parameters
for such a system would be something like:

    isolcpus=1-3 rcu_nocbs=1-3 irqaffinity=0

Users who are new to all this can then get a feeling of what to do, and
consult cpu-isolation.rst in a more targeted way.

Thanks!
Ahmed
