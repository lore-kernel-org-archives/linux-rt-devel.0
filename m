Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=vUgOmG2pAQQEAcQza5XQSfiK9S2Vx/WYYYYoB/lR/u29n801JG9li3DnMNNgArgelsok
	 1JVHu3HHHhGMj8ulg/eMTQHFUR8MZ/7qH6LMzl9xlQSHApVVbuzj2zFFguJvdCYuOIBop
	 AqMpUk7bbY8X5cMYzcYpPh7TZWJEVxqzksgwEbS7XhGTo96gNmAdMyOjhSoNUlOmztp1T
	 fMXY5s/qCurvCVWRBgbnze2tUYbsfNR5HvBK8ZS5PrkIhAyt+0kp6QHTkYif1gpiweijH
	 8vcRvmGbQOF+ToGK46aEmxeoUCqBKPf4F99uywxQUoTut/NNpKMHkM34RmN23nhBeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=59zyAnfigk2cipMOyDIJ6WUN/+vKkT55EZlPknNc1RI=;
	b=eLkoGiUXfI6/oqZPD9vzWRdc+ioEWFyaFU+wXtWU+D58BjB3x8mtKgVbysZNm+MxCP+4
	 MukpWEDIbM1H8873h7KCIT6LJEvK1nEL50ZKcss4zEwAOHYngV87lv8dIzL6doIJ5Rzck
	 wlSTSgpW/e6J4C5Ad9LvSsQ1Xek7jRUvUN9EVdqqFqZuzGbfbWef5XyKsAF77z+U7CS+e
	 4YwgEZw0QO/AuCyN7QpKwz+ZrKhvmYENVDjE6cwQeWbQ0Zk/tjcAG69DFu7V4caU6Hn2c
	 tOCEgcw7LHngANZAuimpBrnn1JMjkTHxze4SJLoRFHpuyvHqKXi8h2Ai55paCJKdFuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="im/xKWC7";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE0660A2607;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE0660A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=im/xKWC7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=59zyAnfigk2cipMOyDIJ6WUN/+vKkT55EZlPknNc1RI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=im/xKWC7An72YRXGjjBx6dDapBrNaIuXX9wFtZR3zFoBdZQZwPY91O+ksdDJP9BuN
	 vNkEzYzPcd95/edM+yW0ZdyAzgPvmEifAppT4nPCpNj9wdaEh35dvSVBpkVB+MH4Z2
	 ZxAr31dAmSj/kZlr02ozjEjGHztLwzLp0KAJHdqZaSv4viR+5T0T9lpcOwU9cnqDlk
	 CvvMRBwn/z0BIpnuY/BGv7H1RM3mTomAwnyuy9OhNM01vqG+9VaphUXsADZChvemFP
	 4eOyyOyf3zFkUunEhHiNiiN6yB8hmGJtXSaBbgkeZIk4JqF7aZr+fVtNnAItu+sKtq
	 wsoVuPloob5sA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN39myzgLS;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 31/58] sched/deadline: Count a task in the root domain it runs in at a rebuild
Date: Mon, 14 Dec 2026 09:38:17 -0500
Message-ID: <20261214143837.763930-16-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264176@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <29fbea0757dd332e0f601c19887df691f47d5aca.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264176@kernel.org>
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

> Can this count a proxy-blocked deadline task in the wrong root domain
> under CONFIG_SCHED_PROXY_EXEC?

Yes. A task blocked on a mutex stays queued. Proxy execution can queue
it on the CPU of the mutex owner, out of its mask. The first test of
dl_task_rebuild_cpu() then takes that CPU, but the bandwidth of the task
does not move there. In v16, that test will skip a blocked task
(task_is_blocked()). The rebuild then counts the task from its mask, in
its own root domain.

Thanks,

Mathieu
