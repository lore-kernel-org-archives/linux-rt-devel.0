Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930872;
	b=CZ7xVuRcWKDY2RFV4Qk8Ray6sMOFJ88bKMKtEdkA74f+j7lYqgdOwqsrEiAXkQrsHjde
	 4JjFOF2sbwshpicpsxOdGYkaDWdO5zzp0t77OpC/3Z+H7asKbRZe62JXDXuSDlViODlLF
	 xvm0V6PKWDDfQEh+Oi/gFpmQ5GMGb1HJUf5DT5EM2CGHcSIJz5JMulo2lgEgi+Ncrjnbr
	 7BYk0Tgamax60pGG5FG2E94AwXZEoUrNvo4ANXJMjBqNpqSldu5JR/GJXRB1Rp9mQu8st
	 PUTBFI7a6PJi22gugE641H/5IIOtiXOkWUNEVkmxu2Y+QxRxXlnOwNlIGnyOVwFvC5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sI77cBtrPV3fVNy+B+DTzFhno6npAGA42mbPpwHNK7E=;
	b=CrcqniXJbWzVUg4e5diNgoQNFQAxRz4mFgW2l/Al1axIb8h94l9yKk+thPAeITIENPUR
	 E2QRmg5ISr4DhQrJLRIcX+u6LzwljzKwPFb/cqbC+/soFEDwxDt94RV6jOHyxsYnBK3i5
	 CZL1Wl6xjAv+tMXACDyQZMd4g/naZn7FHKmwEyxfM/HxzafR/6WwAIH2lBh5SWp9y7pLK
	 uainVW58h/DbEbhK+X1NGVz3WlFhp1qBGvYO8dS9zfcv6lXbrNAAoL2MrScWss6Tbu2oZ
	 9tq4ZBuYwKisc7EHW7hRIOMCGlzSo/J8hqINJT+oITG3ljR6MtOMQ5ScMr3nPYjEsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKqtbFBH;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CE4606A333
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 09:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKqtbFBH
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f7779e325dso1098585ad.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 01:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930872; x=1798535672; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sI77cBtrPV3fVNy+B+DTzFhno6npAGA42mbPpwHNK7E=;
        b=BKqtbFBHfZu93akSl02Os9NdIelxRHQANaYmD3uOV2MQanWRrc79WFAAjx5AVRJp8S
         tBkTr7h1B3YjbVwrD2IhT7q+CjZ2QgumQzXlh4ihDECvNXRpitBSQTymA2CSZxeIh+iQ
         8NiNXTDsuBWSEyHnjvf1MoYGyXkj4fSbCipEFpC/jqSoWSmmJYqXVhjNONwlfSCl60Ca
         UkTexd6o7fnqtmMQ+xcq8Eob1rx0zaE6fX0YyDE2VV7OmVv01lfshcjMtD6YYbEfeyTl
         84BqWMzWX0D7MdEsN3USVPkYgxYv3x7DUI87wM3aTizGiARTVKmTY4ekzuVGaLDs+GNK
         srMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930872; x=1798535672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI77cBtrPV3fVNy+B+DTzFhno6npAGA42mbPpwHNK7E=;
        b=pg5aQhYyao4OhHIAn872uLmEtVgtmTZQwFdvkFgp1mEl4BSQsgU0cwh8JgfcLZ5lPF
         GLmtKJW3381SWc4Z4jyjx94QfuS7rWT3ySHdcDfZJurlCfpH1N+ehsLuyIp03NCAOAlf
         dfguSV6+UwyGaRC3RJtU4QzWrNYOG47y+0kxYnNxHz1HCwrTA9lMQWqIM5uwfM5qFk43
         K7jrqBiurJV137x/ov+GKpyCeSRpd6CY14b1l38GYS4Il1KngOaswnOPqsGT28wafPQU
         ERVI6SgH8sA9afCEY5pQJ9bsI9KA5ulBdPVu3xS9au/m0fz+Awjs9fTgkWw4lX7TAExi
         J+BQ==
X-Forwarded-Encrypted: i=1; AL+hErFAqX2WSqKc+07Nbq6Z59uu+7FiMUJpGi3kwdhc43zo/gddkc8o+bHlcQczWZ3ttgbyHFQWx/g+5r1+5ZCQjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEcpw0BX0T+LLX7ZS9s99ajXSW5MpW4DDEm9uM7Y7WHxIHbw1HV
	p0sXuygy3ooJ7hxUSH1vopBH/sNnxWDJ+Nzz/kXzS7BezK63m2XZnP/0
X-Gm-Gg: AZFdTZe6whc4Few0/J/2iN/bwy13baes9iT+vf1VQhc4JiZrqory/fhrBYyBRDEoZ+F
	wDmWfcSKeEWFR/wNAqkoIk53hxrHeJVWnT14fs98mq2/826oiDf0X0Dnbksod7D4WImF/QzmW09
	M+CPF5+kBwUTeLBAKTck1ew1RSnxcOh7Pk+LfzizDXZqv9ns9I/kAfL3HxC6I41TOWKsEM0+ZIa
	9ZO1Sgj7on6ZLsuwkoTIY219fyeHoRMqaV5Y2ncAoBkdJRfFvwlB6D+PQUMCy5t0LhEIn1Mid8X
	DmS00GlbLzb+jvtuNOsKCFbVmoAlWvRLyZedLKycQbkfrv6x14Oxvoh1XXKwXm1eJ7csoxboUGG
	lSWprxsovW9kQxydmNDtVmAtILzQRMgHDidbn+CTa50imQ5emht3Mv+1qXNQd62moHBIMo0qX6P
	57uQgECZNOksMyuOnqKhBqDrnhy3rOYPVaj9rorUTarRBnR7Vs7fTxboU1FfZsnxmmyBHyn5pgL
	LKvFeCorI/i4Gu+rfwLiQ5/T2ON6dBa4N53LlhuD7KPAe5MQ3KcrRKCdzOVf0nFykjo7weEUxk+
	F9GYgI82JTV5FZVnreAqZxf9+CBzKapyKNWKEFq4eXoYZKF7HG9nvTBjpg==
X-Received: by 2002:a17:902:e805:b0:2f5:358a:79b5 with SMTP id d9443c01a7336-2f7720fd60emr13826355ad.3.1797930871447;
        Tue, 22 Dec 2026 01:14:31 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm65085715ad.45.2026.12.22.01.14.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:14:30 -0800 (PST)
Message-ID: <49ba5b7b-e8be-438f-8330-a72f3c3ca7b4@gmail.com>
Date: Tue, 22 Dec 2026 17:14:15 +0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org,
 rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com,
 Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, surenb@google.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com,
 byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com,
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com,
 riel@surriel.com, harry@kernel.org, lance.yang@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org> <ayPyoqXi8Z_zhnge@gremlin>
 <aySY0jrZGreL6wat@PC-Lenovo> <ayUnQHCBBqsf8IdM@gremlin>
Content-Language: en-US
From: Wandun Chen <chenwandun1@gmail.com>
In-Reply-To: <ayUnQHCBBqsf8IdM@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 20:35, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 10:25:19AM +0800, Wandun Chen wrote:
>> I have no problem with you disagreeing with my design or even
>> rejecting my patches. But I don't think the sarcasm are necessary.
>>
>> Can we please stick to the technical discussion?
> 
> I'm sorry excuse me? There's no sarcasm here, what on earth are you talking
> about?
> 
> I maintain mlock.c, I and my co-maintainers specify the requirements for
> changes to this code. You do them or stuff doesn't get merged. Simple.
> 
> I did a technical review of your v2.
> 
> Several points I raised on that technical review were not addressed in v3.
> 
> So why should we bother to review your code if you don't actually listen to
> the review?

1. Your objection to using compact_unevictable_allowed in v3
---------------------------------------------------------

> For one you've kept the sysctl that I argued against strongly (...!)

In v2 2/4, you asked why mlock() should consult a compaction sysctl
when migration entries can have other causes. In v2 4/4, you
objected to using the same sysctl as an RT check for CMA migration.

I replied to both points [1] [2]. I used compact_unevictable_allowed=0
(the default on PREEMPT_RT) as an indication that the workload is
sensitive to migration stalls. With that setting, the mlock walk
waits for any migration entry it encounters.

Sebastian explained how waiting for migration on a later page fault
could cause an RT task to miss its deadline [3]. In the CMA discussion,
he also suggested moving pages out of CMA when locking a range,
regardless of the sysctl setting [4].

By the time I sent v3, I hadn't seen a follow-up from you on my
replies about the sysctl or on Sebastian's CMA suggestion.
(I personally prefer to keep the compact_unevictable_allowed check,
but I think Sebastian's suggestion is also reasonable.)

My understanding was that we hadn't reached agreement on whether
to use this sysctl to decide when mlock() should wait.

This doesn't mean I ignored your feedback.


2. Status of your v2 review comments
------------------------------------

As noted in the v3 cover letter, I reworked the first two patches
of v2, dropped the tracepoint and deferred the CMA changes.
(I hope I haven't missed anything. It was a really detailed review.)

v2 1/4 -> v3 1/3 and 2/3

1. [Done] Shorten the subject.

2. [Done] don't reference legacy VMA flags in the subject.

3. [Done] Use VMA_LOCKED_BIT instead of VM_LOCKED in the commit message.

4. [Done] Why did the Fixes tag point to 90d07210ab55?
   That commit was a folio conversion. In my v2 reply [5], I
   mentioned 2fbb0c10d1e8, which introduced mlock batching, and
   6923aa0d8c62, which set compact_unevictable_allowed to 0 by
   default on RT. On further review, I couldn't attribute all
   the cases to a single commit, so I dropped the tag, as noted
   in the v3 changelog.

5. [Done] Avoid mixing fixes and non-fixes in the same series.
   I dropped the tracepoint and deferred CMA to a separate series.

6. [Done] Drop the extern on compaction_allow_unevictable().

7. [No longer needed] Avoid VM_LOCKED in the TTU_RESPECT_MLOCK
   comment.
   The rework removed the flag and its comment.

8. [Unchanged] Fold folio_test_mlocked() into is_unevictable.
   I initially agreed, but the mapping_inaccessible() check also
   uses is_unevictable. Merging the checks would add a folio_trylock()
   for file folios with PG_mlocked set. A failed trylock would skip
   the folio, so I kept the checks separate.

9. [Done] Use compaction_allow_unevictable() helper in isolate_migratepages().

10. [No longer needed] Move ttu into the if block.
    The rework removed the variable.

11. [Done] Factor out the repeated checks.
    The migration, split and rmap paths now use should_skip_mlocked().

12. [Unchanged] Convert VM_BUG_ON_FOLIO() to VM_WARN_*().
    The reworked patch no longer touches that block.

13. [Done] Reuse the helper from item 11 for the second compaction check.
    In v3, I moved the second policy check to try_to_migrate_one().
    Both sites now use should_skip_mlocked()

14. [Reworked] Reconsider the name TTU_RESPECT_MLOCK.
    v3 drops the flag.

15. [Explained] Why isn't PG_mlocked sufficient?
    I described a race in my v2 reply [5].

16. [Done] use the modern API for VMA flags.
    vma_test_any_mask(vma, VMA_LOCKED_MASK) also covers the temporary
    VMA_LOCKONFAULT_BIT state during the mlock walk.

17. [No longer needed] replace VM_LOCKED with VMA_LOCKED_BIT in comment.
    I dropped TTU_RESPECT_MLOCK in v3 and left the original comment
    unchanged.

18. [Reworked] Refine the helper suggested in item 11.
    In v3, try_to_migrate_one() calls should_skip_mlocked() to check
    the compaction sysctl. I used a per-task context instead of
    TTU_MIGRATION because the anonymous folio split path can call
    try_to_migrate() without knowing migrate reason [6].

19. [Explained] Could we rely on PG_mlocked alone?
    I described a race in my v2 reply [5].

20. [Partial] Document the race between mlock() and compaction.
    I described one race in my v2 reply [5]. On further analysis,
    I found other races that could also lead compaction to install
    migration entries in locked VMAs. I documented all of these cases
    in the v3 cover letter and the commit message for patch 2/3.
    The commit message also links to [5] for the original race.
    I missed your request to explain in a code comment.


v2 2/4 -> v3 3/3

21. [Explained] Is the latency noticeable and measurable?
    In my v2 reply [1], I cited Alexander Krabler's report of
    latency spikes of up to 1.1 ms on PREEMPT_RT. Sebastian also
    explained how waiting for compaction could cause an RT thread
    to miss its deadline [3].

22. [Done] Use the sysctl name in the commit message.
    In v3, I replaced sysctl_compact_unevictable_allowed with
    compact_unevictable_allowed in the commit message for patch 3/3.

23. [Done] Why use 90d07210ab55 as the Fixes target for this patch?
    I removed the tag. As explained in the v3 cover letter, I
    couldn't attribute this longstanding issue to a single commit.

24. [Explained] Why keep this patch separate?
    Patch 2 checks for locked VMAs before compaction installs new
    entries. Patch 3 handles existing entries.

25. [Done] Remove #t from the Link tag.

26. [No longer needed] Use vma_test(vma, VMA_LOCKED_BIT) instead of
    (vma->vm_flags & VM_LOCKED).
    The new code no longer reads the VMA flags here.

27. [Done] Remove unlikely() in the PMD path.

28. [Reworked] Why test VMA_LOCKED_BIT during the mlock walk?
    As explained in [1], mlock() and munlock() share
    mlock_pte_range(), but munlock() does not need to wait for
    migration to complete.

    In v3, I reused the lock variable introduced by your commit
    aea83f2694ed.

29. [Explained] Why check compact_unevictable_allowed before waiting
    for migration entries during mlock()? Does it matter if we
    don't wait for these migration entries?

    As I explained in [1], I took this setting (the default on PREEMPT_RT)
    as an indication that the system is latency-sensitive.
    If the walk skips a migration entry, an RT task may have to
    wait for migration on a subsequent page fault. That wait lacks
    priority inheritance, which can lead to priority inversion
    and latency spikes [1] [3].

30. [Done] Use pmd_is_migration_entry() and pmdp_get().

31. [Reworked] Simplify the duplicated and nested wait logic.
    I factored out the common checks into wait_migration and
    simplified the PMD and PTE paths using pmd_is_migration_entry()
    and pte_is_migration_entry(), respectively.


3. Three important correctness fixes in v3
------------------------------------------

In addition to the changes I made in response to your review, v3
fixes three important issues that were present in v2.

Two issues in v2 could still allow compaction to install migration
entries in locked VMAs. Another could cause the mlock walk to count
the same mapping more than once.

a) Cover the anonymous folio split path

   When compaction splits a mapped anonymous folio, unmap_folio()
   can call try_to_migrate(), so the split path could still install
   migration entries in locked VMAs.

   In v3, the per-task compaction context lets both paths apply
   the same mlock policy.

b) Avoid incrementing folio->mlock_count twice for the same mapping

   In v2, mlock_pte_range() set ACTION_AGAIN after waiting for a
   PTE migration entry. This restarted the walk at the beginning
   of the current PMD range. As Sashiko also pointed out [7], this
   could cause the same mapping to be counted twice.

   In v3, the walk retries at the current address, so it doesn't
   revisit the PTEs it has already processed.

c) Close the race between the VMA check and migration entry installation

   In v2, try_to_migrate_one() checked VM_LOCKED before taking the
   page table lock (PTL). A concurrent mlock() walk could process
   the mapping after that check but before compaction installed a
   migration entry.

   In v3, try_to_migrate_one() checks VMA_LOCKED_MASK inside the
   page_vma_mapped_walk() loop while holding the PTL. This keeps
   the mlock walk from processing the same entry between the check
   and the page table update.

[1] https://lore.kernel.org/lkml/66a0b183-825d-43e8-8a03-8ab98728c153@gmail.com/
[2] https://lore.kernel.org/lkml/11416999-ee51-4775-b346-c9b9d5ee42d4@gmail.com/
[3] https://lore.kernel.org/lkml/20260709084247.HJNrqVk8@linutronix.de/
[4] https://lore.kernel.org/lkml/20260709091316.TFgtBZlE@linutronix.de/
[5] https://lore.kernel.org/lkml/c372e68f-2bfc-45b6-a431-01bf55717247@gmail.com/
[6] https://lore.kernel.org/linux-mm/aySOW6bAP9rbm1X_@PC-Lenovo/
[7] https://lore.kernel.org/lkml/20260707131353.104F51F000E9@smtp.kernel.org/

> 
> Sending a new revision in -rc7 is already annoying, but even more so given
> the cycle we just had [0].
> 
> Have a re-think, an empathy check, and try to respect the time of
> over-stretched kernel reviewers, please.

I had missed David's email. When you first pointed this out,
I realized that I had made a mistake by sending v3 at that point
in the release cycle, especially so close to the holidays.

That's why I suggested in my reply that we continue the technical
discussion after the holidays, as I didn't want to bother you again
during your break.

I had originally planned to send this email after the holidays
as well.

Thanks,
Wandun
> 
> --
> Cheers, Lorenzo
> 
> [0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/

