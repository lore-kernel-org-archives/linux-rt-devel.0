Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=km+DanBCd77g4pPaXZKVoOgv6v/CETlRKll0yBjRfj2Qix/A2vID3lnM47EXGyUn2SCJ
	 yYrK0qXMjbSYmhIADLUvvZJmrRa6R9/n3pgaaky7CkSjwLHChVrp+tiATlphHZzYpcODV
	 sL9B93HcyOl7IctdzuSZLCEHzhAi+Nlu52DUUBiYLrMsGNbkI9ORrpYRIcNlgPMHwkonu
	 9k2++P+4oD4rGOCUtfUyfOqzQahIhqPMpGpoiZxyI/u8z770zPA7jvkxOZurBQ9aR8k3U
	 CRthk4Wj5KJfAAWjp0M55RdksNadsiHOJC24gsOFNCbtp7X+NEI5GjNdGv0azp3+0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4w3guvq+lauB4QvSKJxQtuBWykCPnLm3XHTl0B1xQ1I=;
	b=YTToLBkPcy9POkC+V8L7oGGnjwnrwkHd48YxMSaAw+VAKbQQnFrApaDUp/+HfQ5h5qS8
	 8DftDbuGka6keiqZaDG0bDQ0l/7GOsEIpXpeB0FlByuQuQMDQRvdI2JAFN4BXo3BXI+Rq
	 QTNBUyakXkRbaSZOam8EBkZSDlpnj7C4hF8fNR8qJfbdkRgoZuK0T8kxeeSa6jInARxPH
	 dn98yxAPHLMQ/z3q8Q6zHa4MCadrzQeLf3HEPQbsxNza/vyjcr0LnmM3NmJ3Z4IhDTR6P
	 C9u30EKMoMwLM/ZTzjY1qCeAbLYhQhoGkjuEBX8oS91/RYF4wDEMftI+evhzT4ZbHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EIG32tZ4;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B3960A261F;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B3960A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EIG32tZ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=4w3guvq+lauB4QvSKJxQtuBWykCPnLm3XHTl0B1xQ1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EIG32tZ46c/kSiMsqjSn755WYj8BvqcsdiqUeOtdBequmcGXVakbwhgnh6i45Yie1
	 zBmlbtMAZ+EY3WPQuowLSoO4jeq68FQsoW4A3fb4ua5wFN85tlAaVUe+4Uou76x7uZ
	 BEzBgSZtBFA+ki4bYUkny4r9hcg2XGUCOMuvt0S7XmAZzyswzoPb/UsnT+ens8JHyD
	 zPT2gZvwOMAjvR8LxChRQ4Z9XA2ne5gpKcLZ3fKKb5CjnUjomrr7+skNTjxd6Nhpud
	 PlOIldB6FKdw1PAomCfclatlFN62dLCfVAHrtFyrIr4rTa/0ycav5v2Odkvi/bJA1q
	 7txSjgUE5s6bg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P1hH6zh7S;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 54/58] sched/deadline: Count a task that departs as its CPU goes offline
Date: Wed, 16 Dec 2026 17:26:26 -0500
Message-ID: <20261216222630.904622-32-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269153@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <c16a2707cd7d1ca048663264b1896fd46eed2b28.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269153@kernel.org>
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

> Can an exiting deadline task that was unhashed before the rebuild
> still be counted in the wrong root domain here?

Yes, by reading. The window is from set_special_state(TASK_DEAD) to the
dequeue in __schedule(), a few instructions. The outcome is that of a
task that departed before the rebuild: the clear counts it on its
recorded CPU, which the rebuild moved to a new partition root. The
message of this patch says that the clear keeps such a task on its
recorded CPU. The cover letter asks Juri about this outcome. The next
version does not change this.

Thanks,

Mathieu
