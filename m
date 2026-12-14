Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=cD0utHnFU2zTOsTwiubkiUX1zxacjO6a425BZ+jP6tjtnfJfPGJnIs3WQmDc7Ulaupd5
	 3yEUS1/qlqNqHkjfL7Epr2cGfpe4cMD+GNeeaO6cLx4hBp/FZ6ea4icnLm+b4nubRfcUf
	 EDEO4dX1PujD0m+bWBq9sM8WC0XK3B+R9FYvI+tdWsLaxo7Q1YvnvyNkF9l6oo//Jd/sx
	 ieX53StPQru5IMcBgcB+ApSlFAPCZJFRq+RjUJCTgZ3qDUEsI1siKgMB5MXgwMRKWcQVA
	 /tLq/dY5fYArm8HygKh6P8Y9/WSQDuLyr5D/5g3tUbveGmkPXWqyWPcL7K+h3W4G/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YoXpci9NjZlXFyJkyrAwhJPST9BLUTYVJSwXclHFmcM=;
	b=wAsQimzQd6z0dMWPkFpWzNHlfdcICfRxbfnvixFKC/hWnpdcA+kUMv3n3ciF0/54ueLm
	 2qYky7lWkeyiQAxnD/hLtv1G495h8sbQfLvDaqgQc9Q6FDxHru8cv98U7ujx8FnTnzo8E
	 273PmxWOsPDFGQKKOL2DM794XnysvwRd0Ncw1/5FbuAJKpe/vHykLhY8UnEu+vi4Wb7K9
	 3cw823qrxdvwROjuu8XGoC0MfoWWTt+Nm0jeBh7J5cZfhRcvNFNd5mPN8zWMm5v5G/+Px
	 PqX0jVoAhkjr5q0SdLaAl8+Jukcvh1tPttKg1TroGz/KrqYK3ca9Qm6YaaPrQk88eBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="NRgv/PcU";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA6F60A261F;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA6F60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NRgv/PcU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=YoXpci9NjZlXFyJkyrAwhJPST9BLUTYVJSwXclHFmcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NRgv/PcUnQ529k6bOEh6J0lrMZVxdSqHYY+yTkxnH7cWrUCXJe9toNvpkaR/0lTrw
	 4dK7u9XfCjPFZPZ0xzCCZk5ZVKuRjtsd1aWAtzupc5EHpkjtdWVdlKzKG92m/JqEwk
	 cJD5PncwgC2z6KbCWE30D5tWxZlsTffd0Owm7XAbfRKIZu3Ij66268hyb+P2gajNhw
	 Uo8rIv+jl9vWDtH8c4wlKJroDu57o22iGF5p89KaXgedp8PYmpaLkXAGvvveIe+RFP
	 a+AXgmhNNzIALDlojuIJXfq3N3sLLBsUO47ZQdXOFFlh978ezTDj4stpqOu5WVJITH
	 nS/P4zus2NuQg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP5PyBzgLY;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 46/58] sched/deadline: Add a flag to check the runtime at the next enqueue
Date: Mon, 14 Dec 2026 09:38:28 -0500
Message-ID: <20261214143837.763930-27-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264226@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <7dcc9ad7c0a744cc88158fbf07306c165d7bb198.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264226@kernel.org>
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

> Can clearing dl_new_params before the throttled early return and
> skipping update_dl_entity() on ENQUEUE_REPLENISH violate CBS
> bandwidth guarantees?

Yes. A boosted task keeps its timer at the change, so its replenishment
starts the next period from the old period_start, with the new
dl_period. After a change to a shorter period, that deadline can be
close to now while the task gets a full runtime. The timer then cannot
be armed for the next period, which has started already, and the task is
refilled at once.

In v16, a throttled task will keep dl_new_params through the early
return. Its replenishment will then run update_dl_entity() if the flag
was set and the task is no longer boosted. In the example of the
review, the deboost comes before the timer. So the replenishment finds
the overflow and starts a new period.

Thanks,

Mathieu
