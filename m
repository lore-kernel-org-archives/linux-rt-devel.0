Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223272;
	b=HcCYlppXobFvnSzUPfOKW0NrPsehXPeJ0hOpQCySJ/RKr0lB0ZyMcZ6/g2kkHmR9aUNf
	 2fKV52VKhzh7VJxD0KtMjHS2ZI0IsHG/+d+qaPyVg6lVp1z3tknUB72ed7t1HJ4ylxleV
	 IM99Prmlr9a2qoUFzouK6b/Qw2EHncBQs5ONO9nxanfonzve5LkipkrBKl+GNbzR8svJp
	 Z7YSd/GXGhua4xNjdEyC/iELgxGnW9EaW4nr7toBBPJjoMiEfF9K+4keqtRwf8eQbidl9
	 qn0azVAUVGcc9cFRgQBP0GIQSlUUDEAWPdoUZC+No0yvCXCKgsXAUs0tUeC0zORLZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223272;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xNhQjcbLdqytTKmlQUvyl6oj0jV2Q6oUe3GuyYhzpck=;
	b=F7NqxTbzE98QND1SZA5MxqFDXmKwviHgLTARn86OHkIck4fFxzGGBLsSflX/fhkmTkPd
	 6Vt2mfNu616/3IZ/YLV/9jgiyQtjT4nsN3GVkoBKoTeaP6l6XYfGTrWbphvFvPq5Pygl1
	 vOm4b5s086VRlEmIuS0X4Up5jhmA7AnFDiafeReII4OkBywEwnj0e1r6DP2oZoPlw3w1M
	 x1Wkr4EbsHNA0cb52+62bwDgvn+bSvhLNgnSGZ4pFzNK24I23Icu3bS0xaJkP57H0/3lf
	 5LuIerQ8rQ5mUIDJ/0W1SBX0nqzI1MoOwoeh/4yqEITX16IrjWkxm9NCpJ2Cso1j6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="udgRU/zH";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43271606A32D;
	Wed,  2 Dec 2026 14:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43271606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=udgRU/zH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=xNhQjcbLdqytTKmlQUvyl6oj0jV2Q6oUe3GuyYhzpck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=udgRU/zHD0aKA+nNJ8V43NGm6hqJfaqzAJgmUN04zrIW5w8qjLX1eeaWmBjjXI2m6
	 qe0bv4Ac/KTVr9Hq68D8Dyjy1FzlNH1tiPsQUq7vmjDdD4efTQ9m81yt5JFRie33Qk
	 qwFLJW6w4ykow6h/RksrX0870QytPChaNVG4t5nlHQ5vfAQTmUMkEnS+3YjOgSV0NM
	 RQnB+cdCr+htdXfYYyFI3i0zZRasSkk5538kGBQohhNfUtV2vUwgR/4e8CL/dQ1JC4
	 RA/aaAcoVuB55ivd9cd/cqf3ORX00kzwx+VoC6bYuotFFroKgJ1lf2Ukk2W4R6cvCk
	 K4OCeeFRNm3yw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB3p2mzYhV;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 22/36] cgroup/cpuset: Refuse to take a deadline task out of its root domain
Date: Wed,  2 Dec 2026 09:54:22 -0500
Message-ID: <20261202145428.341797-5-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244064@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <1539531b02f82ae36ef7547965cbef9acefbdf4f.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244064@kernel.org>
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

> Could dl_tasks_hold_bw() be checked on entry to dl_tasks_keep_without()
> and dl_tasks_keep_root_domain() instead of only inside
> dl_tasks_keep_cpus()?  Because cpuset_mutex prevents any task from
> acquiring deadline bandwidth during the check, testing it only at the leaf
> causes every cpuset mask and partition update to walk all descendant
> cpusets and recompute effective_cpus_below() even when no task in the
> system holds deadline bandwidth.

It could, but the gain is small. dl_tasks_keep_cpus() already calls
dl_tasks_hold_bw() first. So with no deadline bandwidth held, the walk
of the tasks does not run. Only the walk of the cpusets stays. It runs
only when the cpusets change: on a write to a cpuset, or when a CPU
hotplug makes a partition valid again. update_cpumasks_hier() walks the
same cpusets on a write. The v12 review asked the same. v14 will leave
it as it is.

> When cpumask_equal(cp->effective_cpus, new_cpus) is true here, in the
> second loop below, and in dl_tasks_keep_root_domain(), should the loop
> advance pos_css = css_rightmost_descendant(pos_css) before continuing?
> Since valid child partitions are already skipped and non-partition
> descendants derive their effective_cpus only from their parent's
> effective_cpus and their own unchanged cpus_allowed, no descendant in cp's
> subtree can change effective_cpus, yet a plain continue walks every
> descendant in unaffected subtrees and runs effective_cpus_below() on each
> of them.

The same answer as above. The extra cost is a walk of the cpusets, and
only when the cpusets change. v14 will leave it as it is.

> When an update to a valid PRS_ISOLATED partition invalidates it, can
> returning all of cs->effective_xcpus to a non-isolated parent move a
> deadline task out of the default root domain without being caught by
> dl_tasks_keep_given_back()?

Yes. In v14, such a write will fail with EBUSY if a deadline task in
the partition would then change root domain. To know whether the write
makes the partition invalid, the check will repeat the tests of
partition_cpus_change(). A new case, partition_invalidate_refused, will
test it.

> Can shrinking a partition still move a deadline task in the parent's
> hierarchy out of its root domain in cases that dl_tasks_keep_given_back()
> skips?

Yes. In v14, a write to cpuset.cpus or cpuset.cpus.exclusive will fail
with EBUSY if a deadline task would then leave its root domain. The
check will cover these writes:
- A write that only gives CPUs back. It will check the tasks of the
  parent (paths 1 and 2).
- A write that takes away all the CPUs of a partition root below. It
  will check the tasks of that partition (path 3).
A write that only shrinks a partition root below is not checked. The
tasks of that partition keep the CPUs left to it. New cases will test
the refusals: partition_shrink_moves_refused,
partition_shrink_isolated_moves_refused and
partition_child_invalidate_refused.

Thanks,

Mathieu
