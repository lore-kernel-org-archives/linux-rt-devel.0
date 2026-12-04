Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409112;
	b=z6/f5r+CjKH3lecDWtsE9yQPnT/NMLAZ56oBXrd9WFQb1YIBO35zCu/B9Ze00XYzXda+
	 z1xQesGipmClevKc6ZEVqiUtfDqrdQ5wMSMpw3eZ4O6coE529DtLTyapTgw7gwB6tK8d6
	 6LC+XkwRJq/4EcMYY06m9mFnXr2ia+sXsD4mNtMP2IYVWe3KRXBRXmpo6lWEg31xu+oD2
	 dvd8KA7JnXoZcV21o46lK3xcdW1kMrp08u2N6W5E9IIGMatD4A/jAvg+8fQPlkxv+M3oE
	 iICqL31m2JO+XaBYWuKoO5ahfYKkebfjeDKcQoH2VS8y03Q8g5EXT/c7JoW6CmbpFpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
	b=tpdwSumgXd1g+15ZujaLP7GFZY6bv0/dXJdofb5r58CkJ4qvIYHE3PXNRBrXXZDw3+cH
	 niSwGFWAUnNm1H8pJNOdiETh3WdPGtPcEweKPKNlPJVreaq+1xsu3e63X6BGJqQkDxuHo
	 61XktpHkKTo2zhnS8Z5s371gFw20M9GV+XjX5btmisJJYj2cj15UvEKno/SrRWZUb19fF
	 lpyX9vf40GY7C2Q0oGq1SAR1xwX57n1apa4HvZdXi8NH4jYOpQwVI18aSUlR0pWB1oUVr
	 mkbHEDKW+MCuXWTKGfCqi13t00FZByr0FPA3FiJm6JYY/0PhqwOSklQeF9SaNCySO4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iexNmfmA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47992606A32C
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 18:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47992606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iexNmfmA
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55df91cf1e0so15631cf.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 10:31:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409111; cv=none;
        d=google.com; s=arc-20260327;
        b=BGX676TGu6GqSKpsf7+WYWFugB5OdLLRChFRWLuHDKpdb77J3x+Uc/hl9Bl1uBRoFM
         FdGXDBXhrOPXdzRS75rcdYRijDfUcvAfBpD6rIrb2U9vhvgxiZNFtXxM6zkmCqqihxuk
         2c3yyuoWvdBRwkA+voKyJjSVUVN8GAa3mDOEE9nn3Gx7CJTfAIrRxe9YgPpU7QldlMmG
         JSL7MW0sXzdXCkpx0ht5d8HU0OMoWpmvIUaNScyoHW3gFOIeZ6LtSZx4SWJiyxXb2pKr
         lM5NDrk43hlvnPhSnaopPYkTnlxukti1iWV4UGDR8SrwIZQlapz3hXeFKak++LPuIk2h
         r5aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
        fh=1dsLVovLN4flukci871oxcvr/8pE+KOK64SRDBZLIMw=;
        b=VlXoASKFu7IbZ7c+b5v1qiK/Jge8pUIddtcSlCSFMGoH0Z3zTS+jN9nhR6BEvDntZQ
         Gs91hmwDgyM9zJ1mpp0AtwBcFjiqjxneML1PjBGpIgAPDLBf8/tbLziPezXFodpouaQN
         oOkTpfr4wZwV3ejkg5W+1odFBvxmDGQn5x9B1c/hTu0a738fAXua2Qv/vPczcVJiQ82V
         hO4kUiOG2w7qHJ3j4WUk0cUk1qDWhWx7q38BwXxHcQ1vyNEHrMPiOgv9KwZA4VdQbLHq
         HLRw+3tZ4cb17b2mqhaWNTh6VBcF0IkyZcSPxFfj99PpF84C9o9ytljViU6rMBf4Shnk
         OVRA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409111; x=1797013911; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
        b=iexNmfmA2cQGpbd7KqX7XuFXaRnPf8ALKIyFGrt+On1utowdvgE1NrnVG0FXMtLx4u
         hVVf/jy2ShuZFcxTgaIZyy7yV7+mmvRsPg1lYdSRF6MYbALZ0JIczs1JBUJZADIO+9mU
         hUyiWF1mtyxlLx76ZN77SDJiorr4chmnFOs5oxn7bisvaMmIZUnWUSCGAeMK/TeVxcPL
         +MsQ5hhzFWvhKvvZKY7vFB60atZSOYhxC0hWjYcop9VOiJRraRYW5uAZ5BmynhBwN1Zy
         P3mdC/61TNgBBa5tF669INoYRaXjsFYTj+TyNx+0TVGbW7YTLc7WPLCjqFS5d3Lq7R5l
         DzAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409111; x=1797013911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
        b=W7xLO/jgaspZKh6/5TDnUBzhznOJUyffBBGSqFhFXJuIHj8aXzGnOFxcrQRM+k1NKV
         VXADHoaDdPJyoiO6XpEdBFwJRhb7tNyQ0DNkn8YaXsIws1aClDqDAp1GDKLuN/3UnG4t
         mZYBlbKNfEgby9JIgoOcpw5L0lj9iflrd4ztmBRRO6jvsKDDAXzDUKBtEzl6fhUpNdNt
         3267zn90569Wct5NkW185PWstRU6OcZOzVIsjXPHSqZDW1zqFXd+n83DJyyJlQTruIhz
         UeOjaGAMUlBRoQ4BKn1r11LgVhnhIFQkOXPLtH6lsOLMtoMqq/3aNkxBBCBU/hn2J/Gj
         sfeA==
X-Forwarded-Encrypted: i=1; AL+hErGNw6bjC/nuKi46ip+7vX+lWGYmu7x9onLj9gTlg3QLE9OcegWTHTKZoAPhJ44yLtvf2fkHnt1v2DLSgKeDVw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+wUvpMTx/ie5V/7uNPD/pMIH8+hUqYRqD7KyBnMPF2hyqhkVRZ
	m11L5Qqwe6Jz87LkKOzq4UZ/6tVveDtg+HSGQ5M/wrI2RlbJ1t6I6ostD0HMAcre6nyU7Tlxy63
	s4uJZyBgfAIJ1Dy9rQMoV3owmPhrbuvbCdM/We6Ul
X-Gm-Gg: AZFdTZfZdmWSrUi6fZxRDWN78WgdWl/oVZoaIzeRkKY59Z1jSm+sBkN/4O+LDDZYjES
	xOfcDXaFwyhWeJq5t3CM/5F3DQVrMcAPPb1LDYU50/X4TyB/yROIXF6n09sroFVc1Cpm5v+wQfU
	rYIbPBwTo4gii9VPDxIYG7jTAlLbgJ+4wpeH21xSkMZkOWWSSkZRNuqiBt7yJ6a2qrTIPweSnmz
	3UPPFgc0pa585krcpIlbd05jzZtBjHyus5i62QaJ5/GbeuCjySlCJz+CSDqCrBCPbfdnX9SQ0Fz
	4yefOjzpg3MGjtOtBG24IT1Z4X4G/7SJISVT9aRgaNkXJ+7w7ByAcw+ePZAoV/LoE57CAWkoIBq
	bTA/Z+Moi1FI4GltHPPlgTJm8Yr/Pi10Voko4tBslmC0usotZYrczS6fZlDhv87vRsWNgAik=
X-Received: by 2002:a05:622a:5149:b0:535:30a:76c7 with SMTP id
 d75a77b69052e-55e47d662demr527041cf.3.1796409110325; Fri, 04 Dec 2026
 10:31:50 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204015630.4095988-1-surenb@google.com> <20261204015630.4095988-3-surenb@google.com>
 <2khpoan5dnmkx4iqlefg6ggyzce5rmw4z4k2adonx33auucawn@utrcbxrp6xbf>
In-Reply-To: <2khpoan5dnmkx4iqlefg6ggyzce5rmw4z4k2adonx33auucawn@utrcbxrp6xbf>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 4 Dec 2026 10:31:39 -0800
X-Gm-Features: Aa3M54qCaapvv1Po1yradK-o7DE7rVR8-MpOnu3xqvYsJXfkwgIG0fZGB7vRAeg
Message-ID: <CAJuCfpFJOcWv3xDeO6-Abt=Jc9pBvyibVWofoU2TPH5HNFUtZA@mail.gmail.com>
Subject: Re: [PATCH 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
To: "Liam R. Howlett" <liam@infradead.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:29=E2=80=AFPM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> > release_module_tags() removes the area of a module, and the padding in
> > front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL =
can
> > merge the range with its neighbours and rebalance the tree, which needs
> > new maple tree node allocations (with GFP_NOWAIT) and therefore can fai=
l.
> > If the allocation fails, the area stays in the tree and still points to
> > the module that is going away. The maple state is left in the error sta=
te,
> > so mas_prev_range() returns NULL and the padding is not removed either.
> > If the allocation fails when the padding is removed, the padding is
> > leaked.
> >
> > Use mas_erase() to remove the entries. It retries the allocation with t=
he
> > tree lock dropped and cannot fail. Dropping the lock is fine because al=
l
> > the changes to mod_area_mt are serialized by codetag_lock. Marking the
> > area with unloaded_mod replaces the entry in place using mas_store()
> > which does not allocate and therefore can't fail.
> >
> > Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contigu=
ous memory")
> > Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e431172=
24340
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> This works.. but mas_erase() will drop the spinlock and reacquire it.

I think that's fine because mod_area_mt tree modifications are done
under codetag_lock anyway.

>
> If you use mas_store_gfp(&mas, used ? &unloaded_mod : NULL, GFP_KERNEL);
> then it will retry the allocation with GFP_KERNEL after a GFP_NOWAIT.
>
> The mas_erase() will use __GFP_NOFAIL, so it should always work.
>
> I'm happy with either way.
>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

Thanks!

>
> > ---
> >  mm/alloc_tag.c | 14 ++++++++++++--
> >  1 file changed, 12 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> > index b4e55bbf57f6..7c12053445fe 100644
> > --- a/mm/alloc_tag.c
> > +++ b/mm/alloc_tag.c
> > @@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *=
mod, bool used)
> >               used =3D false;
> >       }
> >  release_area:
> > -     mas_store(&mas, used ? &unloaded_mod : NULL);
> > +     /*
> > +      * Replacing the entry in place does not need new maple tree node=
s and
> > +      * cannot fail. Removing it might, and mas_store() allocates them=
 with
> > +      * GFP_NOWAIT. A failure would leave the area reserved forever, w=
ith a
> > +      * stale module pointer in it. Use mas_erase(), which does not fa=
il.
> > +      */
> > +     if (used)
> > +             mas_store(&mas, &unloaded_mod);
> > +     else
> > +             mas_erase(&mas);
> > +
> >       val =3D mas_prev_range(&mas, 0);
> >       if (val =3D=3D &prepend_mod)
> > -             mas_store(&mas, NULL);
> > +             mas_erase(&mas);
> >  out:
> >       mas_unlock(&mas);
> >  }
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
