Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=iP/ehL4BBHjaaENB38cNk9YzCXLYRw1iv0TyrBjFz4k5FoKxwZAnmge7VU8IAIwl6Vna
	 RbG7rgco2Jsy/kpZGDF4LShQRNyQ1QQBMR7tAqLbqUWDgWHi4O+bvO5FCcx+hGSINBwPo
	 Ye0T38Gqdlv45IlbfnoWRtcJu21jemun6/nrW+kjJVk4jtdscskP7IuTcyWtForpU2jQf
	 WARr1eTO0TmT0ICH0wux5gl4qtIdHOoym1/RC+wy+uRwHzhFroauTNvlkZeQNsD018j3y
	 twcFByzoShBmsN1lzKShxUJLDx8fKiV7Ms9z1cv3m+fsLbXSOFoVEyZmMgrJ3ex7KFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c3Y2HSrsVj0I69aloLRV8qeQ9mh/Bk+IG6meOZGbWH0=;
	b=EGnQ0YEf38MvMeZOW4Hty770gBIb0274Q89WP28qUDkNugttpxU+PHDGseavHrdJJWhF
	 Ikf+TNo1IQyhfOMbwYjV7VaEbeHfwv+ogzZkJXOFmfRA3jM0BRzwy+30lPPltabkvnFsW
	 /EC6s5PwWiMUwiNjcMHnlD2yzsy0iKuBpdsCtoMufl7DBsKQRiUlLydeSa2jq6Ik8KKh3
	 HEjPZUZwlxJlCpJ84UeD/ADB993BQ3yGteDyc1//nZv9+91vWPtv73MZ+ntXs4FHBMNhB
	 8CIW+CCbYN0/ZoejO30LODYyH+YGq05BZEvLfvMylmPZ7f51JIlRvZJUdZP60bMiY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WXNZvyT7;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752C6606A6A8;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752C6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WXNZvyT7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=c3Y2HSrsVj0I69aloLRV8qeQ9mh/Bk+IG6meOZGbWH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WXNZvyT7/dVSYH0aPhP1W3C6uf33xQ+EIuiZuCEP+RERK2f8w6IM6kP/pIekKm7R/
	 NTkpmZWt1pmSHooyIWVhfqQIYZB+fh/U4L9BeDheLcE5/JpZWOiYkCFcOAe7HqBYV6
	 A2EO5lBK046rpNgqZBN5+543nFjNl1F8kpORgPnINN/o9myaLkuEgheoRGLUGxQW+o
	 YUFgS0zbZ2YvJNEe8T7rC+AjRaWPKPBYYW3ytP7MmHGkgmTmfCR0VltTMuBhYE3+qC
	 y85tmqVeKKxVipyCh0yfnOI6dIuUhBtaukjTehfa+pFrSrT5ENlFsltgZnknoJjir8
	 X13xfLOj94yLw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM3b9yzfvQ;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 18/58] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Mon, 14 Dec 2026 09:38:09 -0500
Message-ID: <20261214143837.763930-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264141@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <267ad774e07957723d8cb5b27b60cfc5e42affea.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264141@kernel.org>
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

> Should these three cases be added to deadline_bw_test.c instead of
> adding a separate deadline_rebuild_test binary?

No. The three cases test one fix: "sched/deadline: Keep departing
bandwidth across a root domain rebuild". They run alone in a few
seconds. deadline_bw_test runs many more cases and takes much longer.
Some helpers stay duplicated. v16 keeps the separate binary.

> Can sleeper() return while the child is still runnable, before it
> enters pause()?

Yes. The child writes to the pipe before it calls pause(). The parent
can then make it a deadline task while it is still queued. Its bandwidth
then stays until its 0-lag time, and the next case can see it. In v16,
sleeper() will wait up to 1s for the child to sleep (state 'S' in
/proc/<pid>/stat), as deadline_bw_test does.

> Should test_move() skip rather than fail when set_deadline() is
> rejected in the housekeeping root domain?

Yes. The test checks the room in P, not in the housekeeping root
domain. That root domain can refuse the task of 400ms. It returns EBUSY
when it has no room. It returns EPERM when the test runs in a cpuset
that does not span it. The case then fails where it should skip. In
v16, the child will exit with its own status on EBUSY or EPERM.
test_move() will then skip with a message.

> Can pick_cpus() silently truncate /sys/devices/system/cpu/online or
> /sys/devices/system/cpu/isolated when the sysfs output exceeds 4095
> bytes?

Yes, on a large system with a fragmented CPU list. The list is then cut
without notice. deadline_bw_test reads the online list into 64 KiB and
checks for a cut. It reads the isolated list into 4 KiB too, with the
same problem. v16 does not change this. The v16 cover letter will list
it under Known limits.

> Should setup failures be reported with ksft_test_result_error() rather
> than ksft_test_result_fail()?

No. These failures are rare: pipe(), fork(), or a write to a cgroup
file. The other deadline selftests report them as failures too. v16
keeps it.

Thanks,

Mathieu
