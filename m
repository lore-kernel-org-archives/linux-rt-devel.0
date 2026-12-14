Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=Xwh73gLwJMKQgkW3TriELAuhfZIKlwsO2186uhglBUZImvu2rvTf1spdi5NqqhexcRyF
	 nzKNCOEJrsJ1AHpffbj3xU0bNiLx7y/i49iNHrGETg5WalWEG5BFBM5lMfEwDRR2ofYfz
	 ZOY6vEWjtdrQiXBDdWBasBsLwGAsU+lBOI/YtHcm9c9wiUd43aSUFuKrZrb7PLTk2U4d1
	 QaebZfQ/70hIaWB8KlfdZS8o+S2ntD3ITto6xWO0DlUX/6eJuI/0nWWaDkF9BL6LI5F+M
	 +tfpP6lwGAULKhNMq1zqHdZ8Hc/cHBsr/1ho2kh+k3tYhbHXCnnBm6WssXW/INTy6Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VdjBoq7so3tWo9Vz0veVEx5mWry21ZjynzRgllPG8iM=;
	b=rRiiI52s+q7V5UCSV6CZNju3nFolYjNWhdQbFj3X8CnRfMmMm71Hs9gsRADf7l0F2Hyg
	 tpGZM7mCunw9WnUkJcEzSI+o9qhevOGX/iF4E2eEMdPlKPQfhoQWMJ/NYYnoUg8LomuXk
	 kJnzcAR8CJQ9SxrboSd/5uC15cTFTx41Ds+Vc3k1gST3pdyVUHAbdmB/ZSlq6FzCWWtz1
	 SoRO91754kyKSKS1RYNBBLTb8RGk/iyuG4ud9Nj8qWUvD3LVajSpWLVPvm7ai6NHXmUC0
	 G1JJyv9DAuaQFj5UStkNvNY+xuGIMhFOHhgObQHSGh5JmzPKjDoKTHisr1rZTtmNrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=En7QAv5K;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20147606A334;
	Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20147606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=En7QAv5K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=VdjBoq7so3tWo9Vz0veVEx5mWry21ZjynzRgllPG8iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=En7QAv5KMo/Kn9yxFOIrfELgABih+8okrlA/4eqiDbhe7SqKBTUOscv0Z0BY2d76Z
	 rXNsf6U1R7eYxQaRguGD4hNRfp4C0j2NRfNnRi+unOF8QRoUz2f+UzyHKwGRJm8hbG
	 a6PZG3lDeNnJ09OM8DPbMmFxJtxunkjeoZ6oj6RzsaemN1g9Wr5FBTzspSfsaZpDew
	 iJcNHdU9h8gMDKpfvLr9Gaf0CK6KGXyRv4bwMbfsvqGDZCnpUc5OsZHZLgXEd4jq2B
	 tSkDM6usu9rV1uxMz+qvXoGT5rz5wh9sthYdD4qRbjnf/0YKEh234mF56xQYgqmLQt
	 wCTG+XB7SihLg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qL6jtpzfQS;
	Mon, 14 Dec 2026 09:38:38 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 03/58] sched/deadline: Replenish a throttled task boosted while asleep
Date: Mon, 14 Dec 2026 09:38:04 -0500
Message-ID: <20261214143837.763930-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264117@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <7dc9934e315c844659d5e53c301795679248670b.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264117@kernel.org>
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

> Can falling through to replenish_dl_entity() here push a boosted
> task's deadline far into the future when repaying its pre-boost
> overrun with a smaller donor's parameters?

Yes, as tip does for a boosted throttled task that is queued.
rt_mutex_setprio() enqueues such a task with ENQUEUE_REPLENISH.
replenish_dl_entity() then repays the overrun in steps of the donor's
dl_runtime, and moves the deadline by the donor's dl_period at each
step. This patch makes a sleeping boosted task take the same path. The
number of steps has the same bound as on tip.

v16 keeps it.

Thanks,

Mathieu
