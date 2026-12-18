Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602400;
	b=VMpw6+tisBcGTfczqIQYyEfHthRDlvFM3BdmaVpyx44dDLg289jriajBzaxXdurl7B+L
	 sPvbSeaZiCK5boxRhIfNrM4frGi/COcswB3TFGJgWeJLrxmRs95+LRx5wXV10wr95DNor
	 vlv5l8HpV2hNBK5qBcHh8h13WM4Bj/4ykH1UDJbofAuKAjByMV0nP6PMVS09TiUs6SjAd
	 0PrIw9BUZgay2zwwZ5NN2QUTwzhA0WXbMWDZbY4S7OFujdwyPSj8Jqjg8li2a9FTsCr8X
	 CT6UYROTD/METu6qkxIqYnCd+KQTshi0+kSPKmOGmLkesyIpk6dqGgEEIudc3mM9emg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
	b=HgN//aqEmWTHa08cbjVcE9Y5ogp34zCLVIaXxpAV8NLv+OZpEXsmgaAPB/hw3Of0vNiE
	 FNu6YzNZLzYYd7bsqUAz0FSgINGQG/tGvG00FTyBrHQ55h2x+mhBaLxzusWfhbvoPE0V8
	 FF313B9xK/uC8FBxv1Pbh93mkVJ1mTWqJ0VwFLCo7/FpoDPZQgRuBWfdhG9s4uQ7Tzv5Y
	 XQ9V2gNvSEyZDz0f21fnw+qYHfB1SJp9aDift0+YmJeEVT0+pBq2imuU/uc8Mf4cPAXEq
	 pCw/J9hg3YaDCS3Rkuj4B1/Sww7HIPzEg/Wqn2TqPexnponaHRsfY5mlt2lGCK2xMbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FNe6mNzL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C33606A32E
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FNe6mNzL
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2577956c88.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602399; cv=none;
        d=google.com; s=arc-20260327;
        b=ZzOcDBF22m16+2goiZajug5SGCAceBHXn0Llh+FOpgoYpD7QePuhdBrNCGSNgnDTAp
         ToVTNTJFQbobkTbb9jhF7cRQyVq7sOpKqYMESE6bj7ZvDdF9hdMegVZ7x8l0yfyuDttR
         EdfhIEnkGdLaT8KkBHC1Ng8jqT+jg69Z2k3hkCAdKZi5Ihnncjl45FlxGInJpxRrObq4
         tU2f8PeWcBjo2iS3+BcmiMI6TtYiSrjIj61fcmn96F+CEdMUn5RdNhdUKawL/AJuKW6B
         hVNiXTmYM22Qv824rNBLWwfsssBES9yTFuR7RwY3roklEGr1Sx5O6IZ/OQaIViZ8BIqf
         xONA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
        fh=H/XKPRiyMehXhuFwQil+alC5kS5F3MQ58I7Rt6K+Btw=;
        b=efBFeWw+dGaU0a6Nuq1tQPYEDL/gdIVD6zcSaq1XwoDptqTMeOpB8fjJUcJyG9RhPB
         M6xodTHU1aM0D6TbJhoIjbfajyqH/XD/jJ9iDh0aYbuDLq8c7Ou/UEkv3pJNi3Qnc6yy
         QSmD7CzrEVr0s1gWhsyXMfGmlCizFyLQTneDJD0ASiF+SUXKnNMAKaR/k+5p9XObc+XI
         s702j1yGPj9rolGGd2xXKgF54TBHiu6nMO7RW3v1sSF7wnc55+rP9nz0ZUVIfq8kRXn3
         cY5hGpvjOBCjPyvrfyhTUZDFuJ39F9POGut9CR75hOy3S9d406sitRutFcrQ204rOjCv
         skIA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797602399; x=1798207199; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
        b=FNe6mNzLBfLZ8SmBPPBb8nykyZYIW4Y/hMrq85tR1AGdG9OoIGfXGXVh0KSXM2y2I3
         g3u+SrRFtaV5rqfTQRXwF1rpdLoKA6tEDiXC4XY//ZvO4Gt3zfRBjuc1E5xt2LxFTXFZ
         tmvjeoUdQlukLO+E7yOPH1A5BjrSoWP24UAjUJrLhK6L7w2L4l5CSBz2r9r34yWOlJfi
         GKZ7kmC3kXu5DRbpHyY5wCkLL/AhIbqBBmHO2fEfzYyWX8dW0JUbBpmnJwdsbLNW3cKx
         K7Llwu9QYy9aoRTLNMk9x4kedPcmMGekjOenx3moKnv/RK46NuiiFI87Nervzqy7zed8
         RLkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602399; x=1798207199;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
        b=aK32jVhxJ0fUbwOsIUS6PuYn9Qxz5t9mdrsRs03eD0p3xLhlZvD5RU56iQtHiswOgW
         VYPUKBrNnMh78K9eZ5qq+i+QcDul6tG7dOoGi2FJ4Uc2y1WqSZ4txrT9H09I0O67mUPa
         jf5jSeAbkTETGjV6pSgyVTJMT7HpekqpjAGJhvUUnlNuNI21yL52GoX3S8lLblq4zTXh
         TaD4ET8wzAFvMn7tZLzLIn/if8pZvH+PERKSBty7XiQw4mJEgacILlhNI+8+Tpm6NDS4
         RosHPvo0cMgfzMyw6TsLxYew5PmWPZzJFbmAl9U9TdtISzZB1PqG/w3cNpqZjnVCq4Bm
         +8qQ==
X-Forwarded-Encrypted: i=1; AL+hErEyQknXxmkVV4PPBam6SPELwRROB1Ft323wUrQgOzpdGI9BxpOhi96BQBUW4+TuQKuB8lZEQyZCrgzFM7ptxA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE8RDxVg/HkPs+W7Zv4vqIe9F9P1phzvudtxkZM9Es5lq+5Dl0z
	Bw8sYKwoZCPeMA2lkYeN8Kx/yseFmEjFgGlJP/fox7K9LZ1G0N5ZDP2RtulFDLPq4Mvz1uPtzGX
	YJSIUoapaB3uB3+VuNcplMiO2LWetwpogAq+Iuj1M
X-Gm-Gg: AZFdTZdLKiILmVBUyg9uRW54K/HAPpu6XS2RIS4XfD1xSKKSOmcZ4xI5kADNoAmFAzH
	F4xiC1Ldh76lZwpM2h4n1PNih+a8fv1nsGI118x7jcoRmS6KVGc87bvdafLSrT0ul9NURlaVe1P
	e62Asa9Do1wUFEP54p/DE5rF5SVXUIqZSh3Oe0ilxWg4HJ+tSrOOTZTNkuf8NaLMj7P7P9XTmkn
	Ql9hFxPNqxug3ouWQyV9QHrXrw5PJoP3mQhTVTuOT96GXeetryfdDsadUM3T4fXS/ChM+ucCv2K
	Vde3SDFBTvVNovRrUNOqbUIRu/Z8S9tMrt3BAiFoTNgkOjh3cv/sZGa2JNENkuzHpIYiksxD6dJ
	/1oJpu0U/CXJIzNQFNK6K0GCH46aF6fct8fH7yhhN85wRr+AIO2uJKQKdLvkIzFnqwn4mVQxBXW
	vnxOdP5pX6RxPr
X-Received: by 2002:a05:7022:29c:10b0:1b2:42db:8a1d with SMTP id
 a92af1059eb24-1bc09c5014dmr4380278c88.29.1797602398341; Fri, 18 Dec 2026
 05:59:58 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-1-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:59:21 +0100
X-Gm-Features: Aa3M54p8La6JEEIuPSpe476gDO4GSz2Kg9LbavNN57K5_3VNFeiQHPI3oN_40DU
Message-ID: <CAG_fn=VvPuEEK+QPX85MGnb9rvpYF_zJ4id36nE2n2R+8xGQAA@mail.gmail.com>
Subject: Re: [PATCH v5 0/6] kcov: Keep timer and scheduler noise out of task coverage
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
> This series reduces the executions syzkaller spends on rechecking
> spurious timer and scheduler coverage. On a Raspberry Pi 400 with
> PREEMPT_RT, triage dropped from 26-34% of all executions to 10%, and
> 20-minute runs ended with a 26-82% larger corpus at equal execution
> counts.
>
> Documentation/dev-tools/kcov.rst says that KCOV aims at stable coverage
> that is a function of syscall inputs, and that it does not collect
> coverage from non-deterministic parts of the kernel such as the
> scheduler. kernel/sched/ is built without KCOV instrumentation, but code
> that it calls is instrumented, for example sched_clock() and the CPU
> capacity helpers. Deferred hrtimer rearm runs instrumented code in task
> context on interrupt return. All of that is recorded for whichever task
> is in the kernel at that moment. Identical syscalls then report
> different coverage, and the fuzzer re-runs programs to tell the spurious
> part from real new coverage.
>
> The code involved also runs on behalf of real syscalls, for example the
> hrtimer and timekeeping ones, so building it without KCOV would lose
> wanted coverage. Add a nestable KCOV_PAUSED bit and a kcov_pause guard
> instead. Take the guard with kcov_pause_scope() in deferred hrtimer
> rearm, __schedule(), try_to_wake_up() and wake_up_new_task(). With
> KCOV=3Dn the pause calls expand to no-ops.
>
> Measurements from v4 on mainline 551c722f4080 (before commits
> feb5c9a2447a ("softirq: Preserve interrupt context on return from
> interrupt") and a9cd14bfb0c1 ("arm64: irq: exclude the softirq stack
> switch from KCOV")), with syzkaller 29fd395f4ab6, every run from an
> empty corpus. Each row summarizes three pairs of runs, except the last,
> which summarizes five. Ranges show the minimum and maximum across pairs.
> Corpus size and coverage (covered PCs) are compared at the execution
> count of the kernel that executed fewer programs. The triage column is
> the relative change in the share of executions spent on triage, for
> example from 13.5% to 6% in the third row.
>
>                             executions corpus    coverage  triage
>   Pi 400 native, RT, 20 min 37-81k     +26..82%  +18..45%  -71..-63%
>   Pi 500+ KVM, RT, 20 min   126-189k   +11..12%  +4..8%    -59..-52%
>   Pi 500+ KVM, RT, 60 min   391-455k   +5..10%   -1..+1%   -58..-53%
>   Pi 500+ KVM, 60 min       339-470k   +0..2%    -3..+4%   -25..-16%
>   x86-64 QEMU, RT, 3 h      6-32k      +40..81%  +15..21%  -71..-59%
>   x86-64 QEMU, 3 h          15-52k     +29..74%  +8..20%   -75..-68%
>
> The gain is largest early in a run and narrows as coverage saturates.
> After one hour on the Pi 500+ with PREEMPT_RT the number of covered PCs
> is within -1% to +1%, the corpus is 5-10% larger and the share of
> executions spent on triage is still roughly halved.
>
> The Pi rows are real hardware. "Native" means that the board fuzzes its
> own kernel, without a hypervisor. arm64 has no deferred hrtimer rearm,
> so the Pi rows measure patches 4-6 only. The x86-64 rows are emulated
> with QEMU TCG and -icount shift=3D0, at HZ=3D100. x86-64 fuzzing has not
> been measured at real speed.
>
> The effect also shows without a fuzzer. Of 1,000 identical fork() calls
> on the Pi 400 with PREEMPT_RT (v4 on 551c722f4080), 218-233 still
> produce new syzkaller signal on the base kernel and 45-53 with this
> series. On the v5 base (d48723711bae) under x86-64 KVM, 10,000 pipe
> wakeup round-trips produce new signal 11-12 times on the base kernel
> (17 with PREEMPT_RT) and 4 times with this series (9 with PREEMPT_RT).
>
> The spurious coverage also breaks KCOV_SELFTEST. On the v5 base
> (d48723711bae) with KCOV_SELFTEST=3Dy on x86-64 and arm64 defconfig, with
> and without PREEMPT_RT, the base kernel failed the selftest in 5/5 boots
> per configuration under QEMU TCG (4/5 on arm64 without PREEMPT_RT) and
> 10/10 under x86-64 KVM. With v5 it passed in 10/10 boots per
> configuration under TCG and 20/20 under KVM.
>
> Known limits:
>  - Without PREEMPT_RT, arm64 showed no clear corpus improvement in the
>    v4 runs above, which predated commits feb5c9a2447a and a9cd14bfb0c1.
>  - RISC-V showed no clear improvement from this series alone, because
>    its trap entry code records into task coverage on every interrupt,
>    and KCOV_SELFTEST still fails there. A prototype fix looks promising.
>    I will post it separately after more testing.
>
> Changes in v5:
>  - Move DEFINE_LOCK_GUARD_0(kcov_pause, ...) inside #ifdef CONFIG_KCOV
>    behind a kcov_pause_scope() macro, and map
>    hrtimer_rearm_deferred_kcov_paused() directly to
>    __hrtimer_rearm_deferred() when CONFIG_KCOV=3Dn, so non-KCOV builds do
>    not emit guard types, constructors or cleanup variables in
>    preprocessed output (Andrew Morton).
>  - Update patch 5's commit message for commit feb5c9a2447a.
>  - Drop the removed Assisted-by tag from the commits (commit
>    1e035297ffda).
>  - Rebase onto current mainline (d48723711bae).

Tested-by: Alexander Potapenko <glider@google.com>
