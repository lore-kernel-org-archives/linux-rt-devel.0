Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462496;
	b=kq6RwFCWR+it0bTuqvPJg6RfANEFO+iLi3QiodZX3cbaGemrDjmm967SEI7N2U8fsf4M
	 YZGB4vAMHiU6Mt0DQdJ6giyf9Aug+W4JFx9+RbKjtsAv0Cd0n25OxQ84UwZeVjB2aV+j2
	 bC6d+z2/tBqZPB2pdhvhqUMVeAXpzyL/NwwDp7naAELW2Sw+eG+cYzrI1Bm9oadxiDRVW
	 2ou891vJuCNRYjjdlInZBn8Py8yrIIbQE0/BLOjcbCgCFbD3UtYrzGXr1Vs35NFweWAb4
	 +DxIN5hUAQFsycrFx2RmUBe05IhUXqpUfF8BPGKVagUKC+vS8KjsFtI/VjE+hAhgGCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
	b=Bg/e6M8SwbykaaI9Sx+3h/mSKz0Za65T6AGINP416uNPm6T1Y2LF12lY+6pOPmFQb1av
	 /y8DozPF+eq1Eq4P1BGlg9gap1PoTg/eXxdyNESqTRXBuK/hYTEWTbbZYcAYn6zXjoRrr
	 mFs1Zc9nJ5caxROcJ333Wb63GvRFA1W6LZ1ymNwTGhm8dqYPpg1PWbn5BqnIW3Lmqr2E+
	 44sm0HIZ1b3+On6pzuuWelzvAtQ5ca6/vpgZynRAKkhR8BrvYoOcpxDMX3GIKwoCcrAaK
	 BPHNxZhx5aDiM3nxUeJMwXXaKFyqXFfZ0YBEOqqnBVY7bZZYKgKzh0mT8t02fla8iYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PRzmomlQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A0606A320
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 23:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PRzmomlQ
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so33221b3a.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 15:08:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797462495; cv=none;
        d=google.com; s=arc-20260327;
        b=pRzlzZnsfj89CD2P+Rg8lGgU3r2jf5hmCFhfWaPJ6tuYqAKsKAe2Tuy2lCtABfvZnC
         j34dwyO+DhydOC8YPZIl5aJZFYWb8R9gRoQxjTGNFUvbtW8ZM2OuGk4Q9laKZqpLPomA
         IlMnM3QJe7D2NW3S9aH3hDoiRsbjQ0rhzhmnAZaKkHMiSbtijRvakeN3ILr6WJvb6Cgn
         INux+CyoHeRyevG1Y+LVUAJjfAA96dgcp2z3JxzLHHfRmxmdTHwDbUTa8KkM0MvMKOfx
         HTrXwBTzKXD1OTeljE7xyaVBVna44LDm1Y7WyKlge0K3mu9R6aCfmOw5w4ZYyg2Wf5vP
         QZ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        fh=EayPtGEZvV3DXUhzpsMEV8il0CZb9ANv0OfT+VsL/1M=;
        b=YVg+jA59Lvng9FrR4KRWk1BzKjEwoiYpbbxvgnmmZhtnHFbWC76P1ui2TYEXc8E0cu
         3CVvJJ5hy3bchiqyEl2ZN4VY/wSq1I9h0Qzunm3nJrrq2Se+QgKoK+KxWDpScOrmoUyd
         Fig0SoW2yJ4mOwiUA7fj3y3yyzjbu4waiWIncsB65GatX9jM7DLyizEgW5N7izPxuKhM
         p3iw17HDyi0Iv6vGz7JiEp2anl7rQaTH/nF9apBTohpL3W6mEhcL6Q/d8rWsXhIO79Co
         okCbfK1131vK0jp6Cv+b97SbmzqQvqMw8IBU4OUf4FSVT5C3P5MeWOgrYyCOnMwKY5XB
         LW0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797462495; x=1798067295; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        b=PRzmomlQEAkDfMxYUaIH3RL39hQhqivP1DI4bYq+gSgvwqLNKvZO/dACWpDXX2RDVr
         mx0Eg143KKAHMpzbwqtB1OeSZ+E0wKzJVeq/ugKg0M+3vVkB/hAoX3QU3FnCe+roXlZj
         A8Sd9POe/W/Du/zQHbtCFiTeStJ53v/MDkUx8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462495; x=1798067295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        b=Jm07OYVAMHzntx1ey6yggmSIhYGRWm/ScCnL2IKPAXyQWhdHog6maCwOAjkxZQ1Pea
         nkASPYTSaQcj4m3HH+w8esHVeIuvxAcrSLsdUvavGJWtbxsD3Ynr8FCF6lo2LwdiLd13
         ZDRupqMgDiqHSkryEiu7aHOgdtuRBS2qZxXw2lFIwdpLM9b5MWR7ckgF4xK7HXXJcfJC
         nrZagOKjdsCIOb0vScxQ9ZpsaNCEOrpRAPdI0ElExaahi/BPifDsndMylxbUhy/utI/z
         gJTuwCBluRhWRYEi1WOL0kkrJHg9cESfuBKxibtwT5lbwatNtZFxEbsmpBrRTBPG3CVE
         EF0g==
X-Forwarded-Encrypted: i=1; AL+hErFd1zNx2Xz6erld6SyrnAWeswolI6z3aCaed9vq6oms3PZmvpG9g9869XoJcS8T7uybCXlt0MUmJKjKsuj9EQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6qVuU6Srwb25KnY6pcm+iDmQLuQZrJ1YtIJ+7+I3y8rZwF8gy
	votY0/gv+NVUFaniEdnB1NT6w1egJb9cs7VkEXxzxtYU6+ElMeC4B22WgPhiEg3/skUsqtcI706
	tRVHjTPoEu+Sz2GQVn4fs46mjmGDjUtjQs7zZ1F9Es/uRuV4zycBDr3GH
X-Gm-Gg: AZFdTZeVXE9BQKhhllce6CbjX7dJ1/RY9t/wtkEJPG6YXCgOtyCFuXaHN/IHn6j6lUT
	F6YwMChp7Uy38PFWXVtVl5CfBl40NQa4OnDgCHGFNM1Z/LsInwOFqSZA3VOCwEz7gVWwDjkb3nm
	rW31sy0ho7wgMo533UsRJHDZXtuJzJtojBQ5x8RkMtjpcjGplHhcO6Hnh5ridf22nCAApg9pER6
	4p6uNKJptEFms4lYPv1W4js5ewpa3rHCb7HUZwBnxrrTCRWkw8BNox4fLIMmzFDv7MkT6g1xAuF
	BsgL4s1Ye1oBOkhjQNVfWN2RQuyz2/8ihpetiyt/ums4pkJmH8ML/kadS8AbU1XjVDcIDPfKWZG
	vyA4ujIV82ef+S8Qc6fMjMkvXo2Bwt4tgESxDvJfWN/mScUTcIgd2K6ikXJ07cX+Uadjhj2yAiw
	IwqN/coLNuuvsJY7B4UkHzUHlBtdC7PQx2aMO6zlhuT+P4ABSK9kWOJOs8I6SHpBs6S7ftSWW0A
	PFx5xST5uEvQdQqScxCTlG3czAdgCVAZB/GXtdryRzSTHGIhg==
X-Received: by 2002:a05:6a00:6ca5:b0:8e0:d02a:bba6 with SMTP id
 d2e1a72fcca58-8f08cb1bf2amr3230729b3a.41.1797462495504; Wed, 16 Dec 2026
 15:08:15 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com> <179746008358.3136.6539067553102843364@kernel.org>
In-Reply-To: <179746008358.3136.6539067553102843364@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 18:08:01 -0500
X-Gm-Features: Aa3M54p17jdcQJaXBNAOHMvRh6z_tksjWkLT0JqT1uGq0xQqFiLZQFjH-_d5r3A
Message-ID: <CAM0EoM=990_6jf=C7_w-TUxoz1LU4gb1nMtAgjL9Cu3BXyrRdQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	victor@mojatatu.com, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:28=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch's Fixes: tag is too narrow for one of the three bugs
>   its own commit message lists.

I disagree. The older tree (pre-20d677d389e7) carry per-CPU slot, but
not the lock regression (RT deadlock, recursive-lockdep  lock splat,
bh_lock/root_lock inversion do not exist there).
So i dont see how two Fixes tag help backporting at all.. to backport
to the older tree would require a much different patch.


cheers,
jamal


> --
>
> net/sched: sch_frag: keep the fragment state off the per-CPU lock
>
> This patch drops the per-CPU sch_frag_data scratch and its nested-BH
> local_lock. The fragment state now lives in an on-stack sch_frag_state
> that embeds the fake dst, and sch_frag_xmit() gets it back from
> skb_dst() with container_of(). Re-entry through dev_queue_xmit() then no
> longer recurses on the lock or overwrites shared state.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Link: https://lore.kernel.org/netdev/179724002276.3136.131362760413530522=
47@kernel.org/
>
> > - on non-RT the nested call overwrites the shared state, so the outer
> >   fragment loop resumes with the inner call's dst, cb and L2 header.
>
> [ ... ]
>
> > The fake dst has always been per call; only the bookkeeping attached to=
 it
> > was per CPU.  The scratch and the re-entry path came with the fragment
> > support, so they predate the anchor; the nested-BH locking change turns=
 the
> > re-entry into the recursive-lock report and the RT deadlock, and is whe=
re
> > the root_lock inversion enters.
>
> [ ... ]
>
> > Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
>
> [ ... ]
>
> > Cc: stable@vger.kernel.org
>
> [Severity: Medium]
> Should there be a second Fixes: tag for the non-RT overwrite listed as
> the third issue above?
>
> The per-CPU struct sch_frag_data and the this_cpu_ptr(&sch_frag_data_stor=
age)
> scratch in sch_frag_prepare_frag() and sch_frag_xmit() come from
> c129412f74e9 ("net/sched: sch_frag: add generic packet fragment
> support."). So does the data->xmit() re-entry path.
>
> 20d677d389e7 only added the local_lock_t bh_lock, the
> local_lock_nested_bh() calls in sch_fragment() and the
> lockdep_assert_held() in sch_frag_xmit(). Its message also says it does
> not change behaviour for !PREEMPT_RT.
>
> The commit message here already says the scratch and the re-entry path
> predate the anchor. Because stable selection works from Fixes:, trees
> that have sch_frag but not 20d677d389e7 (for example 5.15, 6.1, 6.6 and
> 6.12) may not be flagged.
>
> Those trees would keep the case where a nested call through
> tcf_mirred_forward()->sch_frag_xmit_hook()->sch_fragment() overwrites the
> outer loop's saved dst, cb, l2_data and xmit.
>
> Could this add:
>
> Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment su=
pport.")
>
> or else explain why the older trees do not need the non-RT part of the
> fix?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-R0QC.v3.r0.20261214121019-1%40mojatatu.com
