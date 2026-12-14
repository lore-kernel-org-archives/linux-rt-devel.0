Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=CuToEwCammXluQpQwcW5E3+PWkDDLeQAFeVzApTLalG9mDsoZKyyfrWgpnyBH9jp3zjD
	 klYXfIGMCo9ZtqL7kkOHtS3EccVj7G8fg6vozreEK6lzXWJ8S6/bFEiW5AM9ZoMBlP8KR
	 xaBNtxGI5iSEE77s9s0T2PSvMa5Oas87RLA2azlNrJB4LKjqAR66zAfXTxWgonWDEodO9
	 FPzbSgNlmdMISrSZc29mg8dpsVdOs68HNLknDzwTo2aF3pLsS25EQljFWCUKLlmoflWVe
	 7kKpPztE020Lci3gGclnha7BRwqdLPzgHEq12AicdsypZxlqjZwUEbAj+k06POEwqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BQGuEwMuoszgczWaG54TFLrSq6WSUZe/nVyunGESFo4=;
	b=gsvGbGNMMRiHOOVbH6XDMWwm2yaYcxvmbuyNCG3AE1xA9NAecul0ntf3up6lX3JkRN2M
	 hO8OOPy3nzrvpC5CnFFTnEL5uo0ULUviiFQbCOq8qbcANuRBZaOzX5OiXDqrSjEy4X3H3
	 E1CcMpw+XYbv6fAGG6PpNo8U9b7kElQBcqMfqnY4ZnM32SK+Q3ppN3q/fFYLjVwMXNwBv
	 uKC7wXFlPfNWYnkP8GIr744jlBmOBOWrlijB++7dPodbXmDbYyL8obv7t1qhp+nJtt8gq
	 /Aj1SYFqgpGD2xcg5fviTnTLGn2mXw/fuk6ekXoVuC7Bc6F7Xvc97nGav+3vWRYdjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rgNgMIli;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3F660A261D;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3F660A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rgNgMIli
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=BQGuEwMuoszgczWaG54TFLrSq6WSUZe/nVyunGESFo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rgNgMIli9iL5Pw9orX5Bhd7oWfTcfNuWrx3VDBijI6YyPmi36O8k+/ZLPx/9U/lwG
	 tReP54LXM2UKCDWLunkepBk3dCF4lD1/eBPioznOWt7DRqR+/JcYvIFk7wbBiJ7xHP
	 B7bVd7KY/vPwK8985FJy85f74iEDnkkBnMb60197Vvpolhj9pE1+XXCwKU2B8kIYJh
	 EDV8ExioGcnW8JAZ1dguKCtqO/3thTHj7V+bK1R2AUzTxEW4I6EFbDGKJBPIy9Zsiw
	 qd/ZzIVnVIXMu5qVSFrahu0vXECYWbpiFSBlH5wmfC6h7kXaKEba8h/9EnEs7U5nU9
	 wJF4ugiZN/bNw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ1TSfzgNJ;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 51/58] sched/deadline: Count a task that departs while a rebuild walks the tasks
Date: Mon, 14 Dec 2026 09:38:32 -0500
Message-ID: <20261214143837.763930-31-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264257@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e694a0c00247ba389ecb9af233de0f58fd216fd6.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264257@kernel.org>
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

> Can dl_add_task_root_domain() reuse dl_task_count_bw() instead of
> open-coding the same sequence under dl_departed_lock?

It could. This would be a pure refactor, with no change of behavior. v16
keeps the code as it is.

Thanks,

Mathieu
