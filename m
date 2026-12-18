Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560736;
	b=lDrJMX5Y3P4y99pEKEZHf6TqTT8Kk92Qp+OQ8mXXo7brsbPPr7Eh7PWDiZrq7D/YKtz5
	 Auv83RJezCMC5XP7aLPZouRAeecAm3MmgL0munH7wbvlTF7/lc4qY0J0436K8GFUxCmq4
	 OOcpEw4vofJXapVbmsuTdzrwkj9wjD9lPEvdZKyGZa1ix0enjho6jmjQeankTb702rjFI
	 vE6ILp05bwknNWNGEoQlaReJLQH3h1lqNzcwLVp2tgAd4PCfuajesY4DQsi191PGE40Lx
	 16DWFTaf6IyPbbXvwd0d986hIqMbWBD6gfJSU9BiX43H9S7ewvf6UXZAx15AsgEDs9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
	b=e07CkBGtdMBiHbqulqHyfwaX6X0zbd/473JgKzKX5Q9QxvSckuhe1+nH/dSfEfB2pdHq
	 KmankwX40WLArojyAq5creJJAejIaY4FcXaFQPVNms+VumrItaRG+Nwjgi1fWJz6puM3R
	 HMmAh1vPfr3qRqWOO6+vMZDXoNpFwBeF8LpPJN1QZdbXL1hOxeWdDyxisQ1+ZxIq3Ma+b
	 lgXevEvExvHjnCar1VUAHPrjvutyWa92DFTFTl+XhODyz8ycqraQBLKl05iVQ7gzMfVLw
	 Z+diAbbFK3DNlh41E4j5UUX1Xu8jy+BoBh8Ppm1TBhpHu1rTL/30lI0P0iZk09Uj7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dG+uj9JY;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C62606A31D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 02:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dG+uj9JY
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso359648a12.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560735; x=1798165535; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
        b=dG+uj9JYN0nCANjeBKfFC7yTXvlNcVKaJrCXnEyuD2bZIEqVWn1TQRwP39jkNMPwps
         ouCPp7vbMidWv9PqXaLPshgEF8EycbdNHsBwz5PSzYYijtRlXTp6QeFmjQYuvctWZAU+
         ERFQDYjt6SlV6OC/5ghi8YXbJxZQP+S0LeS2u+UPbe06iP9rqx3r6Xe/kRuRt4EmbJoQ
         gf0ex8aofUXYnNSUm1znzTtYZCT+iHlSiIvXJdtFwmkZB+oxm+hov1D/vAxXASk0Xdy+
         veUVuNUfEb6jBLMorMe9ug9i+eJoZoiPv6S3LwkjcnZMOVVnCt4Q+BcaUKw5kd8dNej3
         YSvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560735; x=1798165535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
        b=M05Rl8vyCKeHl1zGPe2ZbiFOz4A/w3oD3QY+vwpBIeyp8JUOgE/wqSgANhUCN1NNGN
         6cL7JaCxErCDGTtrZVNNl9qBtDG2v1kFFQj9n7i/6CAKvSzxqk2rpxNWmzyhxPt/OOGt
         NsGN9RKmVNptDfgR/nMm42UDu6rphp7Vd6v6S2K+RtikXcqrMWsduasbKQSrbHbYZh/6
         n88itMiWFUCdic5SSz3t8nDOW4+pbyEip0qiB9o+eB+NvSh9qWLVJPk7xHj26wmt0cHL
         nqRHAuleNezi3/j0yq0AFwdD7zmc4jyUFhbhBh6WJwjToU0/pw6fBHls0yfRPKfGfj/i
         jfDw==
X-Forwarded-Encrypted: i=1; AL+hErGXPaQ506rfSlfVdZQAGWmw1/LFClSIqg1Wu4Fr1d1QQzj95Mqf5l1UKefriIa1O/9mH/3bahdNmuAw9AZypg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGoFZ9SbQh7IXuzDzBANImDk37P2cEWT4tJeebZ+ZvszgTQxHxb
	CBDPGZP++9uG1tWqHZr/OtpGB8mwuXfuMcoaWx7lgjXwxoEpR2T2f+Lg
X-Gm-Gg: AZFdTZcM23eda2arlnw+VGC7FzTVmKr5Ub/6e46/Aja7fiioaFvXTbGejf2Jc4przVJ
	x8qiGzP9X6dyoGv53aZNmrJaYAKvH+K//dLk+HyFVfazAdzNjdmsN4Yl2hD28hlHpYT9oh2uKeY
	jYVUgXSkKTD9Wg/eN413fLQI2PKY4inLDCF6JGk3SjC+049U4EKfov3t6h4+2yannEH3qTz4yFw
	d3XPvssWE+DnOmRPuez898cKxc9i7ExXe/DbQIHO1j+5hfkGXnDHfeuCZE+enVF2k2FQ7W151bx
	TrYpp32E+dctebrg6tMbLLEDeA6iSgC2Pm+GkqSgcUJas6gKu/F6xMp3/i2OkxKuTHC0j19e++I
	Jm5CrRvCrnV+cumzDJOKxy3EcwnxCygb44NWbjb21hWI3/5A2cnUiBcWbcLENhmoSvdaATtUo2o
	xop/qXxcG9BCtlR0F04KlS+g3Bh8NqtBtM6UM3FZ/Lox2HhSH2JlWZdm8UJo6XhW8X15wZpSQ4Z
	ofmdNymLnIRtESWwFhdJsG8YPjmtswkS5+FfZqPVy41OP22xkDGQUymIecCD7pmXwl6R10SPHoe
	YaEk9I9HCwOcr27Bf6pF+11rfq3JtRSo4B3o/NkVMndB9KJkVA==
X-Received: by 2002:a05:6a00:1d8d:b0:8e2:b9b3:594c with SMTP id d2e1a72fcca58-8f211fcb847mr2719073b3a.44.1797560735215;
        Thu, 17 Dec 2026 18:25:35 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm9913876b3a.50.2026.12.17.18.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:25:34 -0800 (PST)
Date: Fri, 18 Dec 2026 10:25:19 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <aySY0jrZGreL6wat@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <ayPyoqXi8Z_zhnge@gremlin>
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
In-Reply-To: <ayPyoqXi8Z_zhnge@gremlin>

On Thu, Dec 17, 2026 at 02:33:43PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> > Why is this so complicated? For try_to_unmap() we already have we already have
> > TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> > restore a missed mlock while at it).
> >
> > Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> > migration entry when walking the VMAs+page tables?
> 
> Agreed, but I think the more pertinent question is - why should we bother
> looking at this if the author ignores feedback? :)

I have no problem with you disagreeing with my design or even
rejecting my patches. But I don't think the sarcasm are necessary.

Can we please stick to the technical discussion?

Happy holidays :)

Thanks,
Wandun

> 
> --
> Cheers, Lorenzo
