Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141947;
	b=VIlNRPi0eY8/QUXP5sroUdVHQyPtwHPbztJf4tDjs5VuUt4BHchlW6ML4+w9t9TvVYwO
	 J471EeJSsBJ9Vqyr4Et75lj6qliZ5PiHbFCba7kIRzgV0IVfEH7AzqdkNAL/yUA9uVKpe
	 c/evWSTsc9tkE1SB638d0EIkFZ+aDZSf5rIqhDZI8GhlkMwToUhqsGhmsNKIwWvnSUQea
	 82E6DUTtXRLUvBb+tdXKEsJ7rXjks5fCUxa94fqSfuDdwSdKiTz/e+iGVSVPC+woIiqet
	 NcPytj04LeNoY3Z8QBXGOABy+2xHpT2yP/NO2rMqSFCRf8kLmvyB2iZWu2JgvkBQ74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141947;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xActMcUK+vgX9lGoLc0fNz6rqh8qgDopThv/759/1Ms=;
	b=Hb7m6KJEV/4koxq/EMrxbuZvwIKTB4rbBZr3hhbe4aDrnEz3ZPHh9JTBVLcIOUnybJk3
	 0MqtOCQs4FxACBI0sPbN7JDmg53lHq+Cb1NvueONmf2QupYPos2hPCiz3fl3RN8rB06hb
	 feeuMIiDX1FSlV8AbBictl63UI4ielDeBflhqotzCb3oNOaiz5lLDb/q204biS86pzM+7
	 UkNF10h2nhE6kdr208j0od42WCHrVyjXO7YLCPa6vAYSOjgb25004gChCFTHy2xsTYaXO
	 xYAtQZ+JYVhP/AVQPRTwYfI+9BTqicgVIsiy9gSoUFZ3NKLaoxyoDt5fIM/HiUFFTQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZFydnHMH;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D719D606A68C;
	Tue,  1 Dec 2026 16:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D719D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZFydnHMH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141940;
	bh=xActMcUK+vgX9lGoLc0fNz6rqh8qgDopThv/759/1Ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZFydnHMHudzhxvDFJz1cET8uObsw7XNrZsiqO31bLYi3NqzDRarNDtYhuT8Jg7ZJ3
	 UuwI1X2LkpRXPzw/tnpai2+R77z0dNqrRRek3T32cvJKOzFz8ypcbxfDTR9nMoocfC
	 SBrAJxb/tQgtIyC2sq86pKLm6ANKg8m4HqeS0x04pyUKR+EaZbj5v1aZG/Y44mvFcU
	 rJ0yK6IflBjgOTWfoThEZiC6C2zEX6RpwU2yK7iJI4wwPYqVYIhjSWV7qQi/0BXPoj
	 11wHitAk/VysvoGla5tHBNOOS4AVIw7Cnl3I2NcDsB7Gc2I5mdNMmjfO5Y3iAvr3RD
	 nGUbPB6UcRmiA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g84vtnzYnS;
	Tue, 01 Dec 2026 11:19:00 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 18/43] selftests/sched: Test the root domain of a task in deadline_bw_test
Date: Tue,  1 Dec 2026 11:18:49 -0500
Message-ID: <20261201161900.284450-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-237842@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <bd056b300844440d73b5b27b5d36d1b9491fa0e3.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-237842@kernel.org>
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

> Will set_deadline() fail with EPERM here when more than two CPUs are
> isolated with isolcpus=domain (nisol > 2)?

Yes. Admission control needs the affinity of the task to hold every CPU
of def_root_domain. hotplug_user_mask_refused() allows only two of the
isolated CPUs. With three or more isolated CPUs, set_deadline() fails,
and so does the case. In v13, the task will allow every isolated CPU at
first. The case then passes with three and four isolated CPUs.

Thanks,

Mathieu
