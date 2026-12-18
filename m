Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601240;
	b=sR5fULoIjHtLlFnDPMWmA2j/U85E56LGuhPn9yyaLOZURdQx7EBkCa+tyr7eFlr03sno
	 +/Ywf7l8H/kA6Yofl4/AY/tNkyqoLmODYsLHSM1o0zHEAEprDxmDRCpw+FuiQaNzLJnN+
	 Zcvu71TTuk4nC4YIfdmwMLTWoafqJo6D5gkN5XBiYBu2JiUYQhZ220y/matMZtJnKgnUi
	 7sV4aEYV7ZY8SjbhtSNkoEOMUpPn0CZG4BY793XIWyruOXVDdDuXwhY38FF0UpspIj/Gc
	 RvehQwBicg1rympRFGqDMixoZTGPzjwiSAj+nRzouZ+yu9VskeU4/uuKazocOZqatZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
	b=pIadM5HPG++YQW7qcqGQtDclEoz4GG4FONaRZAwSpdfsKzpqjM/ONRRG7zsjz9mq2t2z
	 iMIOfnS0+Mvo//robmVo+rzxe1r6R1Aw99ugns6aV+U1zP+7igY5aaWi+ZEAIU+jkwiUC
	 QFYD/aAXoFUsw5zKQZ5Umi8tfWioa17jkmcN5ygguXgbHa8ppX+qemHxkiE3e+Dt5Ckdz
	 IJYirhwr42onWZNnLbzD4uZNAMdsAOabf5UAHgMh22hWlVttYOytIt1/J0+xbZx6c5rLb
	 qeQc97Qt8ci/rCoY6F1hAm3ighkzgq0uRSaL0BQvdm06l7rZUmjNKvDactYbE7i+LCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZbCyPnjF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E568D606A336
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E568D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZbCyPnjF
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2584699c88.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:40:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601239; cv=none;
        d=google.com; s=arc-20260327;
        b=sarPRG1WYvZfkTw/LRF51KWseAuZaK4opx/6mrnK+Wt0Z4tdpqDQfoM5PeKNaQlTMC
         AdFSdn2R+UuZRltvmrL3dNCATcN0rijvjko7Gwf3gYHsMmbzbcbwUyihYUjY0auXA6DP
         z55xkD/abknUOJavr1R5RQMZvlVQjJ8WDjpGNCUvMDeKs3w9UzCLgfPbrx0J9YJAdLEu
         NEUBhTL2mBk3FRLFi0vodmYJl4geOGBJ5fEPtz9UwbVTnSM/hAwxte+YsG2/CBS0kRQb
         EzbSZO0WEXdUToYvFkF9vos0vTcnn0NK4I7ni+cTvCJPoOndr6k/QHX9I7k0yPH9xjU0
         k+uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
        fh=4R/C2BSxDEhmUZEro3vfwjs/BZKQyuMvbzoc2cV2/aQ=;
        b=bVKs+EssaKPbLqn0iMViE/SwUCEZdueFJPMWimPKCMVXKXupp9VxoSdbfGeFWoAGCT
         sqeZFy8HrgyBN2Pr1ugGp9UuTbVdT1/3I/ZYHbB2VJLAgp+2L8c0S1qoylc7C5d33YQO
         7DnJCBhPecna6vGLwCFm2yAmcGogA07GdQA35gAtTEJZ6UDZPbnEWkDsXRssFiinaT9v
         vwdctkBFEg4MCu91HU7XS0q/Mw77jn+8v35HSSKJQNwexzfqtHVeAZBRo4fVjvIv0fTH
         KXtdOwy3prP3RSI9PHeEs4zhKCW5qT3T+CeSbDm8CwYxvaeGJnLyAl9FnGbBZiqesmSt
         tbQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797601239; x=1798206039; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
        b=ZbCyPnjF9C4giJTeG3lAWUeRRP6W3Ogti9gYKLPqmXEXey63LawyibktMEJAYtHcSl
         N9J1BMcJPTvvESWnCs7iAF/kidW+XQjLePL0FGN9Ha1ecogK0oO/kBBUCqqyhumAGm10
         G2c+RbhcrFeaPN9r0e3NxXekhSLu3rhkj8Z6ynFODe4eJerCuxcL5cTMTt7uMZzc7Z10
         WAJSYuHTtTAV04CkDhjHwBOlgOX4yo5kWltbBoGuFYwnq5taFc0I/H06a34JUYTcqp9L
         yrXhBRe5Vyhr2QWOCJ4drdt0/SWb1w0YMnwmDSvDpYrfei/YuD9ThyDi32QBNnAEPZnI
         mskg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601239; x=1798206039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
        b=q/VCtQUUxKFyGV00/x3uKF7WORkBlwrAnHiIzTO2yb4drnfiZUm/K1Xb50tWAFgXs5
         phBsaAjN4CAKTq9Qks67JlDqzINZ+VXxS/592ahAKcQ0AZVuALaagCDg5l+97FcK9dkx
         HeeZ/sXc3vW1Y0FhmeJB5TmyfmOSTjtiTNtAiJq/ubT7CjH6BcTSo4A2jSWCagUuAMrd
         Fa6mMkdFjnS6snngP1kvzY8vB11UVOTlA/L5RjxeQgDR1hoHlV4s0lpQBmh5ps+6mLWT
         zM5H+tn3sUHU2zDJPls9yYgLhp0KZthxf0XxANj82rQfANIegL1f8KXfV6spx+95pT4l
         n3Hw==
X-Forwarded-Encrypted: i=1; AL+hErFofrh6Wmndf2YA1/2rP9py/0TBTlHzxJnroJZBQ+8dbrYMAnpsSOiW13AS/vKQpO28hB5D3j1tCUVdqlBN/A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRiRhaS/xP2Y7FDTFb6qtlZWgryHTLdBBwI5W2W3SXVZlYlIz7
	+u6RcDvZQ4h593fIRK0jFZriQCOjf0/a4K0r/sR54pzAt/sCfVTj3IO/ImxA+pPxMgXocFKU45T
	blHox/z9IsLyccSl7wlX83IcoQw+o8pct1xDKKWR3
X-Gm-Gg: AZFdTZe/8BFD+2xb+zCe7hs7Sg6tIFrChz6dtR4aVnMG5wYaD54WcsO9RFGYOAFH4HW
	2SFB3iFFjHxfY/aYeY8yoN6CgfT+aHXID/htJGusOMjfuEIrf9Q998P/tolJyXR9HBp/k4OgOSK
	kCW2O5yVrQdeqrk+TtPTbBDGi4LGorCcT008ViyjfLJUaPgez9hCh5znau8G2ueLYYAsgNP21c9
	PPoRgc0GdV4FqX9mKFz/I/UVBBIJdYp+u9T0xI+kHP1fryzmKCBDBA58Qj/n8B7+JDeYhDl8G9L
	0RBuP0Nvyn11p5pLxVmGrurO93zxXtes9cn9Hipd/l2n2DNQ4bKXtcYn3X5BPfFGYDvAtqPaEkB
	zQHn6A6NbUmO32Jd1+9sbMIZ7rqAyCthVNPz60I1PGZPCAE3g5aWuGXGNuBTWo5RZedEX4GqHU3
	SsIeif9rZmsujP
X-Received: by 2002:a05:701a:cc10:20b0:1b5:43d8:b82a with SMTP id
 a92af1059eb24-1be979383abmr1843309c88.9.1797601238291; Fri, 18 Dec 2026
 05:40:38 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-6-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-6-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:40:00 +0100
X-Gm-Features: Aa3M54qWDPHWtw6-oz-cLaNZ0XBHfNPPA9uDHFwO-0_MPzKYbtwSJ6vyFE-NtFc
Message-ID: <CAG_fn=XViAi0zWayELdXeYCSCMZmGC3KwPUsPxArxN5QZ0bP-g@mail.gmail.com>
Subject: Re: [PATCH v5 5/6] sched/core: Pause KCOV in try_to_wake_up()
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>, 
	Bradley Morgan <brads@mainlining.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 2:17=E2=80=AFPM Karl Mehltretter <kmehltretter@gmail=
.com> wrote:
>
> try_to_wake_up() is built without KCOV instrumentation, but it calls
> helpers instrumented with KCOV, such as kthread_is_per_cpu(), CPU
> capacity helpers and SCHED_HRTICK arming. They can record into current
> while in_task() is true.
>
> During task-context wakeups such as a pipe write waking a reader, these
> helpers record coverage that depends on the target task and runqueue
> state into the waking task. Before commit feb5c9a2447a ("softirq:
> Preserve interrupt context on return from interrupt"), the IRQ-exit
> ktimersd wakeup under PREEMPT_RT also ran in task context and failed

Nit: I couldn't find references to ktimersd in the code, was it renamed?

> CONFIG_KCOV_SELFTEST in kthread_is_per_cpu().
>
> Pause the wakeup body with kcov_pause_scope(). Take it before the
> preemption guard so preemption is re-enabled while KCOV remains paused.
> Wrapping only select_task_rq() would miss SCHED_HRTICK arming during
> enqueue.
>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Reviewed-by: Alexander Potapenko <glider@google.com>
