Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874561;
	b=z5Cpx9+Qvn8McnZd0R40i4XOlCsqtG2i7/UqoB2qQ/rYhB/yC1kjbNZEM/LIqISEICfx
	 Kv05ik4Go+FHP/nckoenXV4zO+pdquFevkVdSd7z3iYGvszsN3UAOuwE702eQQDz/um69
	 PR1XTQgjBtaJP7kZjKSKkX1LNv5f5VqsTtJahYhcvqXcd5Ljfv0wUP1SuZ3O5w0iDYB5l
	 +3B74PloEL41CToTqVTulFD5kgzzDA2uflOpImtNKc3Z7xGlB5du0lxN5+StxL5jWQT6E
	 EWqyAVmLIn4vCmK1kJbWBU1TEUFISzrhedd7jbDi8YsFuStu8tljElMNaXghPwbVgBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
	b=jeV9mDpWEPmJwVlcwZ4Z+vlONg1sK9qys996ilkI86r4xqAqNY8HB8otpTGZ4SqIvR0r
	 09fL/zXImYScD5xus10o4WPHhvSbqxDUR7Gyl8JLuo3RXxuuAuA55vzh+1Kk4Gsh5CBp2
	 dQ4mvk23+alHYMr2qhD0gUtlUwlVIOVeRw/P+CMpPmuG16Q/4WtBoclBN+DQ+T+HHJ+Sl
	 tsWjTD5JY+AgFYrsAUFTgY6rqiRPO6PTioUUXX962hIncj3HG86GNMpsF0xGMI66NgRKC
	 AWAastY0PIDh5D7X8B4gZXE0m4G9tVZ9EHWWasazuYn/42zgSUjO1EZGXM21ZZgcakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dwNs8w4q;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A93606A323
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A93606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dwNs8w4q
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso1652506d50.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 19:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874560; x=1797479360; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
        b=dwNs8w4qKcgIRgF65/UDMg7C8p+7nLL7SFRg1pKlrxwZsYxp1MUoqqVwxWvYJVfmBZ
         9SfAqt/LFIEkk9XLEwIlX7Exa1bX2UtN1Fs6Q+5ANpmwVp4vchppLDG2cdXxNP4HNZKG
         paJMCbHo96tzUxcbUgZEIcy0UW4UkYuBoQFbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874560; x=1797479360;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
        b=I8LHb2u6G72Psou5W0nutz3r1jlCNcyEWeWGDwz3YXqQM5cmt/znex7b9PAx9pP5t7
         IKjhTmBOycKczGAIpqAOK2G8EdU3qjQcJJlH9N0J+2rwJZ+Fam9DK/J2+Ex8HTyaXgW5
         JbMiIaAb7TGcv34QvnI/0K8UP/Hkq09uRq4gk/+PvRDQ8Vj/j7mhjGjEUL5p5ICS0WfP
         43YtRHJvttbS/2CNk351M5bB9xpqubOkxkS8h5kGeTtlXjvU6ZEE8i8mhmmGcn98YN3Q
         AWX5SY7coBDLLilOym53e2Emf4fLjHwu5+HlCl5uQgOrcHydW/1NN57A9ND6bd13GUij
         +FmA==
X-Forwarded-Encrypted: i=1; AL+hErEd2QfIUFfydXRZqb/+XXzEdCtyXqB8anR7+Cjg9gzVJ1cndc/5AADh66/qsEW45zdfzwvbOnCeQfUh/7979w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/b5GGoWMug1OWpNZW/w2K7JfbXWpS87QGDDKXQ2suuIYRWxvFo
	AO1f5IRWEOdIqh5h0Xnmh/EPm3iO0GGStgTP/HG0+kRXwVcA2AVTthe05u7LJEfr22k=
X-Gm-Gg: AZFdTZcAbD63lhpUht/oq5hPdckFyvOqHvnepsi1n0IHGLIfoVmd+kTltH9DJcnDUWp
	PGuhV/YtFv8hBdr3lJqcTNXUCrBm0Sn50CV9nOBeoeyDDOcSsDxH2YTrRzkWRcyC+TaHXI0vpL8
	791002LM31NFpI0Eu4BIJMGGGL55AkqKla5xOgHshoN66BYPFidJXwesUfRZ8sgzavGD7l66/47
	EKv8/e5VgmFhh/bqQrRzHXZmbb9F3tSSVT8v6789IvnKcInmeqieCLYL2kGdBsMCUzuRZ3PxtY5
	8pjpoXxGq6WbrNgcpKES684v6SZEn9BavnCVnk2taGV2QdSDViCQ5C4if3vJUg8/sOFQCv8IREu
	pyzdKAcWrn8KJ4DcoJTwNyW+3HH59NdsONp6zfjPxqzY9Ylf85ZZmOv6p53oYd2IrpMrTCsSQd7
	Vadkubr4eUAxgjQVcIZSpRpguoVetVhQcSjo0keY7KWGiKwrgo+FCNwZuJkUIgK+Fb0H3lE5fCA
	7MPk5oBpf5OXEYYPEqb4p7FCAP8lmyDA3jzwh83G2G7EyCcvsOnqQIxQQ064vHw7koBFNMX+Nd3
	jPnUTT9SCnzTwzhrfAq1Izf7NYq3eUlXuDlng2O1i/hVD+S4ypqW0rUGZ8aEwuGvQMrj/pt002s
	YVcM/rLZAGcTqGn67ivYdRJiGY40iRemgbXNpJbPwOAwgFmWmq7moYCXTFJTeWiOCHC/kxU3emb
	6n7EJNi2uaczhAN0O4mP+ciCn/3KEF2MgKca4t4xLK4u6z682SOWmuHOvAUuyjBGTyZAVpVjlkm
	MXj/vijUstgeF5kVbY4VpR1GbVMwZGhKKXB8K5n
X-Received: by 2002:a05:690e:144c:b0:67c:2488:b2e7 with SMTP id 956f58d0204a3-6802db178cfmr2773304d50.62.1796874559811;
        Wed, 09 Dec 2026 19:49:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm19379667b3.14.2026.12.09.19.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:18 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:15 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
Message-ID: <axohO716m1gKfhXF@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Usama,

Usama Arif writes:
>context, where they can be dropped. Folios that were already under
>writeback and complete in interrupt context stay cached.

I might be off base, but can't the following happen?

1. Mark a folio under writeback as DONTNEED. Let's say its bio was
   submitted before the mark.
2. The bio completes in interrupt context, so folio_end_dropbehind() leaves
   the folio cached with PG_dropbehind still set. The memory is not
   released when DONTNEED asked for it.
3. Any later read() of the file then drops the folio through
   filemap_end_dropbehind_read(), which seems a bit silly.

Tal's patch [0] seems relevant here. I think a folio that DONTNEED marked
but writeback couldn't drop should end up the same as without the series
(that is, cached and without the flag) perhaps?

>regular files on filesystems that support RWF_DONTCACHE: those are
>prepared to drop folios at writeback completion, and unlike block
>devices, regular files rarely dirty an unmapped folio without its lock,
>which would race with the WB_DONTCACHE_DIRTY accounting.

I think possibly some negative interactions with NFS here.

NFS sets FOP_DONTCACHE and it also redirties folios that are still under
writeback from rpciod without taking the folio lock. So the
PAGECACHE_TAG_WRITEBACK pass can end up like this I think:

    fadvise                             rpciod
    -------                             ------
                                        filemap_dirty_folio()
                                          folio_test_set_dirty()
    folio_mark_dropbehind()
      folio_set_dropbehind()
      folio_test_dirty()
        WB_DONTCACHE_DIRTY += nr
                                          __folio_mark_dirty()
                                            folio_account_dirtied()
                                              WB_DONTCACHE_DIRTY += nr

Chris

[0]: https://lore.kernel.org/all/20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu/
