Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280950;
	b=24Mxuc8uM4DNuonk3xCcpfzL1mBt5B+qMscGtZlWF/DjeAv8Wkx4l+Qk2SZ2aaL5wH8/
	 AJQJHk43uHSP2XTjzJX/fxS/ejWJItn6pLpWkfCVmHpcwR90ZNHzO+bocdh1hry1bNvMd
	 qS3hyt9Eykxiq6eXJKp3SjplWL4sYfD58H4dTbqgRNtjCb7+6SG1GHGbf2bhFdHQEzScJ
	 blbKAT7EUG3eUZSA3TAOmEctYlg+YuUroTbCc89gEGyt5Xn9zsIHcx7j0exMrle2b+J+w
	 z762YGjnwkJG+c6RKQWUnFGiq2qSkV2XWiql0eFgJYuyRTWmJ6BhzGxdtKb08Wpmzxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280950;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Yyd7EZUHmH6cHhOG/cnir0kmNHBnxYBUQkR9GmxzGOA=;
	b=L4mRcRFVZbQ0y1Yi294A5gd/6KVrdkvRYs2ozN0cPFgvXah53C4yhZYOx5xQCty8ksY/
	 9Ybg+7kHwiSN0Aw+AlTzxeid5+2s1ADGxBT8CQ1S7T2pmIlLwfqSElhsW5kIWA8KyGSU8
	 UkBw0aesQW9xsubDwslyjmAPtffFXBGKI7dW0BPxQ/QBmsWqp1BShHT1vMz0o60TCIObU
	 5IjzaNBXawkTawzXZ8GEl4dzqjZy6GrfJCDBBzkME/lhJ8TPTgbQ1ye18YMTPjaFGKjtc
	 WXOsXRP/VNI+0NpKeNwc2b4tSLRtUHI8vC2qzYwq/9dH/8Pz2beh3vTSgPUB7LEaYEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pLFNmnte;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sXef1Lug;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801A2606A32D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 20:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pLFNmnte;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sXef1Lug
Date: Mon, 14 Dec 2026 21:42:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797280947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yyd7EZUHmH6cHhOG/cnir0kmNHBnxYBUQkR9GmxzGOA=;
	b=pLFNmnteCW/DQpv9vvD/R7gM5U+ugxcVcs7vSax8LLLy9nONa7NeORnA7hquUEkxhxZDF7
	nd2kdXKP3a/ajwgoGvfUSh9irTUehv297734mwRfXfa8E6pnhDLkN+5MDrjcuIZfBrGXC+
	3A3N/u7xuM2LdxxTAedCUsY1m2QYhU53m3YxDgEtkQsQurUpXZNCIHlGBSo1w6w5APkDis
	mlbq34TSVw9HE4xnHxczk3Qd8hpLqk6tNosjCx0cqjkdcz228QptBcNbANNKqy6RK+hgCG
	RqQlGSYhrcyReCn3QJVtU6abwqE5sMstfjaO/hIcq7wuiGNf3VB4sg4UjrA/Mg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797280947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yyd7EZUHmH6cHhOG/cnir0kmNHBnxYBUQkR9GmxzGOA=;
	b=sXef1Lugm5xX1UPbOx9t6c6VdhkXfIjE+FX7UJUl1S7x4qylC4b0DyASLxhuA7obOm7FhR
	q4pFiWgM9tEX01Ag==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>, Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 10/11] kconfig: Introduce auditconfig target
Message-ID: <ayBUsSVrw2_sr34f@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-11-darwi@linutronix.de>
 <20261207-glaring-apricot-spider-d2bbc5@l-nschier-aarch64>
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
In-Reply-To: <20261207-glaring-apricot-spider-d2bbc5@l-nschier-aarch64>

On Mon, 07 Dec 2026, Nicolas Schier wrote:
>
> Personally, I still don't like turning kconfig-audit into a make target.
>

Yeah, that's why I moved the build target patches to the very end ;)

> But if it shall come: Wouldn't it be possible to have a seperate
> make-entry into kconfig-audit, that handles these cases from the python
> code itself?

The Python tool already handles all errors through Python's argparse.

The extra Makefile error handling was there to make build target errors
more oriented to the make invocation, instead of to the Python tool itself.

Nonetheless, in v3, I'll just let the Makefile code be:

  auditconfig := $(PYTHON3) -B $(srctree)/tools/kconfig-audit/audit.py
  auditconfig_overlay = $(addprefix -o ,$(OVERLAY))

  PHONY += auditconfig
  auditconfig:
   	$(Q)$(auditconfig) check -c $(KCONFIG_CONFIG) -p $(POLICY) $(auditconfig_overlay)

This will hopefully make this patch much more pallatable.

Thanks!
Ahmed
