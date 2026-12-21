Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866206;
	b=kI4oA5lq0+e7g6Mml9wJNVi0RzMw1zM/hH8dMGN9sui6FkdsoQuzr7BAUd5rEG8C0zuF
	 ZMyhBmgUHg2zZ6g4wI5HxSfIc+rS5BTMM08S+qvKiaRj1F+KUFdh40zL+48dQcQYIuL9e
	 n0Xx8ujmglAMPbcSpf1dJM1ByrchPh80HKUkB+Xacyw/wahTpN4+eDI8Ox0tCUlqrJaVE
	 7m9url5Qd7PaCdoNOH8NmoB1LG6dSwfBu11kcGOm6/jFm7rmt4BlsPkHqSqd9Tq4VkGBz
	 3B9qE8FJLkSrzsCjf0nUdPyTuikXqNB10i+l5SXbrPyNovF4LX4DazdAU4qYsD8TNhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866206;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BFB49OY6CtSZ03s90E4VUP7uLt9FINTlDwhYlPKDyDQ=;
	b=PXUXMA9OkTH7288znOWDau49PF33os0hhpVpEBiysuEFwZkAQnwtEQAOS9QiQ3tcEfBZ
	 JGbKosrVGetJXumcJ0Xi4uxMLGvAt1+b3jNfzPkug0KuVx455XGzKmNjDvVGnM7TCmwdP
	 UxPrERiXV13+e7Igbz3BXI0KZzGHh1yJUP5O8pBtbR7zwpk5NMb9j85p+gERok4dYFrX9
	 Oc5oM0SY2AZPqq+c/ATFKuEJvgPhiQhiMKZJxoOMNKlDu6A4j2jK5sdEPbqZRYXrpUw6j
	 0jbrvV6k8c0qSQhaa7ndPuV8jw04/VFh79eZUrOnJt0dLujpWq63bJ0tBORb2s5ip5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cfgA9N38;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aLqoLxYK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD26606A334
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 15:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cfgA9N38;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aLqoLxYK
Date: Mon, 21 Dec 2026 16:16:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797866202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BFB49OY6CtSZ03s90E4VUP7uLt9FINTlDwhYlPKDyDQ=;
	b=cfgA9N38aNE1Y8JQN6thkloRIcmuNtMMO+Z8WskvO2/Vt8NcG3QfNarJTSNmcb4OaSxC6N
	YzXqYMK6yvAVpJUgTnRH/DNiIy1HsmvnlD0vc5Yu7d9JF6gnuPp1CxCuenYvK/mNOS2ZuZ
	Tb7OXS8KK7pbQol4KQTIiAPDLastW+bdxsU7eJQNRWEplBtEhoGDNVSfXpS0O8j2ARZiU9
	TI2eOQTT5pvttu2KJTOuPrOe0zr18kHDIDA6ARqiX96IoLpfIlqed9NE04ZhaUmX7lAjhk
	BdgxYWB06L0oaIqOe+3+z9ktJ0TrKXRfH66bcsXZ+FlMqXXXmOuiIWbnIchbjg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797866202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BFB49OY6CtSZ03s90E4VUP7uLt9FINTlDwhYlPKDyDQ=;
	b=aLqoLxYK4sddU7fAF2ZQNPXww3YDZN7VMSF1E7kVYw2KwqtiehnpdegFnnc764S+qOXXVq
	ZkW+Q1KWEK6B8qAA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Message-ID: <20261221151639.QEVh267w@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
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
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>

On 2026-12-21 14:03:46 [+0100], Th=C3=A9o Lebrun wrote:
> MIPS meets all requirements in
> Documentation/core-api/real-time/architecture-porting.rst:
>=20
>  - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
>    hard irq context.
>  - Kernel preemption.
>  - POSIX CPU timers expire in task context.
>  - Soft interrupts do not run on a separate stack.
>  - No FPU or MSA use by the kernel itself.
>  - Exception handlers enable irqs before sending signals.
>  - Locks taken in hard irq context are raw spinlocks.
>=20
> Allow to enable PREEMPT_RT, except with MACH_DECSTATION and PCI_LANTIQ.
> They take a spinlock_t shared with other drivers with irqs disabled:
> rtc_lock in the DS1287 clockevent callbacks, ebu_lock in the Lantiq PCI
> configuration space accessors.
>=20
> Lazy preemption is not supported yet, as MIPS does not use the generic
> entry code.

I've been over the series, this looks fine.

> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Sebastian
