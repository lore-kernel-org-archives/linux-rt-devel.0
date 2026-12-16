Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=Mue36Y8/srnZrJvaJNGWqqzjXe7JDHf/pq294j/yH8TdGdRsM+zFWksxFXxT8YTTpoh/
	 lT8WEnoHdqYFJ2s3Y32sdyldwsSL8j9siWwVcbCIRXHuT/d7aT4WMfHsASZAMvok6I8lL
	 ZTXB8o4MhBSk+iySxptSl5UHlaICRmDp2avzagjWN1ku+RNsG+Irxoipj/kmdDFAdgTOE
	 hva5mrtZX3vp4qwUnccoABiQC1AFj2pMijFMA6AgSoxMKRLA8YSFNZxqasGx6mdA/Maae
	 DpX0/RzE45bM2x5WjkPieZ1+vtjo/+Q2Nn8TboWLd9COsdTn+X9q2e9/UkUQzS7RMpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yp82EEnYoYCmHirpHf7XaWvFKBsKpn0R6bRtsuah6po=;
	b=OkAiLh8yuYrrKlgiIgsZv6P3qRUptcJbSyFAOJax4fE/Xr5rERS0dx2tnczjpDtpXXgF
	 nHXvQNrw2zmY0KZrrvKZ8vmruwRm2YqOeEdRgsXgUrZRDX5SEpSB3nKT+LKhlFsd8ndKT
	 XxRELF8EBRrj9tLk9lFwC4AfJJmMZMGbg1baD8aS1gRMNm0f2uFvtzEHZU4N6g0bhxlTG
	 C9VgY6887H/oUedDaL1UBGR6LVPG5iKBCskxW/wKZFzBJJ2DlvRgYFtvIY2D2hStRloP8
	 HH/o4CdeSWBuruj/U3k5HCIZMSzbnhaCIsK/8lJlpMt4GOY1GaQwCYQPyLfxX6yOPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=S9UXmwnx;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA61606A329;
	Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA61606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=S9UXmwnx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459993;
	bh=Yp82EEnYoYCmHirpHf7XaWvFKBsKpn0R6bRtsuah6po=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S9UXmwnxK7r//FcNRrUDS/1frIjQOKKcdmcd1dP1MrZ1IMp9yTdXCpFcJa823E5q+
	 jX47CtDSz6vcv8Eej1ZbubR/fjllHsqK5cQPkm1A9LZ3ENq2NXRIEll9Cy5ftMAYed
	 sVBQg+zaUZUWRXHLvCCtfiHjzwgL7Bv/kFrHJHwQSwySKtS8e+2WBqA4+kTRkFvuI9
	 AMRDqzVPKrnIp8iyEzVGH9J3VgX/7ryZBpcQoHK6lyY49ZAoEZGkfeJI7AEd/T821e
	 UBV4DSWcrBfVBy5a27kMFG2FWEsEhih4Pm+1kAWbGIfsxOsEDEhabH04V2fOe8/0Im
	 0oVV1kRWD6Eww==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6K61VszhMK;
	Wed, 16 Dec 2026 17:26:33 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Wed, 16 Dec 2026 17:25:56 -0500
Message-ID: <20261216222630.904622-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268797@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268797@kernel.org>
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

> Can dl_set_donor() leave a non-SCHED_DEADLINE task unboosted when
> pi_task->dl.pi_se points back to dl_se?

Yes, by reading. The reply to this question on v15 was wrong: no
deadlock is needed. tip has the same outcome:
rt_mutex_setprio() copies the donor of Q, which is P itself.
dl_set_donor() keeps that, because it sees no change. P then has a
deadline priority, a SCHED_OTHER policy and no donor, and
enqueue_task_dl() does not queue it. This lasts until the walk on CPU0
resumes. That walk deboosts Q, then P, and P goes back to the fair
class.

The next version will state it in the message of this patch.

Thanks,

Mathieu
