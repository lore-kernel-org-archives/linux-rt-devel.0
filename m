Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847562;
	b=zcz1rAXW6I9mgIEd7ZFUddnssUSORiUp8j/goA6EClNaEKBqd6+0JFztpWNG/pYMTxnJ
	 e3fyBLh6AiHX+o3fvhfd69VpqgEGJEDb9iPuDMHQ57+ARqii6toosCkjyQub7pACf/26F
	 W89zvIespDPmrt0hYe7FHpPEGWNb/TwPhPcTvacJessixEARri8VS2YFXTBzPLb2x2tSf
	 C3e9inG6ZQ9SqbGj+FtjsnRcIHYGWtuOh6LcUPDk1x5PoEcO8p6ah9CCpAq03rvEXs8Mg
	 7vRhFI4QHTy4SbK6YxhCs5OsYPPg1K4zN4BdJMCIHOociHQMFvcRxiyXM9VWALMdDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9hp95B1ZUbdCVVW4Mt/vAtdg6NcNC+My1tinkCjciOE=;
	b=X8ShWBD3supyk79r6nqXjd1mY1n6XGxjVt5170jEe23wWn6NlEVO950WDqAGPE9KncsZ
	 WhfzR4Imocoy0X85shSPLeWbyNBqioOR/xzqCqLXvCnMSKVVWim4+gaKUmK9EdbzNRPKQ
	 +W8kqPCXJhsLgV0oLdnQGGONXEraNo86a8Vef0a/6kiT5BDt5zGtFIg/dXyx8aFSoJjIK
	 Sin4K4Peg/iQunr2CG5SP0UMHa898bEEAj51p6PHutGZ4YeDo0Ov9r7SzrTVFRHr1DG3s
	 aUmTC/lWnvW333izKC5lf2JGPgzp6zLKYsag1MUnmtNcRxdE6nHllLohdIzCIHfvpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWytCKAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285FD606A68B;
	Mon, 21 Dec 2026 10:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWytCKAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8EA1F000E4;
	Mon, 21 Dec 2026 10:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847561;
	bh=9hp95B1ZUbdCVVW4Mt/vAtdg6NcNC+My1tinkCjciOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWytCKAMnjSB0GdaYxjHvXPz/C5s+mBjsX06NW+X87laOraNftAIRMyQ5HBJV10Q2
	 mQ8dbvSY3QdwO0L0TXtLqi1s/vAiCpIfik8qlKW8IJb79cU3mvfcsWRCXo8G5kFlrY
	 OqipBKJrFLfv31HNoNt0N7uHGRxR1Jo13yLxzgk4E/IY+IiVR5XMcRvxPwmzWO9iTj
	 P32cQwjkdVll1xXt6yCk0xRrvfANc3qT+oiWWkchwEpoqhQB4mAt0UgQAN3KKLs3Qt
	 W9qkveqsCqz+9vwDP5ft8LZU7RZHGWqbe0KdMjJCWPduFF4axkJkruKMvtsjwJDKPS
	 TQAijxs94ofFw==
Message-ID: <sashiko-outbox-281422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 8/9] rust: xarray: add preload API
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
In-Reply-To: <20261220-xarray-entry-send-v8-8-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-8-c04255faf9f8@kernel.org>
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
Date: Mon, 21 Dec 2026 10:05:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: xarray: insert() tries GFP_NOWAIT before sheaf and
  repeats slowpath
- [Low] radix-tree: export radix_tree_node_cachep with EXPORT_SYMBOL_GPL
- [Low] radix-tree: set sheaf_capacity in radix_tree_init() for XArray
  preload
--

commit 57ede4390c984634eeb3acb59b03863aecbe3bfb
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add preload API

This commit exports radix_tree_node_cachep and adds a Rust XArray preload A=
PI
(XArrayNode, XArraySheaf, xarray_kmem_cache(), MAX_NODES_PER_INSERT, and
Guard::insert_entry()) so callers can preallocate nodes in a sheaf before
acquiring the XArray lock.

> diff --git a/lib/radix-tree.c b/lib/radix-tree.c
> index 976b9bd02a1b5..be27f4b2ed3c1 100644
> --- a/lib/radix-tree.c
> +++ b/lib/radix-tree.c
> @@ -33,6 +33,7 @@
>   * Radix tree node cache.
>   */
>  struct kmem_cache *radix_tree_node_cachep;
> +EXPORT_SYMBOL(radix_tree_node_cachep);

[Severity: Low]
Should radix_tree_node_cachep be exported with EXPORT_SYMBOL_GPL instead of
EXPORT_SYMBOL?

This slab cache pointer was previously private to lib/radix-tree.c and
lib/xarray.c.  The advanced xas_* API it is paired with, the sibling
radix_tree_preloads variable in lib/radix-tree.c, and the Rust kernel crate
symbols are all GPL-only exports.

[ ... ]

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index bfa717ac89e74..88953b92ccf21 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -60,6 +73,147 @@ macro_rules! new_xarray {

[ ... ]

> +/// The maximum height of the tree of an [`XArray`].
> +///
> +/// A node of the tree resolves `XA_CHUNK_SHIFT` bits of an index.
> +const MAX_HEIGHT: usize =3D (usize::BITS as usize).div_ceil(bindings::XA=
_CHUNK_SHIFT);
> +
> +/// The maximum number of nodes that the insertion of one entry into an =
[`XArray`] allocates.
> +///
> +/// An insertion that finds this number of nodes in its [`XArraySheaf`] =
does not fail with
> +/// [`ENOMEM`]. Nodes that the insertion does not use stay in the sheaf.

[ ... ]

> +pub const MAX_NODES_PER_INSERT: usize =3D 2 * MAX_HEIGHT - 1;

[Severity: Low]
Does radix_tree_init() need to set kmem_cache_args.sheaf_capacity so that
sheaves of size MAX_NODES_PER_INSERT stay on the SLUB fast path?

On 64-bit builds with CONFIG_BASE_SMALL and CONFIG_KASAN_GENERIC enabled,
MAX_NODES_PER_INSERT is 31 (matching RADIX_TREE_PRELOAD_SIZE), while KASAN's
64-byte redzone bumps the 192-byte xa_node object size to 256 bytes.

With args->sheaf_capacity left at 0, calculate_sheaf_capacity() sets the
capacity to 28.  Every xarray_kmem_cache().sheaf(MAX_NODES_PER_INSERT, ...)
call then takes the oversize sheaf slowpath instead of reusing per-CPU spare
sheaves.

Passing struct kmem_cache_args with .sheaf_capacity =3D RADIX_TREE_PRELOAD_=
SIZE
in radix_tree_init(), similar to maple_tree_init(), avoids this demotion.

[ ... ]

> @@ -645,34 +862,79 @@ fn replace(&mut self, new: *mut c_void) -> *mut c_v=
oid {
>          old
>      }
> =20
> -    fn insert(&mut self, value: T) -> Result<*mut c_void, StoreError<T>>=
 {
> +    fn insert(
> +        &mut self,
> +        value: T,
> +        mut preload: Option<&mut XArraySheaf>,
> +    ) -> Result<*mut c_void, StoreError<T>> {
>          build_assert!(
>              T::FOREIGN_ALIGN >=3D 4,
>              "pointers stored in XArray must be 4-byte aligned"
>          );
>          let new =3D T::into_foreign(value).cast();
> =20
> -        // SAFETY: `self.state` is a valid `xa_state` by the type invari=
ant. By the same
> -        // invariant, `self.state.xa` aliases the xarray reachable throu=
gh `self.guard`,
> -        // whose lock we hold. `new` came from `T::into_foreign`.
> -        let old =3D unsafe { bindings::xas_store(&mut self.state, new) };
> +        let result =3D loop {
> +            // SAFETY: `self.state` is a valid `xa_state` by the type in=
variant. By the same
> +            // invariant, `self.state.xa` aliases the xarray reachable t=
hrough `self.guard`,
> +            // whose lock we hold. `new` came from `T::into_foreign`.
> +            let old =3D unsafe { bindings::xas_store(&mut self.state, ne=
w) };

[ ... ]

> +            unsafe { bindings::xas_clear_mark(&self.state, bindings::XA_=
FREE_MARK) };
> +
> +            match self.status() {
> +                Ok(()) =3D> break Ok(new),
> +                Err(ENOMEM) =3D> {
> +                    debug_assert!(self.state.xa_alloc.is_null());
> +                    let node =3D match preload.as_mut().map(|sheaf| shea=
f.alloc().ok_or(ENOMEM)) {
> +                        None =3D> break Err(ENOMEM),
> +                        Some(Err(e)) =3D> break Err(e),
> +                        Some(Ok(node)) =3D> node,
> +                    };
> +
> +                    let node =3D SBox::into_raw(node).cast::<bindings::x=
a_node>();

[ ... ]

> +                    self.state.xa_alloc =3D node;
> +
> +                    // On allocation failure, `xas_store` leaves `XA_ERR=
OR(-ENOMEM)` in
> +                    // `self.state.xa_node`, which makes further operati=
ons on the state fail
> +                    // immediately without consuming `xa_alloc`. Reset t=
he state so the retry
> +                    // walks the tree again, as `xas_nomem` does.
> +                    self.restart_at(self.state.xa_index);
> +                    continue;
> +                }
> +                Err(e) =3D> break Err(e),
> +            }
> +        };

[Severity: Medium]
Can XArrayState::insert() avoid falling back to GFP_NOWAIT allocations and
restarting from the root for every node when a preloaded sheaf is provided?

Because self.state.xa_alloc starts as NULL even when preload is Some,
xas_store() -> xas_alloc() tries kmem_cache_alloc_lru(..., GFP_NOWAIT) under
xa->xa_lock before touching the sheaf, entering __pcs_replace_empty_main()
whenever the per-CPU main sheaf is empty.

Under memory pressure where GFP_NOWAIT fails, popping one node from the
private sheaf does not refill SLUB, and xas_alloc() clears xas->xa_alloc
after consuming it.  A multi-node insertion (up to 21 nodes on 64-bit) then
repeats the SLUB/buddy slowpath and root restart per node under xa->xa_lock.

bindings::xas_clear_mark() is also called on each ENOMEM iteration even
though the store failed.

Extending xas_alloc() to consume a preloaded sheaf or linked chain of nodes
in xas->xa_alloc (as xas_split() does via parent) and moving xas_clear_mark=
()
into the Ok(()) branch would avoid both the repeated slowpaths and the
quadratic tree restarts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D8
