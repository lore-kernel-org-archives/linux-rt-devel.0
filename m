Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288932;
	b=l3o826yl/Sa4SxjGN0eoyn38DZGlNL4L939FtcjU/CqR6X8/VvZoSkzEMnXC/zZQ6nmT
	 WibXAd6gpIHGh61wPpu7FogzPD+zfDzBgKSIyI9QmhirNl0lePcNIspXfDcG0Kj/FtDC1
	 vI1TbeFVF2Rn/YX9LkUxQoxA/qQsvsN7F8eg/B0naB8XP3eorKD1G0j/lWrMiaxpsV8Y6
	 s5t9V7hUtvUp0HDpqVpPpJlKKBgvRoVJfIetrAnIlYXMgZGvLP689O3q1uIp0lBFHd5FU
	 dn4Fi4UUhH/31haBkW+HMOJtkmWM9sfzpDcfepKCH6XDV3asCuTVa10ida0Y6WZ4l/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
	b=344fK1dI+lBmBFr8KVwBwUf+ap1KlnwrJ8Pvb9sR0Djf4L2q+w85nxIqi5CWg1UiWrlG
	 VUX7o+30P8XOI7mVh4t1hHnb+tGcNtI6w09I4/Gtt9PZxnYbb7XtUqNO14HOrmnbo5Ukf
	 qHFRMZOswg54X5xRwLpTW19g7MbBYRWSd/pBHfiG+5QZlu5941SPRNO4hWFy2a5JvkPJ2
	 mrUTxFWp5FDV3pUVOjd6fwWBGW+ryx9G899jbePpVit+4k8rbiFx4Oz8g3v8fMGbYAoZx
	 lX8pWhWEbzHnRby4i1HIirxcz9MjmFQdG8VN6iehYqjHQbTonTpwaK+BsJEo66yBglQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=wgNzguBY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDF7606A321
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 22:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDF7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=wgNzguBY
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94958650b09so15621085a.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:55:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288926; cv=none;
        d=google.com; s=arc-20260327;
        b=hoS19QpRnmJpqw7yZ2remBw2VlZuSK7ekgprffemhN1MyWpzZ9usEdhR5IhEp74Sfd
         bhMppjuUSkRJv+J1LQ/puSz+0nObsXpeC6xdsP06QvTgiFRQ4RrvvuXwrbF31U+BJsr0
         uqWf4XkDsC01eDQcuGVzJX2p3sWyhAOXyXnMo750KFfgxDH6ixjyJ2R+69TmOwKQm9oi
         TR9HctR8dGSy3EYkHN0HvjnN4J0Df5cGfb0+ITKFqDglz2Oi02v5zC8FU2NsKrYO14vM
         VUVV7cxP7aZfPUSkkrsZQacpAH7GBgLEiHGVWAMPqjpRVY8LAgmDEW8o7TGtv8k6RGqZ
         Zgrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        fh=K8TyMUmYeVUdhwJ7llJm0UXYYNzOWjkNPhXtKa724wM=;
        b=JDUASV/saf+up0KZLSSFIt2KM6dwXvUq06r0WC0zwy0NXf22E8j/s4UBKft1PDyQFq
         n2b/FA7YLhdzYIXojUOyjqLeCCCTroTdYdC7X1MYCBLyvWZH0Eboqodq8C55XdUipdLU
         c9BbcEtPMFJUJg1EgfFGctn7nzSGsntQWsrRN2JRXixC3JsozPPS/UQUus2MWB5TZW6A
         yEQGMxyLtutmZVnbt+ptGIvBfBVTGWv21UsyBV9KrPPI+PZ8LMA4tZV3MzTVtL1EuZJN
         Cwu/eXMU8wrySLPvAhIOq0wxYTEDMtPo9PSmFrdSg/HV6BJ1qOIuRP8w0RQX6z081hA9
         4zjg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797288926; x=1797893726; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=wgNzguBYYjLjfR3dmYxQAUFZUku+Kt0wM8FfHpX1Z4OfYZDJokGOJ7sz1HYD5F1t/7
         7kIxVHsrGDmYm1bbeKEM9uh66nv70iSA167MPI3X0o2erdAiXxsZ76y8EBd0SgQyGFCF
         rzhEWymukbyTrNMc9RTLptw9XTUSi6HrbmShbw/jBGazMGIysDoZqGgjWxJSh7+Dr1b2
         dDLGi5YjbdmHK7CvnNENOayvY5MSOg6uhT67u2H+330MzArlAcSbZ1SrH0TCia8tCE7K
         qKflzMGm+BHP2Q1ho1Grpa9tBWy8Jt/1e8iJqG7MRbFh2axz4Sof+N4lhZVTQq7sDGu9
         zNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288926; x=1797893726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=aYzd5L+3/2H/C4tggor9r6FXMR6fC3z4hnvRVb2R5iP/hzuacF4p+zCHst1fHa6weG
         /Y1fnPClKejsxh8PqIvC3SEq5f8xFs0qIBWHLg8Yv9dvR69m8k37n2UuXk/5FsMUMOiE
         4srAeoRIB4+s/9vaIOpCmfTjDKGkof4pldYR7+LrY4wECqS6+QLUq4Ae6y4gzHT+a74x
         hxARjjee/A/qU6j8Ued9UKl0B8BR6l12gGFjbIOQWP5NYBsk3mBxY/GO+Fn6wgLsrn1p
         ppPPmuFEhkr1FTmRSi5v90JswjBjhphNpzlDb2KesyJH3eDrF4zGKryC62TYX1WdxH1m
         2AwA==
X-Forwarded-Encrypted: i=1; AL+hErGYgiSQblNJYx7dYOjCsOfDJDb0ow19kDGBZg0C6CXNHyF09KbKyBl1+wGm7IIXO62vmhfc6dsR9v1NQq7+Cg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHtOYLLsJSibU7TfmV3YdQp/Fh1iu+GnqcHrx2xPAepF/6NTo7v
	OdnV060TPPk+aW2jVJ+TCusEdmLWdIKnJSDVwRQsDw0xbjGYXj/jO6Mi2Uv66NXoaduuR+6CaGk
	srIvGG0YU36i3I0yjGPzOTo5F3PX2ZctCuJpp65sAjQ==
X-Gm-Gg: AZFdTZeZP0X9FHJP2kANMr7v/oahu6GVQ9i7Jj9++zE8myWKcmfVPZ8eH7wbvwobIn2
	IsKV8IpGHMWvE9Vpj8CnCcCM80uyG1OPrNodV1097oeFaevzG0YwUmMVO2+ELO8+dkTOok0SYjg
	p1Wcl3h/0hKKJS0pec8KBiP3/CbWOsgT1SukbPDUZlgwBpw/Bw669LhrCMx37uFKpjnyZZUdihH
	JMp6/K9zS34G/61ge8dg5bWR/vUcCi2z2LJGVj1DgM6e0JqAbUbq3giN9LENBvjbVsFLPnQUXIM
	VWi2L045qU71GDqs3+x+KwmzYZflzOSeY15Ok+9dgiRj8ssa6caNwcuYzDblkTtIIvNuF7jBZO2
	KA9BlEwQYCvOnu7gT1rYwTTv1pUOUF/C3Kz2pdaLbo0uWSmyH5Hz8Bjk+dgJvb9vRBpQi5t/ogY
	iqP3rTUFL5lM1w/i+TIdVXd6cWJv8SYaB2iA==
X-Received: by 2002:ad4:5aad:0:b0:921:e08e:e215 with SMTP id
 6a1803df08f44-92423bef566mr5404416d6.41.1797288926014; Mon, 14 Dec 2026
 14:55:26 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
 <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com> <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
In-Reply-To: <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Mon, 14 Dec 2026 22:55:13 +0000
X-Gm-Features: Aa3M54oCyD8vgAzPu1Ob67fCGvt-JVs41Rmvd0CfFCH-G6m6QeTm2WGah6SamBQ
Message-ID: <CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:00=E2=80=AFPM Vlastimil Babka (SUSE)
<vbabka@kernel.org> wrote:
>
> On 12/9/26 21:30, Emil Tsalapatis wrote:
> > On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel=
.org> wrote:
> >> >> Which part?
> >> >
> >> > kmalloc_nolock :)
> >>
> >> lol. Agree. I guess it is in some ways :)
> >>
> >> >> I don't see any new concepts of failure modes vs existing code.
> >> >
> >> > I hope we can sort out the rough edges.
> >>
> >> 100%
> >> That's the goal of this diff. It removes one of this rough edges
> >> for user's of kmalloc_nolock().
> >> Today it can return NULL when another CPU holds zone->lock
> >> or n->list_lock. It took long time to debug in production,
> >> since it didn't look like lock contention at all.
> >> With this short diff that rouge edge/corner case goes away
> >> and spurious NULL returns disappear.
> >
> > Following up on this, should we take in the initial BPF-side
> > adjustments and look into modifying
> > kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
>
> Are these BPF-side adjustments as in the original patch here, or differen=
t?
>
> While tracking the context (including being under raw_spin_lock or pi->lo=
ck)
> would be expensive by the kernel code, could bpf figure that out dependin=
g
> on where the given hook is attached, and provide that information from
> there? Or would that still require annotating all kinds of stuff in the c=
ode
> and risk missing something?
>

Sorry for the late reply. Yes, I mean the changes in the original patch I p=
osted
that does exactly that: If the context is sleepable it calls
kmalloc(GFP_KERNEL),
otherwise it calls kmalloc(GFP_NOWAIT) if possible and only resorts to
kmalloc_nolock
when necessary. The logic is completely in kernel/bpf/syscall, with no
changes to the
alloc logic.

From the original patch:

+void *bpf_map_kmalloc_maylock(const struct bpf_map *map, size_t size,
gfp_t flags)
+{
+ const gfp_t nolock_flags =3D __GFP_ACCOUNT | __GFP_ZERO |
+   __GFP_NOWARN | __GFP_NOMEMALLOC;
+ struct mem_cgroup *memcg, *old_memcg;
+ void *ptr =3D NULL;
+
+ bpf_map_memcg_enter(map, &old_memcg, &memcg);
+ if (IS_ENABLED(CONFIG_MEMCG))
+ flags |=3D __GFP_ACCOUNT;
+
+ /* Only try the spinning allocation when preemption disables are tracked.=
 */
+ if (IS_ENABLED(CONFIG_PREEMPT_COUNT) && can_spin_in_alloc() &&
+    size <=3D KMALLOC_MAX_CACHE_SIZE && !(flags & ~nolock_flags))
+ ptr =3D kmalloc(size, flags | GFP_NOWAIT | __GFP_NOMEMALLOC);
+ /* Allocation failed or kmalloc_nolock()-only context. */
+ if (!ptr)
+ ptr =3D kmalloc_nolock(size, flags, NUMA_NO_NODE);
+
+ bpf_map_memcg_exit(old_memcg, memcg);
+ return ptr;
+}

The patch as it is solves the issue for most users since they allocate from=
 a
context that is sleepable or where can_spin_in_alloc() is true.

> > and making kmalloc_nolock
> > more robust are orthogonal. It makes sense to use the least demanding
> > alloc call possible for a
> > given BPF call site imo.
>
