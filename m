Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847557;
	b=DsKlhko/hM0VB+XiWfKHR/islfTlbR84mmAdT1xxJebgBujc4TZhyV8utOiHXQKXAr8f
	 bD1sGdSCakm+cF1ySYJYjD+zjS+IZWkfw9l/KWFQJh8HVq/DomUi+TvTK+zjDKrLZoQV1
	 P0QjoQTTSaAf+9HyM8lnFp+rmHQnhATaV3WnMQIQlc5dxc1X9i8O4HG//MKc/bBV86+F4
	 wBFmWQvpZZ+zYMrGug8H/qePhfXAxSXeyfNoW9WzpkKf4GUdZLprqVi0UHej40AbqvoSy
	 gFYMHM1yzr6qjO2Xth+QVSrsWGIOb/+uYmDT1YMG+WFVqeg749bk7XVjS9QYEQQ/32Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847557;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0fVsEhYsdVKypWoyAX4MRhYFKEITSTZ7HYw8pjB+mmk=;
	b=16/Y6LpnguuMW+KWlzuUFpZU0Zw1a33guggAC+Cn5zm18Eq0x2aXkNvyDqS4E2uO9e6q
	 1erjhis1KWcBVLjtq3EgncQRpiVomg+1ZA0VWa8cvDo93Ncva/Dhya/+FEEYh4e8mcR2E
	 cyfxRUSfgbHruC6r3B3BYdj0xBs3ZP2dDqATzNGkEc5r3en/qimzWMaC0nIjIy7HsSVKN
	 dEkgEAYeOP4U+mSeDVkDV4kvEFDu6ONwbTeuiZ0ToMQtPVrCqtncqt/Xp2rZ2Q8jbEQdU
	 VnRR7gj+PKuitEciRW8PrT8JpxnVZRPOuKFFKcCulFZnu2EAi/k3fUSNuV3/F9/oTRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2XLFYCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1B6606A682;
	Mon, 21 Dec 2026 10:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2XLFYCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F5E1F000D9;
	Mon, 21 Dec 2026 10:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847557;
	bh=0fVsEhYsdVKypWoyAX4MRhYFKEITSTZ7HYw8pjB+mmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2XLFYCyFMnODhRDW29V+JTgxemuV7qmPWFIwle/jMbwOKsuWCzEhJgYfX5a1N5B2
	 IoufU5IPc/RLTMyNf9/iSWP3L1HNXllYqWY5I1LjUrI39VdQOr5ld7ATLWGwzS1DPT
	 +TmTr7iPesYDTnhoVU8JGEclAu15Kg/5kLk0qNgDAAKUcZvJ72ubNhZ7hsFEYMEqDh
	 hwZIu8+NRryzvp3gcrcfBXIjGrU0gtJP6cjk/kkuW2bZR2brPBylEpOFd82O0pUaYq
	 FRbs71h0BaKCeOxfYmoxNEEfkeXeTI0Zcomz6bAfoaOFRBPdLkk5BtcufKnXTiivgp
	 0IoTzBBhCN8vA==
Message-ID: <sashiko-outbox-281420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/9] rust: alloc: add abstractions for allocating
 from a `sheaf`
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Matthew Wilcox" <willy@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Clark
 Williams" <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>
Cc: linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "Daniel Gomez" <da.gomez@kernel.org>, "Philipp
 Stanner" <phasta@kernel.org>, "Mukesh Kumar Chaurasiya" <mkchauras@gmail.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261220-xarray-entry-send-v8-6-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-6-c04255faf9f8@kernel.org>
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
Date: Mon, 21 Dec 2026 10:05:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rust: alloc: safe sheaf APIs allow IRQ reentrancy into
  local_lock()
- [Low] rust: alloc: sheaf.rs multi-item imports do not follow vertical
  import style
--

commit 2598b6c9243b38e2ba71f8e920884d74819fc25e
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: add abstractions for allocating from a sheaf

This commit adds Rust abstractions for slub sheaves in
rust/kernel/alloc/sheaf.rs, introducing KMemCache, KMemCacheInit, Sheaf,
and SBox along with a C helper for kmem_cache_alloc_from_sheaf().

> diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
> new file mode 100644
> index 0000000000000..e337df7129893
> --- /dev/null
> +++ b/rust/kernel/alloc/sheaf.rs

[ ... ]

> +//! use kernel::alloc::sheaf::{KMemCache, KMemCacheInit};
> +//! use kernel::prelude::*;

[ ... ]

> +use kernel::prelude::*;
> +
> +use crate::sync::{Arc, ArcBorrow};

[Severity: Low]
This isn't a bug, but these multi-item imports use horizontal formatting
instead of the kernel vertical import style (one item per line with a
trailing // comment) from Documentation/rust/coding-guidelines.rst.
Later commit "rust: alloc: sheaf: allow use of C initialized static
caches" converts the crate::sync import to vertical style, while the
module doctest import remains horizontal.

[ ... ]

> +    #[inline]
> +    pub fn sheaf(
> +        self: ArcBorrow<'_, Self>,
> +        size: usize,
> +        gfp: kernel::alloc::Flags,
> +    ) -> Result<Sheaf<T>> {
> +        // SAFETY: `self.as_raw()` returns a valid cache pointer, and `s=
ize`
> +        // has been validated to fit in a `c_uint`.
> +        let ptr =3D unsafe {
> +            bindings::kmem_cache_prefill_sheaf(self.as_raw(), gfp.as_raw=
(), size.try_into()?)
> +        };

[Severity: High]
Can safe Rust code trigger hardirq or softirq reentrancy into
s->cpu_sheaves->lock through KMemCache::sheaf(), Sheaf::return_refill(),
and Drop for Sheaf?

KMemCache<T> is Sync and Sheaf<T> is Send, so safe code running in an
interrupt or softirq handler (such as irq::Handler::handle() or a
workqueue::system_bh() work item) can call sheaf() with GFP_NOWAIT or
drop a Sheaf<T> there.  Both kmem_cache_prefill_sheaf() and
kmem_cache_return_sheaf() acquire s->cpu_sheaves->lock with local_lock().

On !CONFIG_PREEMPT_RT kernels, local_lock() only disables preemption and
does not mask interrupts.  Without CONFIG_LOCKDEP, a same-CPU interrupt
silently re-enters the critical section:

kmem_cache_prefill_sheaf()
  local_lock(&s->cpu_sheaves->lock)
  sheaf =3D pcs->spare
  <hardirq>
    irq::Handler::handle()
      cache.as_arc_borrow().sheaf(..., GFP_NOWAIT)
        kmem_cache_prefill_sheaf()
          local_lock(&s->cpu_sheaves->lock)  <-- re-enters lock
          sheaf =3D pcs->spare                 <-- same slab_sheaf
          pcs->spare =3D NULL
          local_unlock(&s->cpu_sheaves->lock)
  pcs->spare =3D NULL
  local_unlock(&s->cpu_sheaves->lock)

Two Sheaf<T> values can then own the same slab_sheaf, leading to
unsynchronized mutation of sheaf->objects[], aliased &mut T references
through SBox<T> (undefined behavior), and slab double free or heap
corruption.  Under CONFIG_LOCKDEP this hits
lockdep_assert(__tl->acquired =3D=3D 0), and under CONFIG_PREEMPT_RT it
sleeps in atomic context or deadlocks.

The Context doc comment warns against calling these in interrupt
context, but documentation alone cannot uphold memory safety for safe
Rust APIs.  Either the C sheaf prefill and return paths need to handle
non-task or contended local_trylock() contexts safely, or the Rust APIs
need to enforce the non-interrupt context requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D6
