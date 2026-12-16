Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=PmgILPM6xsY0GFi/jBlWLNj3/ivjhsmDaoDtIRNVrWDiZIOcbMv8ujpwQrvfg5mWWIqO
	 8cpv8qUAyQBuR2Dqp787PsHhkmymuZmoE7vWwoZW1k6+EnZP86jtWtwnArnLSWdGP7kjF
	 ljxybfJFcoumsmNsuqBK4UCY0Nqk/ClMUQ9QDHHVWB1kxcZglcKecbpCD2aY5KGwp5dAT
	 ytZ05CuyqAvY5SXbVZn9oFJR7b7RbpqL/snedKfVuvTyQOx6T7joj8EAP/coLOLxG3MYV
	 eJdo6qTNzRA0ZbzI4paGs5755LqbsxyCfpLD2LI3NXlVwt4xEPwFAnu80gHhWV6YUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ah9JizecCyprGLxbXdWxfVZmMc8IpeyOM8zj6pYoado=;
	b=uTPMW/MC/PyfHOSdy7fDV3Aoo+kr1yhsDYAbCcMVYGd6g5Z0dldMFig/4xVJmUPA0z44
	 3HJiXEGUv/uCjR9kRsIt/6SNToxFZFl+tHm324VgDG/9jhbv6R2IWoUwnMDrLZaobMoZS
	 ommqL/PlvvZuRwxgeFaUXxd61EvUKLyAPRHdiT2ZKiu3aVdeu8I9il8HmOW6wbmMeJADN
	 ufei7GbIifHr1TqDcKWovkbx9GHaOo5/eLoj3Fw4viaUsKjvfVD5IetEGN++Buyk6ONlI
	 Rj28hRcSLTNmtIUWcBc58BO2EJM5fcpMcSgqUNXzzvyko5+MlYd/6+/vTJE9i7DLxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=M5D8vgDc;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5176F606A68A;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5176F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=M5D8vgDc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=ah9JizecCyprGLxbXdWxfVZmMc8IpeyOM8zj6pYoado=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M5D8vgDc++KlZGpWnQDbdZdFounxdCwX6pdZ4PM7UL6zdBNN1SWAuAOyXC+njvcbB
	 m3EuVLwHQS0mpNuXaVopn+3FBFtuYioc1eDJDZwS7v44qJW4sqjcD7Kf47vBRbNNmK
	 8Tdzm61KE5uN32MIU96/DdKknGs0BhBF/0K1w8dlzumEB1KoT8EAgH35pvXue6wmIg
	 /ohl0hA73eO02gEBW2Nuq2khO63AZlaJ6GuBbCESCTXuM2k2zClWSQ3F96JtWsciRT
	 KCOarRczK2MTwV3L6aSdsDP5JM9jK3+/TeZ4wINAeVZHRAAlnwVYsbTaDydh4jUvW1
	 9CEsW1VPNBmig==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L4V6czhWr;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 18/58] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Wed, 16 Dec 2026 17:26:03 -0500
Message-ID: <20261216222630.904622-9-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268904@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <87c8d42265a6fa725cd9e8c8dd1fca74704dcbc7.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268904@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can polling /proc/<pid>/stat for state 'S' return before the sleeper
> is dequeued from the runqueue?

Yes. The state is set before schedule() dequeues the task. A task made
a deadline task in that window starts a period, and keeps its bandwidth
until its 0-lag time. A check of total_bw can then fail.

In the next version, the sleeper will wait until the task is off its
runqueue: asleep() will also read /proc/<pid>/wchan, which the kernel
gives only for a task off its runqueue. proc_state_of() in
deadline_bw_test will do the same, for every wait.

> Can reading /sys/devices/system/cpu/online or isolated into buf[4096]
> silently truncate the CPU list?

Yes, on a large system with a fragmented CPU list. This is known. The
cover letter lists it under Known limits. The next version does not
change this.

> Should report() use ksft_test_result_error() for setup failures
> instead of mapping them to ksft_test_result_fail()?

No. The reply to this question on v15 still holds: these failures are
rare, and the other deadline selftests report them as failures too. The
next version keeps it.

Thanks,

Mathieu
