Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847555;
	b=eOAzAF/9c70vq3RQDuheKqZlIs11R2ayZo/SOvJ9MPbMxXuY91BHrExyqYaFNk/iV5gk
	 vNDyWPnkDWYRReE0MUGqJgReQytkbGxXGV2m5XdNrsFuAWIQ81q2HZhOQJaTpzyOHgwfI
	 hoPPU9aOWUyfBBZ6/jQ1BS2UGJ0m7HivCDwgb0raheL9R+Lcp1BiCzpaJWm71n1JxOpMZ
	 GuLICXONmoadYq33bfwU5w8ACZvUownp26RnMvAZX+oAC1mdX8dnCpxZJLNlR1lqQ431C
	 JYgqYlXicWfg+a3U4J+12HEFXX1SEMVhFihrJbJUVD7l88uTFPeODuW/BiR89tO30ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MdE6cFZnXoUfdNmHploth2Y+ZINQS6cDhiWZoYYHpNo=;
	b=YPA1bJm838YBOwNTYpVQCqnQOsQSFq7rzlSE4eHSjQDndsCGlXpcov1QkpOO+R8G7ClS
	 KFgmeMlwe5v8fwChEjL0ROZvzLQx32NF8rqQzb/qSAv1yTYpCifQmDJ6rJo8LkOecJiXg
	 dEUDrnZ97Ig5iycRYDmXifol2a6EKSqcPnkQUXxXPD3aiD5rqR6EqfaE7QB8qRNPL8GhS
	 IcPA+UwB7ZmNpgJqeA38yi5APWPZBes0yQaYD7ciWeRfIbTBG8t3dGpqydYC4AMS3pi1l
	 lgmab2MjxQ6K6H7O1W5BHOrN4m6KKvpNVqCJE8HSUSLM68msY7srRREsIenEWeNoauw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jWXLl/He";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534D0606A31A;
	Mon, 21 Dec 2026 10:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWXLl/He
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742CF1F000DA;
	Mon, 21 Dec 2026 10:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847554;
	bh=MdE6cFZnXoUfdNmHploth2Y+ZINQS6cDhiWZoYYHpNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWXLl/He6zNIwxdi1OBq79BX4NaBf065CPd7pRjmW6Kbsda978HjklqxEVC5M3BFL
	 894NgrmgJs2C4e2y4SoKbZiFfOTOTeDQ4AHCyZJioTsfZrpnW3E/vtBan/fwQNJyEL
	 s5G81y3/XTSckq0Uw93NGUOGZ/XEuLpds9xNl9k1rtNFF4g61J0fv5N+SL1dSH6L11
	 mc4Qgrm8MQpWycC16NmlyFY+gmevrf46atfYwr4DDK++rVkw5+pIr/IvKDvt4F8lf4
	 JdtEcXCElLVhCX3I6fJ+G40OzDAcJSdif7GxdZiz81nhT/P4R6KOnf9NAE8zBYuVHr
	 Pdri9uJxtMnqA==
Message-ID: <sashiko-outbox-281418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/9] rust: xarray: add `find_next` and
 `find_next_mut`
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
In-Reply-To: <20261220-xarray-entry-send-v8-4-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-4-c04255faf9f8@kernel.org>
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
Date: Mon, 21 Dec 2026 10:05:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: xarray: missing inline attribute on
  XArrayState::load_next()
--

commit b8c08597646cd9bea910fdb0c316b3e23c14d3b5
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add `find_next` and `find_next_mut`

This commit adds Guard::find_next() and Guard::find_next_mut() to locate the
next element in an XArray starting from a given index using xas_find().

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index 92483c4469e96..189ff34047f52 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -381,6 +466,30 @@ fn load(&mut self) -> Option<NonNull<c_void>> {
>          // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
>          NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }.cast())
>      }
> +
> +    fn load_next(&mut self, max: usize) -> Option<(usize, NonNull<c_void=
>)> {
> +        loop {
> +            // SAFETY: `self.state` is a valid `xa_state` by the type in=
variant. By the same
> +            // invariant, `self.state.xa` aliases the xarray reachable t=
hrough `self.guard`,
> +            // whose lock we hold.
> +            let ptr =3D unsafe { bindings::xas_find(&raw mut self.state,=
 max) };
> +            if ptr.is_null() {
> +                break None;
> +            }
> +
> +            // Unlike the normal API, `xas_find` does not filter out int=
ernal entries. Arrays
> +            // created with [`AllocKind::Alloc1`] store `XA_ZERO_ENTRY` =
at index 0 when they
> +            // are expanded from empty. Skip zero entries and continue t=
he search, like the
> +            // `xas_retry` loop in `xa_find` does. Retry entries cannot =
be observed here
> +            // because they require concurrent modification of the array=
, and we hold the
> +            // lock.
> +            //
> +            // SAFETY: `xa_zero_to_null` only inspects the value of `ptr=
`.
> +            if let Some(ptr) =3D NonNull::new(unsafe { bindings::xa_zero=
_to_null(ptr) }) {
> +                break Some((self.state.xa_index, ptr));
> +            }
> +        }
> +    }

[Severity: Low]
Should XArrayState::load_next() be marked #[inline]?

Small helpers in the kernel crate that forward to C binding calls are
conventionally annotated with #[inline], matching XArrayState::new(),
XArrayState::load(), and Guard::load_next() here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D4
