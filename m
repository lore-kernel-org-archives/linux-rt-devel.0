Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380702;
	b=5SA7HAwBL9AXxxEOITZMTnZqAblXxqOlu033wMEgn4ps6P5dvR9JSNOfLcGn7ogE2Slq
	 G2oGnPU2NFCSMjQQUMjM8AAfwgErXp09vT2RQBm67V1DEskLW7GVI+oMEPghJ5kb680uF
	 +tqUaObPvaDNEHyuzkiZo9WzthsAIFtU8tMGezxFNlo5ATw+41yjijIHvFuB89UvcFxEx
	 e/R88mGXZvHNrEBMFrmhLdnSbgAI+bpa4l9V1wI4vlS/MdsIuZ8rmBhbvDmtNRdyznoBe
	 QIvcK050BLTfOoZQFp3I40rkikzuyQIEmMuQq5uASZdSPMZGI08EWUtMNZXkvcf6TTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
	b=coCaE/VIcQ30HxTht1THF+9UVdsj+AxH8iVw8awvd6YntWbemtHSBAv8yqqcXIhTIOGm
	 IiJD3QJEnZgXhmkS0XkrFzFoDlWfUM7/uGl4YJUoNaP7bEQuzd/POvibCis7lS65qOrV3
	 oMTE89biplBIf4484/HdI+Uv45G+SwATShIhyjpZ8HZN1FcReSEBEDUKUoKZSV6LEXJxR
	 CVHLKv/RaaOzPgyCp++vhhMtcuuc8tlP2xUwwMaizwS5qLYYQuB27GBWxbDC0kOe+3N9T
	 VNImwDl9UWtWyJM1qmH271cUp4DxQo4VtmZ3dV7z2GJKCeireDYik0D9md0vJaWt/EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=babrJoOJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB2D606A334
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 10:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=babrJoOJ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so510770a91.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 02:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380701; cv=none;
        d=google.com; s=arc-20260327;
        b=m0tRadI8qCIg3mSmOy1kTQIQbR8HGE66+uJHxC8ZapbtXUEFR2wZIbKebCToSA0jxd
         qgFzaMNUuXAmQJwX7GytbxOPpGDZjThIuycsrXyYrbTZuTF5Qldth2jY/j52vrb+/w6P
         X0tFlPh4Mlpbt4a+51mEJ2Rb28RuhXCF5icY4m+E8YR2Hl1lBCsdJNumSMrBKPFXuna8
         svy/0Qk49I97F+30vfJbQvmGHqdYPhqjXRo+djKTVheglBF2uXv81MtGTPsX8VIbojp2
         j+ifiiur4JdI/5F488K/RaaIJrsL5kb6H6KXxdOHK9CNVUszJBK00chuKuheO0m7mKx6
         lfVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
        fh=hfL642bD6/xKTI0zNji3VidSLqOlyAnrqt75Pn4WnD0=;
        b=nd0rhU9FWkPDUGgrUdvTGIqZXPxb4atZHVjlcVoqFAriRMQ8jJ8lse6pYdaZpSLyj/
         UXG7UTRcgb6RegF9Z6wYMkBr72IyCUsjLmdd0iLZT2pdMC3Ij/6kqEMuO0Z+/lCnuDHf
         wTubEpXv0PQ1MlcXVsifulaYwx9ZAWhuW7R9jPDCfLmaIOv4QsSSzQLnkMyXasHCWx+N
         vXYA8NLIhpCX00nrXl6DU6CSf1szxRNmEOKjqCDGWzf3K653O8oxbRjmN2V0kaLK9vxm
         U4JfF3pBNPef+zpDdLb8duxc8FsBugkp9LkbHe4u5C13YVS3AeGVfiWhglA+OHJzvrMd
         yQ1Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380701; x=1796985501; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
        b=babrJoOJKgKLBeb5v3FvaIkhJw6C+EeTppJxnWa5mqVkuxKRuYv3djt2hWbgYXRUYj
         4iW0+cjhFMli5gu3+Syp0yF/+hCqdYOBtbLluvQWEnUVtshgGf+fP/AMyIK54fh8OXEO
         5NcL53nIW0Wkw1liNs2aD1engL2A/ohV1k6XBA01bmE8FBjXu61w4+DMxAXZZZaRkaFP
         wrDKmsirDEPhZcKwImkcK6tPVj+28qfxAyhrZlVsIvNLQNrGP+I01Bh3QWKq8MhUinK/
         INhMPTzYaKyNP1xcorvV5yu+m8JS6gCaIC56duqN0fFRflRveNOqS6tsL96DetEPDYl/
         ancA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380701; x=1796985501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
        b=ZlQxa0vjPjeuWLt++j6+GveQOTdPyJ4lCfsgas0Z7eQhMsidGptJumR5WUJouZ8UnN
         /rIf6zK5lbhF0kJKcCDLxZZV1OQWs+ct6PW4+QcKltTigoGo3CFg56w3LDUnG5Naa2Wk
         KGAttysYBlOHyzoZyAQDpGJ0sK8MT+Zel7xpK0Y6Tj2U8WfjgZTmLcuOouumAwu5Wu3o
         kfDIPjSaIoDf9aQ56mL4GLQZWdED+o85/yufndIikxf63fNH/umkbgJpmMZeEw+dovFH
         zEFTQ/NpvU9lkp2nieQzWjBwIJlWNzF9onPYpTCwHDnGjQILuex9i6i1mg/mbi8wBwVu
         g2cg==
X-Forwarded-Encrypted: i=1; AL+hErEDMeSSAYe0peHTygsIwwZTzTnt6v1Mpon0C2+2+FGuNgCo1vC7otPl/giZ0QgNQO46U/v4liSfv1hRgelNLg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8eYH6ladsrYRKAEhYXdWGmAsKX7VdWmzhdcSHUs7TU8CQtIIqV
	a0cMJYbtiMhh3WKorRQcY7+ym6o1OHYXSH+49hfSx7pby7iTMuRoFAczgk9ovQcwrMQa2/OqqJd
	x3lpePlWbfI1JQOe7vRrZXKBh47a9WPA=
X-Gm-Gg: AZFdTZcGKArMVyFKkoMWkgLwSMFUT7Ee5MKTBhHGYZvC8o6CXaJgx2/ArY8+02W9zaM
	IZrm5P0KfbFhnXKaBujFndG16v/C4+1+sDD2wJxGK62DG663equUuZNe8d/EpIk0lcx+JUlADjm
	d3lKrOKVHH2T7xe17Hpbj8LxbnXtulsfsc81cGM01YtzYjtgo+++emUy2E+5/hdOTXJLsgpOr0p
	h/q0ypvFinLBpop1S4uOQfvQqyMLQfUO1AjDE5ocLKkbcwcnUBs9act7uWmi7girMbzBkiYnY69
	1Elg1s36DcmJS76KRf3L0+1+iQ4nRJziAbDkv66ZtDCbmi6wNnBvT8w/xBcnfl7nuhNw9MTJDG1
	I3uiDdxtBQqojNNXDwDd0Eavyol1S+o9fDkStNrWq5o2px5BUwGBgebCouytxsjkM4d8=
X-Received: by 2002:a17:90b:17cd:b0:3ac:ea3b:f28b with SMTP id
 98e67ed59e1d1-3b5e0622a29mr1264450a91.24.1796380700655; Fri, 04 Dec 2026
 02:38:20 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com> <20261204092007.CKM9zFQP@linutronix.de>
In-Reply-To: <20261204092007.CKM9zFQP@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Fri, 4 Dec 2026 11:38:09 +0100
X-Gm-Features: Aa3M54oPSJAEBxUuONxlHcsfqF8J9SCcOQCjByIl3TzbW1RjDVQNrRfnuMFhvjk
Message-ID: <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Right but if you schedule NAPI at low priority in a BH disabled section,
> then the NAPI callback is invoked once BH is enabled again. So there is
> no gain.

Agreed for non-threaded NAPI: the poll then runs in the low priority
task at local_bh_enable(), and the patch changes nothing there. It
matters with threaded NAPI, where __napi_schedule() only wakes the NAPI
thread. On PREEMPT_RT, threaded NAPI is how the receive path gets a
priority and a CPU of its own; without it, the poll runs at the
priority of whichever task scheduled it, which is your point. The
backlog follows the same logic on PREEMPT_RT, where its NAPI always
runs in the backlog_napi threads. I will state this scope in the
commit message.

> I *think* if you have critical sender in your environment then it should
> not run at low priority.
[...]
> I would argue that you shouldn't have a nice-19 task sending packets.

The nice 19 sender is in the reproducer on purpose: it stands for the
traffic we cannot control. Our critical sender runs SCHED_FIFO, but the
same host also runs ordinary tasks, and any of them can send ARP, ND or
MLD frames that reach the reader's veth. No configuration can make all
of them RT.

On PREEMPT_RT, these ordinary tasks also carry frames that are not
theirs. Without PREEMPT_RT_NEEDS_BH_LOCK, a task that leaves its
outermost BH section runs the pending softirqs of its CPU. In our setup
the frames reach the reader's veth from a veth without NAPI, so they go
through the per-CPU backlog, and whichever task runs NET_RX next on
that CPU forwards them and calls veth_xmit() on the reader's veth. With
ftrace histograms we counted a SCHED_OTHER thread of the publishing
process, which sends nothing on that link, doing about 200 such calls
per reader in two hours. The set of tasks that call veth_xmit() on a
given veth follows from who runs the softirq on each CPU, and the
application cannot keep it to RT tasks.

To show the inversion without the widened window of the reproducer, I
ran it on the unmodified net tree (90ae4042bd9f) and on the same tree
with this patch only, same config, both guests at once on separate
host cores. The FIFO 10 task on the nice 19 sender's CPU ran bursts of
1, 4 and 10 ms, 15 min each. Worst delay of the SCHED_FIFO periodic
stream, and in brackets the episodes of 0.5 ms or more:

  FIFO 10 bursts       unpatched          patched
  1 ms every 1.2 ms    1.6 ms (14)        0.28 ms (0)
  4 ms every 5 ms      3.9 ms (1)         1.1 ms (1)
  10 ms every 12 ms    9.8 ms (4)         1.0 ms (4)

Without the patch, the worst delay follows the length of the bursts of
a task that has nothing to do with networking: the FIFO 50 stream
waits for the FIFO 10 task, through the nice 19 sender that holds the
wake-up. With the patch, it stays within the noise of the guests,
which reached 1.5 ms (patched) and 4.7 ms (unpatched) in a first phase
without any load. On the system described in the notes (Debian 7.3.4
PREEMPT_RT, no test change), the patch took the reader from 6 late
(3 over 3 ms) and 2 lost frames in 30 min to none in 60 min.

> With real hardware, the traffic is usually split into high and low
> priority. For that NICs provide queues and you can configure them.

veth has queues as well, and steering the periodic frames to an rx
queue of their own would keep the ordinary traffic away from that
queue's NAPI. Its producers would still be the tasks that happen to
carry these frames, as above. Our setup also has event frames, just as
critical, that RT threads send from housekeeping CPUs: there, any
ordinary task that leaves a BH section can carry them to veth_xmit().
On a real NIC, the NAPI of an rx queue is scheduled by that queue's
interrupt, from hardirq or from its RT irq thread. On veth, every
sender schedules the peer's NAPI at its own priority, and nothing
boosts the one that set NAPI_STATE_SCHED.

Without PREEMPT_RT the patch changes nothing, since BH disabled already
implies preemption disabled. With PREEMPT_RT the non-preemptible
section covers napi_schedule_prep() and the wakeup of the NAPI thread.
For v2 I would use preempt_disable_nested(), as
Documentation/core-api/real-time/differences.rst suggests for code that
relies on BH disabling preemption; it is a no-op without PREEMPT_RT.
Would a v2 with the commit message limited to the threaded NAPI case
work for you?

Thanks,
Florent

On Fri, Dec 4, 2026 at 10:20=E2=80=AFAM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-04 08:51:52 [+0100], Florent Carli via B4 Relay wrote:
> > From: Florent Carli <fcarli@gmail.com>
> >
> > On PREEMPT_RT the callers of __veth_xdp_flush() are preemptible: the
> > BH-disabled sections of the transmit path do not disable preemption
> > there. A producer can be preempted after napi_schedule_prep() has
> > marked the peer's NAPI as scheduled, before __napi_schedule() wakes it
> > up. Every later producer then sees rx_notify_masked or
> > NAPI_STATE_SCHED set, queues its packet in the ptr_ring and returns,
> > and the NAPI sleeps until the preempted producer runs again. No lock is
> > held across that window, so priority inheritance cannot shorten it.
>
> Right but if you schedule NAPI at low priority in a BH disabled section,
> then the NAPI callback is invoked once BH is enabled again. So there is
> no gain.
>
> > A low priority sender can thus hold the packets of every higher
> > priority sender of the same veth for as long as it stays preempted. We
> > hit this with IEC 61850 sampled values delivered through a veth whose
> > peer runs threaded NAPI, to a real-time reader on an isolated CPU: a
> > nice 19 sender was preempted for 4.33 ms between the two calls, the
> > peer's NAPI thread was not woken during that time, then was woken 4 us
> > after the sender ran again and polled 23 packets at once.
>
> I *think* if you have critical sender in your environment then it should
> not run at low priority.
> =E2=80=A6
> > Reproducer, in a PREEMPT_RT guest of this tree (4 vCPUs, each on its
> > own host CPU): a veth pair, the peer with GRO on and threaded NAPI,
> > its thread SCHED_FIFO 50 on CPU 2; a SCHED_FIFO 50 task sends a
>
> so this needed, threaded NAPI. Otherwise the NAPI task would remain in
> your context and you gain nothing. With this change you push it to
> another thread.
>
> > timestamped packet every 250 us from CPU 1; a nice 19 task sends
> > 100k packets/s on the same veth from CPU 3, where a SCHED_FIFO 10 task
> > runs 1 ms out of every 1.2 ms; a SCHED_FIFO 60 packet socket reader on
> > the peer measures the delay of each periodic packet, 480000 per run.
> > To make the race frequent, the test kernels also delay 50 us between
> > napi_schedule_prep() and __napi_schedule() (not part of this patch):
>
> You have low priority sender and high prio sender and when the low
> priority one owns NAPI and the high priority one stuffs packets into
> queue without processing.
> I would argue that you shouldn't have a nice-19 task sending packets.
>
> With real hardware, the traffic is usually split into high and low
> priority. For that NICs provide queues and you can configure them.
>
> This is something I would expect one to do.
>
> Sebastian
