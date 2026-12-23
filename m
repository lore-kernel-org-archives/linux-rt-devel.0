Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053246;
	b=WShrC9XV+EHXcj4G3vtkWz18PFS6v4Y8inPjySONz0ED/X35ZnLGEaIiU3uX5li6A6v4
	 4OZZlySzKzLC28oUWMqK7AR7iJDovTxeW93SESOi+SHU2UHe1uXdba796c259eDwA1mji
	 0jmjrefZD3FIUJyZV3FdhvOI+bEUsuILGPtZV+9rAmSgnpXjYM/eR5tTA9qMsNNKJfkwW
	 0QqlBDVWzJhAnr7JfeEo/WYiDyb+U633G/y2hMNuQ+YXfRRSvQOj1uUtt26cukfJZLsV2
	 rmdyHua1x3CrO+qq6EYJlop4sdGKuSVZHUTHyl+3RfpHCPEI+oTpFR3WVMkmJeDYcYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
	b=cT22Fu8uCe+N5ui4y7JMh5VO0LKPO22Ja0E7zCWHBXZ3WqvkfMfxWzd46V/vKECxvKpG
	 9MDD9JXXReExgdPZW59hPIEgDpq3mkMWKPLElUmO2sPJidHj6jJ/8r1xYcJHbpJA/VSr/
	 WYovjG5zW6uFdEZ3ZDVOWZduziZJtcfK+nB9Gz5z8pQg9mdl2p84d/ysyNGBf1QD35Xnh
	 4Ve0npUWI3zPjOWi4N4z8wmXje3sqiGwGue2hh+N7ar5nV9u28tSlKMNGfRZ0tXon7/Gc
	 yqsg4o8DSebUXMttM59mB2Xz7t370LMzdS34YzYWel7vC5kUQ2uXvl2t9zOKrUxn8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UHxG0xbo;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6B1606A33B
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6B1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UHxG0xbo
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso2917144eec.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053245; x=1798658045; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=UHxG0xboXZt3lJy5DXPp60RSJ+dqwtSoXQzg/U6RWQTiYmYYERsVtnDNTmKkZ3ISu5
         cu/Wq6kwZrbe+Db0+ncK8WkBtgewl6y+CTi/wfrFtB0tiLcnrn7B/RahVIyauFOHhcIs
         ccg9GAlzYCdjtZxafm2Zin+1f5dpIJnJEjjxak4r6CDwVkm7z/DejCroeMzsVpeVoslt
         MSoMXwLmt0uxtIt7PAuD0pGc6wnj/n8g6q3joo8L3USyWmTt8nGqpkX3qBrbA3SfqOFg
         8ChoWYPWAeWeY441f+bRA9DEy8htaTknTO+dLgKJvB+5FrrJDGt5KJoUUq04QLA0YuRJ
         TPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053245; x=1798658045;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=m3pA/ADr1oLWX+TnYaHM1ej/f7OgYBcG8PFuMG9lyc2VcsFSG+uLZpeO/xs3xEE/aW
         vssmnpiEpFHzTYnoY5Rl8uaKkv+TTgcWvzEkCc2LfHXk+baNA11dfK11m1l0Tlr5HA1N
         9IpmIDzInkU+zsrR1CK/DuzQklQ7qLQwfB0JcjHdWkf+p7zFuyrchWCU0pZYe9UBGrP4
         5dUzhoffyZHLtXHEEU3eXdqF5hyRLiPa3ksUDw3cEFPDFb1AljQy1X0X0pMTqpnIZL8q
         Ljw7ZjapGf5wpgk9CJ8XSZcvA1biZfGhl9nqs6LyWX9Nn4V9Fi2SB/qmTKl/F12BFNr2
         gbFw==
X-Forwarded-Encrypted: i=1; AL+hErGDc5Re0NvZA37cpZgCrfNPjoEwmq6T7XMK2AMw0FROEsUgKfI/XOluVwstgs9JbT210WMEJRWgxcy0PMgQXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFBY0nurvH+OZh5l5g+gWlNw3ovx412CwMmpMiIeVgCT3FmGe6L
	jrcSwZ1DY8mfnOLujxhdWRtcJp5I4FVuaLflK05gTA114KB8c7YL08XmRk6UB3hvTZhD5nwwnsh
	6KPT/+Be1A8RKd9Vs8A==
X-Received: from dyrv48.prod.google.com ([2002:a05:7300:8ab0:b0:38a:dca6:1ac6])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2211:10b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38b27915680mr5746441eec.23.1798053244745;
 Wed, 23 Dec 2026 11:14:04 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:04 -0800
In-Reply-To: <ayi7wEk7gUHQGZx7@infradead.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <ayi7wEk7gUHQGZx7@infradead.org>
Message-ID: <20261223191404.518457-2-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 09:40:16PM -0800, Christoph Hellwig wrote:
> The disown/own API looks good, but it probably should be split into
> a separate prep patch, with conversions to it right after.
>
> And from grepping for rwsem_acquire_read there seems to be a few
> other candidates.

Hi Christoph,

Sounds good, I'll split rwsem_disown_read()/rwsem_own_read() into a
standalone prep patch with the conversions right after it in v4.

I checked the other rwsem_acquire_read() and rwsem_release() callers in
the tree: the rwsem_acquire_read() sites are all on synthetic lockdep
maps or non-rw_semaphore locks (blk-core, tty_ldsem, jbd2, kernfs,
ocfs2, percpu-rwsem, zsmalloc), while rwsem_release() turns up one more
real rw_semaphore user in kernel/bpf/mmap_unlock_work.h (which defers
mmap_read_unlock_non_owner() to irq_work). Converting that one to
rwsem_disown_read() as well will also let me drop the irqs_disabled()
check on the trylock path.

Thanks,
Peng
