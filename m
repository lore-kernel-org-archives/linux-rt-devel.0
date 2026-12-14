Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=KwvL/guCf1J2ZyOzoXtTYnFwOrBU+/4sBV6wQoPxd0rYHIWoByuGwfjWqdL4M28CzUgD
	 RjwlMu2Pwt7QvJcGN1qN7/3ng/+7fx0XGYOKC259BUu5tSrOMueZvdLByPLwi5PwJCAjJ
	 /DIV9xtpe/UcAHdoS7yl90wfSGHIHrrcTeKY6axLxLkQi6BFQI5iHZBpouS/fbWYbVeg3
	 t3BwxJ2veYVF6OPPFrCEoQlNRBJESD5Sa8OtRxRhdJ88wKldnEH1PPEbU2+rG1C3kRXuy
	 Q1OkOk6RU0v/N+29SiJEzlggW04jKKpajXXH2HOZr2Vd61lf4MyLA076rxa5d6gifSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1QSiirqGZok8n0eI2b6tjwmZ/3iJjrw2QOvtZGZ4AGw=;
	b=R6zvdrGGobAC3G/5jJ8q3DsAN6fx6vMl8Yn3RhxrOWoTpd4NA4BzvNqlCQCcbZGHcxA9
	 IBTO3ykDL7Dx5FVCv8XWAJQDwJwWkcPJAWckbv1xX23OCGkgptQxoQqiNVd4153hdHD0X
	 dEBWOD29UpT5+8r1NrrtBc7uCohZNSQdor3L9SlKGFqx+sqttdhD8TWRhnHxZ0dapynZz
	 kAntSEOc0AEuBFcCbsvMWy8PXxSpPvlJPpoPjaIXXSrHI5lxXGqULJnbtmho88D+7+IT3
	 1JD9xKm3FUHSeHpIzrYTOTooT1v6WhsIj/5nOGrbMjky3Yym8M4Qi4D/L5wL2Q/4S2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="glugrB/e";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA55260A2616;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA55260A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=glugrB/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=1QSiirqGZok8n0eI2b6tjwmZ/3iJjrw2QOvtZGZ4AGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=glugrB/ecBI18GO5sKwI9P1EaWVtNwJyAbpAEzoIFz0frEZIwDiudkimLpMt5+fKS
	 fNSf/Vm3gYarxUJNS7apS6gVZa02GSl9wt9KuqKnaGp6LRGcog4LbeQpCuzzbVQUkO
	 QIJxHEMavXv81EeZyDjJbn2vnX6nhPLIsV6xiAiN+vA/JK2J5HHaVfsArn2fGLK/l5
	 qweD4/gTHBxhdpb6UrfcrvbZyuqcDtLbmS+TdfVv/EVPWPQ6cMLCRB5EfjLuWgpvcP
	 tjg92pYsbk5uvnxjIr2+bxdhGnvmMSnNut4+qdvk+mMAJweoFcSBwZlXLGLgVpozOO
	 YZKwOn/9Vo+9Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP3fTzzgNF;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 43/58] sched/deadline: Check the runtime of a task that comes back runnable
Date: Mon, 14 Dec 2026 09:38:26 -0500
Message-ID: <20261214143837.763930-25-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264216@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e6088c93719acc3a1f5c2e8f83f0c900c9fc4393.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264216@kernel.org>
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

> Can keeping (flags & ENQUEUE_CLASS) here cause enqueue_dl_entity()
> to drop the runtime debt fitted by dl_setattr_period() later in this
> series?

Yes. update_dl_entity() works on values scaled down by DL_SCALE. On a
period that dl_setattr_period() has just fitted, the rounding can find
an overflow. The check then starts a new period, and the debt is lost.

In v16, patch 48 will run this check on dl_new_params alone, and drop
ENQUEUE_CLASS from the condition. A task that comes back to the class
with the same parameters gets the flag set. __setparam_dl() clears it
once dl_setattr_period() has fitted the period.

Thanks,

Mathieu
