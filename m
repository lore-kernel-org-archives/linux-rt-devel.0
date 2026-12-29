Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553101;
	b=lsUSC0Gyxw5khDgkPne/tVyh5TeKDgoN8/7MLFV/C+fMcFi/4+MFcOOM6fq/cWbArUIV
	 Rj1UeEniO7A3cQ2DU+i+DEs7WVvZbynEqA27nqQjOjVqcPCG1nn3KU86SMfarUNEX6mSc
	 SY1GZonX2ujKuHnxfwAEhqLoVaa8hhij1Lu2tEUENS4CA4MleQTkb4LQl5146WQTdnnXt
	 1KkYKdc7VoBnagDWaFbtynZvrcPlQRDGPnWX8Oav92Owz4OyKnEHXHBjCWFCp9rmwS8jl
	 C8HjZVBtWZ305s0Gg3Bx4FKvJEoDwwjzrAQfAfMpj51+G1mgpiB4u9/N46QdjCuOz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553101;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=B7b0iBeR8DUUUxH3QYBxoU16zQZppk9D4bzrrG7UP74=;
	b=HskEu+XcgC5A7YqBRpnMYjUo5EuUY2lHc+rETzf/JHmiGApbLFKGYyQ39vsMbShUH82T
	 nx2bHdbXmrjHi7IjTa8jwoeDvPsYp8LZ4mj2ZKL+JdgtTVbrodCy2IJIQtewzVEvKvV6B
	 C2XgYkaxGpmpaeRr8ql14PfFZY56cuTUtV84ZyNN7rEECSSc69SXnygZvNMMEozvLNVSS
	 sbLqFRjv7jy2nElmGH3DR/UGZx/YgiyUXX+TSmVKyBWT2FySM4voDQ0eLYSNo9ZCJY3UO
	 X1kslmbiGhb4PwEX871eYjaaZvfmir/6S7IptwFwmFf9w97ccdIq+YQZaIpCrys3jXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z0MimH52;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A937606A31F
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 14:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A937606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z0MimH52
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8ED83143D;
	Tue, 29 Dec 2026 06:04:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8358A3F673;
	Tue, 29 Dec 2026 06:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798553098; bh=iHGvDnIIWdGSw7HMfCc7oaxzvSj7IacUqm7YbZiI+1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Z0MimH52ij6U/Yl36RFBBVZdrS0o4UOYJuzgWaduy9K4wdFrKzvWBUGM9+n4UgK94
	 QLAhELPc+yePd1WosmXuR/1D4hoBMF8Jx9zN2D8yVjvSvqCWoNqwPmb+SfpK+BL+Dn
	 mR9F3mz/ArNjYyHqGjRg+2Wc4nNu0QT9z5mu2Vm8=
Date: Tue, 29 Dec 2026 14:04:42 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Xin Liu <xin.liu@oss.qualcomm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
	jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
	justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com
Subject: Re: [PATCH v2 0/4] firmware: arm: scmi: Fix Raw mode channel lock
 release on PREEMPT_RT
Message-ID: <azO9-rCblOu9tiMd@pluto>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 03:51:12PM +0800, Xin Liu wrote:
> The mailbox, OP-TEE and (non-atomic) SMC transports take a channel lock
> in .send_message() and release it in .mark_txdone(), and use a mutex
> for it. SCMI Raw mode calls .mark_txdone() from its deferred worker,
> scmi_xfer_raw_worker(), so the mutex is released by a task that does
> not own it. On PREEMPT_RT a task writing two Raw messages back to back
> then blocks for good on an rtmutex it owns itself ("rtmutex deadlock
> detected"); without PREEMPT_RT, CONFIG_DEBUG_MUTEXES and lockdep warn
> about it. Details and traces are in patch 2.
> 

Hi,

LGTM.

For the all series:

Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

and limited to the SMC/Mailbox hardware:

Tested-by: Cristian Marussi <cristian.marussi@arm.com>

Having said that, let's see what Sudeep thinks about this, BUT you
should repost on -rc1 next week.

Thanks,
Cristian
