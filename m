Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157798;
	b=s9iQgkfOkEH/2m0wvrCBMjPVgbUVFYkDwSuIKdt0J6CLV85rZogOWkiFlmd8ux9nftyR
	 YrgwaDmxzpczx5Fau+La1UKN6nqXWh/4z3bDtzwxu3pigclATvb2cbv7Tp5QU3IL8w7df
	 IFr0e9FDne/jF/oF2k8orRgRsVl4ns2vRXFjDe/I6ltqtwKgJTHpqYYaUgWoA0IGY0054
	 47CgQ4bSVuIEGsuApE2rUvln3zzoCI6Isc+1GBHKM5vXeYRBQg9bC/4uANKxH+ScMebCp
	 dls8L24zB+4G+lIlZ1QAmywLWJMNZXmjGOxHmw+MY1wvaXsZ3N5gk6XIhEQcyNA8wfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4XY5Uv5HXXkIq50BhOeg2vevdufEVFbIBTiVc+r6FlI=;
	b=H8JmfwdLAEiyJ15MP3iFe+JNu9dXAUTpDHxqA8mXf9Hv9ShrgqyjamSb/TGRLI5tbpCK
	 8DuaeG8llaLq2tZ7ZCvJQ4RpdxcYOMvEmIQPwA1XcwMX8VRSdCO8YyclZ0bc8z+M8eitN
	 aKWf/8KVOE0TzbPlMNTozaF9u1bN2DgF2CwzmUkqpQrW3JvClE72obXVZxrfyA5ZUfwii
	 E+9Q3JQragD/QpH/a3bYJwZgHBbQYWUOnRHxa6o5Pkb5nicjhHClooyeBgnFtesYXTJUM
	 0cwuEJjI4I5TBDUvXPPVAIya2sA58roNHEdgPGjNAmhXyQFcs7S2AFXXNASlO4AGHQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXITrrCq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A070E606A320
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 20:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A070E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXITrrCq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso9767615e9.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 12:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157796; x=1796762596; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4XY5Uv5HXXkIq50BhOeg2vevdufEVFbIBTiVc+r6FlI=;
        b=JXITrrCq9Tebk+ciL80WNvco/OFTvcI/pBx4SQEyzdW/VnubOiMdIwF7PbDh2p0xSv
         8dZkbbl4yPXOqj9/trJ67edw4x9PAeg2Ihp0c0sPmFej3BXqCakVhxnF4p48toHPqxcI
         r+1tppCAV75VYKa7SlCa2FYMNuaOUUZOJuukxjFmF5uk5mDcQwi0faDsrNGe6qa+y44t
         VQcRByWCgORdtPJGOkxbihOUgP+7iXIgkJaKTSS74fmV4M5wzCCTbzaudNCjiVBh+SxO
         oET6OrnCjFaXAkrIxzeKHLVEyEwTuPX3q8J65UCnSZ2JYMcOdKfOE+MLWJ7wds6xqdVz
         MbUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157796; x=1796762596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XY5Uv5HXXkIq50BhOeg2vevdufEVFbIBTiVc+r6FlI=;
        b=LwV4B6es3rPpVYEln+f9XZM46z66OxwudZiD9fmC1jRY6WnTmLpzpV5gfx+N5g1DID
         h1kPAitllEKOQsssYdBqulxFoZ4GL6ovwBbUAhFhyvTnKVlhOsTe1K5oXnGcLwjgCNx/
         IPxT3ACeW2J6lE2EIxMvnRyluBwb+hzyMTypuJZeEcVs6SSP+LRZrZRRYD/d73gsFfYx
         +QBc4wF8ysI6mTnNMlVMgkxCQA6ezFC4pL0AdOTspaozxMZQvTeI33ZeITrs8FRitGTI
         hSXQwxDrsh2bEssXiyQ+TmQkaE2DA6FwcZN2Za5XQZzfgnNfnaW5geIeFpeDJE4NXCIu
         MqIg==
X-Forwarded-Encrypted: i=1; AL+hErF8pkMKPN7fNHXFMpdV44gDtNvuwWCda282nVGKHLm0zaoMPlTjZ77BSejNMX9v2gnC1+UUbcg7TGiVqDeh5Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Gn6bsbi0mc7ir9BaYi7+BInbjEXo5fL96StVMkRXWHmwh2MlH
	oCqRQBkN/NxtwbiPK0AnGOi3Ha+UaRH/7mtgbdBxV7DoCdxA1h+IGXF5718UTA==
X-Gm-Gg: AZFdTZf1THwCDd70LUsFDuyuPNRwllEKa5dH4UwBbRNkcNNCmoMgpcNIBYkZtn8lJDW
	Zi/qnOeCvNTT40ZrYPxikPgzL02+FvqFE4tPW/AlTLtYett9skRPe4+s4TSDj8x2ggMvwYbE2Yj
	SzDp/SlpF3xVQLmzzkbcNdS9mIyHT6FNWF3KjnZ0k6ALMBFpURPlZ/b8LekMtpkJqvTz27+fOJs
	HskMzebgRc0spd/v59fYf2Xev6JKk9f14oR7uyD1FDchsks/hZiY9J7/DajPHeyysSo6USxy2pn
	gniDoNmCQlTGg4bzSx3Wn4UMJMnIhbIlO5dbERSWKpdiymrSc7PHcymOj5X77Ashq0vqYaqG/bZ
	tyDKDegucfCkQphwHaNRkZzbIQdj9KTU6IqEObNQDEgGxSVWwXbFCKw1TIGG8fM6Y8foovEAy59
	Le9/SIzr9nTbcsXVzq5D2sCSFrjRB40ua7DdkX1LLtJdKMx2PcwItjGz5fMHi+6x/gbP9PgxTm2
	sQZ/w4hynjvVk9YftHJdTVIzXFl1FSQxeWSDZo5iNAOzGbO1+W9toLnX4lbobI6R0g5qh0UxUiy
	TGSLAOyxSAunSKuJ3N+FYQzDWRGqnEh3cdW2CV4X95n5cwK0JiCK2Xg=
X-Received: by 2002:a7b:c011:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbb6319ba0mr209450885e9.2.1796157795784;
        Tue, 01 Dec 2026 12:43:15 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm69275393f8f.17.2026.12.01.12.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:43:14 -0800 (PST)
Date: Tue, 1 Dec 2026 23:43:10 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <aw8ixo21YMqkLQe9@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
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
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>

Hi Peng,

On Mon, Nov 30, 2026 at 10:27:27PM -0800, Peng Huang wrote:
> Hi,
> 
> High-priority threads (e.g. UI/render) can stall for tens to hundreds
> of milliseconds on shared rw_semaphores like mmap_lock or i_rwsem when
> preempted low-priority or SCHED_IDLE readers block a writer.  Outside
> PREEMPT_RT, rwsems have no PI, Proxy Execution covers only mutexes,
> and read-owners are anonymous.  This hits both servers (/proc/pid/
> cmdline, background MADV_COLD) and phones (nice -10 UI vs. background
> MADV_PAGEOUT on small cores, where we found it).
> 
> This RFC raises the fair load weight of contended rwsem holders:
> - Patches 1-2: per-task tracking of up to 4 held rwsems (no atomics);
>   btrfs untracks i_rwsem before cross-task io_uring completion.
> - Patch 3: pack top waiter priority into sem->count bits 3..8 (no
>   struct rw_semaphore growth).
> - Patches 4-5: apply boost in set_load_weight() (p->prio and PI
>   untouched); re-check queued holders on enqueue, preemption, and
>   tick; drop on unlock.
> - Patch 6: KUnit suite (16 cases, 20 tests).
> 
> Opt-in via CONFIG_RWSEM_SCHED_BOOST; disable at boot with
> rwsem_sched_boost=0.
> 
> Questions for this RFC
> ----------------------
> - Is per-task tracking + weight boost acceptable for readers, or
>   should this wait for Proxy Execution to cover rwsems?
> - Track readers and writers, or readers only (leaving writers to PE)?
> - Raw pointer slots (+56 B/task, explicit untrack) or a hash table?
> - Reweight via set_load_weight() (stays in cgroup share, moves PELT)
>   or a floor on flattened EEVDF weight (crosses cgroups, skips PELT)?
> 
> Known limits
> ------------
> - Weight is not PI; only runnable holders benefit (not I/O-blocked).
>   Queued holders wait up to one tick; at most 4 rwsems/task tracked.
> - Waiter priority is sampled on queue (so rwsem-to-rwsem propagates
>   when a boosted holder queues, but not across mutexes or futexes);
>   concurrent readers share the boost.
> - Under FAIR_GROUP_SCHED, boost stays within the holder's cgroup
>   share; a boosted SCHED_IDLE holder still yields to non-idle wakeups.
> - Under Proxy Execution, a fair task running for a non-fair donor is
>   linked only on its next enqueue or preemption.
>
> Results (mean high-priority waiter latency)
> -------------------------------------------
> - KUnit (UML, nice +19 reader + 4 nice 0 hogs, nice -10 writer):
>   1813 -> 50 ms (-97.2%, median of 3; control 1.77-1.81 s).
> - QEMU x86_64 -smp 4 (TCG), mmap_lock, same setup (10 runs):
>   445.8 -> 8.7 ms within one image (-98.1%, max 14.9 ms, 0/200 > 16 ms;
>   BASE 394.4 ms, TCG shifts up to 20% across images).
> - ARM64 phone (older 6.18 backport), mmap_lock, nice -10 vs. 7 hogs:
>   46.95 -> 8.89 ms (-81.1%) unpinned, 229.5 -> 19.4 ms (-91.5%) mid.
> 
> Costs and non-results
> ---------------------
> - UML uncontended fastpath (boost=0 -> 1, median of 3): read 16.9 ->
>   20.2, write 17.1 -> 19.8, nested read 16.9 -> 21.8 ns/op; boosted
>   holder cycling an unrelated rwsem: 28.5 ns/op.
> - Tick scan: walks up to 16 queued holders per tick under rq->lock
>   (round-robin, up to 4 sem->count reads each); not measured alone.
> - Waiter prio rescan: O(1) when waiters share priority; losing a sole
>   top waiter rescans remaining waiters under wait_lock (O(waiters)).
> - QEMU (boost=0 -> 1, 10 runs): madvise +2.4%, mprotect +1.4% (+0.4%
>   median); equal-priority contention -4.3% mean, -5.6% median
>   (196-240 ms on vs. 195-268 ms off).
> - ARM64 (same backport): madvise -2.2%, mprotect +0.2%; boot-time
>   hackbench +6.6% and pipe +0.2% (settled -8.7% and -0.7%);
>   equal-priority contention -10.6% mid-pinned, -2.8% mean / +12.1%
>   median unpinned.

...

> - Browser warm launch from zRAM (same backport, 22 vs. 23 runs):
>   +2.4% (p=0.45); holders spent 91-96% of inversion in D state (I/O).
> - Reader count loses 1 bit (22 bits on 32-bit, > PID_MAX_LIMIT).
>   Memory: +56 B/task_struct, +16 B/rq.

Well if that is the case I can't see increasing the weight would help
atleast on this browser thing.

Even Proxy Exec. wouldn't help that much. You can't make a sleeping
task run earlier while it is sleeping.


But aside from that if we really want this, I think it would be better
to try to make this compatible with Proxy Exec. rather than
trying to implement a new mechanism, no :-)?


Thanks!

Kayra
