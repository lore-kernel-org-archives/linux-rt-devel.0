Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223273;
	b=q5txR10qqEWt3njia7T+6OPV9JCrmLr4tHMgmjD9ph7izVYHiBEXc++hv62a8ZTge45p
	 c5eVt0XKt/5Pxp6ly6QNJKHcwKosJ1wHx3bBJ2hD9Kuju42xZz+BrWL2z3CP2MGNZ0t64
	 OI07YdOXSByO0QVel6HyVrsGSiXbT1X6hon7nDMgA7xseKC7CBCBMCtGvHfPOCB2KiMnn
	 VktWNsa+HbZ1baG3S6uqELas1d2HgBN4M/PlWb/UZVFzR1lKRAzX8o0zldHuVkKCXqmNN
	 XQ8E87xS+yYx1l1aeWe+SrxMkiFxFSBoNxW7hEUl8+/sDKct+gvvFCEcuamxUrfGlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223273;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L1paNapLq3zk/CKCTRDaYkhHuM4pzt8CMv6NrBknP4w=;
	b=J6cF0q7NIMZ3qpxEb1pg3Jq4o81qMCCStu+mbJ1sZ7LPOqFUpXq9Kmmc7Oz+Gv6fu1AD
	 RaAypRsHdh5a1zHHRhWj69vtXQCcWV8y6vIJ4CduTefO9FhWWPAB92XVS6A9L8wXj6BF2
	 HJk6WWJsDdJf47xLcXdWwWVum29TuzW7jb51pUjpfyw8iPrewrFEWCOCemaM98yjvkYAp
	 PKAHRxw9XJN6FAJRu2iq45XoSBaIN7PSmKWtUkINVKD9FRIlkS4FO1+I7MPkQdvaYIcA1
	 cdxJgt8j0xBu8sgf19+pTxWYa/GFEraYre1XLsPoZmPkhm0TxgnIH+wxf14PQngY47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MWlubD5Q;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0F0606A693;
	Wed,  2 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0F0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MWlubD5Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=L1paNapLq3zk/CKCTRDaYkhHuM4pzt8CMv6NrBknP4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MWlubD5QNb9fLxDOQKgdGI9soL6yyxf1lR51HbcXqqvmlT2DHpmnfLyxyQ7aEg5sR
	 m53gAZfziVTCO3T+1A8SWJC6XSaQjcU3hCH4Y6miMxCe5RYIB18RNmdex8Woiv4x2c
	 nXkf60x/aNvTrD0m10tcL9yvjLgIajqBn1/ZGBCtB0avGvCpcTOHYJGJR06gkwhHMQ
	 1kHwabEHNi+7oOLsfeQVOm7rDC7a8RtyY5dmUMBSGDr9WFSKaLqFj4HLhEMblES6NU
	 9pYsm+OeMVv950s0ZuMlI6BFtXS+N3kTqMBAoop3tCox9jBYvTK09ffrNc8JN8Wjsc
	 PiQKg+87Jcsug==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB4fnjzZVL;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 30/36] selftests/sched: Test parameter changes in deadline_bw_test
Date: Wed,  2 Dec 2026 09:54:23 -0500
Message-ID: <20261202145428.341797-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244087@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <ad677bee9bb0e8c00dfb4db563b2fba8ba9e55b2.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244087@kernel.org>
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

> Are several new test modes in pi_asleep(), deboost_case(), refill_case(),
> and return_case() missing wrappers and entries in p_cases[]?

Yes. These modes are for the separate series on priority inheritance,
which the v13 cover mentions. That series calls them. They stayed in
this patch when that series was split out. v14 will move them to that
series. The missing post of owner_ready in mode 1 goes with them.

Thanks,

Mathieu
