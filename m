Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798053377;
	b=Mu+Bcsn0g4IRQ603opVaRuUP/veMT1gVL7kFpUn6NDou9puaSqqYY9Cu752jkikEIxji
	 0x67/NPGTjh5WSV4QC1P3h9wxrFITtck675OZb3bq6tYbCy7zPVTNnns3B8gjIk5pp2GC
	 ZMoIezYLju7+Y4mX0qeLVl0tAfLcJi+NYqIS9AT30RPJ48OPjEg4FwFge7N+L5oL+NSDz
	 wji4AINFS2jf4YQNTRw7ugKbP0ePwyFpUkIf6tGlPmC6+be41xH6j5yNAtgRb0vM2+9/M
	 AJGoa2zxUOzJCUniDCr6RMVujtdA1VGy+AYpmjbL1HfA4caYAL2bO+D+IQHjrc6chOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
	b=LG/QThv5janyoo1aPq4/bAb1rbLEYczXsXDg/oYh2LF/j16F2WihaBX6gMt8arAJEZUE
	 VlN2dVh4/Xt2WBHyzza+zAT7lkEaOGSibXCbQZt0D1VhPPqHvHRRcLiArD89oMHDPFjn2
	 KDFxSnO52BGj2cZEEeEkxVygEWBtkoYFCSmLc+9iRgcHK410ABx6WSmH5qmUiOtfzxDF6
	 9JJoqSzxFx4jKBxyvJ7CaodsHPCYz9zhVB51uZpoC5ovUW3TX0NgVuew6utHdVV5wuloW
	 UdjTe77sKOy7NQ0ZD/zgzWYpJegrBNB4CeqlyqrELXCXERfbFOoNpTJ87WZ7FYCVS2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGimtMv3;
	arc=fail smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97714606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97714606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGimtMv3
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7763c26e0so8889855ad.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 11:16:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798053376; cv=none;
        d=google.com; s=arc-20260327;
        b=Q8m2pPlKN8+okenCVs1njg+7FNbLdDilBL3Sp9u2MoCgg4p9NCwHisqu1c5MmEkkU6
         9+6/WAcqB/jTrxEoYpD7eqxPykDqjm80vTQmblzWBvQgdRvYYxcqr0pQfhqJRarJbhWR
         aUG+9xZrOP25S/eBDKw0wp/fsCpeEHJumpmJ2y8LoC+1KUvdoHn7q28YmEU9WAcIfguz
         tyDT29zzoRSTW2S8w2Xu/eiYWKwc7bmLKYpjfEjHXRUx9hGn6bV7FGX4IhbiEWsRYR7n
         SLcX/m3AEd0OSvM7Hxfaj+K4mPjquttcUA/AD9o/MLG6zahzDKN2srf24Mu3l588FcMv
         pIsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
        fh=w99eG2uScc2PMaPFCYStH3360RhJCzgo3ZE6AUPNiB8=;
        b=KH4F1AFdVNdWBSFuu+6Rac/08mbTojZ2HPtO3cr6AnfdQLk5fAL4oa4biPPVetofiN
         jD3bH8mUu7GhkMplqh8k4fOsSBXWX1h/vhlnTAFZOzbOR7r3Q0nM/AwUZ6SFF6oAy9if
         OZAFV7y5pyS3kDtXWLHfLeHsF5XqCUAH4EgOG9vxB3V8AQZkiQuvfF7psdfWQkz+zke2
         yGAhU8aMsTRDrsYLWBdWU+Ybl2Bk0j2CV0NwhkasNsc+g2pla97sPeUaBGPYI+GK10Mb
         VRZmVOXJUCGbteauScXNvWaDEB7UkbuU97W5xHCPopXCT0IvhiH5wwNRvTY2C4VEBNJ6
         QakQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053376; x=1798658176; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
        b=hGimtMv3yIdH1bzblK85h1P6uiLQY770aVfd4NyXEW20NnKKFiMHffkbyUfNXn78Hm
         eMnrtzVCBE2ArAWAW2MFDf38b6t1yjEsU7XaUehTKJghGNbGIGETWwf9U0xoaQ3mhycW
         5Mv01rOaX45hqlqff+riY0mD1ieEoYQmzR5/Yik153D5olxRyWO9Stf4eF1HpBo23uYq
         IXXFhnbQjfvEj2qc7/tkiMYgc6MKsCgb1ZaJ+1BusyP94IzXs2STk/8MZfGmEXAI7BBY
         mZFBRsaflnEXSEqm6nT9UEduh/MeXjr3nd2ARjWlgGIM65OMg6kfYRleHXyZtak2GPAB
         dPMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053376; x=1798658176;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
        b=oJLSEr+5l75oxB7LIr20uzLzghns9ZtccLpdWJ660H2T3oOmx3hqWd1MxG2Tzyw3hC
         fGH2XVMR+ZJmEhTYwaYOJ2ruo72wQMJ5zXas6LXQouCCgbjp/FZOKr61AzKLFnepIFDB
         jSFckCIIoPbgv34MUoRSLnJ/oUWgaXJYSNBY9xB242wSTHUUAeQtIa7Wlc5RZdhR+gfB
         ic96QnPHnsKFscHxG+te81Pf0OFtSpJA9ZFH9ysZzdwRAqyfNgBa6nNbcB8Qp9tbS867
         PYMxHoJmHSKt7j6ydJ+fRWOjdOL+h80yretGJDUeIXmYdfDEv0JaoK9JXoGd9RqZaRFg
         peyw==
X-Forwarded-Encrypted: i=1; AL+hErEaof4gtO9SOT7j4k+aUSITWjqs0tOY9hu8/B6XGz9nMOlmKgQZDVBzDF0wz0YXLSUOs+AhjwyhKNGpkRNieQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGyknXzRlLJKabBCA8MmoU6XcncK3NRxeAto53CMKyibYLgiaDX
	4F99T72toqaZiyxf40niVz+58HQdMKM1fpmbQPgn/fg2UdRJ8Pu9JUD7ivZanqUR9/KUS/5qvVp
	2fsczBaDOkMV2gDU0ILyQ0F5t470bPLU=
X-Gm-Gg: AZFdTZe4pHjcw6i0dButxsRvGwl1qMejnikGt3LMtFJB6UkAxMAkarMtYvboXBossUC
	dUIH/DnQP5l2L1F49UKMrXmDk3MY/ATVVepNf+s3aNKfEnSp3PTPQ7A5yNwOGu1u2pyt2WKo0dd
	ETEd47+xCUXyZT1p2IHT7z9cs2zOkV6ER8xvpnG7N/JrKZbZhwWfoh4MAveP+dCVP/skSOK2igd
	nZQDr0WG8enQY5dQcxOV8kO71CR3g+r1A6Irjiy4RrIOH5Y5J0QIPmVjKz+q7aZKcuF4mgiXZ1W
	uZFqWyfopb/XOgNBHVRvcJA/Ia5t+M6T5YNq6xDY5RtTUFmtmILTnQHy2Tzr9J/480a2O9J9+3U
	7lsOfsBbrJfo7GNGbf5xFTTJOjveQ7Z3YECDtuphId36pQiuNuYOVg+oXw3Ieg4Z2EyI1sacMol
	b7uaaGtS4fLbXMn22oQ0gauKGogf1LH4Ya2bAW2Q==
X-Received: by 2002:a17:902:e54e:b0:2e8:e17d:c8c3 with SMTP id
 d9443c01a7336-2f7723891fbmr59550865ad.62.1798053375719; Wed, 23 Dec 2026
 11:16:15 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home> <20261222084104.iyJ2x4-5@linutronix.de>
In-Reply-To: <20261222084104.iyJ2x4-5@linutronix.de>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Thu, 24 Dec 2026 03:16:03 +0800
X-Gm-Features: Aa3M54p3VFg22pFHBhGDYUqK8GLh_MqTX5lkNC0HSuFGpqBJk5DUeroGDtHoWLA
Message-ID: <CAD_b053sp6XEdfbuHeJNkZ-m5NRSun4xV_58ptBrLKkuTjFBDw@mail.gmail.com>
Subject: Re: [PATCH] sched/cputime: Account for softirq preemption on PREEMPT_RT
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, 
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sebastian,

On Tue, Dec 22, 2026 at 4:41=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
> On !PREEMPT_RT you have a task running, a hard-IRQ comes in. The task is
> on CPU but is not doing "its" work but the hard-IRQ is served instead.
> After that the softirq-IRQ comes in and the task does nothing while it
> still on CPU. By looking at the time of a task we see how much time it
> spent doing its thing and how much did it do other things such serving
> hard- or soft-IRQ.
>
> On PREEMPT_RT we don't have the same situation. Hard-IRQs are mostly
> reduced to waking the IRQ-thread. This is accounted properly.
> Soft-IRQs never run as piggy-back on a user-task. Soft-IRQs run either
> at the end of the interrupt-thread or within ksofirqd/ktimers and
> *never* within an actual user task. Soft-IRQ does not steal time from an
> actual task that was on the CPU by chance.

Thanks for your comments. I agree that softirqs are no longer
processed on IRQ exit in the context of an arbitrary interrupted
task on PREEMPT_RT.

However, looking at __local_bh_enable_ip(), it seems that a user
task can still process pending softirqs inline when leaving the
outermost BH-disabled section in a preemptible context.

For example, in the __dev_queue_xmit() path, __qdisc_run() can
schedule NET_TX_SOFTIRQ via __netif_schedule() when its quota is
exhausted. The subsequent rcu_read_unlock_bh() could then lead to
__do_softirq() being called in the context of the sending task.

Am I missing something here, or is this the intended behavior on
PREEMPT_RT?

> Therefore I don't think this needs to be accounted somehow or we miss
> something.

>
> > Thanks.
>
> Sebastian

Even setting user tasks aside, I think the accounting issue addressed
by this patch still deserves attention.

With IRQ time accounting enabled, softirqs processed by ktimers and
forced IRQ threads are still accounted in irqtime_account_irq(),
which only excludes ksoftirqd from softirq accounting.

If a task serving softirqs is preempted or blocks and later resumes
without any intervening irqtime updates, the time spent running
other tasks will be incorrectly charged as softirq time.

This has at least two consequences:
1. It leads to incorrect CPUTIME_SOFTIRQ accounting in kcpustat,
   skewing the softirq time reported through /proc/stat.
2. The misattributed time is also added to irqtime->total and
   subsequently deducted from the task clock in
   update_rq_clock_task(). Since any excess IRQ time is carried
   over to subsequent updates, this can lead to under-accounting
   of other tasks' runtime and potentially affect scheduling
   decisions, e.g. by causing vruntime to advance too slowly.

I think this is worth fixing independently of how we decide to
account for softirq time in ksoftirqd and ktimers.

Thanks,
Yiyang
