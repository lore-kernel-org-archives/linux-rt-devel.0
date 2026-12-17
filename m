Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531209;
	b=ZElc4mFWqjuI1/CP3x4Pb/pQ/t3+0zFUSCAsWF9paEaPwJ5Fsov62ndzmVn4cQ9tlwPp
	 6tzwNRZaycZC4WbRbT5NeA7eHKhuVUio6cO1J/fZhpXICXHdPL2qFJ055kK5c7wDsRQaE
	 u0Ls2x2i2BJtLM1eq2lddoN2PcINt5Yj105vtJVB9xQS9zOpzfOeNnhv9nbnpLMQBdjBg
	 1yRIFpLpjGJIooSqgPisJupDfNS2i0CgmLR0HkU9p5HNZ/c9sj79u5oW90B1D44D0acoX
	 BqUgjergd1CXPXMMCAutY99KoQ20IMUST0VWL3paHMp9JFbTeeYefcJBtOwey5y409Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jHV2Dq3cYwY4v7nnwp8kOdjUYBp1rh/0zya1+DULYSs=;
	b=E3yKoIpp6G7C5JgWFAh6vKHE4Cr5DZj9TxYIKOW1CK/eOQD841O/SwuSpaPWLYbh854B
	 wWc6YNG+c1s/6uyqYxIRdFvG8a1C8/OtNPrikBnKuRcL8Ao0gJjVP+V2evTRBURCc2f69
	 kXs0yk7kjq/MNnm4FJD+dTzmCEld18c6e72QYLKLQjB9fHD8kGqIL+S1Aywb82pus4RFt
	 W3fh6JdNK7oozWNQVyDyjl9M0Q7Y6ktNUdWrhvG9gkU/01JssnUgdzvt4tWs15l8Ja8Rr
	 mzoENdnSgp8gf/Uo5NWZ2ukdSawn7Y9tCz45qLLOKE4ezeWRQwOjR9l7W5F7RzhtwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtAaqEaO;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D64606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtAaqEaO
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so1475ad.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 10:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531208; x=1798136008; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHV2Dq3cYwY4v7nnwp8kOdjUYBp1rh/0zya1+DULYSs=;
        b=HtAaqEaOldv7j5N/SWb/ptjYdiw2yXNRQRGUUKjQkGZFm65MsJ/nccCHDjwfeP/PkI
         JeiKPORn7ixvEZz9u3EVRsY6/qXY5//J4jSKVXcoxFwYhV4emUqNTUGycxM4clQyqedN
         ZfiMcksSALdxRYYiNbEz8qmU/MS9iL1DkZ5iDWh9p++VW/+MiHGmXsZBz9KtuBZ2sXKg
         Sbp2D3CZYfvSFVviLYIpsMAu2gjzRQ2JE4ADMTmQn04pjL2tnFYrFY6FU49DMGgFbzr2
         xpjobyodMCc51fNTppmXDkvAUsOuWt9EcLy6BTz0Ohg0DW198aQPj7quM9+X3ASFtW05
         jSbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531208; x=1798136008;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHV2Dq3cYwY4v7nnwp8kOdjUYBp1rh/0zya1+DULYSs=;
        b=mFzE3jg6jINgVx7AS60SSMdefXrHT+VuaZOArwDdOVmTaSBj+ccFN7riF8z0FH6OZ1
         cKHBibE5nsARZvGCOzyxtV0Nftwu1nEhSIetPBbAPXZpzqQ13Lw/0XzQEcs2pOjODEad
         aiLNNw05EuHJGTAjNR44P8YSdOCt6uoqoQGK5XwtcT1MeEixey3QeA4ov80bn9jKRZx8
         je648b1y21RmRdtVtaUk7/w2FsZtgPIjN+qd/HHRSfdnBYRClRpA+ovOoS0XmJgJUkFP
         2mKUohgCtOm56txP/HHJcgCs48ywJlaYYjaSKjJZd25fLS5HOddQqWOD8qwhN8LOinOn
         iZNQ==
X-Forwarded-Encrypted: i=1; AL+hErG11fP22P2kihu4iAaBPRBt+MTL1MtfCCN5WX22IecN8l0qPjemEp+P7rW3N2YjtWBJer1ba0md88gEDWdRtg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZQKktjDmlS2G1nl0bHhz/1XSyqrWJQduJpnNaQwKFiyBB2G6i
	/gOGzap0k7EbwvC+vNhRxDZU+tNgFrMlGbRrt+K7se8VIYmqTBPEAGwB2/o9R6ARog==
X-Gm-Gg: AZFdTZfcHWe3M6+brASylwBNH0ABMgTqnLa1WrAlU+ybL3Kv89tLyzXrJgFJ+yZyy/3
	nM4QL46BnMSOGrmoxhpNXgPMwTEtUJvGaGnvb7Rs0F8RHcQy6VlgjnLHhR7Ylxyngo9Ga15/4/8
	11yqBKC+rrEu35z3ABgLSQyWQlfqEcl9KFsQwWmRrqNm5WJTjB+/uKgjInsq/WFiRrj1ajzOuxY
	9DwYP4ua5VokxieJASX6pD6xl9ZmjMJNVUAwHJQsxu3VlHy6P1brUdb/Lm4ASUEnAG/zW++PbUZ
	1hveBxExQDobJlBVIFCxZM1iWt667OtodUqtDltlxfWelQDiwGtZd5NB7mLwZKpxalEJyLfFg+v
	PlIQNru53B+oTg8vh6wReKUVwqRHSgL3u6flf9IyQr7iQIrM0Kq+SktIBg9mbfWQQJ0iUN4IJ5T
	IsV5SPDxOf1X++YChd/c/wuPq+IB5VjnKjLrwihJZP/KJYeoEmC0JdFXWRCDMCmbt3UB3IBRO7C
	mYcz/pVNzTihpJJUS0jJyjhf8/Y8VauH3NGTj6AsOkBYt7ZSvU7fBhQetQeF/8gXz2vSZVI7ltE
	IVoepgBMFnrZm9GYhrnIfjMWKezzwfRvIMyyLv4FxYSzE/jqxf9hJOTFIaKkhuLYfz/b2dp7dRv
	72E9IVTu2puXmtRgbR+cW9vE4X4AcIZu3+qCvuFeDllU=
X-Received: by 2002:a17:903:98c:b0:2f5:4e50:8228 with SMTP id d9443c01a7336-2f5676159ecmr336765ad.7.1797531207684;
        Thu, 17 Dec 2026 10:13:27 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm85196965ad.47.2026.12.17.10.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:13:26 -0800 (PST)
Date: Thu, 17 Dec 2026 18:13:24 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Sasha Levin <sashal@kernel.org>
Cc: David Woodhouse <dwmw2@infradead.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Dan Carpenter <error27@gmail.com>, 
	Ethan Zhao <haifeng.zhao@linux.intel.com>, iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/vt-d: Make device_rbtree_lock a raw spinlock
Message-ID: <ayQmJ0hmk2Jd3u1o@google.com>
References: <20261217130414.2741342-1-sashal@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261217130414.2741342-1-sashal@kernel.org>

On Thu, Dec 17, 2026 at 08:04:14AM -0500, Sasha Levin wrote:
>When a device-TLB invalidation times out, for example because an ATS
>device was surprise removed while it still had DMA mappings,
>qi_check_fault() looks up the device by the ITE source ID to see if it
>is still present. It does this from qi_submit_sync() with the raw
>q_lock held and interrupts disabled, and device_rbtree_find() takes
>device_rbtree_lock, which is a spinlock_t.
>
>On PREEMPT_RT a spinlock_t is a sleeping lock, so this takes a sleeping
>lock in atomic context. On other kernels lockdep with
>CONFIG_PROVE_RAW_LOCK_NESTING, which is on by default on x86, reports
>an invalid wait context. Any user whose DMA leads to a device-TLB
>invalidation can hit this on hardware that reports the time-out source
>ID, once the device stops answering.
>
>All sections under device_rbtree_lock are a single rb-tree lookup,
>insert or erase, so make it a raw_spinlock_t.
>
>Found with slockdep.
>
>Fixes: 80a9b50c0b9e ("iommu/vt-d: Improve ITE fault handling if target device isn't present")
>Signed-off-by: Sasha Levin <sashal@kernel.org>
>---
> drivers/iommu/intel/dmar.c  |  2 +-
> drivers/iommu/intel/iommu.c | 12 ++++++------
> drivers/iommu/intel/iommu.h |  2 +-
> 3 files changed, 8 insertions(+), 8 deletions(-)
>

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>

Thanks,
Sami
