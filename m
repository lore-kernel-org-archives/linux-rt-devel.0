Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426581;
	b=Tf5GV6vp67+DE8B0NdYSn+wxiqd1RODMZ/dyn9FjNnYaeNKVy6Ag412/Gw9vl+GMkHFW
	 4k0AM9VffVcv/JoKAbQYODF5vjK1Vwlv7Laq/cCDLU8RcPkVJqM5rJVGrIy+YiEY+bwxG
	 A+yDR3T3R0AK9JXu2qvLChDgPnuZnY+i/72SPhHLtYnKlwxD23kWXw+hPKPP8pNtunYTC
	 FWFMPVQRhhnHDdO8Ya+clRlOuElfrO0saZHBxbaFvD7P2o2+9q4nnpHpr3ye2SnCd/1Dn
	 rpPhAEjcpouXQmD826t660wZjAVufJAA6OeLYKU0KANrmbIq/KoYaVXcx9VZpJdKGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BZ3NoH8NrOtlsN7iIYU0UD2PXYThlwbCkcrmye4e1mM=;
	b=cUKcGW6jeD/S+kIAMCq06Jv3lKlnRNFeCLI27aNjEA9yrMeFafVqPdO9dKhgjOn292k2
	 Onq8j+9uz6JZTWIZ3BAyXEgeTebQT3hzceJAjssrsn1gI6ZLUwSI1c1MFrKWZxzmj1/mh
	 PDZkqCrtrQHXxo1wnE+uHZeJBJIo5a3uAnyyUBDRDOKudnS5sho4T8ccZVyAXy5p7J544
	 a7kQtZrC/duE24SanOe0Kxq836H/6XtIyXooLr3Xt6xPLFYirui8EFZ1XoocYpks5w2h7
	 qvAJ+FJCH0SsH36G8PQxrSEBLcKzfA01iLv9uhUJmjqjZ8NBxCGXTRop2/F/OgdXJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kww/VjJ5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F9E606A31D;
	Wed, 16 Dec 2026 13:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kww/VjJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C1C1F01562;
	Wed, 16 Dec 2026 13:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426581;
	bh=BZ3NoH8NrOtlsN7iIYU0UD2PXYThlwbCkcrmye4e1mM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kww/VjJ5aICAtm7gfUR18MuzuA795nAubsfm6fNrC/vkr9vZmlGIOvBdbllrrZj6v
	 FBzWnP2p/GcWNjrHs2I2qfmANWUBvBV2c9ekWWmX8HRyUUsZk0T0CA4RtTU2xbNnR8
	 wR14sgMWj1Ky2EcJ7MdmwdH0AEV0xu5cFHsUN/27bqJwm1odXJzTu9MgJKlCj244xs
	 7+nSIdlJOr1vlINRV6vjNxKnxvi1MKn7pNv07qcPU2O2tTCm5M83jT62Bivm7Nk+Pb
	 zDOwe8pHOii/+7ooRzVV0pqHgBixVfB91JN3sck1C2bQrNj8erLsStzbejfPDh5Zw2
	 h/KpUlTcCGqpw==
Message-ID: <sashiko-outbox-273047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 1/1] mm/filemap: wait for the xarray lock instead
 of spinning on a frozen folio on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Dong" <donghui@xiaomi.com>, linux-rt-devel@lists.linux.dev, "Matthew
 Wilcox" <willy@infradead.org>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>, tianxiaobin@xiaomi.com, xiaoyaoli@xiaomi.com, ningzuobin@xiaomi.com, ningbo1@xiaomi.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261215130927.1586-2-donghui@xiaomi.com>
References: <20261210114352.2936-1-donghui@xiaomi.com>
 <sashiko-outbox-263293@kernel.org>
 <20261215130927.1586-1-donghui@xiaomi.com>
 <20261215130927.1586-2-donghui@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:09:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/filemap: preemptible() guard allows PREEMPT_RT xa_lock
  deadlock in BPF
- [Low] mm/filemap: filemap_lock_xa_lock() locks xa_lock without
  xas_reload() check
--

commit 46c1df969e505fe3380c8d2fa4ec12ab88bb3f64
Author: Hui Dong <donghui@xiaomi.com>

mm/filemap: wait for the xarray lock instead of spinning on a frozen folio =
on PREEMPT_RT

On PREEMPT_RT, this commit makes the four page-cache lookup retry loops
acquire and release mapping->i_pages.xa_lock in preemptible contexts when
folio_try_get() fails, and annotates those loops with might_lock() for
lockdep.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..7d31857b6ec7f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1913,6 +1913,46 @@ EXPORT_SYMBOL(page_cache_prev_miss);
[ ... ]
> +static inline void filemap_lock_xa_lock(struct xa_state *xas)
> +{
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible()) {
> +		xas_lock_irq(xas);
> +		xas_unlock_irq(xas);
> +	}
> +}
> +
> +/*
> + * Tell lockdep up front that a lookup loop below may acquire the xarray
> + * lock on PREEMPT_RT.  Annotate only there and in a preemptible context:
> + * on !PREEMPT_RT the helper above is compiled out, and the xarray lock =
is
> + * taken with interrupts disabled there, so an unconditional might_lock()
> + * from a process context would trip the IRQ-state usage check.
> + */
> +static inline void filemap_lock_annotate_xa_lock(struct xa_state *xas)
> +{
> +	if (IS_ENABLED(CONFIG_PROVE_LOCKING) &&
> +	    IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible())
> +		might_lock(&xas->xa->xa_lock);
> +}

[Severity: High]
Can preemptible() remain true here when a non-sleepable BPF program runs
while mapping->i_pages.xa_lock is already held, causing a self-deadlock on
PREEMPT_RT?

On PREEMPT_RT, xa_lock_irq() maps to __rt_spin_lock(), which calls
rcu_read_lock() and migrate_disable() without disabling preemption or
interrupts.  Non-sleepable BPF tracing programs also enter via
rcu_read_lock_dont_migrate(), so preemptible() stays true:

__remove_mapping()
  xa_lock_irq(&mapping->i_pages)
  folio_ref_freeze(folio, refcount)
  __filemap_remove_folio()
    trace_mm_filemap_delete_from_page_cache(folio)
      __bpf_trace_run()
        ... -> build_id_parse_nofault() -> freader_get_folio()
          filemap_get_entry()
            filemap_lock_annotate_xa_lock()  <-- lockdep recursion splat
            folio_try_get(folio) fails
            filemap_lock_xa_lock()
              xas_lock_irq(&xas)             <-- self-deadlock

If a BPF tracer using BPF_F_USER_BUILD_ID (or bpf_dynptr_from_file())
attaches to that tracepoint and looks up the frozen folio in the same
mapping, xas_lock_irq() tries to acquire the rt_mutex already owned by
current, and rtlock_slowlock_locked() ignores -EDEADLK and loops forever
in schedule_rtlock().  With CONFIG_PROVE_LOCKING, might_lock() triggers a
recursive-locking splat on any lookup.

In addition, rtlock_might_resched() forbids blocking when
current->non_block_count is non-zero or on the idle task, neither of which
preemptible() checks.  Strictly lockless callers such as
freader_get_folio() may need an explicit lockless lookup path rather than
relying on preemptible().

[ ... ]

> @@ -1943,8 +1984,10 @@ void *filemap_get_entry(struct address_space *mapp=
ing, pgoff_t index)
>  	if (!folio || xa_is_value(folio))
>  		goto out;
> =20
> -	if (!folio_try_get(folio))
> +	if (!folio_try_get(folio)) {
> +		filemap_lock_xa_lock(&xas);
>  		goto repeat;
> +	}
> =20
>  	if (unlikely(folio !=3D xas_reload(&xas))) {
>  		folio_put(folio);

[Severity: Low]
Should filemap_lock_xa_lock() check that folio =3D=3D xas_reload(xas) before
acquiring mapping->i_pages.xa_lock?

In filemap_remove_folio(), truncation and invalidation delete the folio
from i_pages and release xa_lock before folio_put_refs() drops the
refcount to zero.  Because rcu_read_lock() is preemptible on PREEMPT_RT, a
reader preempted before folio_try_get() can hit a zero-refcount folio
whose slot has already changed and needlessly contend on xa_lock.

Since xas is already valid at all four call sites (as the xas_reload()
check immediately below shows), checking folio =3D=3D xas_reload(xas) first
avoids unnecessary xa_lock contention when the entry is already gone while
still boosting the freezer if the frozen folio remains in the slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215130927.1586=
-1-donghui@xiaomi.com?part=3D1
