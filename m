Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=qo0UMOuROSlNvrP6akCaWxCAYx3PLpkd4i96uFF/G0HvoBLlZ6hGp9X0HN2vmStVcWRQ
	 njBizf48Iy9796UZtdYqVzmLzr+4jD+1vz2bK0N6pGKTLkJx5gp6pz21R8+sFHAhss/5N
	 zk7YjdN0dWCrQC61O6HLwn/wUU2thghHFHbVVn4dy/uV7YLR1Z8GHnRiBl9Sw5VrVY8eX
	 m1P20yV3X+vBKRyZc+7gP6nrKdV0O4SV2vYqT5RGDXPAr9toXbxIzPWcZWCOYlhaZapad
	 Eb0hG+C/nD+UlAi2n9He3UIIuXtMXWPv2tGlAMpWFt7rH+SeWKSsbb5QHZcdmVncDQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xYWiX4uY4VwG/QzvxbAYCeDxjN8/o+qpekHJjmC6GFA=;
	b=yyhmCoM7r72r0RbDm/mjS/Y8KDhQUlZfihjgqVhvNUyr681u1+fFXWizMmPfVECP0A9N
	 0l2PgxjoT7vRWL4csezY8nLgBrpjTBO2qyl4DC11gfN63DBUlEqBQSs82hbmFCATjAcXl
	 +ygH3xwlriqQfEdXYE7VU96I4ZbB38Y0mF4NV3yCHfHdFc35XKQw910WV/1o1dfsMzxg8
	 uBqMI8J4IOYF5G8q4Yyf3PKhwhPCwFCd/R5fxcsp2zZ9R0I2OBYoSee96Q1WtUUNMCsZy
	 YAAa2/EdLOm4ai8GE/mcVroemBpJLuhHcEHR1TyO4nDvyC/U5Yprw4tmVr8fL2d6b7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YPGv2bMg;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CA2606A682;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CA2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YPGv2bMg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=xYWiX4uY4VwG/QzvxbAYCeDxjN8/o+qpekHJjmC6GFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YPGv2bMgt2p2JK4Jy7BBgQMkgbd9LLX66KZA7etbLR1eY3tRFNF3UFXU6mTdO7vCv
	 ofMYy/oT+OA3sOk+J/zigTBVmExIWtKs3/qeLqZ2NipnH610vWw223bjaSKJ0l8+Ld
	 anx0mr9+Ej098SyCHvLE/AHO72e39U5ovBMUElACE1yahbuR04l7i6yZbA7aJRJDYN
	 bviIwKNm0YXwzjHzUOuFQGe+n6nm87g8wyHoy3Z8sQtXwCjZwiAt7tQFshmmV6PzIy
	 fplfJRjJKCjkkwdpQ1xm4fM5Y9mg8R8XpOLqIDWUaCDPR5+dXxsG7CXROz8hrpO5Pb
	 jnJSIJxevfVKw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P3KH9zh7T;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 58/58] sched/debug: Keep a dl server write out of a root domain rebuild
Date: Wed, 16 Dec 2026 17:26:28 -0500
Message-ID: <20261216222630.904622-34-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269184@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <826e1c1143b3d2562a7f73b25bde7a1285a59d59.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269184@kernel.org>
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

> Should this also include: Fixes: 97e1c7d467d0 ("sched_ext: Attach
> fair_server before tasks fall back to fair on disable")

Yes. The first hunk of ext.c locks the attach loop that 97e1c7d467d0
added. The next version will add the tag.

Thanks,

Mathieu
