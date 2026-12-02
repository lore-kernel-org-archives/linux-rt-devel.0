Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223272;
	b=zDhS0OKnZPOwlYZdliTZtION/To+/tRJ+pSnMZ0GC6nrxbWlREMzR3CXwcj7jjVAxUpc
	 KJwHnVyzAdr5LUKTN8hfWE0kpKKpSKKno4wg454HSAu0ngzF0jD5EbsHEmQeWr958mxKn
	 lc4O9VhjC6/sk5nKh4I2bbD6M9mVtyvsfNc4b49nv/jCER9/6qhqmG0L/gxPH4hgtMSrs
	 xFr8xEfon4tubBJbJKuWogdeutVcpIaYEOMiGk+hygtJUwtBFVmSQDQFcgsrlHB/5bCP0
	 nZeQkA4qN+0BU8EgXlx3ifWzo/eZw/iQH64yQcCdsvBbnfFQ6h39VM+khXCwNoiYbrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223272;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5DFTNa/m5Xasq2NfZ+0ttONcr6IouaP4ep5kzBB4j4o=;
	b=YZnnmXX1ENl8rOPfYN1VJGbVhEUFsb0sBfMfC5rd1NkRwJjWtyxqM6nMi5NVkOrNi3Jb
	 gF/BCbfv7rCKKO7o2FBjCUL2kpFPRNVcCUyk4eDpJYKS5/v2VvzGAKGpuH3Tq+mLAAIZx
	 MfOjPraSlSRdx/2rIHydaq5uSizgUwqp0QFTFKee95dfR/4fSWjx0unCvKvF2onLlA6hP
	 M0Uq9MRv9NNnCBI3mEXuGULBH2RpKZvhe/i4D9s/AimKo5NhYr3J6XJ6XHvkNuMumMIeO
	 oYnMwhRROFQKWb5DBCmM7k+pdDTUGhQCSXsq1uDZiuPHSAbO/svGwX0jLpZKDQR9y/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=xjn8cdxv;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DBA606A329;
	Wed,  2 Dec 2026 14:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DBA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=xjn8cdxv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=5DFTNa/m5Xasq2NfZ+0ttONcr6IouaP4ep5kzBB4j4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=xjn8cdxvOt0NGEDa7i4572CEpzTLO1OzLHkbaey5IvuomJTGE+9MVwSSdD+5pauuD
	 R7SsKEVLo58RrJ+tDg/ILQGZ9ztizbBxI/FbSC2NNaEW6R5EhoBFcq8vSgB84MwXl4
	 iTqhSB2rp6ENeJJhm99wVfkVTmJDOEqzcfyqQuv9pvIl//oX7vt5vFSRPhpiVwOZnZ
	 BkTq9xMKGuQglEMMBF1v73+up5luM3PgOtVmpUd6C7JFbGrhBHf1tupMNTz5c488KC
	 L5VLIQJ0pKMfHSuimT5S77TiX+WH/gDLBucGPDf2oFEF8F+SC4LpnfTbNivi/BQn8S
	 aZ2rIO163wHrg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB29ZYzYhS;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 18/36] sched/deadline: Make a rebuild count a task in the root domain it runs in
Date: Wed,  2 Dec 2026 09:54:20 -0500
Message-ID: <20261202145428.341797-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244012@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <aff9227eb6cd2d2f2ff0a4833905e36452808bfb.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244012@kernel.org>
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

> When a rebuild leaves a sleeping task out because its allowed isolated CPUs
> went offline, p->dl.dl_bw_gen stays behind dl_bw_gen while
> p->dl.dl_bw_cpu still points to an offline CPU whose runqueue is attached
> to def_root_domain.
>
> If the sleeping task is then moved via cpuset_attach to a cpuset with
> active CPUs in def_root_domain (such as an active isolcpus="domain" CPU or
> an isolated cpuset partition), can __dl_task_bw_move_cpu() and
> set_cpus_allowed_dl() skip accounting its bandwidth in def_root_domain?

Yes. In v14, __dl_task_bw_move_cpu() will not return -1 for a task
with an old dl_bw_gen. cpuset_can_attach() will then reserve room in
the destination, and set_cpus_allowed_dl() will count the bandwidth
there.

Thanks,

Mathieu
