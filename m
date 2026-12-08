Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739085;
	b=U8zDmrobms9Y2KEfOkyMpBiZbQjM9DV5YXHvJDHLjsfgXZPZc6GY7q6TqXY035jF7b6I
	 KqUqWmDh0v5EnI348wfMMxYgzmF3tFUoEy7IHZKptENX43LFVFLbk6hZ0D8s8v0xJvTQw
	 +P8t57PiukKHEUUi3bl6jpkt9iD6nNYJNyZFhzojkjjjROEoejdncvlPaNY044eVNFMEM
	 w6f6Xjkkgck3AJxCsfjPJbIWlf7szjWpK2ooqtk9gkjRbaLmxLqaLeDPif+vz2DRTzPm2
	 DnGvpXWDsvXDcvYpGNAl5VGrLAY+QB0GzKMlZ/aIEFBr0eVtxeKeRlliGflnjHcysrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739085;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qs4CArbUy2c1x98sLPxb1QmeEJW3TM0sJ7mY5x7mv8w=;
	b=ptnyd7hhl8pryV7jSbmPAarFLj8cgK9dqGte+AdHRBpQkAy9SCPirahuYfOBW5HOymXj
	 Q4qh1J1OjMbmVjzRF9e/1v4aLHU5M6BQviuUr5OF3CmW6/MBcr9PZm0rbeaY/jq/twaC5
	 P3JwJPAQBW4G/BvTMuSe1YOIkrOndN53S05nV4zc+k4T14zYAZ69CteJcjaFUtQ/TXBDN
	 y6fHHsTVuTC5Nvhno2Q01lzyPpBsutGS11eeV2nQyL5+3rJLO57mbvYLvoz8fsDxfRc0P
	 50htxSX+cV1scy+fi3cqmOPO5EaAnHN3oxYWDo6Tb2EDC/fNc6/7gG0q0JuFrS4/cpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDOHvgeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54893606A688;
	Tue,  8 Dec 2026 14:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDOHvgeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B7A1F0092B;
	Tue,  8 Dec 2026 14:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739084;
	bh=qs4CArbUy2c1x98sLPxb1QmeEJW3TM0sJ7mY5x7mv8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RDOHvgeOlO8COGE+bR5mRmTbep3YTZ3YZsNjkZ5c69bgX9bKKIsQ2CWu0yo/KqE3L
	 8gBrvtKLwshn7In6ObQ9AdTP2VqHO1iDOEs3T2tKTm9b+TtVjaNgGB5OokJqwqge13
	 uUWhr9fM7zGOY1imgTnx+rTJ02Z1Vmqeyz+ZJyJRsbTI706+3ijLW9m9QdxQo5E53/
	 S3/sRNYd5xyqZaJIeP+lq5I5a77uCYpKQL/YJaUwdfWg5jhJKoYdJpRMrrXBq7nnlY
	 QhYOGotCMspWY5G0SFGH+mxvcJENE93anoTMdulJsbiTlhAtm9CzFPa3iBQTNJAhBj
	 imuujA7TtdfRw==
Date: Tue, 8 Dec 2026 14:11:19 +0000
From: Lee Jones <lee@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Markus Elfring <Markus.Elfring@web.de>,
	ShanShanZhang <shanshanzhang711@gmail.com>, mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Message-ID: <20261208141119.GX12361@kernel.org>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
 <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
 <20261208090406.214377-1-shanshanzhang711@gmail.com>
 <d7f436eb-6764-4e59-b082-2d38da91cf6f@web.de>
 <20261208112626.dXrmhoSe@linutronix.de>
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
In-Reply-To: <20261208112626.dXrmhoSe@linutronix.de>

On Tue, 08 Dec 2026, Sebastian Andrzej Siewior wrote:

> On 2026-12-08 12:05:32 [+0100], Markus Elfring wrote:
> > > I would use it in a separate cleanup patch that converts the whole
> > > file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
> > > want to keep it to the lock-type conversion only, so I have not
> > > applied guard() here.  I'm happy to send a follow-up cleanup if you
> > > think it is worth it.
> > The desire is evolving also for wider applications of scope-based resource management,
> > isn't it?
> 
> I can't even parse this.
> 
> _IF_ the maintainers of the driver/subsystem think it is worth it it
> could be done in this patch since all locks are touched anyway.

Please take the review comments above with a pinch of salt.

-- 
Lee Jones
