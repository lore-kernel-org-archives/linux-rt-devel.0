Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=ahjq3nU/ArMND/1JFOvltmZUHPK4PU87Yf5Bv9yk1lAxZz6az0zgiwvQq0WbrvjzsKQW
	 MoMu94bDQJ+lSYhyl8Ef8dQNNGQAQL/O4hf9E7Nq2VPvlSL/2LzKxKihd43iZ3wlazTOq
	 ATppUrfVDq2qEqC0YqYJnGjeYaEsMUDUt2CmcEUpkIKKKbIAiG/tOeQMyzOWbu8ebLK4C
	 eGPbjugpWEv9MjoXRmED4WPa2hlmjIixoUOv2f+Ok72CuIa43uYSo+OGxYpQxi/njd03B
	 ulHDVdS0T/03zwFziQuYkG4mpMyKYFGevGJfEmUTKn/+eE1hePIe39jHFDBeoZeHACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EkuDvfpGgCqDuS3MYtKAD0Tm3rDyc909ZOSpOta3JAY=;
	b=UL6IazKUFqCDdYqUYaHTe7VOzgZqxFdY2PkagVsD2GU50TNMRy8LteqpTLiMnzlcB7fk
	 v5tYVFzDhMLAJgNZH2+pQo957t1thz9H6xGTLtE7IJWTwQjjnu081bu4u+f9gkC3iu11/
	 +6As90fqHF1QQSoKfS5CEnDCC0oKycxR1FFrlsRL2eoSElhgeYgi07xTbRGA4ip5YBX33
	 8uKWth4NJnyUiUiNPW76NbJk83n05KZ4jn2Wi6CU5fw2ybE2QtVD8f1q+DqZJh7SvzIrl
	 Uw86Fqahl8o25aspffTLmBt5ScUYrkihMBtAq/zOLNX6vNHFTMYytgduiCKghAOyVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wTjMWzmF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03FC60A2618;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03FC60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wTjMWzmF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=EkuDvfpGgCqDuS3MYtKAD0Tm3rDyc909ZOSpOta3JAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wTjMWzmFDSfQNMsDSWjzHKDteri0h+4c/vJJxfExR/MsBHzZfFRU0m6l7oCL4TwYQ
	 O09K+T0LLXYl7LWwXoZ8ys/4e3Juqetv4b4+1Tq9BKlixDcxAK514+uGChwh2zxASV
	 TvhKPk2ZB/zSuiMk6HvIwEYW7pXWBs6G5PXiQeHR8/W07mxrN04ER4UTOzkZ5lMyqr
	 jn+QRj8/IFvKl7XILNyXV/Ee0XpMnEhS1BiCYV8Af308/lkyIdWB2XSflCppZVE13L
	 PsL6X9D4RbDmgAXJJ3Y6vdgDz8XB/wdW6ht5A1UkUPvS97su3Xn9NarWKO6cdr3uO7
	 94h2vJjRfCdQQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N6MrVzhhk;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Date: Wed, 16 Dec 2026 17:26:23 -0500
Message-ID: <20261216222630.904622-29-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269128@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <4f9510cf338cce51a368ff5ac1ea2cc8998e07de.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269128@kernel.org>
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

> Will this trigger KCSAN data-race warnings on cs->effective_cpus and
> subpartitions_cpus?

The reply to this question on v15 still holds. The reads race with the
cpuset writers by design. The caller accepts a stale mask, and the cover
letter lists the stale mask under Known limits. The next version keeps
the plain reads.

Thanks,

Mathieu
