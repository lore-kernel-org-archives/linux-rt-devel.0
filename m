Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=h6H7anuyZ4Yzk1s3KpDnULp/Qq4qy6uCNg9uTsht9LVhOCXkK7ruCxJH7GiqQ0RlPkh2
	 1Ml3frlWNwTw8+ZIq9tH45gRczTMNWkODX8n5SsFTuvxpjLwHn8JKVHOrvTEyMVA1BHYK
	 Gyh+DVl+2ottl1tr4juXjeQOynsZP5Mq0xNl58fHG06kaieEHuMz5XiKQr3Byv6Zqm1Wy
	 0/8pzaDi2E/WnH33njdV71PLvb9fQSM1x95zfSJgsBjpBCv9OaH9Ac11/Ov5O5qkWceL+
	 G+bOF00UI9Unn3QI2Rj2/FdI6apaQ9q8bmkK7kAZTOpgR7FH/WVNKxDMTXdNe63Zhdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sD0l58/lURBphYGU5SB/dq9oz5Ee24lA80zaaNclFcs=;
	b=SLu7lQTXQoBAVblV0HAxkQmqpuCR+jVi6hDxNCZ+qZ+zHnpLJpiOFWtDbvrAhXvegptg
	 SKKEzdTiSezeq961RlYXWHW0ZEBSdH8ExcJwEQiPVgBVglJOwlIyIrOkkB0Kep3zFdnby
	 ZANMw7VI6UBO64CzkeChW9cml7HX3Jx/nGaNdoCFHJafaZtSAnRGTq0MH4WlvO/rc0Fec
	 RNPHOFOIP88ny/Kad3JAa531EhFIoDtyVIwkgFdg6dFjUd/wlPH4l9AOIEjqvggE8Idwl
	 loIr1iFk8K2ILhVd0DpuydchYXrbU44KDE5L6ImN4ABw/1X4qDv0+durdkgu/HUpn1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FDeuAp1n;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34FC606A691;
	Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34FC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FDeuAp1n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=sD0l58/lURBphYGU5SB/dq9oz5Ee24lA80zaaNclFcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FDeuAp1nvpCV3MSZXnqdkki2aI8YMJjaFrfLj3pXM2eeaVioe1Tm3vmph2ZMmRkhf
	 bbXJeGQj9+bILtLLVi2LN8MVY4QehTeuu8xEjJgddZw/gjMOUC1MbIJbwXImC3RAnD
	 QZYIdrjf7vEKeIO0Mhtj/niPP+n9C588ffD2XNbVm1VOTKtgj4arzrlKm1eeKxp6HR
	 duOD2p4JomM/TW/uDlnRLL1SRDrF//MSPX25u04PnZghx7upUngVBgXN3qxPWUgmwZ
	 zvOxbTHOxBTwc+I7vgy24ZDFCOpYKrgtBWDJvJ4hMC5QOsfuAVhz+rNkxx0Fbp4kcJ
	 QeuelJEGhmq+g==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w39qczcKk;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 12/39] sched/deadline: Leave a dying task out of a rebuild of the accounting
Date: Mon,  7 Dec 2026 17:08:29 -0500
Message-ID: <20261207220841.513911-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248189@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <850691678744bca537b969748aa6a45a2837b400.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248189@kernel.org>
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

> In commit "sched/deadline: Keep the deadline of a departed constrained
> task", can a second call to dl_release_params() wipe the preserved
> dl_se->deadline of a constrained-deadline task?

Yes. This is the race of the first question on that patch. In v15,
dl_release_params() will return when dl_runtime is 0: the task was
released already.

Thanks,

Mathieu
