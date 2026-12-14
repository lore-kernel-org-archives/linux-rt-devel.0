Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234320;
	b=llChejEaabS+caoJTWv6z/mRhz5Ay+wFp95BVi3tJ2QoDtkBWGveblO7n6VmuKiY86uZ
	 7YmOyL30JjxuY/rvdC82ZXg20kTBlZhoEpQLtfJPRxnDwUgD0S6rrXfbsC6mkhA+/wJVm
	 /EPdul7/Oh2lJkgGML/KKJjRRxsZn2AOXi90N3Gqguq39Uly76n/NwtzvdNeOZd4myawO
	 A7uVPcr9FI2pwxztHniRWRzdCWT4hd1zof+7jJFynE+0itxlsTfUeMjTedb+iBwmVC3cu
	 DxUeLxVDQZ/cWQTXf9wxUugsaSHSU/fu8iw19M/yrzSC7PugZmqx+QvkcJLY6HF3m+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4fhNptXCYyupZJfYsLQQQ/7Rv8K3F1YYcd1mPBO7Y/E=;
	b=Wrsz32hDVQmt87ZryHHeKX1vj+LN7UY68dz4Vw6LtS0fcTxdpcEK7dFbFvQpxgqYXqtV
	 cFjXoFpIB8i9hHMnp4oBcbLP7k8LjDBe6pt3lQUQ2JiBEVKFdXg750Bh4J4Wl/J3PDj1a
	 toNVpFBCiqiUWdlS8gLEG/VE/clqumwq4M+/ysSfK4W+C05o5NBk0yrNvODP0b3/v4etq
	 kNKz/wVFWl5xpve/bjrpnx1F5vrX3X7U0OOyQupXVu2luHdfyULlIyDYh6x8680+NCZ6S
	 e0iXGdU3l34Jw9irev2uY7ckaiklJf6NYHxlfk/9d26VL87AVVOHIF56VVI87fhb0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdpRq/Yu";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0464606A327
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 07:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0464606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdpRq/Yu
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2546129c88.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 23:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234319; x=1797839119; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4fhNptXCYyupZJfYsLQQQ/7Rv8K3F1YYcd1mPBO7Y/E=;
        b=QdpRq/YuZSHhYBvrDBtC6qaGyKU6Y3NHzrOLYfphp1bnBJYysSuO1TTFx6J8YR4zEJ
         jVtVu7RJVFdkzs8Sdz4S25uOV6newVcja5+3sK5fgpeRHSJ8o2NR1ZZ4+8SXeFiULOaF
         YQ2TS7ycCC4mxqRw65W0wOmlwttvX05IM00uCvYRrvFYLXsjWYJciOdHt63Kiuyvpt2H
         qoe1UnMDdi6S98sSiezIPhlB1P4w0extkjGPPxK6Vt8c1KzgJZCkjTaISMM6+wUSa/5k
         blftiXOKgyGZ9Cn6P7PnvVqR6PIpyCtncHvTNGuJUPUe391EpSkv9AeaVjADSqWOIFuL
         uDog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234319; x=1797839119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4fhNptXCYyupZJfYsLQQQ/7Rv8K3F1YYcd1mPBO7Y/E=;
        b=hxGhBE9bpsA/TdLhMZ/YcmtIMyzb+QnwAt6UUFnxsSp9D40UY3VeEKziCaYhKssvaQ
         6rlgIRWVdYTEUVNkRXURcHamxIexmNaI8aMLRzF/UtuHERxHJMW/hqezznQ2WZQam5J2
         IF116BAaYn4dhdPScO16+ymE710Gt2CnSRPkQA9P6bPN7e6BAZmKLq8RQTP82zEmgZd1
         Uou5RUOlz1ZGxHvkk9DeKGES7nKT2ZsgV9DXquz6HKTgcaAYIgjTQx3H++hNUPq/iBm1
         xdy0nmgXW+SSY8uT7EvJq5hss0fVPIDJYd1vuf0sIsl5BFpC31l/+CCL380DAXcwyB2J
         uOLA==
X-Forwarded-Encrypted: i=1; AL+hErGVXciIgJsYO572O350BL4lUkZrRnho23JLhDawQZ0wXXWr5RdS8QXlEjEBQ/Mg2iFol0ToQRuCfqR22g3iow==@lists.linux.dev
X-Gm-Message-State: APuU4Z9kiLkF87B0T3rnUNYTBMTvNEzU0hCz6nO4P30mOdep+jXXMVaA
	xI30dNNPVywNM8oLivXq70/EmhvPrpckfRAdE5IBGF3ra8/b5eoes+x5
X-Gm-Gg: AZFdTZeDVlAIJABj5Qlyiezu70cCn/Qv41UDfaU4u4XmGkUtTf2SU7ocrJL8YASc+iO
	p68RD6ZBeDYqEobHn8nRi0RsEgUSr8rL9koxGFAhMw6117qXUMZxWVER9Rp1/yc9B7Zje1S5qb7
	wiGfHhiLwSE6Wp0N8GTWQ386Cs91DD+QAjIq6jiHZT+COrpasdQE6z3iDdfvS3pFILpJJfKs5x4
	sXJb+O9k1iErAq+wwm4VrAnUON0MzneCbmiHeTQdCudrNMUGIdq7WIGlvqcADsQ0wUSq6GW7oNs
	gpF4Qtfamak8FV7OoMxmMfQxc9YbcndobuXMfv7i7DLnSnvdevmjbrTjQpipvqHHwwjablzmpgu
	BXvPiWSrC1xLXQ1HET+/Dv1NiYWL1kX0W41midqpdImrcRbzRK3ly4MbXWEtdl8QUkc8xvnnhAR
	gWT4WUDhi9rJIzblXf7Jtu3H/w0Nz6lPVf/snRPsds6gHwfoeRFXlB9+Zoti4ukovGGTKxcMexF
	vRi79rWKv8Eq+o1XzN9GOWTKFijQwvLzBgTAVCAtJKyfkQcZRPrkHM3sqDRHZg+q4TD5xEFkExr
	iJ4JyGUxmD7v100cmMCN3J+Vl1vtnfUleINZLzQYkcTdOllpF5RaSw7HoIDaEEXJspCJ1iz29i5
	8nVBZfWcv6k4lHrdCghJU7gCwxcXhPg7LV77lF0O6tAj4ex+dgm4DowPU
X-Received: by 2002:a05:701a:cc4f:20b0:1b6:2d54:4045 with SMTP id a92af1059eb24-1b62d544142mr3072349c88.38.1797234318768;
        Sun, 13 Dec 2026 23:45:18 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm12655039c88.11.2026.12.13.23.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:45:17 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Mel Gorman <mgorman@techsingularity.net>
Cc: Austin Schuh <austin.linux@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Seiji Nishikawa <snishika@redhat.com>,
	Mian Yousaf Kaukab <ykaukab@suse.de>,
	LKML <linux-kernel@vger.kernel.org>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3] sched/rt: Do not account migrate-disabled tasks as pushable
Date: Sun, 13 Dec 2026 23:45:13 -0800
Message-ID: <20261214074515.3753383-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <av9x3iMaKhtByVzM@techsingularity.net>
References: <20261113160655.2909479-1-mgorman@techsingularity.net> <20261117152026.GI1813469@noisy.programming.kicks-ass.net> <20261117152414.GG1922751@noisy.programming.kicks-ass.net> <av1q-2D_tdi9oNEj@techsingularity.net> <av7Pj6uBsSVAoxbZ@techsingularity.net> <20261119150812.GT2668200@noisy.programming.kicks-ass.net> <20261119151739.GF2669272@noisy.programming.kicks-ass.net> <20261119152827.GG2669272@noisy.programming.kicks-ass.net> <20261119164050.GJ1922751@noisy.programming.kicks-ass.net> <av9x3iMaKhtByVzM@techsingularity.net>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============8454067333056122957=="
Content-Transfer-Encoding: 8bit

--===============8454067333056122957==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Thu, Nov 19, 2026 at 11:34:18PM +0000, Mel Gorman wrote:
> On Thu, Nov 19, 2026 at 05:40:50PM +0100, Peter Zijlstra wrote:
> > I'm not sure changing this is going to be 'trivial', so perhaps
> > sprinkling more is_migration_disabled() is the simple solution for now.
> > Dunno.
>
> For the spurious IPI thing sure, but I still think the RT_PUSH_IPI
> check is necessary as well just because deadline doesn't even have a
> PUSH_IPI.

A data point for that from PREEMPT_RT, where a task preempted inside a
spinlock_t section is migrate-disabled. The !RT_PUSH_IPI pull path you
kept is now the only thing that pushes rq->curr away so that such a
task can run. With RT_PUSH_IPI, the default on PREEMPT_RT, that
fallback has been gone since dae5c0292080 ("sched/rt,dl: Skip
migrate-disabled tasks when picking a push candidate"): the pinned task
waits until rq->curr sleeps, even with other CPUs idle. v3 doesn't
change that.

We hit this on a Jetson Orin (6.18.59-rt, with the 6.18.53 backport of
dae5c0292080). A FIFO 5 task preempted this way by a FIFO 6 CPU hog
waited up to 133 ms with two of six CPUs idle. 15 of 34 test runs went
over 10 ms, against 0 of 10 with dae5c0292080 reverted.

The attached reproducer needs no kernel changes: a FIFO 5 victim
sending UDP over loopback, a FIFO 6 hog spinning in 15 ms bursts on its
CPU, and a FIFO 1 ticker on each other CPU standing in for IRQ threads.
x86_64 VM, 4 CPUs, PREEMPT_RT, tip/sched/urgent (da4a6f99fd04), 20 s
runs.

Victim stalls over 5 ms, three runs:

  kernel                          stalls            longest
  tip/sched/urgent                303, 319, 305     15.1 ms
  + v3                            318, 314, 313     15.4 ms
  tip, NO_RT_PUSH_IPI               0,   0,   0      2.7 ms
  + v3, NO_RT_PUSH_IPI              0,   0,   0      3.0 ms
  + revert of dae5c0292080          0,   0,   0      2.2 ms
  + Josh Lafleur's 2/2 [1]          0,   0,   0      1.5 ms

IPIs and stopper runs, two runs (CAL counts the push IPI on x86):

  kernel                          stalls     CAL            stopper
  tip/sched/urgent                298, 299   14568, 14473   192, 200
  + v3                            288, 308    1345,  1208   208, 185
  tip, NO_RT_PUSH_IPI               0,   0    1485,  1777   850, 868
  + v3, NO_RT_PUSH_IPI              0,   0    1685,  1541   879, 858
  + revert of dae5c0292080          0,   0    2497,  2631   869, 833
  + Josh's 2/2                      0,   0    2664,  2325   886, 849

Every stall is the pinned victim waiting out a whole burst. With
NO_RT_PUSH_IPI, the pull path finds the migrate-disabled task and the
stopper pushes the hog away, which matches the WARN you saw fire there.
So as far as I can tell, an unconditional is_migration_disabled() check
in enqueue_pushable_task() would bring the same stall to the
!RT_PUSH_IPI path too.

dae5c0292080's equal-priority loop, reproduced with it reverted
("seiji" mode), two runs:

  kernel                          waited out / stuck   CAL            stopper
  tip/sched/urgent                313/314, 330/331     17417, 18114       1,     2
  + v3                            310/311, 316/317      1486,  1474       4,     2
  + revert of dae5c0292080        325/326, 311/312     17744, 17003   14296, 13626
  + Josh's 2/2                      0/281,   0/298      4492,  4612     281,   302

Josh's series removes the stalls and most of the IPIs, with one stopper
run per stuck cycle, and doesn't bring the loop back. v3 removes most of
the IPIs but not the stalls. Could the two be looked at together?

[1] "[PATCH 0/2] sched/rt: Restore the PUSH_IPI fallback for migration
    disabled next_task", 2026-11-23,
    https://lore.kernel.org/r/20261123-migrate-on-ipi-v1-0-eacfe7e4b808@outlook.com

The reproducer and the analysis were done with an LLM coding agent
(Claude) and reviewed by me; the Orin numbers are from our own hardware.
The v3 and Josh's kernels were built from the patches as posted.

Thanks,
Austin

--===============8454067333056122957==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="rt_pinned_push.c"
MIME-Version: 1.0

// SPDX-License-Identifier: GPL-2.0
/*
 * Reproducer: an RT task preempted while migrate-disabled must not wait out
 * a higher-priority task when other CPUs are idle.  The scheduler should push
 * the running task away instead (push_rt_task() falling back to rq->curr).
 *
 * The victim (SCHED_FIFO 5) sends UDP to itself over loopback.  On
 * PREEMPT_RT most of that time is spent in BH-disabled and spinlock_t
 * sections, which are migrate-disabled.  The hog (SCHED_FIFO 6, any CPU)
 * keeps going back to the victim's CPU and spins in bursts there.  When a
 * burst preempts the victim outside such a section, the victim is pushed to
 * an idle CPU.  When it preempts it inside one, only pushing the hog away
 * lets the victim run.  A stall as long as a burst means nothing was pushed.
 *
 * That push is driven by RT balancing on the other CPUs: when an RT task
 * sleeps there, the CPU pulls, and with RT_PUSH_IPI it asks the overloaded
 * CPU to push.  On a real PREEMPT_RT system IRQ threads and timers do this
 * all the time; here a FIFO 1 ticker on each other CPU sleeps every 1 ms.
 *
 * Needs root and a PREEMPT_RT kernel with at least 3 CPUs, otherwise idle.
 * With "equal", each burst is followed by another at the victim's own
 * priority: a pinned task queued behind an equal-priority rq->curr, the
 * case where pushing rq->curr used to loop on the push IPI.
 *
 * With "seiji", the hog builds the state from commit dae5c0292080's
 * changelog on every kernel: it wakes at FIFO 6 pinned to the victim's
 * CPU, so nothing can push it, and preempts the victim for 2 ms.  Then it
 * drops to the victim's priority, which keeps it running at the head of
 * the queue, and allows every CPU: a pinned task queued behind an
 * equal-priority rq->curr that can move.  The test reports how long the
 * victim then waits, counting only cycles where it was really stuck.
 *
 * Usage: rt_pinned_push [seconds] [noticker] [equal|seiji]
 * Exit: 0 if no stall over STALL_LIMIT_US, 1 if there was, 4 to skip.
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <netinet/in.h>
#include <sched.h>
#include <signal.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/utsname.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define CPU		1	/* where both tasks keep meeting */
#define VICTIM_PRIO	5
#define HOG_PRIO	6
#define BURST_US	15000
#define WORK_US		40000	/* victim works this long, then sleeps */
#define REST_US		10000
#define STALL_LIMIT_US	5000	/* well under a burst */
#define TICKER_PRIO	1
#define SEIJI_P1_US	2000
#define TICK_US		1000

struct shared {
	volatile int hog_running;
	volatile int stop;
	volatile long bursts;
	volatile int equal;
	volatile int seiji;
	volatile long long last_iter;	/* victim's latest iteration */
	volatile int in_work;		/* victim is in its work loop */
	volatile long long p2_start;	/* seiji: equal-priority phase began */
	volatile long long first_after;	/* victim's first iteration after it */
	volatile long cycles, stuck, waits_over, max_wait;
};

static int marker_fd = -1;

/* Note an event in the ftrace buffer, if tracing is there. */
static void mark(const char *fmt, ...)
{
	char buf[128];
	va_list ap;
	int n;

	if (marker_fd < 0)
		return;
	va_start(ap, fmt);
	n = vsnprintf(buf, sizeof(buf), fmt, ap);
	va_end(ap);
	if (write(marker_fd, buf, n) < 0)
		marker_fd = -1;
}

static long long now_us(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1000000LL + ts.tv_nsec / 1000;
}

static void die(const char *what)
{
	perror(what);
	exit(1);
}

static void set_fifo(int prio)
{
	struct sched_param sp = { .sched_priority = prio };

	if (sched_setscheduler(0, SCHED_FIFO, &sp))
		die("sched_setscheduler");
}

/* Move to CPU, then allow every CPU again, staying on CPU for now. */
static void go_to_cpu(void)
{
	cpu_set_t one, all;
	int i;

	CPU_ZERO(&one);
	CPU_SET(CPU, &one);
	CPU_ZERO(&all);
	for (i = 0; i < CPU_SETSIZE; i++)
		CPU_SET(i, &all);
	if (sched_setaffinity(0, sizeof(one), &one) ||
	    sched_setaffinity(0, sizeof(all), &all))
		die("sched_setaffinity");
}

static void sleep_us(long us)
{
	struct timespec ts = { us / 1000000, (us % 1000000) * 1000 };

	while (clock_nanosleep(CLOCK_MONOTONIC, 0, &ts, &ts) == EINTR)
		;
}

static void ticker(struct shared *sh, int cpu)
{
	cpu_set_t one;

	CPU_ZERO(&one);
	CPU_SET(cpu, &one);
	if (sched_setaffinity(0, sizeof(one), &one))
		die("sched_setaffinity");
	set_fifo(TICKER_PRIO);
	while (!sh->stop)
		sleep_us(TICK_US);
	exit(0);
}

static void pin_to_cpu(void)
{
	cpu_set_t one;

	CPU_ZERO(&one);
	CPU_SET(CPU, &one);
	if (sched_setaffinity(0, sizeof(one), &one))
		die("sched_setaffinity");
}

static void allow_all_cpus(void)
{
	cpu_set_t all;
	int i;

	CPU_ZERO(&all);
	for (i = 0; i < CPU_SETSIZE; i++)
		CPU_SET(i, &all);
	if (sched_setaffinity(0, sizeof(all), &all))
		die("sched_setaffinity");
}

static void hog_seiji(struct shared *sh)
{
	set_fifo(HOG_PRIO);
	srand(getpid());
	while (!sh->stop) {
		long long p1, end, wait;

		pin_to_cpu();
		sleep_us(5000 + rand() % 35000);
		sh->hog_running = 1;
		p1 = now_us();
		end = p1 + SEIJI_P1_US;
		while (now_us() < end)
			;
		sh->cycles++;
		/*
		 * Stuck only if the victim was in its work loop, not asleep,
		 * and made no progress at all.
		 */
		if (sh->in_work && sh->last_iter < p1) {
			sh->stuck++;
			sh->first_after = 0;
			sh->p2_start = now_us();
			mark("P2 start hog=%d victim=%d", getpid(), getppid());
			set_fifo(VICTIM_PRIO);
			allow_all_cpus();
			mark("P2 dropped");
			end = sh->p2_start + BURST_US;
			while (now_us() < end)
				;
			wait = sh->first_after ? sh->first_after - sh->p2_start
					       : BURST_US;
			mark("P2 end wait=%lld", wait);
			if (wait > STALL_LIMIT_US)
				sh->waits_over++;
			if (wait > sh->max_wait)
				sh->max_wait = wait;
			set_fifo(HOG_PRIO);
		}
		sh->p2_start = 0;
		sh->hog_running = 0;
		sh->bursts++;
	}
	exit(0);
}

static void hog(struct shared *sh)
{
	if (sh->seiji)
		hog_seiji(sh);
	set_fifo(HOG_PRIO);
	srand(getpid());
	while (!sh->stop) {
		long long end;

		/* Sleep on CPU so that the wakeup preempts the victim there. */
		go_to_cpu();
		sleep_us(5000 + rand() % 35000);
		sh->hog_running = 1;
		end = now_us() + BURST_US;
		while (now_us() < end)
			;
		if (sh->equal) {
			set_fifo(VICTIM_PRIO);
			end = now_us() + BURST_US;
			while (now_us() < end)
				;
			set_fifo(HOG_PRIO);
		}
		sh->hog_running = 0;
		sh->bursts++;
	}
	exit(0);
}

int main(int argc, char **argv)
{
	struct sockaddr_in sin = { .sin_family = AF_INET };
	long stalls = 0, near = 0, iters = 0;
	long long max_gap = 0, end, deadline;
	int secs = argc > 1 ? atoi(argv[1]) : 20;
	bool noticker = false;
	int a;
	struct shared *sh;
	socklen_t len = sizeof(sin);
	char buf[64] = { 0 };
	int fd, cpu, ncpu, nkids = 0;
	pid_t pid, kids[64];

	if (geteuid()) {
		fprintf(stderr, "needs root\n");
		return 4;
	}
	ncpu = sysconf(_SC_NPROCESSORS_ONLN);
	if (ncpu < 3) {
		fprintf(stderr, "needs at least 3 CPUs\n");
		return 4;
	}

	marker_fd = open("/sys/kernel/tracing/trace_marker", O_WRONLY);
	sh = mmap(NULL, sizeof(*sh), PROT_READ | PROT_WRITE,
		  MAP_SHARED | MAP_ANONYMOUS, -1, 0);
	if (sh == MAP_FAILED)
		die("mmap");

	fd = socket(AF_INET, SOCK_DGRAM, 0);
	sin.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	if (fd < 0 || bind(fd, (struct sockaddr *)&sin, sizeof(sin)) ||
	    getsockname(fd, (struct sockaddr *)&sin, &len))
		die("socket");

	for (a = 2; a < argc; a++) {
		if (!strcmp(argv[a], "noticker"))
			noticker = true;
		else if (!strcmp(argv[a], "equal"))
			sh->equal = 1;
		else if (!strcmp(argv[a], "seiji"))
			sh->seiji = 1;
	}

	pid = fork();
	if (pid < 0)
		die("fork");
	if (!pid)
		hog(sh);
	kids[nkids++] = pid;
	for (cpu = 0; cpu < ncpu && nkids < 64; cpu++) {
		if (cpu == CPU || noticker)
			continue;
		pid = fork();
		if (pid < 0)
			die("fork");
		if (!pid)
			ticker(sh, cpu);
		kids[nkids++] = pid;
	}

	set_fifo(VICTIM_PRIO);
	deadline = now_us() + secs * 1000000LL;
	while (now_us() < deadline) {
		long long prev;

		while (sh->hog_running)
			sleep_us(1000);
		go_to_cpu();
		sh->in_work = 1;
		prev = now_us();
		end = prev + WORK_US;
		while (prev < end) {
			long long t, gap;

			if (sendto(fd, buf, sizeof(buf), 0,
				   (struct sockaddr *)&sin, sizeof(sin)) < 0)
				die("sendto");
			while (recv(fd, buf, sizeof(buf), MSG_DONTWAIT) > 0)
				;
			iters++;
			t = now_us();
			sh->last_iter = t;
			if (sh->p2_start && !sh->first_after && t > sh->p2_start)
				sh->first_after = t;
			gap = t - prev;
			if (gap > max_gap)
				max_gap = gap;
			if (gap > STALL_LIMIT_US)
				stalls++;
			else if (gap > 1000)
				near++;
			prev = t;
		}
		sh->in_work = 0;
		sleep_us(REST_US);
	}
	sh->stop = 1;
	while (nkids--) {
		kill(kids[nkids], SIGKILL);
		waitpid(kids[nkids], NULL, 0);
	}

	printf("%ld hog bursts of %d us%s, %ld victim iterations\n",
	       sh->bursts, BURST_US,
	       sh->equal ? " (then as long at the victim's priority)" : "",
	       iters);
	printf("victim stalls over %d us: %ld, 1-%d us: %ld, longest %lld us\n",
	       STALL_LIMIT_US, stalls, STALL_LIMIT_US, near, max_gap);
	if (sh->seiji) {
		printf("seiji: %ld cycles, victim stuck in %ld, waited over %d us behind the equal-priority hog in %ld, longest %ld us\n",
		       sh->cycles, sh->stuck, STALL_LIMIT_US, sh->waits_over,
		       sh->max_wait);
		if (!sh->stuck) {
			printf("SKIP: the victim was never stuck\n");
			return 4;
		}
		printf("%s\n", sh->waits_over ? "FAIL" : "PASS");
		return sh->waits_over ? 1 : 0;
	}
	if (!sh->bursts) {
		printf("SKIP: the hog never ran\n");
		return 4;
	}
	printf("%s\n", stalls ? "FAIL" : "PASS");
	return stalls ? 1 : 0;
}

--===============8454067333056122957==--
