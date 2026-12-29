Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506944;
	b=YiGjS55/2kWKk9gFr6sgfPTh3PiPU8rxx8ZEg++LJ7YGP+dlUhY9AGG1O/jHRmfr3lpC
	 ZOvrSMwTCvDQzKXY5NlzVO/o9Y7OnfsprI4eIUArx/dGLsCozYnOYH7S98HKN60wuyeu2
	 yPnwcsH3iJsSBorBWreOVPz5jJwg9b6zgywZTWsAI9LVm43zD6/zpN+4LDQj8puYfZDwa
	 IOatqEzs7hNgRbM/NHJDya/A6FgkUgyAXmZuDQmg14k7Zox51e8VfASC/YhLrjfy8MXBS
	 GlwdhCjc/6Zbje5nrJy0hsYdEUvfwOQ7voWHa9RJON2Pl71ZUjQiXCuzpknNkAB9tpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506944;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WnTYDzxinunP7ZStVXHlAHVOe4wPVs5R5aoRW6dGZVQ=;
	b=w0LJZGTPl77JybZqeEAdfffm1N5xgAs+qpPEyWC8o6I2fv4NEe8Se2j38jc2A8a7hqKp
	 eiHrezHrvs1rIsXzf4rU50cdI1LU6AgzqiwVCcmPP2IHJiczEIdKr+/eRCNY8xD+RYQpA
	 ESebVlshdu9AhNHiP53NzCXENRK2IzKkiFKetBLEJBbtTYSYEljAsSqH4wYFe+gGmOS29
	 zQ+7h02jH762AGX4t0QaGbbDnHL0CGyR/OBx4NQOgrdMPqCyHlhqo9PoG6E97OXqzXbSO
	 /uWioO97cQdbupPcdfRd7MZUT24RjwoxeDSshuiGf1rxoLPOm7kyeu92iS7LRWXdCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luke.archi;
	spf=pass smtp.mailfrom=luke.archi;
	dkim=pass header.d=luke.archi header.i=@luke.archi header.a=rsa-sha256 header.s=protonmail3 header.b="wYjtjPw/";
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD3F606A684
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 01:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD3F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=luke.archi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luke.archi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=luke.archi header.i=@luke.archi header.a=rsa-sha256 header.s=protonmail3 header.b=wYjtjPw/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=luke.archi;
	s=protonmail3; t=1798506938; x=1798766138;
	bh=WnTYDzxinunP7ZStVXHlAHVOe4wPVs5R5aoRW6dGZVQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=wYjtjPw/a5LYnB6PRogFHfjfz/RNkasfLuMUE6Fdutl/e+FA5jGBQlgmHXuHAywA2
	 9n5SLDwHJHdT7u9lUmqu3ZkEg8LJ8VvmwXBvmAMhZz7/2WPzxCTpv8omgIbeciW3SW
	 8YNfaTWlI1AZywJcjg0ETMulYPO9Km12P9qh/noofykkuOzfNn9cjzE9eQSI43mhgL
	 kuQXon5ViBCddOzJ9Kk9LxTMkZQ0Vo7oW/iUgP7RoU3KwnpbA5TXbOtw7eBI8vfMTK
	 FBl36jCbbiHvzeD/rgUK/zvZSkgYEYmNOectOHQMsFyf0L/O79cJIDf2Nj7d1xwRuQ
	 yoMUKNbmPaLLg==
Date: Tue, 29 Dec 2026 01:15:29 +0000
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
From: "Jinyuan (Luke) Lu" <t@luke.archi>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, James Sawyer <jamessawyer@outlook.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>, Sahil Chandna <chandna.sahil@gmail.com>
Subject: [PATCH bpf 0/2] bpf: Do not hold up RCU during BPF_PROG_TEST_RUN
Message-ID: <20261229011511.24743-1-t@luke.archi>
Feedback-ID: 108370102:user:proton
X-Pm-Message-ID: 828e76579c7008f97fb174daee8adb741ca76d69
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

BPF_PROG_TEST_RUN with a large repeat count can stay in one RCU read
section for as long as it runs, because preemption can clear need_resched()
before the loop checks it. Normal RCU grace periods that need this reader
then wait for the test run.

Patch 1 also leaves the section when a jiffy has passed. Patch 2 adds a
selftest for skb programs.

Tested on x86-64 in KVM guests with HZ=3D1000:

- New selftest with KASAN and lockdep, 2 CPUs, preempt=3Dfull and lazy: all
  40 runs fail without patch 1, all 40 pass with it.
- New selftest on PREEMPT_RT with lockdep: with 2 CPUs it passes with and
  without patch 1. With 8 CPUs and without patch 1, the first run hung in
  all 3 boots I tried. Each time, RCU reported a test runner blocking the
  same grace period for more than 4 minutes. With patch 1, all 40 runs pass=
.
- test_progs with the BPF CI config, KASAN and 8 CPUs, without the tests on
  the BPF CI denylist and res_spin_lock_stress: only
  memcg_proactive_reclaim fails, before and after.

Not tested: other architectures, kernels without PREEMPT_RCU, nohz_full,
and waiting for RCU during live XDP, flow dissector and sk_lookup test
runs.

James Sawyer reported on 23 December that a single run of a program can
last very long, as the verifier now accepts loops via scalar evolution [1].
That is a separate problem. This series only helps between two runs.

[1] https://lore.kernel.org/bpf/DU4P194MB2971C07C8BC80D8936112D98A727A@DU4P=
194MB2971.EURP194.PROD.OUTLOOK.COM/

Jinyuan (Luke) Lu (2):
  bpf: Leave the RCU section of a test run after a jiffy
  selftests/bpf: Test RCU grace periods during BPF_PROG_TEST_RUN

 net/bpf/test_run.c                            |   9 +-
 .../selftests/bpf/prog_tests/prog_run_rcu.c   | 125 ++++++++++++++++++
 .../selftests/bpf/progs/test_prog_run_rcu.c   |  19 +++
 3 files changed, 151 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/prog_run_rcu.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_prog_run_rcu.c


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e

