Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516992;
	b=aeOQbuiQt8bXm78CzExS6WanpRr1fUBPhTJrYwNosD2GWmpDBmjQiX9XkoKOUBPDmJG7
	 J0etBWwDic9bNmaaAZLuvC4qw+etBiXZy46eR3INubxx8nK/A68WWF6ugZrFYhMiGTzjI
	 LwYtfD6QkRNyvToFL5QGLG92P1cAkLRTHUvuaFd90QOWMuxPs+XVObWFEsjwackGq6hZP
	 /WvRCMOYu8ZQXQcyq8ksg1e6C9c9WOVwYYoUy1l2BkU2UZbTm7bw9ARjlvyCZeK1h5AB7
	 PAWStS6cM8dISbU3l6VFET1eTlgglgi0+Cq1A0Qd12q31G6HfcQHo+O39E/bhPZHfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=vLs227bhF55FGn104EGrCVVqew8KiUdlMDO6OT4CBzGAn9wiefXOhO/hH42+MSEA1vWH
	 xBFIDOSbHZttAVdtT2DtuvByqtBCC7a92VBAbU8fV1CjReqQhRfZrtDo3hCz3ctIBrtdX
	 Ygksqv/I6FsUXajXvK/LgpQr5ODhmOSIYbP7GEytOjCy6y3FO9appgGSgSZ9Me/JXZ7QQ
	 FWMAfP804yqcLjUjt7rOLFA24RKmO2nxXwqT9Y7LhlqV9PFev7RLeQf7oVDZ4VmaaABoQ
	 rS9PUg7anKf/nEYgnmvPPezbN36kwZFRELTRT7D+U+BmXj87XEbMefu+w5N2LJeZAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACjQuQai;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BDD606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 14:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACjQuQai
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516990;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=ACjQuQaiKyjh5Lc3eVsbgYTfcq2V6pYtUsBo4xiHEmccapbsI7te2N/iz/Lj4oGwJ45ii7
	W/Q/YYA0NcW1ZT1IIGdJakE50Qs0Y0+HPcNPdY8einkiupOQ4/2B0/msIlP2iLpUoISZ62
	ZQR6AmJrLfQi2uq8devABCi7eVK3jaM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-221-OOPV0DURPaGfLovnM8gOcg-1; Thu, 17 Dec 2026 14:16:29 +0000
X-MC-Unique: OOPV0DURPaGfLovnM8gOcg-1
X-Mimecast-MFC-AGG-ID: OOPV0DURPaGfLovnM8gOcg_1797516988
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eb7fe28a7eso375130f8f.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 06:16:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516988; x=1798121788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=f9gErqjmpcTEFJSi1BEWc3G96fltYH9oc5QTWQSvY+DsB1JnbbMSOGnsqVGXoDOTyi
         tPtxXpCsesOY5LgSXWkToSIsH7fKWhMwMhpKd8qQIpalRK2XduDkLZHAksTFP4mvaBzj
         Gc/6XQ+90NksNnyTlU/IjBGuaUR8K3ZZwZnSW2rz9V+zZDSbJvS8HXSG9SKV/jFDYNS7
         LVSOBVLM3wLnEpJwL2P1qOw0tZ39WKGl3lr4Kvf9ZMwyMSWtHalz9Jo+sAQfACrntSW9
         aaggIxlQRsDhCW4Qg47eKem/QyEqZlua4eq2aOAiID+RT9fCzAutp/DDDL5Aqkt4FrY+
         7sqA==
X-Forwarded-Encrypted: i=1; AL+hErHdGF4H39VDtBnn8sukoXRiMSksrCZdi/g2P+6O9nd69QKAJp7bBFhv4lI/9cBhUnhyNMUlABf5xtsneHBXSg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvAq0/OdargleLVMaxHqa47HnEESyyxC/fWOrc4PQ/YKhc6R/G
	JsymySjkButEkwfrDMDp3PM3/KrMMYZnzcWOWSTDenMdqWZo896FUJJ87iFOuLRJAeU69Il0Hyw
	5iP/slBnoxfHVz0gGkoG/Osr7PZDku2O7rndSLPp4k1odNegplbif+M8PTKoaLLDTYyiX
X-Gm-Gg: AZFdTZfV1URk7SAbNZQdhP/pgThtxs+TxCxHwuub7Ec3k3eQgrClCfVtcSaFuU8JF0h
	ofanq5+9RQXkrMhtYEDDGpY0tAuaKVmsDBrHTzOWI2O3kYlbCeZvs7iF2yPF/P1947ENQxe5e9J
	BOoN5J985jXUkYuRU9sXfdp4y4k9X0IZkN3FD8euvkCo3UHdtgmCdIT6rUKHyxWYZsZEIJgu9vI
	6fJIOKEHXp63LG2cPhm47sgvQ8FgjUdzFehRZg9hisENzUNabwcbORQJvdCEuFF9RhGo3hkD9p0
	ylEzv6eAkPERfXKBxbLSGkEHB/oMhdl8GvTVvleXDffTkd3H85im/xrTSByDpAVL/+Imzn4aANe
	i1jcOaKq2J7pt+oZFO/lbdtiBJ72vCGtOAZkR3wgG409KGOheWxNxgRhprv7dCFVmcoB2mg+pV6
	Pn+8Vy+4e+DGYnbw==
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289749f8f.5.1797516988196;
        Thu, 17 Dec 2026 06:16:28 -0800 (PST)
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289666f8f.5.1797516987749;
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm12383529f8f.13.2026.12.17.06.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Date: Thu, 17 Dec 2026 15:16:24 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
Message-ID: <ayPuuC0FPD3LVMMV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
 <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
 <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
 <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oJsE34KFOVIBm2V2paQZwPK0N2pTetIStMS8DeNnUA8_1797516988
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 17/12/26 08:44, Mathieu Desnoyers wrote:

...

> Can I add your Signed-off-by to it? Here is the changelog I wrote for
> it:

Sure, thanks for testing it.

> sched/deadline: Do not refill a boosted owner whose donor did not change
> 
> One priority value covers all deadline tasks. So rt_mutex_setprio()
> never returns early for a deadline task.

Maybe "All deadline tasks share one priority value." reads a bit
easier.

...

> Fix this by returning early when the priority and the donor are both
> unchanged. dl_donor_unchanged() makes the same choice of donor as the

I don't think it returns early? It takes the rq lock first and only
skips the re-enqueue. So maybe "Fix this by skipping the re-enqueue when
the priority and the donor are both unchanged."

The rest looks good to me.

...

> One more thing: after 01, the kerneldoc of rt_mutex_setprio() is no
> longer true. It says "Call site only calls if the priority of the task
> changed.", but the chain walk now calls it at every owner of a
> deadline-boosted chain. The comment added by the patch above says so
> too. Do you want to update the kerneldoc, in 01 or in this patch?

Good catch. I'd say in this patch. The sentence wasn't quite true for
deadline tasks even before 01: they all share one priority, so a walk
already calls rt_mutex_setprio() when only the deadline of the top
waiter changes. With this patch, rt_mutex_setprio() handles a call
where nothing changed by itself, so something like:

 * Used by the rt_mutex code to implement priority inheritance
 * logic. When the priority of the task, and for a deadline task its
 * donor, stay the same, it only records @pi_task as the top waiter.

Thanks,
Juri
