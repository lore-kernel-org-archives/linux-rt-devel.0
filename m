Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636186;
	b=kLlm5NKbIQWOlXDUAG0kk4xj5ebuaC0vpd1n7kK4Zmnb4LxCO+qedWyxY9o7IscChr02
	 44vfkoieTXhg5h53pYvJn4ObWr8X6EyB9Qv2BXhXTRSQlNeHFLZyip5t4FIbcfQ+Uf0N5
	 K0ZGT1zMJBueDy3n5JxMJxtr9bqnD+ihAW7tFXO5DtMtR8TyRGNOsUhb9CWdTY0pKVbbQ
	 swzUnvwODQ1QN6gOovaUPlcURD67ddlwpOCgygVyQ9hOANFw3SK6jLoWjKPSgdzJ9rt2D
	 IiWgLiQSu82vXY5NKLy3tkSIHafMSpWieQ49EEga4KvFDNnFN+mfNmm8S1tkLyj7Nsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636186;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kSVW71kRO4lIVUj/OBX6STT2Krhk6k+KkCvvNsk4GSU=;
	b=CVjR95QvvhHuqFrVCRAZF1cJ/+TSaskQnJdmk0I5VKPFYDEgUTK7/+koa76Z1FeCSUNI
	 b1MK63eJFUSzz3k7dpBbID48kVPR/GYBKZvc0PpN4InndnnL9aXSbDaFyQQaAH1gN4LcI
	 SuhKZ3hOoZujCdNE90owWHPqwJfTREsY0rOlZIvFa/QOLQ7IblHljuUxklnvOHaLIgfRc
	 2HI8Gvo91Kz8xX+vT7PRiYtj1mRIUtBAPcn1RKNAzJVtW55qIQFzDv8pPPOyyHHo2KB+C
	 L5FsHsmTq4qCsBfM8+/AyPWYBqsTJ58rIQKck5UlvNfGEDQe8HCtT3ENffr0hi5RmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xgMQFqGL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f7tkTRcm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452DC606A321
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 09:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 452DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xgMQFqGL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f7tkTRcm
Date: Mon, 7 Dec 2026 10:36:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796636184;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kSVW71kRO4lIVUj/OBX6STT2Krhk6k+KkCvvNsk4GSU=;
	b=xgMQFqGLeGrqRRu7BhvAJRMoA7UPZxIM5ClA1g7nDLXmW9GzM2FiE+0Hc6CX/90oxk2x5M
	83my8OCxJkIKw/Zr4xbK5owaSGYMhISKyriWc5xwMybWEkdZAdpoLJobKKtBMVRwn31igv
	HEl85bORsKz4rJ2QIUaEqa0G37KR3+ys8m2kpdhK+GIM/ul205yXoEmxXs3qYUiMXU1xe6
	gNYwI84nZSGcLtUFSDQN+rBo64aefStd4b7z+PDL/4f2eZke4VGQpbbPBZTQc5tIqFskH6
	4pYscKc7nbLl9Zxf2TGGRmxhcld2D3GNL485/CPHFEOtKXSyVdg0HN1oxx5NlQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796636184;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kSVW71kRO4lIVUj/OBX6STT2Krhk6k+KkCvvNsk4GSU=;
	b=f7tkTRcm1m3TmP3u7YCloJRtLhDrdZVQ/VFKO8zK3uVa4hfLjcdPOaEWcbgD+gtVztD1f2
	/BarwAsZte3eRLAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Florent Carli <fcarli@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
Message-ID: <20261207093623.1JEfL_Wn@linutronix.de>
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de>
 <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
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
In-Reply-To: <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>

On 2026-12-04 11:38:09 [+0100], Florent Carli wrote:
> [...]
> > I would argue that you shouldn't have a nice-19 task sending packets.
>=20
> The nice 19 sender is in the reproducer on purpose: it stands for the
> traffic we cannot control. Our critical sender runs SCHED_FIFO, but the
> same host also runs ordinary tasks, and any of them can send ARP, ND or
> MLD frames that reach the reader's veth. No configuration can make all
> of them RT.

RV (runtime-verification) should complain here because low prio wakes
high prio. While this reduces the window, you can still have "low prio
sender" sends a lot of data and "high prio sender" gets at the back of
the queue.
veth is not real hardware. Why not have two interfaces, one for low and
one for high priority.

=E2=80=A6
> > With real hardware, the traffic is usually split into high and low
> > priority. For that NICs provide queues and you can configure them.
>=20
> veth has queues as well, and steering the periodic frames to an rx
> queue of their own would keep the ordinary traffic away from that
> queue's NAPI. Its producers would still be the tasks that happen to
> carry these frames, as above. Our setup also has event frames, just as
> critical, that RT threads send from housekeeping CPUs: there, any
> ordinary task that leaves a BH section can carry them to veth_xmit().

This part I don't follow.

> On a real NIC, the NAPI of an rx queue is scheduled by that queue's
> interrupt, from hardirq or from its RT irq thread. On veth, every
> sender schedules the peer's NAPI at its own priority, and nothing
> boosts the one that set NAPI_STATE_SCHED.

That is correct, but I would expect the RT on non-RT traffic to be
separated.

> Without PREEMPT_RT the patch changes nothing, since BH disabled already
> implies preemption disabled. With PREEMPT_RT the non-preemptible
> section covers napi_schedule_prep() and the wakeup of the NAPI thread.
> For v2 I would use preempt_disable_nested(), as
> Documentation/core-api/real-time/differences.rst suggests for code that
> relies on BH disabling preemption; it is a no-op without PREEMPT_RT.
> Would a v2 with the commit message limited to the threaded NAPI case
> work for you?

Conceptually it looks wrong if the two classes (RT and non-RT) of
traffic can affect each other. On the other hand it just affects veth
and is not a class-problem for all drivers. So if this closes the small
hole, why not.=20
If it is contained with the nested version then it wouldn't even affect
!RT traffic. It might yell if there is a preemptible path, I think
ndo_start_xmit could be preeptible. I'm not entirely sure.

> Thanks,
> Florent

Sebastian
