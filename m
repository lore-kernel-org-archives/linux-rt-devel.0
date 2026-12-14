Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=dC6Mi1vUHbl0W1ek2ACfLMA9I9tPvcmHaesvsnopLgla+jTqPHSj4GnpRKj52J3809Nr
	 CrsiiX0Cuu0KSi2zcMyjFuGHlbqhq0/hsSYNiD+JMQVELFi6XIHQpDmEQ0j/TCTgQkzQm
	 y8YkteZOeFlbxGiq8I5luFuRyJ9B0SmHT3PWKBOuEddo6m3i0XOFsZl1W58WJUkYRfqvn
	 tmkF+pgoZt+Fx3zJqbChIrD/CoIyGWkMbi/LfOKGJKxpRox+LJXn3wizqsI7doBYE+L2f
	 rVSbk+/ghdfKO9QNjIM5OVag2ZI430nUQO/fhypgVsGD+MMQGnXfyl7cGgw/6pmXxeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yC5Ut2p11pOWEvu99y5qZP1S6U/pEJ37P+0sfYcFZHI=;
	b=NQnJ6hZC4HmKdOJY86cGTxHpjD5PuBqE2aIbiUx/L24AA9V6UWBYQG2dVlqnfZlOJlj7
	 4iCXwxHPwhxv6/E4Z7X20M0JKEcPvAkyTC9yY5twtecYlDMdk/ZdWY0qLrPIhoqkVd7Su
	 rl+PJRj+iD4R2JhUwHFQPBBlDmgcd6r3jBuInYRCcNOUqU6KsTxdOiqidrh2If3m0ihSr
	 zpvHvsT82AsKghqcEnxQPQQbdbsICb0Thp1RrsapvlZbfNPc68yZXCPMV+j6EsFJlbvd3
	 tLmzujLxke1RBnbMBmfUvIPRQGq6WpGEmuGGCPi5x7o3Po5NJfHp67wl/8cVbx4ZXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NPG2SG1n;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE67560A2622;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE67560A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NPG2SG1n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=yC5Ut2p11pOWEvu99y5qZP1S6U/pEJ37P+0sfYcFZHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NPG2SG1n7NowE8fBnQXppuN3dXITKi19xIq3KI3AsMFHxSI9ADw0xMhIzbcsF8vVI
	 GCT38FiIaYsfuSDQmSf9agUxNcblYcYRlndMxfRjoYXaOURgUGK1Gb3/NrrzTJl+YN
	 Hd45RHOPZzeFkHhpJ0JLdLSjZFps8/6NCAPNYydqIEZ6hyGnVAGocRMEibt4whbVQL
	 V1G1HnvHEzfA1uR2m7lW/brbgpjn0UkFSM43SkjVbsMrvsaWxhlfJbbGuD2GLH2/BA
	 uJTjifboG05GqEs+hNt7OaVyOETwCQwuvmPsW/TX0Gc/v9N9mhRoDhr1K4uz44HyFY
	 o17/0lhqVyCYA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ3w5dzgNL;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 54/58] sched/deadline: Count a task that departs as its CPU goes offline
Date: Mon, 14 Dec 2026 09:38:35 -0500
Message-ID: <20261214143837.763930-34-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264254@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <1cad0b0a371d5ccbcd668a1d8134ab5e20137e4f.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264254@kernel.org>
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

> Can the dl_se->dl_bw_gen == dl_bw_gen check drop the bandwidth of a
> task that ran in SCHED_DEADLINE during a rebuild with a stale
> dl_bw_gen?

Yes. In v16, dl_task_depart() will mark every task that departs while
the sched domains are rebuilt, whatever its dl_bw_gen. The clear then
counts it on the CPU that the walk would pick. dl_task_undepart() will
clear that mark for a task that a boost takes off the list before the
clear. The walk then counts it.

> Does the !cpu_active(dl_se->dl_bw_cpu) check miss a task that
> departs during a cpuset partition split?

Yes. The recorded CPU can stay active and move to another root domain.
In v16, dl_task_depart() will mark the task whether its recorded CPU is
active or not. The message of this patch will list this case.

> Should the dl_bw_skip_gen == dl_bw_gen lookup via
> dl_task_count_cpu(p) run even when cpu_active(cpu) is true?

Yes. In v16, the clear will count any marked task on the CPU that
dl_task_count_cpu() picks, before it looks at the recorded CPU.

> Can nesting dl_task_count_cpu(p) under if (!cpu_active(cpu)) also
> misattribute bandwidth for an exited task marked by
> dl_task_undepart()?

Yes. The change of the question above covers it: in v16, a task marked
by dl_task_undepart() is counted on the CPU that dl_task_count_cpu()
picks too.

Thanks,

Mathieu
