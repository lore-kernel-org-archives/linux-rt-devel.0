Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650416;
	b=IOxDiIvfw8cYXjW4SsbYnG/NCW2RxcbSffILq3Ozw1SsU13yTvDG+SLB+W1kD502XAiu
	 8fHQxyHuyuXe8eq7o8IhpCLGTc6rozd3vuKLd8UjdBGTQxbjkDWYsG+zz1TVo3OxJddCG
	 fI2w3XzWPzdVIxoY+YK+eVCnrd1kFaer+FyBq/gW9pVG0wp4GERDGz2kUDmtOq1A/2V4E
	 IU1Xp81eRbdwS4jR2BWFMvXuGfU8xJ/PzKk5Nes7q8rbu0uZCOCT7Tc0q1Ojq8EGINme4
	 iRwpcjID82cU9U7E4DUBx7chkuAdUI6thQdj82FgnEbRi7hRCvO3N8oEJ6ekMAgKKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
	b=jn7o8hG35nj+mJVW0auq5B7TuOTc6u90D8uJ18uyS3dvQt2MI1zjeJqC/s8+HTxCof/n
	 +WzJuMQuI/oI3ggpYqNviR2K4qsZYARRWrDAt/S5j98xIlY3eKtwVUsIn95MiBbjUJ8B6
	 iT6GRSRysEA5cUFmE7c3OYGw7f+0hRKGLLJjkp5LlVh6fhqkiTu8HslQ0SadPeH2o7Pi7
	 RXbk6fMllLUhUplmLgvCLbYMhn1zUowcgR4zYkXkEiNqT6DWQ6ACjxIw5zZsmFt0Oi46Y
	 sz2NQF5cc0F/PJ9ITvHMfe2LIQRxcIFv9qlKUUXAdMW8RTVbwWHrVMewgm7Rr9btLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHXLYK6r;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9163C606A33A
	for <linux-rt-devel@lists.linux.dev>; Sat, 19 Dec 2026 03:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9163C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHXLYK6r
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so20852825e9.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 19:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650415; x=1798255215; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
        b=fHXLYK6rHRNQaGaPzzVRM9G4F+IyXE3Rd67VIdpTvaSON0QgJS2mAwEcNiL3J8OXSk
         7ODA1KDHXagRHpdG+0wn8xUeaQz2QZVQnQ04XU6gUeZKkRsxXBzy7LIlQJ+tmXyQbvIv
         l0qALWm7yFKF7W4ONvqmvP4UB+3Gs/kxZA8Dt5iLHJikUl7GaZ2rVk8xj4g5Xd1mQpvV
         WVMY+4+05qMNyTr2/etK3ithhODWUCizg47mRuvbGIeUKc+AJEgnPMnZkeGC8IMOXTQN
         NBqSDyXpSUccF904yu09tUWMSq4w9v5wVDpIyyrHYLFGpjJxTzdgUq8UEcBQleJSiEvp
         R83A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650415; x=1798255215;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
        b=HXFQLr/2x6ZkM7tOw/TWAAlYuePRrDJ28Y93sTrGbFWzw3EDbubmxQ5RaqBgg4Hgng
         U7qE6uKexuTZg31VI17puSwlugZBEQrnUbCCQFq5TkHXOonM6sg839KVOZS3MjyGX4BJ
         4LeYVgH7fTDByHHcfLuFAmRsvPEWjg2aCEW06Pzz7yjVNDmlHdTWig7ApOWoNohnuCqg
         W0yomT61ZwK2hPbnv45dkS3shIHowfPIJRrekBivDLoZLmnD66obZtV4ry/jZEqozu47
         taDKeiEZno//mLVNASvSiWKvzt7FdgARhO3cjwAlVeMUH0fzNprgRuTBk/mSXUH2rfiY
         QTCw==
X-Forwarded-Encrypted: i=1; AL+hErGYHPz38FGB2t4hiw8MWvxi37fV7xZTRrPvh2EHK1lkqnCqotLvg2hXG4JptAkYyCtsK9qF6KN4o317lHYxDw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGTAF3HBgjHvxAUP9qM/Z7vnIs1phFGjegV9pYmT2u3b+mgDFIr
	FtbFERXtJu/3YB/1f+SUlO/Vg15G1ebD+YcE/zEODzC4sdMehBzy8GFr
X-Gm-Gg: AZFdTZcu6sVDYH0dpUo3DW0RmV4io/zijK4rPSx06LVICR6QaVMWhTHqLanf6XpEIbm
	Nu06xXYxJYxbzegn0mF2r+FfulFpYAKDu4sQ4AG9gLmd+umGXltLUDSmpqOViOrLu+Ng8wFJKAD
	QDuSqJzlfSopdk3G6OIQc2PHUqGEJTzmU3iRoZT8OG0reqJ+vb+0Nwiujldgop5jXE+pApMMKD5
	4IKAJD5KrINSYYIx2flbVchZvlIdaahfVKhn3gQroSnq33KBhMi2roIlVaSMHh04WU73mHRovT/
	35BuRgkahTzzBJd5dW9KTIm4dG2mN4epmI9e+uAsPRlfCCxLQ/HzCU6cavofBwMpDSY1lm+NB5k
	DV08w+YZZHloX1kW2hHG82HTXxQ8d7L9dtqME6PUEhHVNgsSuOJA6paVsLyXkLzcWK3XrYkQZjs
	Ue/DibvGu1vjYIzIvk+CFZHfVOftm36/CxF2cV2rztkjAZ/xeZy1BxgoZ4iBL0KttTo9EX1sgrR
	SqI98WBJ97sNzT4Ch09dwqxDRT8V9n0MeJKUOnv5ENeIP8Kv9Eg80WojnJ5Dorhe01ZoEBXoVnZ
	S84RRcGJEnmwBdJ+kKM1KzTIZu7pZlv2SxuccEjloWIZp/fbDYk0SQz22esPolvktS1fEYyHPiP
	xnGeaQva3CNw/D09a2bnA7eR6L3i+CeRay3XTRs21qAjE62L6WdlOsvyMHo1h1K9aKwgYlFC4XO
	gGYIk9PyC/OxEsdqjiRJxsBzBW4zYSiLacVSE2bqXHlCCBfdIIm/d2
X-Received: by 2002:a05:600c:34d6:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bdb24edcefmr4409445e9.3.1797650414768;
        Fri, 18 Dec 2026 19:20:14 -0800 (PST)
Received: from MacBook-Pro-von-Karl (dynamic-2a02-3100-b03a-9601-5141-2186-82cc-84e3.310.pool.telefonica.de. [2a02:3100:b03a:9601:5141:2186:82cc:84e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm37711565e9.11.2026.12.18.19.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:20:14 -0800 (PST)
Date: Sat, 19 Dec 2026 04:20:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Thomas Gleixner <tglx@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Andy Lutomirski <luto@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Wen Yang <wen.yang@linux.dev>, 
	linux-trace-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/9] rv: Verify generic IRQ context transitions
Message-ID: <ayX2H42VSuCT45AQ@gmail.com>
References: <20261107171252.25090-1-kmehltretter@gmail.com>
 <9419fa94de8acc8f1ae445004b77d20d0be3e98e.camel@redhat.com>
 <awq_lh1x7P6NQrx8@gmail.com>
 <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>

On Mon, Dec 14, 2026 at 09:59:07AM +0100, Gabriele Monaco wrote:
> > For irqstate, I injected faults on arm64 and x86_64, with and without
> > lockdep, and went through past IRQ context fixes:
> 
> How do you inject faults? Do you change the code to allow some unexpected event
> ordering? Or simply simulate events in the model?

I patched each fault into the kernel code and booted the modified
kernels in QEMU. The monitor saw the events the patched code emitted.

> So if we see something like this on a real run, do you see a potential kernel
> bug tied to it? Or only wrong tracepoint reporting?

On arm64 I paired irq_enter_rcu() with __irq_exit_raw() on every
1000th call to the exit wrapper per CPU. That balances the hardirq
count and annotation but skips the pending softirq check and
tick_irq_exit(). There was no generic exit to trace.

irqstate reported a new hardirq entry while still in hardirq context.
So a caller choosing the wrong helper is enough, without any broken
tracepoint. A missing exit hook would give the same report, though. I
haven't found a real instance of that pairing.

> > - A leaked PREEMPT_RT serving-softirq bit was reported first by RCU or
> >   lockdep, even with lockdep compiled out.
> 
> Do you mean even without lockdep, RCU would eventually report it?

Yes, in all four RT runs with lockdep compiled out, two with irqstate
enabled and two without. I skipped the decrement of
current->softirq_disable_cnt after the softirq exit event. That also
skipped migrate_enable() and rcu_read_unlock().

rcu_note_context_switch() warned on a voluntary switch inside the RCU
read-side section. In the two monitored runs irqstate later reported
softirq_suspend from idle.

> What bugs are you referring to? Can you think of what is the rule that is
> essentially violated? Would that fit an RV model (e.g. DA/HA or LTL)?
> 

In commit f1a83e652bed ("lockdep: Correctly annotate hardirq context
in irq_exit()") the rule is that locks taken in tick_irq_exit() still
need hardirq attribution. I moved lockdep_hardirq_exit() to the start
of __irq_exit_rcu(). v2 and lockdep's own checks stayed silent. An
added lockdep_assert_in_irq() caught it, but that needs lockdep.

So I tried one more arm64 RT build with IRQSOFF_TRACER=y and
LOCKDEP=n. An extra check in the exit probe found hardirq_context zero
with hardirq depth one. A local WARN_ON_ONCE() comparing the counts
after tick_irq_exit() also caught it with irqstate disabled.

For commit 0a0e0829f990 ("nohz: Fix missing tick reprogram when
interrupting an inline softirq"), an IRQ interrupting a softirq
started by local_bh_enable() can't rely on an outer IRQ exit to
reprogram the tick. We'd need to observe when the tick needs
reassessment and whether it gets one before return.

Overall, I haven't shown that v2 catches a bug taht otherwise needs
lockdep to find.

RV itself might have a use for the entry hook. On x86, sts and nrp
miss IRQ entry for vectors with neither an irq action nor a vector
tracepoint, for example the KVM posted-interrupt wakeup vector.

I forced that vector into the scheduler windows where this matters:

  sts/nrp subscribed to                false reports
  all existing x86 vector tracepoints  18 of 18
  entry hook + reschedule_entry         0 of 17

For nrp the extra entries also hide a second preemption without
need_resched (the nested preemption caveat in the docs), so it fits
sts better.

Lot more details:

https://github.com/kmehltretter82/linux-rv-lean/blob/766a3b52b6133469067fa68b25c03deafc29104f/formal/upstream-rv-audit/irq-observability/REPORT.md

Thanks,
Karl

