Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475427;
	b=5oyUUPNTiIWmD2tYFO7gH6TsVesXNuZfGd7OqinA6nAFKMj6yI0SVdQknx0G75kFPP6r
	 PdVLlkcEFY+A7K1upD8JsykPtTWM/B8iPZU19bkpqSU+nIz4gAgYFEHpEHG4c4+IaOMGP
	 x4nUz4QLURa3BEWy4tVhz/tRxmlLSM6ePiMgiAHSrWQ83MQ5jMYDZkV7v69TJx9UEU+13
	 ygjpXqku8FfkORgveoEgfxV8jtkPvYsSHyeoQCfbYMbRm61FakTQ2ej4rQcXEgNq3siag
	 suv8Qae2wlgNQogiaTCcJywqCB/4E/qQ8+Bi8jp7xF6ySY5oDKRaTzUAWMR/wqW/RKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
	b=dwgeeyudVual91PEFMrZwBWApkDzzp7C+n2ag0XbxIfvRSPKVTsdLLQMpAW/f1U5GDd9
	 FhpT9119P4royVGWTmmxC51A3puBogsM0G4z2a4CYznFYydns5q8rSkV/yxCxad1u+Zy3
	 05F7sim1Ltx3qF7u3wgKjYwOEmko7s4GHYKXUpN+XkXXfG5r7xv4s4TeJUw1evr9v62gE
	 WWmKMbkrpBUqQ8GtxJ4peeIrvleiDIRcZDuhy/m9du3BhA49Pd5056hpwhJ+4F+S0ri9+
	 J8MZna5s1Xa4/eKSTU3x+DTG6ruRNSLKoThM2i6faA3t9lFJpNSxt3u//DphuqE5sMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxlunxSy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE2D606A321
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 02:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE2D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxlunxSy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so127347f8f.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475424; cv=none;
        d=google.com; s=arc-20260327;
        b=OglhreeiaLK8q7Up+/yqOobQDVVY1sGbEUu1X7AG6Ezxjv3An+wM10v2LXOhqNevP5
         gZsN7QBSV7PyyfdlkXJ3yYDnys1HITWv0qcopw4EBi8oM8E+i+vdS0KxkkmHW+MY2231
         m/30pJ9RSLL/NK54oSw4RVe4Ut9G//JTS4yJTtO7ZPRz7K5UlSf1/DcyHapQeyCYU20C
         KYdND3pNoORaxWwy2J+f0626lsW8mEovFkqCg2Cs/l0PS7cgsizp1sbznANYKyj27Yl9
         DNtuZ44TqiZgu8qHBUlAvdWKQDyKQys+ol9Sq/qKN7AH0P4uRsERMgOE785EkrrHQ+wr
         HYzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        fh=dBzCz+5VPx/0+fJGsh8iGvZ1ZwQyqHA84HpatX6fJ9U=;
        b=k9GFUS54F5sU56IRQIxeAIF+0uaepx+GfsTZLc4AATJnxsalQnySPr7mMRAPVP41bl
         5KI9cXq0gI//0j9omgjDkMN/8YaHKnjYFEdi260DmGvFXy12xYcVxR1Hw2wdlNHjy3qr
         LkqFS5N9Ci04N6ABLXXlOBcuJwHScg7mxVDnFwwgyLci1brZu9GgrtyybuYisnJcUhWg
         pCzYB0lFtvAf8YOkUtHrkbKUE1Bnbn71aJr+Qh4JGUgZEtwtUIiINIXQZeWroTKoTGkd
         Qa0LCnIuSbX+ER8z9uDg3tlSMbed6OjQrnm8hbUnBS6/TVl2HrTZctxOC5apOtwN8INI
         ifrw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475424; x=1798080224; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=rxlunxSyhKcmSsIiL3OZNKBYfYN45ZePJ+oaB4YfC3AORxAdMEUos3foM/M+B3Khp+
         9zuJG7fGXCZqHCvWIvOoLC0eclwk9/BMzS5VxzpQjXi6VRHRqQLG6oVNfRFKyn/Ugnzz
         Uccc9gSGy6zCaDULIlhozZ2k7YppG6JIBwvKA9Yvb8vXsleJUj3Ev06EWGwL1De6bViX
         fLpedNWKfCahXVccsXpePZgiMveRDV2o5R6syteAGv98oVVwJA9Yp0rOkq3me+rbKyVy
         9vTSbcGNb7g0P8BMt7wgVOkEr4XiwzY9DJh4FThY1OUMVHp4HmOXiGHVlB2ruYmIt8Ny
         DNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475424; x=1798080224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=qeDNQINUQnSTnJRF/Kq6okGI0aeukjyygKG6xdIWDmvxq9FwdCSZdHI5PwXUxfpKV/
         YjJa07eIXEGQnD5KJdV4o+kPL/Yt2B3KW8Dd92JTY3HvnEQtTDjVryrIgDaLFmRSdoMJ
         HRnn/enl7Zkwu+6DKZid32U7fq9fjfHcDrwUp9Hg5PxX+555piwdSCAx03oc+UX07M4M
         QZyL5jLUFXbod8qUG9KKPX0IjW3Htz+f5Hr8IUZxaI+rON/QIjqMd3kLWfD2UbMqBSef
         KHFVnn6Hmbq9O+b6egmQBIps+tuul2yVpQGFvpA3VcXefj1aCh52Vv3N9HBk5pZRt2DE
         ni5Q==
X-Forwarded-Encrypted: i=1; AL+hErFgUB3veSpJg6SJp+S6z9PTomoTu5oEPal3xKoBV/0oiI9KD16wHx4hoX0x2YqD/1RX/lNKJVu5nLp4WFMpqA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxDvH2eiDMTqBhpCbgqFFObFqwAybUk98HVzFeWKuB0+4XyAqy
	RIo5DID/lOlip5vLDowwtgPE25fLYonP4NoEQnvdhWq54PaS+v5HPanxrkyEplnY4nqSxnE80eE
	/aSpz0QuSY9q/UoqdK9zewwRbfDK1rqw=
X-Gm-Gg: AZFdTZeQa4Zo9mtdBI2zX0tdJtnMnyomb8GskdkoJSYn7OWGCmXUivAPnw1Qa7wKqZZ
	ThRe8kjgxC2Ym464rqBHBCdx9dFCYl799yBBSxboeBbCiP60KHJBdaPA2EFiebzFMOniXbdCKta
	PZ6/xGalg8JJQmGmorrgyWBqf2iiYkv8FyXSaTTJj8QyIqFT7IwOqkTlrcbOnfhWzqe2Xd1tnDy
	6mIDVhZpsPZoQyikt+/uFuaGgZbiy8e1E9LSSh2UvLs/uUBCfPF3xds4U2LeGTlqrneCCGZR51z
	REKFIp+3GMe5mN9Mpsj5uug3TXEacg3nb1YepD5WIG++H607lP02Q/q2ASc+g91AlWOxig/te9Z
	EGe8XxBU4njVkhDWZiH1c+cqCqorMZvwcGCEFXQ7nMoxmEQPdbPH/TfQ/ZEnu6D3rCm8WWs2Sfg
	TSJN2S0x6Q+Ck0zWOKKe1I6mvR4uVhniCl05NpfS13UjTolPzvXR+//a+siV0Rb72PI4cl/Cgkg
	no=
X-Received: by 2002:a05:6000:4284:b0:4a7:8406:1e91 with SMTP id
 ffacd0b85a97d-4ec1cfe6046mr759086f8f.30.1797475424379; Wed, 16 Dec 2026
 18:43:44 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:43:32 +0700
X-Gm-Features: Aa3M54p0qnfXwNOrOeWpXY-f5XHfNhq9DIi47jsnL6AnthBMJC1q6Zzoj2_vFLc
Message-ID: <CAKEwX=M9N5kUBDkA+Egm-GovSvXUJr=Zv+q53N836p9K_OrDEQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
ev> wrote:
>
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as it
> is never taken from IRQ context. The only reason is __memcg1_swapout(),
> which requires its caller to disable IRQs.
>
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>
> Then take the swap cluster lock in __remove_mapping() without disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
