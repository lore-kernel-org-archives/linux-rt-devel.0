Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847559;
	b=1fUAjGf5om/X1rAd2wJyXy4yG8IzuDDXmSPCGNAnC6Jn5d9rnVOTSjYfc3F4zbrlOWE0
	 gRfQB8gxEzGlo6y+88lZSOLvvYnV/pYxaHSqKOHHzja/E+cMHETZPJloikmGBadr1wkEr
	 6e4+8RhWqTfo/O5Jd60Fp4JojNb7T9Oc4hTizkC8SZhVEwfk5BkpjnqcwOJ2ZU4Bj/W6Z
	 yp9r359uXb7t4SZr9rjiTHbPo5mKmPHvc6sH+/aSRGntVVe+AnTSNWDEw0J9KhsCwKmcD
	 inWitYsigUoy7z1lTEXdctZie+a2UR4Pv47iylYtc/o8kF9jDTsWUj3yYn9PS3HseUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wbyk3fNX5iESGxZ85qOoJnB6pFqGDVYxt43X6XyUKqw=;
	b=2lb0wS8QDdJ32sos1A84kQUcOFv3OcMbCfQa1rKCK54TciSwCdDjGlcQOqFRFymAKtlo
	 UWOT1rTDI9/HvXlOyuTaZ3crKHzcUli2nroyqBmC9xggHnM1Su/oBR9xdZC7VDSnb9tBT
	 ZMwcw7EXmSEgX5IPQzh2XpQb89S7V5S9ujghUXsd0J6s0A6QWQjR/gDwBWPfzjSCkTR3D
	 eQL6UyB+goC3fhRJfnwLUDuSnB4cbA7fBvrBM36iL/bGD2gMvl7N6FdrMCQWIDI31qUt7
	 WrBSOHFdns3FU6Wj8SjW4nHwCnX18crZ9utAtTJ94p8HyxKlFD63m31qgDWHBKirEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7X1Q8Bf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6128B606A33B;
	Mon, 21 Dec 2026 10:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7X1Q8Bf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA36C1F000D9;
	Mon, 21 Dec 2026 10:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847559;
	bh=Wbyk3fNX5iESGxZ85qOoJnB6pFqGDVYxt43X6XyUKqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7X1Q8Bfg85qF3iUcFG5CqdHith0C2DOloyI9TkjZlU0EoYPKwcUwfz8ye1VY2YZm
	 N/blRvEGSpB/7K0amQpHCN7Mj7emVvOzxS8ueOpNmWCINJeFqcqskKzGLhPoMqcWVx
	 P3VyGVGGbHh4VXw4F5v7/tsmG12OhoHCcKqeTrutbQugvas0VLh/+SQT/6AFR6G4T4
	 0uvoJH9AlTwsNnubljmqSecFl2v/j7Nd4HneSbbwkrpT22WQAgMRJZx6AVtOhH9ZOL
	 wJbQ6Tr2w+eaq5A1XMVVkuoZSHEfz7CA2CjP0DfLIpY+W0L3svP93qsVXniRNkWHNs
	 JnH22RDFkX+UQ==
Message-ID: <sashiko-outbox-281421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 7/9] rust: alloc: sheaf: allow use of C initialized
 static caches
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
In-Reply-To: <20261220-xarray-entry-send-v8-7-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-7-c04255faf9f8@kernel.org>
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
Date: Mon, 21 Dec 2026 10:05:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: alloc: sheaf: KMemCache covariance in T allows unsound
  subtyping
- [Medium] mm/slub: local_lock() in sheaf APIs enables safe Rust IRQ
  re-entrancy UB
- [Low] rust: alloc: sheaf: CacheMode publicly exposes module-internal
  as_raw()
--

commit 8edff2f73ae87607fbe71f48ef4423a75e0c2201
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: sheaf: allow use of C initialized static caches

This commit extends the Rust sheaf abstraction to support static
C-initialized slab caches, pins sheaf-allocated objects, adds an object
lifecycle model for caches with constructors, adds sheaf refilling, and
exports the SLUB sheaf functions.

> diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
> index e337df7129893..ecf601b3580c2 100644
> --- a/rust/kernel/alloc/sheaf.rs
> +++ b/rust/kernel/alloc/sheaf.rs

[ ... ]

> @@ -82,22 +110,24 @@
>  //! - Creating a regular sheaf takes the lock.
>  //! - Returning or dropping a regular sheaf takes the lock, unless the s=
heaf
>  //!   was filled from the memory reserves.
> +//! - [`Sheaf::refill`] takes the lock when it replaces a regular sheaf =
with
> +//!   a larger one, as it returns the regular sheaf.
>  //!
> -//! Creating, returning and dropping an oversize sheaf do not take the l=
ock.
> +//! Creating, returning and dropping an oversize sheaf do not take the l=
ock,
> +//! and neither does a refill that keeps the sheaf.
>  //!
>  //! Without `PREEMPT_RT`, taking the lock only disables preemption, so an
>  //! interrupt handler on the same CPU can take the lock while it is held=
. A
>  //! caller cannot rely on a sheaf being oversize, as the allocator selec=
ts
>  //! the sheaf capacity of the cache. A sheaf must therefore not be creat=
ed,
> -//! returned or dropped in hard or soft interrupt context.
> +//! refilled, returned or dropped in hard or soft interrupt context.

[Severity: Medium]
Can safe Rust code trigger same-CPU re-entrancy on s->cpu_sheaves->lock
from interrupt context?

KMemCache::sheaf(), KMemCacheHandle::sheaf(), Sheaf::refill(),
Sheaf::return_refill(), and Sheaf::drop() are all safe APIs, and safe
Rust callbacks such as kernel::irq::Handler::handle() run directly in
hardirq context.  Documentation alone cannot enforce a soundness
requirement on safe functions, especially Drop.

On !CONFIG_PREEMPT_RT with CONFIG_LOCKDEP=3Dn, kmem_cache_prefill_sheaf()
and kmem_cache_return_sheaf() in mm/slub.c acquire s->cpu_sheaves->lock
(a local_trylock_t) with local_lock() instead of local_trylock(), which
only disables preemption and does not prevent IRQ re-entrancy:

kmem_cache_prefill_sheaf()
  local_lock(&s->cpu_sheaves->lock)
  sheaf =3D pcs->spare
  <hardirq>
    Handler::handle()
      KMemCache::sheaf()
        kmem_cache_prefill_sheaf()
          local_lock(&s->cpu_sheaves->lock)
          sheaf =3D pcs->spare  <-- same slab_sheaf claimed twice
          pcs->spare =3D NULL
          local_unlock(&s->cpu_sheaves->lock)
  pcs->spare =3D NULL
  local_unlock(&s->cpu_sheaves->lock)

Both contexts then own the same slab_sheaf pointer, leading to aliased
mutable references, double allocation, and use-after-free when the sheaf
is returned.

Switching kmem_cache_prefill_sheaf() and kmem_cache_return_sheaf() to
use local_trylock(&s->cpu_sheaves->lock) and fall back to their existing
non-percpu paths would prevent this re-entrancy.

[ ... ]

> +#[repr(transparent)]
> +pub struct KMemCache<T: KMemCacheInit> {
> +    inner: Opaque<bindings::kmem_cache>,
> +    _p: PhantomData<T>,
> +}

[Severity: Medium]
Does PhantomData<T> make KMemCache<T> unsoundly covariant in T?

Because KMemCache<T> is covariant in T, &'static KMemCache<T>,
KMemCacheHandle<T>, and Arc<KMemCacheHandle<T>> are also covariant in T.
In Rust, for<'a> fn(&'a u8) is a subtype of fn(&'static u8), yet they are
distinct types that can have different KMemCacheInit implementations.

Safe code can define a covariant wrapper W<F> with InitOnAlloc for
W<for<'a> fn(&'a u8)> and Constructed for W<fn(&'static u8)>, create a
cache without a constructor for the subtype, coerce the handle to the
supertype, and allocate through Constructed::on_alloc() (a no-op).  That
hands out uninitialized slab memory as a Pin<SBox<W<fn(&'static u8)>>>,
and the reverse coercion can cause use-after-free and double free.

Using an invariant marker such as PhantomData<fn(T) -> T> in
KMemCache<T> would close this soundness hole.

[ ... ]

> +pub trait CacheMode<T: KMemCacheInit>: private::Sealed {
> +    /// The reference to the cache that is held by a [`Sheaf`] and by an
> +    /// [`SBox`] of this mode.
> +    type CacheRef: Clone;
> +
> +    /// Returns a pointer to the C cache that `cache` refers to.
> +    ///
> +    /// [`Sheaf`] and [`SBox`] use this function to pass the cache to th=
e slab
> +    /// allocator. It is not meant to be used outside of this module.
> +    fn as_raw(cache: &Self::CacheRef) -> *mut bindings::kmem_cache;
> +}

[Severity: Low]
Should CacheMode::CacheRef and CacheMode::as_raw() be hidden in a
private supertrait?

KMemCache::as_raw() and KMemCacheHandle::as_raw() are private, and the
doc comment above notes that CacheMode::as_raw() is not meant to be used
outside of this module.  Because CacheMode, Static, and Dynamic are
public, external crates can still call Static::as_raw() or
Dynamic::as_raw() to extract the raw *mut bindings::kmem_cache pointer.

Moving CacheRef and as_raw() into a private::CacheModeOps<T> supertrait,
matching how Lifecycle hides its methods in private::LifecycleOps<T>,
would keep raw pointer extraction module-private.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D7
