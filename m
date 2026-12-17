Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495979;
	b=CjfbGVb2B8tBB4D1lfjx+UxqOM9REC50cvSdY+bmwAAIaBrDEDgFKx20ViR3i0Y0ZTDv
	 yUfPF5apPhg6NPHGYGafiuSBCHlganDGe1ExnABCMJhsCte2pc91BK27BRhJtqY6sA3fW
	 7yITWPazBibkS05MyZ3mW/mxiqC9NSsJyObzRPKQVk2OktHH52v86pPEjfoRDxWFdKrUN
	 zFTKhHavA5aPMhZiXlKoEd7HGraMSEHj+oFddzHo2imYbOI76bouLx/CO0SsBhufgnR42
	 s+2Y3SG+tnfsKDOStwk0/zfcfMK1V0J2PFb0DhUJSaWDURoPQe5RQoK2xDPexdi5syA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
	b=slRxzu9AA99bUreYLhGx62Z1DHjFcAsTNe34uMwIxZQt2HM/vdhgpTDoOY5afGuXqVl/
	 NP64eGwMAFC9QuQ3FaJwe/mFFvvyi2ZRLMl3I3jEo4DdZhbGkAVqGRrUhqYSR/GGSeTHl
	 HwZw8NksE7RVoByRr+oSdwW6FDddLBftyz9U4nklmF8eT651OTmAwK8BUr4rHQjfkptyq
	 5AAxsYQWGmC/YZDbFZZzj2LvWn+Zm+amwE/IZwdJNTJfWX8Om6IL9uXOWkseFuOOeTdlQ
	 1URcSKOVrWwmcj9u0ZzYInbyI1MoVx3QBz7rMxuK18fymLwNMFoTISq3vFZxUrmpmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyEuMkhX;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1F7606A329
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 08:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1F7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyEuMkhX
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f54b9ec1f1so2038915ad.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 00:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495979; x=1798100779; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
        b=lyEuMkhXeMz1notGdZBHthu8eJqcGU/a9M41PIyc/0CqvqLKSAfyAcumhFwiEHceH6
         oAisdJEm1w30BJro44knLzf4clivn9q0uHCx8BJa6WhhLmL9WjVbhy+yBVCH+T8EZoc/
         h/q8O6OLBuT8UY3xnKc1ePkoZqQWzh5D55SXuvH9q1UDKjVQZk6GOICURVhcLHghjkmq
         IY7xEkZ0q/n2Kc+pI+LnesSxQUS4ArTo/j72dBGfLUmQndzdvfURSCIXNawiyE6BJgrB
         6QDo3jI2axygA+Bun9Qua/r0mx7AwFHTjUbAdnPc5MDEjCfCVeeeuluvGten5+IU65gt
         NaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495979; x=1798100779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
        b=26O1OPox60ZAXMO0HawVseDkaN2UFClzYdpLXIwZYfGbmyCoXGS1/Pyjm+6MiqJ/a6
         3vlT6xtSBniikSiIIR1tOEHVCmX1SldYNev2HKsiI2vbaTkPPxIsthtP8E9gQfD5V4tR
         jip6XrbqfnBtznisAlLfr9jTqYTiydFIcEN8DkHvpWainmCW2bPBOMDeOeQw6HmUDjy5
         /LM/DIeANOzu3Q3aIbkrqzvSbrezUbWc77SdobW1caQOuSbwdFTJb9eyA1yYKPWwIJgm
         sVaHRqlaJI3ll2p7hH/A8veJGi0TgyAhbf3aF+sRiIV0jIP7L64WPykUt+CKG6/28RsX
         yamg==
X-Forwarded-Encrypted: i=1; AL+hErGyno4nXO5iX1dMZ+TBQbeNrn/JJt1UbP14LyDvU0YB6ykJLevyTUpX2253izh57Xv4bJGw9VAGUuibtWva1Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uH0sMrT8U8k3jmVn+kCrijukld5vjoF7Vn6xgU4e/c4a9qwJuEq
	wQdb39I02fOKNQmLkY8G7sMneEBMWeeyirCDk7A30ygm45BTGfUtligZ
X-Gm-Gg: AZFdTZc43iBDBjMj6a4VbPbwdvxQlphksCrxZiHwWuX2mnkWb8pVY2QZvHb+54cJzK7
	M9MkYHQ9XyB4yFFkyfC6BJ/8NXXlK8xFXLlIf3wNMbWnbwS3dy8QnkzHjZ6tuC04N2ql4AMNxKV
	XUWoWLbyl0cH27SngRqaeccMfx/4k1SPsb74BNe96V4fjXRjP6idKc3e1p2JaW4bAYYwpCTBKdw
	3Gsp/D8gkXiTrzlANeFN4wkiBCSgzb6t6BQGC0tmiObVYMnTXvsYddW5jfZfnTTYvmUkDp0Rno1
	WIZuRp49Rsg8enwnhYjjIwMxPlTKxnmMlVWeLUNMeCgEzJd7+ToSZWWs/S/qaJjpsVO2H0Y39Px
	yBNJEuJPgvuCsc3NWW9r3RHasTQtE2FBxWxOt2XHZizMJbviIDQUwHENBA0AtWei+AZZAG5Rph2
	pqQETPEMQ6dLOmCIkwUd+0TXLZRtRvtH1GlFiZd/hufuB6XTaX3v4io3BezxrO4oFwAj5nBgf3t
	eYa247V24ZAPrBr/rqziP527M7//zgfIjW/mJ6z1diLI/RbEruAqhZCSmN1e3qmDHJUaVA43Bvv
	NYP5JH7Rawq+BHmtBmtakTSqRsuTu2R9BKwBewrNO8PlggZaFw==
X-Received: by 2002:a17:903:44c5:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f548c72a23mr8132125ad.24.1797495978593;
        Thu, 17 Dec 2026 00:26:18 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm72394945ad.28.2026.12.17.00.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:26:16 -0800 (PST)
Date: Thu, 17 Dec 2026 16:26:00 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, 
	hannes@cmpxchg.org, akpm@linux-foundation.org, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, 
	rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, 
	apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayOcXUJWS-kO382R@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <ayKeXJm8JEflohvJ@gremlin>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKeXJm8JEflohvJ@gremlin>

On Wed, Dec 16, 2026 at 03:03:33PM +0000, Lorenzo Stoakes (ARM) wrote:
> Sigh. NAK. This is annoying.
> 
> Firstly, it's -rc7 and the v2 was last sent in July. And it's right before
> the holidays.

Happy holidays, Lorenzo.

Let's continue the technical discussion after the holidays.

Thanks,
Wandun
> 
> Secondly, you don't give any numbers or actual use-cases to back anything
> up.
> 
> Thirdly, I reviewed the v2 and asked for a bunch of things, and you've not
> done them. That's just really not how you do upstream, Wandun.
> 
> For one you've kept the sysctl that I argued against strongly (...!)
> 
> It feels like you've just gone off and reworked this arbitrarily, ignoring
> most of the substantive community feedback, and given how limited that time
> is that's very annoying.
> 
> The fact you talk about PTL locks somehow implying VMA stabilisation
> also suggests a worrying lack of understanding here.
> 
> And getting Claude to look at this, there's a ton of problems too,
> i.e. this version is just broken right now.
> 
> As a result, please read
> https://docs.kernel.org/process/generated-content.html :
> 
> 	"If tools permit you to generate a contribution automatically, expect
> 	 additional scrutiny in proportion to how much of it was generated.
> 
> 	As with the output of any tooling, the result may be incorrect or
> 	inappropriate. You are expected to understand and to be able to
> 	defend everything you submit.
> 
> 	If you are unable to do so, then do not submit the resulting changes.
> 
> 	If you do so anyway, maintainers are entitled to reject your series
> 	without detailed review."
> 
> Either way, do please refrain from resending this until next cycle at the
> earliest, and then only as an RFC _with feedback addressed properly_.
> 
> And ensure you have your own end-to-end understanding of this work, as
> above, I am concerned that you do not.
> 
> --
> Cheers, Lorenzo
