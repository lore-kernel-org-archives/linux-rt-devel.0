Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=BtaBgz8Uw/QwEmi/eP9TxqcLPogthCzz/becVZrm7XjeqO3EF3jrnhybNXNrd2nImN6u
	 yxu/ochTfURne/qOCHVDqR523iVtx0sCJW1tIcDfvwWvyFHLvosbL21TC18Pd7OvbtIHx
	 bZUuxIegIHY57FqtezivzWj8GaP/GQvH/AaK+PVR0sPzrTU7rmIUAziuRVgmXIYoVyg9q
	 Izh/k34T85d7mqw4W+N1jZdb//ooN+nhUpQKgT5nbjETyeQqJ+M7lxg/o+Eo3lirwgtW6
	 mc7VFVcAskA8WljEdY7QZLePi9I3VHEzQAquSBMf7RslzSoXV3j5W4nCVXXtKcLSqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kf9OofFrpOHviXFZzaarMb+06JztG0r5Ii7tdPFymGM=;
	b=Nf1p9LmjtSHM1o7NufK4WnwDh4bNLNYcXXS+xXbrCHIb1oQVZoUS9GMgr4sUC0b2tFD5
	 kcWERF1ioeqawiOrnNu5o7W+E9C8IL7Yqg7HxoQOnG+Tc38DAONyaxbzCz55g2gSDYXFJ
	 7Vc2bdY8r3X1arqscwwcck7taTfKrv2twnzRAPV2umljlcI1VIBntkSLovMVMIRTK1Kop
	 +pe/H+naZeT+AKd2UKegWZgqo6WdKa6YbZI/WmAlDzR34v1LY5mwZcmVFPIzloINqyFDf
	 FQtlz5wkIQd1lEr6vCWNrvzm3KYaE2L6jixccCWcbI7QwhcCuFhliNQGi95CyhI9uIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gBdT60yM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526D0606A68B;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526D0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gBdT60yM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=Kf9OofFrpOHviXFZzaarMb+06JztG0r5Ii7tdPFymGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gBdT60yMLyj7+a63LKWv0k6R/qPO0on7dYwHybSaW6LErPqTB+kBGEtG7I6VZbtg/
	 Ka46Z086Jxagborn6DhK0u08JmkYft6eM5s/oEZsYou6mlDZEQ4de8TyPddLuGsxFm
	 Psli3AYHp+gBtQMJ7+OIwpTC4Q4FDS+aez+JoLmQvPHJLTDF/J1tS04olasKqEXXK0
	 /VsE4iWaXS+NjGDXSxdGSjrIPZfuuoRrn8euzEdDpwxDRoZcGGq1gH+JaRZva3vw+W
	 5RmsQg7Ud6kLsRDXj5hn1rY3QvwkpCKc8ZJVbp0xgzblicDvKVnaHwAnOQXVWwX+7e
	 lP1nX/4BDU60g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L65lhzhWt;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 22/58] cgroup/cpuset: Wait for an attach before rebuilding the sched domains
Date: Wed, 16 Dec 2026 17:26:05 -0500
Message-ID: <20261216222630.904622-11-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268923@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <ba33d270a3c06d84aa1e677cd1a3c148c1a4b39c.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268923@kernel.org>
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

The reply to this question on v15 still holds. cpuset_full_lock()
carries no annotation. The two callers take the locks with it, and
release them with cpuset_update_sd_hk_unlock(), which carries
__releases(). The warnings show only with WARN_CONTEXT_ANALYSIS_ALL:
cpuset.c does not opt in to the analysis. The next version does not
change this.

Thanks,

Mathieu
