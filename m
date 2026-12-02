Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223273;
	b=2KNIH8GJMlA6e2kmlDQj4OciFAzBKOUyn4vavdC304WP1BN540b3mDJQBAznczdSulbd
	 caW49fWhyBqm5LN1N3d9njJI6xppFcnFAAfOYIpC2QF43DAilfZ689v64z739jSZXpCet
	 X2vmMvTpgh9JduqSA8fVfJntIrPU0LmCEFwL4kC30HaNSFgqRdr6i9OGbI5kxlTvqLikL
	 wmEaY4/JADF6qghIDG+trD5NAs5trJuAAXl+88+n4V0hiIU1Hgm7D6FkdPQo/SWbW+Wt+
	 6lIOpNPtL22MwKbtZa5Cp9+llGMhN2oBwW/ggGcnWEbKHtqtlYpC2y5JtnC5F225XVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223273;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XrLmVt8aCFrqRHtYiIdDmLo8izVkvnnvN/jRGgdiSXo=;
	b=Z6HOIfFiOcVKDogg3TuYAK4Go3ZvkrT+KvGSnG3Fzj5TZSoZhdjV7VEaK8n3guZBsYNP
	 RqsWkd7M5Rbqyo0e/MypNH793hbQbMEV+Nx0sPjex5H36AFJ/1S7F7szk985l6KybnUE4
	 5DvZgh2HKrGOK4Qur8/WjlUGJ3Q+hxW/8kU+5GxBb+lKDbmLh/879Nv+OOUAiWSm3ghWn
	 g0H2q71r8UCxKisN76ClMk6/ayyuSGsaklLmkMPk1Jp0jy6JLTZyk1c8EVhtHpbqBwC/L
	 1Eck3vDlaKqhMhrbSaes36tuuyd5Pjw69FZ6LwOw5ewcwHBemdTpsrG6OPRp7Q0r4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PcEjNuOF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE967606A696;
	Wed,  2 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE967606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PcEjNuOF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=XrLmVt8aCFrqRHtYiIdDmLo8izVkvnnvN/jRGgdiSXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PcEjNuOFaqJFgkaFYi/daMUiF+bna/XaJEluZp4fGlW11CjcAwsDix6AtpEDy7hnP
	 qOVDNCGIq2rwEOpOmgtMPlfXa+9iPtx9biOV/d69Ji/aL0y/+qI4XmrXGvugV0vGRv
	 GaJ9BVEnQb6//82CFucN+TS9KdXZTmqUuJ2HcfuL2ToJDsxdHGjQkQnxCcK5Sinv2Z
	 D6XV4WDUBpY0JmFUAza34zUhEMWFTkfwNHKWHNW9iUFbM1Bjv169aUntuO9jQKCaWj
	 /NFVBDhxZCbT3vOiRUbGQtadMo0Boe/sBGxfEqmFda/CVUj5jQxGHiAEK8LBfiQRPs
	 w7/nqIrNX+Odg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB6LM7zZVN;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 32/36] sched/deadline: Count again a departed task that a boost brings back
Date: Wed,  2 Dec 2026 09:54:25 -0500
Message-ID: <20261202145428.341797-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244117@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <3d7f00e9dbb04f7337da5c038b3e32be017b98f6.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244117@kernel.org>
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

> Can dl_task_undepart() skip dl_task_count_bw() or count the bandwidth in the
> wrong root domain when p is still asleep on the CPU that went offline or left
> p->cpus_mask?

Yes, for both cases. In v14, dl_task_undepart() will count the task on
the CPU that the walk of the task list would pick. For a task asleep,
that is an active CPU of its mask. If no CPU of its mask is active, the
move of the task to an active CPU will count it.

Thanks,

Mathieu
