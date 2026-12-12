Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064153;
	b=UnC36d09WfREOpGo2GYm9xzccTF5pGQRFZaL/tGKRR+69cjTodUt4MWbTzfIo+kb2GqM
	 PnlxtZwFhCg/R141RhEPmvr1rUOGR2GQ2wg6prU0E/Py51gwmfOZyV4JwHUDDVIoqQCvJ
	 mUBdqgUd3nCqGK4+Sn6BpjxM9wnYQVhoHjOQP5JaZVIIUy63labkUpWdlvdAjhIbrVi4v
	 wAF+FgaJ7ltBPptL4Fr3/eMDPcS7KU8xQDGIiZL/5uMU/hotZK0WNw9KQfbZ4DXCFsspN
	 Q747C8AQ+jDfUHWUO1bwH/Nh49Mk+2WLKuc+BKi7R330LDrc8QQlw31jRY128VX0LTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064153;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=fmRl1dyyeFAw8yrVKnizqi8nyTywpsrVPP5KVVnZwJo=;
	b=AaOl2izbgIp+pEXBMmMiKwWk2cg9LxAfDZObGthQ5vTziZIxlDrZ54eL4vvTLQ7VuiaJ
	 omjrA/nZBngicApaA5SX/l43mdUtZdgpXZbVvoN1EPP8cZ4pbn07U3rqCVzLlwemtGJ/m
	 arJZSytg3WzkuBIdfs96C9WFkP7XtNblnpAKyxI1aOolmWWOc2F6JpX8BWSDC5JHoG92h
	 6EF/TphLn2nUOuuzrocMNP28s75TURMPCLZ2+IgfkwadI8m5Pg3zlNUgiSSxRgDYwpPfK
	 RizFBr8HX75d6DEP84Hz7kUjqy58JgkzEhXgLJJZsydu2N08JJJAMl9123E866yPpjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Q9bYTJvZ;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DF0606A327
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DF0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Q9bYTJvZ
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id cBAgxaWHWV16IcITgxSUZA; Sat, 12 Dec 2026 08:29:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cITfxM9pil0cZcITfx5miE; Sat, 12 Dec 2026 08:29:11 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1d05d7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=7K_T5p_TrcnaJoUhF3oA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=fmRl1dyyeFAw8yrVKnizqi8nyTywpsrVPP5KVVnZwJo=; b=Q9bYTJvZP9td
	QoxV/RBbHQGrNqzZkwTJUVkRkF9gFMBeRFcxz6a/6Z/6A7IgIYc6qppJJqcOdkmonhs3U2s8OSXqJ
	BLSsqHI5doQ6ddWsPx2+qlDy9hj9o8N93VhoNMAfgm9EoBmOFZHhGRaw9EONVkCPt3MCUSe/gkmvW
	an9Kx3MGCrVQDsnxG/gImT92Y/c/6qbEVmztHediOPGBxjnEZOJ03f798EbUa3XtrxkVszXqUBZyW
	2g8FBImS0WQrH/bjsWqSpZfkE32wa6HZRv0FfDYuYp0CXDVo+7DqRU3l/E7vbTuSPOxuLLuEj2W5k
	URJAkFF9GGpIqb9N6vCn1g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60604)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcITf-00000001R7B-0NAW;
	Sat, 12 Dec 2026 13:59:11 +0530
Message-ID: <a6335d9c-fcec-4e51-ad32-a023f7234a87@roeck-us.net>
Date: Sat, 12 Dec 2026 00:29:09 -0800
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
Subject: Re: [PATCH] watchdog: pretimeout: Use raw spinlock
To: sashiko-reviews@lists.linux.dev,
 ShanShanZhang <shanshanzhang711@gmail.com>, linux-watchdog@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261212072755.52338-1-shanshanzhang711@gmail.com>
 <sashiko-outbox-265167@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-265167@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcITf-00000001R7B-0NAW
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:60604
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfB95l9EN1PihPHpc2FwDQBMzRozgNLg+mqkf2PXXDId+06fUgSSzWhky/jhaSrTD6oP0P1bV2QbfH1hqyixP/RXD9GuOtRlxRqJ+fpDPW/F7okW03QG9
 rlZr+nPL5zhXvyBxkGkXOqYf0Tt/ox4DOBBZJ81wOpBYsgbwHom9BUhlfNCRt7b395DRc4w08L8eInpV0zz+VnVD+JBHCihBqYlOaoe2Koo2seAMshWWjTBW

On 12/11/26 23:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] watchdog: pretimeout: kfree() called under raw_spin_lock_irq()
> - [High] watchdog: holding raw pretimeout_lock across governor
>    pretimeout() callback
> - [Low] watchdog: pretimeout: inaccurate PREEMPT_RT claims in commit
>    message
> --
> 
> commit 21aaba7892ec77bd48226115b5721b0cc286bbdf
> Author: ShanShanZhang <shanshanzhang711@gmail.com>
> 
> watchdog: pretimeout: Use raw spinlock
> 
> This commit converts pretimeout_lock in drivers/watchdog/watchdog_pretimeout.c
> from a regular spinlock_t to a raw_spinlock_t and updates all of its lock
> and unlock call sites accordingly.
> 
>> watchdog_notify_pretimeout() is exported to watchdog drivers and is not
>> limited to process context.  It is called from hrtimer callbacks, the
>> generic hrtimer-based pretimeout support, softdog, and many hardware
>> watchdog interrupt handlers, including those used by aspeed, dw, imx,
>> keembay, marvell, mediatek, npcm, orion, pm8916, qcom, realtek,
>> renesas, sprd and stm32 devices.
>>
>> On PREEMPT_RT, pretimeout_lock is a sleeping spinlock_t.  Taking it in
>> a hardirq or hrtimer context can trigger sleeping-while-atomic reports,
>> stall the interrupt, or block delivery of a pretimeout event.  That is
>> particularly severe for watchdog handling because the event may be the
>> last diagnostic before a reset and the selected governor may need to
>> log, dump state, or panic.
>>
>> Protect the governor pointer and pretimeout list with a raw spinlock.
>> The governors only log, dump backtraces or panic, and the protected
>> operations are short list and pointer updates.  The raw lock therefore
>> matches the required atomic context without changing non-RT behavior.
> 
> [Severity: Low]
> Are the PREEMPT_RT context claims in the commit message accurate for the
> cited callers?
> 
> None of the listed in-tree callers run in hardirq or hard-hrtimer context
> on CONFIG_PREEMPT_RT: watchdog_hrtimer_pretimeout and softdog use
> HRTIMER_MODE_REL (softirq on PREEMPT_RT), renesas_wwdt uses a threaded
> IRQ, imx_sc_wdt runs from a workqueue, and the remaining
> devm_request_irq() drivers omit IRQF_NO_THREAD and IRQF_PERCPU so they are
> force-threaded.
> 
> The last paragraph also states that only short list and pointer updates
> are protected, whereas pretimeout_lock is still held across kfree() in
> watchdog_unregister_pretimeout() and wdd->gov->pretimeout(wdd) in
> watchdog_notify_pretimeout().
> 
>> diff --git a/drivers/watchdog/watchdog_pretimeout.c b/drivers/watchdog/watchdog_pretimeout.c
>> index 02e09b9e396da..9a61dd64bbd33 100644
>> --- a/drivers/watchdog/watchdog_pretimeout.c
>> +++ b/drivers/watchdog/watchdog_pretimeout.c
> 
> [ ... ]
> 
>> @@ -103,14 +103,14 @@ void watchdog_notify_pretimeout(struct watchdog_device *wdd)
>>   {
>>   	unsigned long flags;
>>   
>> -	spin_lock_irqsave(&pretimeout_lock, flags);
>> +	raw_spin_lock_irqsave(&pretimeout_lock, flags);
>>   	if (!wdd->gov) {
>> -		spin_unlock_irqrestore(&pretimeout_lock, flags);
>> +		raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
>>   		return;
>>   	}
>>   
>>   	wdd->gov->pretimeout(wdd);
>> -	spin_unlock_irqrestore(&pretimeout_lock, flags);
>> +	raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
>>   }
>>   EXPORT_SYMBOL_GPL(watchdog_notify_pretimeout);
> 
> [Severity: High]
> Can holding raw pretimeout_lock across wdd->gov->pretimeout(wdd) violate
> raw lock nesting and stall hard IRQs?
> 
> When the dump governor is active, pretimeout_dump() calls
> trigger_all_cpu_backtrace().  On sparc64, arch_trigger_cpumask_backtrace()
> acquires the non-raw spinlock_t global_cpu_snapshot_lock, which nests a
> sleeping lock inside raw pretimeout_lock and triggers a lockdep invalid
> wait context splat under CONFIG_PROVE_RAW_LOCK_NESTING.
> 
> On CONFIG_PREEMPT_RT, nmi_trigger_cpumask_backtrace() can also busy-wait
> with mdelay(1) for up to 10 seconds (NMI_BT_TIMEOUT_SEC) while hard IRQs
> and preemption are disabled.
> 
> On architectures whose backtrace IPI is maskable (such as arm64 without
> SDEI or pseudo-NMI), another CPU spinning in
> watchdog_pretimeout_governor_get() with hard IRQs disabled cannot service
> that IPI until the 10-second timeout expires.
> 
> Protecting wdd->gov with RCU and waiting with synchronize_rcu() in
> watchdog_unregister_governor() would avoid holding the raw spinlock across
> the governor callback.
> 

Does that mean that this is solving a non-problem ? Has an actual problem
been observed anywhere ?

Guenter

> [ ... ]
> 
>> @@ -205,7 +205,7 @@ void watchdog_unregister_pretimeout(struct watchdog_device *wdd)
>>   	if (!watchdog_have_pretimeout(wdd))
>>   		return;
>>   
>> -	spin_lock_irq(&pretimeout_lock);
>> +	raw_spin_lock_irq(&pretimeout_lock);
>>   	wdd->gov = NULL;
>>   
>>   	list_for_each_entry_safe(p, t, &pretimeout_list, entry) {
>> @@ -215,5 +215,5 @@ void watchdog_unregister_pretimeout(struct watchdog_device *wdd)
>>   			break;
>>   		}
>>   	}
>> -	spin_unlock_irq(&pretimeout_lock);
>> +	raw_spin_unlock_irq(&pretimeout_lock);
>>   }
> 
> [Severity: High]
> Does watchdog_unregister_pretimeout() still call kfree(p) while holding
> raw pretimeout_lock?
> 
> kfree() enters slab_free() -> free_to_pcs() / __slab_free(), which acquire
> regular spinlock_t locks (such as cpu_sheaves->lock and n->list_lock) that
> can sleep on CONFIG_PREEMPT_RT and trigger lockdep invalid wait context
> reports under CONFIG_PROVE_RAW_LOCK_NESTING.
> 
> Saving the unlinked entry in a local pointer and calling kfree() after
> raw_spin_unlock_irq(&pretimeout_lock) avoids freeing under the raw lock.
> 

