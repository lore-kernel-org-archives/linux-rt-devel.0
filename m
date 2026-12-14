Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259127;
	b=f9iwTNxaHwoBhAaY6jvwjR6Sx/+gUMbn06mNB48s5XukY2Pjv00O4OCfGDWVbyW/XL1j
	 U4aWdPHYUvgm1AMEjR8SfXS+5Qjtv9uKUrbkwR6qB67sdJ4vujIj7dEZgST7lCya7PNEN
	 kpBYi8JblTHdFhC1iVvi4Xi2Qiq9rahtNmIIHhetVSkVy9aLxNBrjltRb1epjhR2rwNAH
	 qJ0Um1unJo0Z88sJakOwBFBObdAk6GJg7kx5Pe3YGnXkhhpuMhOGWUeVERiqaNMiYpsMC
	 3FC7IPQLSYwjnE8WQ3ZRKawuHux05th4s1AUHJK2xp3YB5/Ka8ldZxyaO+QaKuhWd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=btJZoqyjjvnu9TTzmllpVxC6X+4wLqZBwl0SnoFwGp0=;
	b=okUr6oacfAlRrrFuufvFi11kXqdvlgd/2/Y8g0T67unycvizJhoFP+upluaUv6lsbKhi
	 QwPydODPD9k/I8ZM6yJcVFI/A02tM0r5XZBis5SJ1ny10e4R0oWd9d8PnHa8Wer+88sV0
	 K7V9guGGK/6HVT3BXeOOBENsNCV47xajanbleV+kdA01DerbZJF2GKEZa3q4Oj7K97gv0
	 OR/A9wDa/RSM87r9uevXWWOpyxxSXN5hVq9tmM+sSp5dPI5+vq7Hnt8LSMMquLxaF8PqK
	 FKIbSx+uQIkAcz6GI9u/jR3ZdFmAP2HqcSCM+1F3cpwa/rHORkKYdTl8tzOELF/3RLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ORupQKzw;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752FB606A6A9;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752FB606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ORupQKzw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=btJZoqyjjvnu9TTzmllpVxC6X+4wLqZBwl0SnoFwGp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ORupQKzwLIb5zrgREVNPVbThGUx5bbwUYkVZCUbQtW1Z6uhGgO0TypAhJ8wYqiiwy
	 CXZ+VwXdCiL7Vx1KnNJezSQl6+wtQCGhYQdnfTJ6BrtrkitlUxBOj6k2hzgJD12WFg
	 xrZxbN7UM/vcmHMrdsmzZfsV7NZJmn3K1QFO5kS1ZhX2tsS36yYNiT8AF6UpVwp8vp
	 GsyFf4OoWpITNvMzEs/pn1OT+TzmatKZSiNtCnm/pxpWThXIwB9exeLJKseLAmgDY+
	 v2J0B2G4SMk85/O6AYlgmyZtoMZmvgoKR95r+vUXNUV13ypLHNUXTDaMpdkhxyzLGH
	 8UM7FNzuwDOyw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM5FgPzfZD;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 22/58] cgroup/cpuset: Wait for an attach before rebuilding the sched domains
Date: Mon, 14 Dec 2026 09:38:11 -0500
Message-ID: <20261214143837.763930-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264150@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <816f204b3d3491943873c081697d2a23504bb7f6.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264150@kernel.org>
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

> Should cpuset_full_lock() carry __acquires(&cpuset_top_mutex) and
> __acquires(&cpuset_mutex), with matching __releases() annotations on
> cpuset_full_unlock()?

Yes. Before this patch, the two callers took cpuset_mutex through
wait_attach_done_lock(), which carries __acquires(). cpuset_full_lock()
carries none, so the analysis now sees these callers release locks they
did not take. cpuset.c does not opt in to the analysis. The warnings
show only with WARN_CONTEXT_ANALYSIS_ALL. v16 does not change this.

Thanks,

Mathieu
