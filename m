Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=tq/zjXmK+lStyWSc4+JBbA8RbMPSfDFrmI85Iyi7QXKDpB3tvDxIKWdJTq4EX6l7Eyp1
	 8rOLBL+vuJOFMNh0ScupaeDv5ZZQehRN/P980M9/fKoqvv5GxRkycd6hu1haeUNCNq/yK
	 h57moemlBsq3iOeNveRHHDo+h2oVZdfMA2FJSP7C/CC75wrRPZfYrcjG111r2xsQawHJl
	 hrLSzMIlK5GaYJuUchbLAB/OEvBjIxJm+ppQTwtNJ4H+t6sQzN7+CSdbmmXop2gmviA/g
	 jpDbbdZc2ITVWXD52qI1jdsljutg3w7aEM18rO5jwHmk6kZQ+kjA6+Q1BDHBAfkbspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mp5FCMeb1YDBuzSBf6xSu8WJb3KYUWdGujLLLL5URdI=;
	b=4l2Jdq6wBHPAG3im6rpKsp5GiNd6yQUFKMYB0J79cPu4PUPqOViOisoFDhLgccbm4E6f
	 8CKadLYIcEqIBwLenRACjuJgp2IGlnooeheBZcI2v+2EmJzdU7hOsW2g9RxwVraEG5b4s
	 6a4IDt9iB47czJDWA6xwd63iAUe5SDYWv7vWoWs93d8JtNubOA2WYA+nLvKqwPe7f8A/w
	 Ju+wo5adol9LaG4PbJtqcJEbGxnQyHcBVKKG3jNkhQarA8F51dvNRjrwGwEu0p818p+ax
	 tJQX2rVAxASOuyj9gQfC5YVA1lAiovZl9NJnVY6BAabExG3OukJbxyD3H32TJWHxVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="FFid/3iE";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36CA60A261A;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36CA60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FFid/3iE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=mp5FCMeb1YDBuzSBf6xSu8WJb3KYUWdGujLLLL5URdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FFid/3iEzEcovEvy1OVuuhEqyt/u3RjNHPtXGOVWTAA8mn0MimIwgGKLWGq+r0285
	 58VNgXjzCl5YQK/5seXDWciNvm1zaFqv0/LS+9HhUXUewROIjGlhGByH+a4Ra55xfE
	 I9rbkOgNeYkm4y+2coWju7QcoX/Ide1PPZmEZSa5GvT1QOmjwSBjCL5WBeNxGp4+lp
	 Rs0zj6eyeakHbAMCXUgHcGzx8sNR9CE/RIn7RPoQH46Yu4aF508nWBLTANcJLUuhLI
	 GjvW4C4jxuWcQ0MRw0F5R14i7EknEIubnBp8dT7zrlHOVoQ84xOWLZBjgVV0ICIB8i
	 /WQA/OIymQYgw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P2VBWzhfC;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 56/58] selftests/sched: Test a deboost during a rebuild in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:27 -0500
Message-ID: <20261216222630.904622-33-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269168@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <c3c7d0d0087493527cdf0cea36f09e543727c770.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269168@kernel.org>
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

> Can spin_ns() leave more than 2ms of scaled dl_se->runtime on systems
> with frequency or CPU capacity scaling?

The reply to this question on v15 still holds. Below full CPU speed,
18ms of CPU time uses less than 18ms of runtime, and the 0-lag time of T
comes earlier than the case assumes. The cover letter lists it under
Known limits. The next version keeps the fixed bound.

> Should dmax be capped or decayed so a single slow toggle_q() call does
> not poison the rest of the 25s run?

The reply to this question on v15 still holds. A long stall keeps dmax
large for the rest of the loop. The later rounds then come after the
0-lag time of T, and are skipped. With dmax above 100ms, a write can
also start at once and end before the timeout of W. That round passes
without the race. If no round was checked, the case skips. The next
version keeps it.

Thanks,

Mathieu
