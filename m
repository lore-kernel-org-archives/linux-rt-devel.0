Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=1fgPUcKhG1OF2xVc7Htg3Au9ZTqoQDtOU3H9bR7jtdHd7wVn56R+W60yto1xtpboQtKe
	 7K7mRD0lDlAyrG2Tii050q7h+804PrskKNlcBfGPRxRkthcFIBsd2k4PZkt03VXxk0ovp
	 LaKueiDUxuyjrRQs0eit+8yWqbeS6+uc8cAp+U1LHPhNwTkzP7P2LxOfua4JozoW/5VBQ
	 0hyEqbNlSSYimTWSFWcSkZsOkC+ygOCn/Q8FWbETwQV6BOib7ZykG0M7JfvxDteHf6BBG
	 PvKXqbYR4ZWs0RT6Yt1bvH+fCranRmW+PmOZarEuD5ycTkqqWSLPytfA47Hz3UjaT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSMBDtBLmKMVBNjVpGtueORxMMEu1ERhcU2EjMDwevU=;
	b=uGmiIiV8q2StN9Sumjt+AzDGhcC10Ime1jFR5q2DlS8E6jRf1OrPtMmWduAqvZV7QiwW
	 15S0EVHTps5oDFpFwgCrkPmNk/37ll+j2GQyqyp8IkKxxawyoxij8eFlbUUbs2oWOBfxS
	 B/uji+iuTiS/Atd1O/JkbOLtpQHcvAASFt+Si1ubuzgvtYo1CGSJcp7UVBBmFbevIpU5m
	 Kp+61QpMjJ0PFD06+h9ht9IfXYDKNwNehuSHaSS+tXeTuSLvgDXOkTaytNnH+KwIkgrjO
	 Mf9H6OTQlcle2F7hzZpsMn4QrqZoNBWuoCcD7mFJ6Qnzbccq/3o44K7crBfrGqEELCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RmtWpWdP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF312606A69B;
	Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF312606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RmtWpWdP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681325;
	bh=vSMBDtBLmKMVBNjVpGtueORxMMEu1ERhcU2EjMDwevU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RmtWpWdPNdZpR1Q+QzawVeN6j42RNS0HaMlaVzIuUIkqWt05DyQI37UO938DTlYu3
	 J7FTaL3i/8Y8B0oM5NtaAJ58U5sKgJjNJMsqzaKdoxaJZ8WDr6mGNlcS9EX0QhpiNe
	 c1R5alfBEXrSv0sm5ujS6iQcs8WTlVKIRBFjuREZCIbSlWlaX0EhGpAnjjXdTgMLk0
	 Q6w3H4BoHGoGtFq8DKUXYY6o5LxaJYYafbyt6g2NxKfSwsAxiPKuzr/U/4TflvWwmV
	 evBwR+ssdY1Rtex909pN/hfH97ldPA0zM5smoErt6lXwJacTEZ7T7w4rp2IQcOAPN3
	 ezPUyaKUkmQvQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x1Xq8zbYN;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 26/39] selftests/sched: Test the root domain of a task in deadline_bw_test
Date: Mon,  7 Dec 2026 17:08:33 -0500
Message-ID: <20261207220841.513911-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248256@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <008cb3bfa7b0e6e390a5b96a12c95dd6be8660d1.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248256@kernel.org>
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

> Should this say thirty-one rather than twenty-nine, given the five existing
> cases plus the 26 new cases that require isolcpus=domain?

Yes. v15 will say thirty-one.

> Should these early KSFT_SKIP returns print a skip reason?  cs_setup() also
> returns -1 without logging, so the roughly 20 new cases calling it (as well
> as partition_grows_child_valid() and hotplug_top_last_refused()) skip
> silently when prerequisites are missing.

Yes. In v15, cs_setup() and these cases will print why they skip.

> Can restoring /proc/sys/kernel/sched_rt_runtime_us before sleep_ns(3 * PERIOD)
> fail with -EBUSY?

It can, before the 0-lag time of the task. In v15, the restore will
be retried every period, for up to one second.

> In commit "selftests/sched: Test the root domain rebuild in deadline_bw_test"
> earlier in this series, does hotplug_no_admission_pinned() have the same
> ordering problem?  Its out: path restores sched_rt_runtime_us immediately
> after reaping the spinning 50% deadline task and before sleep_ns(3 * PERIOD),
> which can fail with -EBUSY and leave admission control at -1 for all
> subsequent cases.

Yes. v15 will retry there too.

> Can hotplug_nested_refused() fail spuriously if the child migrates off fb_h
> before sleeping?

Yes, rarely. In v15, task_from() will check the CPU of the task once
it is a deadline task, and start again if the task moved.

> Can read(ack[0], &c, 1) block forever if the child exits before writing to
> ack[1]?

Yes. In v15, the parent will close its copy of ack[1] after the fork.
The read then sees the end of file if the child exits.

> Should hotplug_isolated_partition_falls_back() also skip when
> ext_switched_all() is true, like hotplug_server() and
> hotplug_server_refused()?

Yes. In v15, main() will skip all the hotplug cases under such a
scheduler.

> Is the tell flag in partition_has(cs_q, "invalid", 1) inverted?

Yes. v15 will check the partition as the other cases do.

> Can these snprintf() loops overflow buf[4096] on the stack?

Yes, with many CPUs. In v15, both loops will stop at the end of the
buffer, and the case will skip if the list does not fit.

> Does woken_on() accept a -1 error from task_cpu_of() as a valid housekeeping
> CPU?  When called with want_isol == 0 and want < 0 (as in
> partition_shrink_isolated_moves_refused()), cpu == -1 makes is_isol(-1)
> return 0, so woken_on() returns 0 instead of -1.  Checking cpu < 0 first
> avoids this.

Yes. v15 will check for cpu < 0 first.

> Should partition_invalidate_refused() check n >= (int)sizeof(buf) before
> calling write_file()?

Yes. In v15, the case will skip if the list does not fit.

Thanks,

Mathieu
