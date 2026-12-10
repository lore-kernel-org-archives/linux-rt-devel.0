Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927155;
	b=htkUCT2c99yQvdgICwYAKvKlrg7JotWRhyx/etoN1SXwPSRkym8bzf4QRAYnrzRdTiA6
	 aMPnguOZwjEgPGMbJnph7rQjMhKfTukz8fWP6wOuNsIs1cnJPaMz4+rto8zTPDAgcCpgt
	 2vbmSJlq3UU0iX7bKPR7Qr3S6rEK4viSBD6Or+u8KxiVzJEn+YiIAk6bQQN67CgrPR5Ad
	 jsByYdKf1YQKWXeUWzD8hv38SinDwzAZE1VR0QVfePw/K9wK8hpGg7GDMUp7yQac+lpIC
	 0vW1GgRIZ7SYUuZj1pDvX9ZNq0oG5GNP3jo65KNqmsnr5mVDPskcBC95eKUJkzwIcEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927155;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8FmVVjOIrb5RRU1rfbHvT7CWEHGCMWPYMBWTxbfWQk0=;
	b=goZXCJEP2W6hIRlas/eN+JxlLfsharHrdArqpA00oB1d8zYCkOOweU7cAAUJ+fsfXz9E
	 Xzs3/gpbfABgXqxZwrI6gH655jD73XWK2SVTpGK2msrNTPyJwQOnBzr4/IjyZR7biYL8z
	 S3tuETO1QxkA7w8xzMZFcnXnJb8gy2pb4P7nS50jAicBVt06bBq+zDJ5IY0P8SOtzoFyi
	 PKp+w7SzaF+5DmeEqvc1U08sUYHOSDbO2uusNGq2pODPCTPslTQEdy4A6WTgK7povx0kH
	 GmlmSIVewMPS2yALbrvHMVkPh6Sv4GOAjaFRrcNkfh04a+OnDr3+AAmv/ibJC623vqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3Nz4lF8+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fztp0IvS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEB5606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 18:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3Nz4lF8+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fztp0IvS
Date: Thu, 10 Dec 2026 19:25:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796927152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8FmVVjOIrb5RRU1rfbHvT7CWEHGCMWPYMBWTxbfWQk0=;
	b=3Nz4lF8+JyxLN4vixNVUBY7HlZnRW7o9qt4lIdTSuMiZODr6n9RZacE9k7+zeYIh4ri2cL
	8sO0SidYkgjl5JoLQmGJx+7GZAzSFk/MsTvLYQO/HDnsKRhoVKm1Yi7uBwczsuMtBJ7YrA
	u100OJrpp3ea1An+PwfyYCYwWe/H+rDi0LMeNEfoesUGewvZQbzarAuaagKBl8z1BAaJCM
	A3icUlHWDeOli3KIYYIiiobMQ5dmcvJ/OQ79TdOqEafrotxAykRH2GvWbxC6qbWDr7kr4O
	eMpaqe25UTansdv0retkhUoyDJnJTlqgCTXbLLR2tzMT2doOSbBLi/ZyxQb4BQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796927152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8FmVVjOIrb5RRU1rfbHvT7CWEHGCMWPYMBWTxbfWQk0=;
	b=fztp0IvS4O2FuOZEyzAU/hKE5tPmDfYW5sG9RnIZER/Wjf8F+egU1Plc4pMvi/+eu5PQ7a
	4TQo8jyy6e9TIZCA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 4/8] locking/rtmutex: Do not stop the chain walk at an
 owner whose top waiter changed
Message-ID: <20261210182550.HZ-V5c4C@linutronix.de>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-5-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261209165638.570115-5-mathieu.desnoyers@efficios.com>

On 2026-12-09 11:56:33 [-0500], Mathieu Desnoyers wrote:
> rt_mutex_adjust_prio_chain() stops the walk at an owner when the top
> waiter of the lock just walked is not the top pi waiter of that owner.
> It assumes that this lock does not set the owner's priority, so there
> is nothing to pass on. But the step at that lock can lower the owner's
> top pi waiter below a waiter on another lock. The owner's priority
> then drops, and the walk does not pass it on.
> 
> For example, O and M are SCHED_OTHER tasks. W is a SCHED_FIFO 50 task,
> and Z a SCHED_FIFO 20 one. At the start:
> - O holds L2.
> - M holds L1 and L1', and waits on L2.

Why is there L1'? Is this because it is the lock M already owns?

> - W waits on L1', and Z waits on L1. M and O run at 50.

W waits/blocks on L1', this boost O and M to SCHED_FIFO 50. Z waits on
L1 at its initial priority 20.

> Then another task switches W to SCHED_OTHER. The walk from W gives M

"switches" as in sched_setscheduler(). We don't have the same problem if
M stops blocking on the lock due to a timeout and removes itself from
the queue. Right?
The important part is that the priority of O and M should drop to 20.

> the priority of Z, 20, and stops at M. O keeps running at 50 until it
> releases L2. 

So why does it stop at M?
It stops because it is no longer the highest one in the chain and as
such it makes no sense to traverse further as it would make no change
_or_ did not make change which would have to be reverted now. Therefore
it makes no sense to continue and this is considered an optimisation. In
this case however the priority changed and therefore we are no longer
highest one.
Is this the only case that causes this? I'm wondering if adding and
removing is not effected by this, couldn't we just make the whole walk
in this priority-change case and on every boost?

>              It runs ahead of real-time tasks of priority 21 to 49
> meanwhile.

That last sentence is a bit odd and could be probably removed. It runs
at priority 50 which means above everything <= 50. The scheduler will
not switch to another task a priority 50 or 20. Not sure why this is
explained in great detail and pointing out 21 to 49.

> Fix this by removing that check. The next check still stops the walk
> when the waiter of the owner on the next lock already has the owner's
> priority. Then there is nothing to pass on.

So the commit in Fixes: seems to have the same logic. That part  was
reworked in commit 67792e2cabadb ("rtmutex: Avoid pointless requeueing
in the deadlock detection chain walk") it points out it as an
optimisation to not follow the whole lockchain if it makes no sense from
priority point of view.

> With deadlock detection on, the check only stopped the requeueing for
> the rest of the walk. The walk now requeues there too.
> 
> The case top_waiter_moves of futex_lock_pi_inherit fails without this
> patch and passes with it, with and without PREEMPT_RT.
>
> The Sashiko AI review of a series on SCHED_DEADLINE found this bug.
> 
> Fixes: 23f78d4a03c5 ("[PATCH] pi-futex: rt mutex core")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org

Sebastian
