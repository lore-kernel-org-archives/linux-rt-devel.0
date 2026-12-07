Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796624803;
	b=JrT3IemzzJ/Tpjq0onPXCayRtTmRxt0feGTmg9Y4pGNrPfMvNkBkf17F2jiD2VOkliD1
	 djRYeYacIA+e3cyT9fxZKFzxP6dPVxVUhlbZ52jGY2KrS96I/Q6MgsODYZ35Z/8WA7V08
	 lOz6EaLdFCaU+GgoaHfyIjta5VqBp01snmNNYWZO9v1llHsB9NGFLdVoq9Qt5DYily0+7
	 jyLekz8FHfJxkGmnsZ1zsirmTomY1zbOmcZw45/gjqaneWuSFzBz3rutZPw1X2An0cxlu
	 j6vODF3q00KJSbQHew6vkcd5sI4WkQHrkRGunaeZW1UDxSnmApJRUh8xCHpMVSnwUJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
	b=Q0WhaUWN2QbDNlkyQ5Zf+otIeCal7y27lyn9A/Rf+Ke9H6eFkHAOn16sBZgB/19qsw2x
	 AnpGPEu4pDMlP3mfu7ICG4Md0xK0C0aAziIJ0WxcrCdTOjVjtfe3veauYToHS1zAi5hGA
	 PusgQL9WUqdootNBf5wysiihtUNeSGm43D2WRBhsrKHxQVX/TcQ8yKyWCRskSL0iWrYU5
	 47cn4PYOBM8eEjSDBxidGJA9JaitFiD+aLRxz6xFnkeJe7CigC83OvwFnI0fSioDRHf+F
	 t+ENrttlwY6JKVPizOVZKdCu8LGE/aI7fmp8DXD+gCLRcz/bai65RQY0Y8YCkhf7poQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjvKx+1C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB48B606A31F
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 06:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB48B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjvKx+1C
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so25915385e9.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 22:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796624801; cv=none;
        d=google.com; s=arc-20260327;
        b=B6NdRxPGGKIveTfOORZXm8qy+eaCVgqY4d/MwDP7Le/w9GXzoIPRNkpGgHxlknafUo
         PwZFMfrJ11XeChbqAk86VyyyqR+pAlfeSIc3QfcVYL+yltzCviU3EW7gDvWbXfXfmNB0
         07htPzcZ6h35ChC3bHMQxZYNkZ+Cf8UCur2KbdpJINnsb1P0ucaF86cQLIDxcAthWMdI
         qA4ceUBkdpz51XgEsTLVnl0EWb+2rqOHgngOZgt2L0DRZV77pn/bKrnPBVLyHhZ5+AAn
         E5Ou5UdX4DeEb3s4vCb2DKsAc0ssvhmYFXp5yMQn4UIvnZE1gsuJvz4ViKmPp0PeLT6O
         UT8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
        fh=Aip9Le/f+qC30yJmi0GSnobyH0JfdwfVQBH/nlmS0jg=;
        b=LaxZsqXvui8YHfMQdg97mMdcqye9wysUP2x4FWNk10wG7W9h2FYUC0Iwyqq2HkA9CU
         OPTQaD6wdd6bJoWjXrafUP+TtGGjAs5JxdcJ5NvgYclkvlgcYpR0dzA6igAB/IhgI5kC
         HvCZREqc65vUGN3qpBvV/mXYSDAgNAhakfsQ9I6NL7z/koqK1ji6Dpd7dUiadAEZWXIG
         X83O0gigWESrreQFv//UVdNwct7vqIi7utFrc8eqoA/zYmfMMipvbocqd9IKegBwKi6T
         Mmp6LvhohwNMzylWZ3xBegYtpdUjsIU8QgCcK+k2RArolNgW5snvMs5AQB2UJU0j52tL
         96fA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624801; x=1797229601; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
        b=xjvKx+1CZBQhlCKAfEuz5Vl6I3wMcGsU/2uKG5ZwXE2upp5OPWj20aZBKPI8iz+kyV
         gZRjG4z2Eprarv4+m42HICdh9b3TXMxuyGCNQzK5VSsLLeSIBmCtYzqxw2FZmmQLYgrH
         0HNML6p6JPgmV+bkkF2fwE3CEE6rl1vh1f66RRTxImTIyNZJkINeAmQtUO/oliRwN2F6
         RGJsV5QD4+eQScNXu8w6oT643/U6FTtyVL1PWPaq3puUHenU0XwcP49ScijibvtfYEob
         ja9ZKyiU209xEiCpAU68tz0MkcwQQaqtnZNjIpia6kBETnHN/C0LXPMMP8/wjQMcBKnR
         2jvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624801; x=1797229601;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
        b=QDZkY2pFxoQUGYWGiSzKMGGPRRL3HVUazpYemEJNtj5pbaXnwOQCM5vC7IgvC6500Q
         DKsiWnSYICZ67Zwsbcl/EbO6kuHPPPFCFZOlyJJBuYlUVCbiDEkzYds9NfdujuI8TToS
         R5yuT2UL2Duk5H0B2fwVCU6Ca8Vg8Sv7YGPIe/V/Qv7qlXBEivVJHd51j2A2cdAH5F/p
         E9oBD7F6J/12d4DwKqmcNkMF51qC6W41auKCc5qYhJ2C9DXy4z1emrsx3W6gLnCs0MpK
         sPOrS3C6AmM40hXFqkkQ0MObyX0N52QwcAo91i6u+iMeuykaTs5HqAerppdiMjoKyuap
         WJEg==
X-Forwarded-Encrypted: i=1; AL+hErGuBqD/Zuw+1Ou1ZiM8TbGHU/g+VNzi8zxo65vM/xpttD8SvXRpYxxHdvdst2lRe6FFdlnGzA3O/Fa+T7IK9g==@lists.linux.dev
X-Gm-Message-State: APuU4Z83O/eKHatnqVawGxGVw5xm6R6xRZmGFLeIqB9+kVXSxKmPkps/
	muE9eB6QAd4BL6nZ60cSgvTmn8uBEM/3cPofq0QX1x9X9G28pidwNNExsdCGD8WXPxufIQkO45y
	r+aIEcB58y3MB/dhpH6V9P72rechJQhA=
X-Gm-Gg: AZFdTZf/rP1ae1S7vr7Dl5W3RUf2WTbKaDIoMZps9+iwm8k0RLbk/PMHD3pcgiMo61T
	52aBF4Ew8xCDxWsqY1nKlJytSNjVktSWTC66MEWfaza/nOgsIOICJTrNEMXRn7wuTp6rVjBugpI
	bEhAfrYo1KzqbG5+LlOU4bSVAa0zj3VIgtw0aVdnbTZVua/kDiUFEj1M72WNvXaKqNh62QJm7r8
	qst+TUGkbwxIsjSk3XxjAZqyZilVyWtI1JtJa3BQAhs7Ge3yatQs0/wBi+5QvYMm0d27YbjCGNh
	52X6It2du+f5S2Mk6BwtZMXWnC8bdXjKSlz7ZDYWd1pKrueahhCOy5SMWnWpLizv+dOf/2VejKU
	N4xToCw5bvERTxQWOQ1H/N+gmMzO4FIDLgl3minkQXh8vFd7/erRM/GBSJ36EbNIuS+bynoZWAt
	Z3BNhC4uun2A75
X-Received: by 2002:a05:600c:1993:b0:4a9:2a92:231f with SMTP id
 5b1f17b1804b1-4bbeb8795e6mr164742965e9.7.1796624801162; Sun, 06 Dec 2026
 22:26:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 22:26:40 -0800
In-Reply-To: <20261205084813.31396-1-sebastianchlad@gmail.com>
References: <20261205084813.31396-1-sebastianchlad@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Sebastian Chlad <sebastianchlad@gmail.com>
Date: Sun, 6 Dec 2026 22:26:40 -0800
X-Gm-Features: Aa3M54ooWPyrJ9fki8-vxclxNZcysqwfj5WbOzlMUv1Vi6ROYG3VMIC2kx1MCMA
Message-ID: <CAJCsO8fEhhuboswkZrxHdvAxkSOKp+gB_N8RGR7dC6utkiW-_Q@mail.gmail.com>
Subject: [PATCH] rtmutex: Initialize waiter::ww_ctx in rt_mutex_init_waiter()
To: bigeasy@linutronix.de, peterz@infradead.org, mingo@redhat.com, 
	will@kernel.org, boqun@kernel.org
Cc: tglx@kernel.org, longman@redhat.com, clrkwllms@kernel.org, 
	rostedt@goodmis.org, jwiesner@suse.com, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Ah, sorry, I just noticed that Mathieu Desnoyers has already submitted
a fix for this issue:

https://lists.openwall.net/linux-kernel/2026/11/08/741

It looks like my patch duplicates his work, so please disregard mine.

Sorry for the noise!

On Sat,  5 Dec 2026 09:48:13 +0100, Sebastian Chlad
<sebastianchlad@gmail.com> wrote:
> rt_mutex_init_waiter() does not initialize waiter::ww_ctx. Only
> __rt_mutex_slowlock_locked() sets it after initializing the waiter. The
> futex PI code uses on-stack waiters in futex_lock_pi() and
> futex_wait_requeue_pi(), which are set up by rt_mutex_init_waiter()
> alone, so their ww_ctx holds stale stack contents.
>
> On PREEMPT_RT, rt_mutex_adjust_prio_chain() relies on ww_ctx in two
> places:
>
> - [3] disables deadlock detection when the waiter the walked task is
> blocked on has a ww_ctx,
> - [6] converts a detected -EDEADLK into 0 when the original waiter has
> a ww_ctx.
>
> With a stale non-NULL ww_ctx the futex PI deadlock detection, which is
> enforced with RT_MUTEX_FULL_CHAINWALK, silently fails. The caller gets
> success instead of -EDEADLK and both tasks stay blocked forever.
>
> This was observed with the LTP ghostlock test (CVE-2026-43499) on a
> PREEMPT_RT kernel. It sets up a 2-task cycle and requeues the waiter
> with FUTEX_CMP_REQUEUE_PI onto a PI futex whose owner is blocked on a
> PI futex held by the waiter. The syscall returns 1 instead of -EDEADLK.
>
> In this case [3] clears detect_deadlock due to the stale ww_ctx and,
> as both tasks have the same priority, the walk terminates at the
> following equal priority check before it can reach the deadlock
> detection. [6] reads the same stale field and is affected in the same
> way.
>
> Initialize ww_ctx to NULL in rt_mutex_init_waiter(). The ww_mutex slow
> path keeps setting it after the initialization, so its behaviour does
> not change.
>
> Fixes: 6467822b8cc9 ("locking/rtmutex: Prevent spurious EDEADLK return caused by ww_mutexes")
> Fixes: a055fcc132d4 ("locking/rtmutex: Return success on deadlock for ww_mutex waiters")
> Signed-off-by: Sebastian Chlad <sebastianchlad@gmail.com>
> ---
> kernel/locking/rtmutex_common.h | 1 +
> 1 file changed, 1 insertion(+)
>
> diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
> index c38b7bdea7b3..1f56d40c3e66 100644
> --- a/kernel/locking/rtmutex_common.h
> +++ b/kernel/locking/rtmutex_common.h
> @@ -218,6 +218,7 @@ static inline void rt_mutex_init_waiter(struct rt_mutex_waiter *waiter)
> RB_CLEAR_NODE(&waiter->tree.entry);
> waiter->wake_state = TASK_NORMAL;
> waiter->task = NULL;
> + waiter->ww_ctx = NULL;
> }
>
> static inline void rt_mutex_init_rtlock_waiter(struct rt_mutex_waiter *waiter)
> --
> 2.51.0
