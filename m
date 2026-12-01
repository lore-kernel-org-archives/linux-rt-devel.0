Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141948;
	b=w837pyX3uWEmqtKz5cyzTcv7Wl9y9UxXQE3WhOAfivX1Ehj6gG0z5g1brvwCd6tQOWCU
	 Y6+G/BDWzZ8cjILb2g9wYUcPg28RJ1ccvp0RhEUaRgD8Qlrdozmrda5OJa0GrADv5Qvc1
	 p4rIskY6s9xUw6zgUFrKw4P2uY7RMTHnM5Q4x4kwfALtwvIIFE49EdAbWS7eqSDUvdXwm
	 xg/bg5PsaSR62+MhXiOmWBO0nQjPqTGgjzV+ZHCdQBWo3hsb2vu9MFkqkvqfX9NQe7my/
	 ySn0h17VU40SInzn4MtJ2kMj9qEYleljVZ63cJ6wru3t1xQaZQTdatpvp2ed84Ix5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EH2uH/9neN8sypOfDhwsK4ByoK5oVD0wbVoPoTPaSqI=;
	b=1fPESAxZ1l8hBjBHd7OKdqH8zdQizDH5nOlr0amG48kvfU5WdVblLgEzyds2szpKX68V
	 gRCY9MeoBe4DL1FJ2vN2SN7Lv2mVcWAPOyeQLgT6ubDD+bLbeFhm0JoKkLGU4mt8wNoP7
	 fb82VHx8DLfiXYgeEWTlHileSF2mAnPgmwCIcC75PQWV6almKqfdldXLtCivvQ2BKYokQ
	 FEKWcpXgW2OskmlCEJrZVzWk0R1L4nGCjkf4nu0hlDhzGeOBUsJnDt6YISx6B/N3u3iqd
	 FhefFE38MagAMd/7ud8XeOTtd3GomDAwEvrNp472hwYPHcPTej+Cu1gVFAQuRik4AIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DqmgDyBD;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3056D60A2600;
	Tue,  1 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3056D60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DqmgDyBD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141941;
	bh=EH2uH/9neN8sypOfDhwsK4ByoK5oVD0wbVoPoTPaSqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DqmgDyBDrCE1Dhg+b2CY/WRbeSiuBDyHKOMu2wuFGoFsbSW5B3WP8odfx/EZNgtdN
	 S6LiD6adqNgHUjMPzhk65B0UCZsqrRL/1KIgkPa0yOC/tz6updrgwqV0nGUtcHsSjG
	 CT5W2jDgGSPV/k1bCcJ7LjeZnbSyYavTkr43JzbkfDncWJUjnHPdHh1+5jLOlXyNw2
	 ySyIRC626MdakK/DARgHfny55fTNQBQYpbymMBA5+421xKm4ZjWIb6yZKHYdBuih40
	 5K8yfIyncGqqlqeH7RozzKEU5AXaZqD1GUyc2SPZkD9/13tCykd1lnUE2b8ShXg9sj
	 SGWp/+CNtS9sw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g910kTzYX5;
	Tue, 01 Dec 2026 11:19:01 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 31/43] sched/deadline: Restore the owner's period at a deboost out of the class
Date: Tue,  1 Dec 2026 11:18:53 -0500
Message-ID: <20261201161900.284450-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-237990@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <a802201284a7bff640a793ee06356eda187bf59e.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-237990@kernel.org>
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

> Can a task waking up while boosted be enqueued onto dl_rq with
> dl_se->runtime == 0 and its exhausted own_deadline instead of being
> replenished from its donor?

Yes, for a task that left SCHED_DEADLINE and is boosted back in.
rt_mutex_setprio() calls dl_boost_start() only for a task with a
deadline policy. So this task is queued by its own deadline until it
first runs. update_curr_dl_se() then refills it from the donor at once.
The PI series, which will follow v13, will leave this as it is. Its
cover will list it as a known limit. For a
task with a deadline policy, the PI series will make dl_boost_start()
hold such a boost: see my reply on patch 39.

Thanks,

Mathieu
