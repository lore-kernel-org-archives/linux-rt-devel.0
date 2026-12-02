Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223273;
	b=j9K8zLppvbp/uIZc1F9oORJFpcXXSGjpnt+sJHpSkwGlL/d2jQEmTqpk+qlVXRIm25hu
	 ezq5edfYLn31LB6TUBpK+ilNkWdDF1Cjp573W3Nx4okIDX4awJbJQIk/dRB1nb4PkGv8s
	 ZDcd+ACslgJtZNqGibLa8xjoOIBTxTEp5ulILMMyDdrT/qZ7nkyR/Iu642RvUbSFwEHH4
	 RmbgJC4IQTBPyYiUUF2HJNNPWh3XbNPFzoOx4pGTwitMffzQr0+dosDe9BYBxX0Jo/z7p
	 LqLxFBleqeUE4qVbvdaV5oYf6FTxdsaxOdfTgAyQT1ZmPR8vAydpkg7xmeNy5hMiL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223273;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKcuL058h4YRzsfsF3CGngFBfQSJ5hwW1UtkFNEUROA=;
	b=eA23eB8F8NSGCv8OeyAqbYhAO45A0h3N3r7T+NSotYw8kR9FLleCxBtzYSuNqC74q8Zb
	 uXkV1uJRtB6jdCnWJMwwmqT0ZI0rvJeRmint7qUEZqSVrbUCXqRIekNqIFOpp1MgZK+g+
	 QXAQMTr9Q+imUFvbNXk/T2XhfUNVmq3HP/QAQMznRRqlvgcvrYHeZHDyXyoVRdjZjrlhN
	 pROUjc8ecHmQu56K+ngCIpag9uD+6oBn/B7i8YuGw4X11R/FsHacD7QZ8j3dVgctHdsmr
	 INf6Fgcwqn/M5Ybo74EO5AAr4T/DW+3s1dbj4nlyVcEu8h28JF+eXvKzZlw1Y1Q2GBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VmUnWFnt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE28E606A695;
	Wed,  2 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE28E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VmUnWFnt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223271;
	bh=PKcuL058h4YRzsfsF3CGngFBfQSJ5hwW1UtkFNEUROA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VmUnWFntSlYoQyA+hKnVeeiGvlg4sJCPnj4BzcdvPKlPNku5V72EGa4jwQ9FZmuEF
	 1e3fSP1DpG94VKDAGue03L/GAogeY3GVD/QC45aQlTM4nsTIu2YGp1/iHSbvVBkj14
	 oreYXExS/wjteoeDH/9WtPIlsdA/C6UGRV0K5E0WhRzr8W1/J9FAErAxaGED0QGbnT
	 JUgjfCE+9ictze/79YOkxKzdKEcjm1dJDAmnKmx++E4BID88BI1/awX4kF5FNqownI
	 xri74Ea3uJ2dXOQ/w0ZSroNC+VTrKNU0iJUWr9FuxIOFbZkiiVW7GWoKKH7Vxf+kpS
	 2we+aw8J+U7qg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglC0tcpzZQZ;
	Wed, 02 Dec 2026 09:54:31 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 35/36] selftests/sched: Test PI against hotplug and rebuilds in deadline_bw_test
Date: Wed,  2 Dec 2026 09:54:27 -0500
Message-ID: <20261202145428.341797-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244125@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <e61bc31fa01c8c19e29db0067c9d4a9882fdbd54.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244125@kernel.org>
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

> Can the cpu[2] initializer read out of bounds before the ncpus < 5 check?

Yes. In v14, pi_deboost_during_rebuild() will read the CPUs after the
check.

Thanks,

Mathieu
