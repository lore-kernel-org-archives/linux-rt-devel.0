Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233755;
	b=hhC8eGo1QLFO+24YaTybj7C7ziWSj0tb95KLn+KLNpL30XlX8m4Nj+eVrsWnh+M0dDW+
	 q9XEXn++YQaplrxaLJq7uwG6ka/HszGTPBSwjE04XH4Q4QyYeBz0J4s5axaR4k7SqlSxp
	 N4hp+/QLsBOgPIYB6/mG7W4Gn3bljWdmVnWXaLQpn/zKW+TYmprjTeNKfm0La1yGqoRyC
	 FtJLqkdxpoSSDoKJl9NACsewa7Yb5t+QXGv5bPXCrmqfAsSCbM6tvARnNE0Yn9ro0WJ1t
	 naBEQYOImv071y4ekWUMWB9DSnNILoieZ3SL2bf7Ig6jTY6f5V/ZuIu/aIJNTi/XRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qxRYVwuWYYJ2iEBW1c+U+gS1S4dXPRyDcYbrTpAFpjY=;
	b=SzV42g3r8P2P6MNRYxNZheLbbr7HYPSjHs1yMVoK+mbK8C3oakiX/xi25do3CFC/x4g5
	 p0ZrYFFuI7dzAaLeE/nXaak6bSB46NNakV6aDnigqzQxBJzDYVFS3fe31ob84+yV4Bg1X
	 l+3QaNKtYNz676n2VLDpOdLBNLP4nBkIt+NEt7XX/T9gZJ5KCWAkMpA46g4BXPubuBy9T
	 3hXyK3oGcyP3UVOhNKg8gtme5r8xVTeRggLFQak51cdVGkpvbO2dKPNU8RifB15UMHdTX
	 tymvk1RwAnfCU0fe+7LWcnlIVkTTDb2u0hDXJFPPP39LgQoy6aLNks2HpOsyi+KIgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IC3mcVdK;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AD9606A337
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 17:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AD9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IC3mcVdK
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-466d41a1d9aso10368696fac.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 09:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796233754; x=1796838554; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxRYVwuWYYJ2iEBW1c+U+gS1S4dXPRyDcYbrTpAFpjY=;
        b=IC3mcVdKuW3L+bRtjM6PR68+oop63+3uCbp+hHDB5EWJ2II/KmZ+A3zTeCCTqX4G0b
         d/DlMvhFNKKOZbPiIwNGl+mN3dTF90BdkyVjo1cM2w473Hdxm4FkvF6urebtxVe+1Xko
         Y2JKEeELbWQBlxWQNZ48Gao8a1XNup6tyliU7t4m436Gecwb1Iu18UO4O1eyUVDxKr7e
         Gx5czYbk+6ehj2r/cre4zn+q3X/SwCx/DL0F1biD+f/acgsNjn8os3MqZme4mTTjLbGZ
         VhAbTjF5/XDO5z6dbix9EFOmmCBW0riyMDf9UErQN/iAZ38/N54HexIIzflGmYx1RES/
         xEmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233754; x=1796838554;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxRYVwuWYYJ2iEBW1c+U+gS1S4dXPRyDcYbrTpAFpjY=;
        b=s/TWqupNycXEG183bgMko9n6yYszFc3GvEMuhMwrAH6DlwGkfFisBPKE4W6JiaWMt9
         8cax/FUPFMr/LDew/+cZunn5knt+cUcK/8xEdbERBW80dnOSiYJ3QNCKuFjyqeCiwqIG
         ptnuce3RnJR6z1qzwN5rIRNWrAVc3EW9KMQfRrT5IGEK1DTWHfKxDKf70VtHwjU3fIBv
         z9ggFPPcnFgDmk0Ac8c0Jrfbyekk0IIbSk32FxbwfrYGyzMS9SPhbI80hthH5O+h+uhK
         rv3DZbxWUtJWqPyjAElk2r9JBZ8IrwaF7baaNX7ASc/AdYzKseGFMOpHwQLj8upjdp3E
         58AA==
X-Forwarded-Encrypted: i=1; AL+hErFizOoWj4971HYpsWyBxLpyp6vzAvnS5O7v64ZiqDcLS9kMLyc9f3PdXUKleuSSULO5A1/14DXNYj1Tk5MabQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9R64DNObw7dADRCWZQnWj2Vl4bAjKAM9AIWI1NWL1pjrdIwQIu
	7419ztcRtu8BUsJhsd+5Nu/fMIyBgorm6AdPj1gNE9JA7l6ncA/IM58l/JVk8MHq80D3KtSV8+P
	pvsZx6whw09c30z5DNQ==
X-Received: from oapf31.prod.google.com ([2002:a05:6871:71f:b0:4a8:57aa:3e44])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:4726:b0:4a8:d5f:a1f9 with SMTP id 586e51a60fabf-4bc8308c4d2mr41252973fac.30.1796233753699;
 Wed, 02 Dec 2026 09:49:13 -0800 (PST)
Date: Wed,  2 Dec 2026 09:49:12 -0800
In-Reply-To: <axA_8qPG-WBr9t0l@scheduler.schedules>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules> <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202174912.648822-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 07:39:16PM +0300, Kayra Cizmeci wrote:
> Can't we select one of the readers as the owner?

I thought about that too, and ran into two things:

With a single reader slot, overlapping readers slip through: if reader A
takes the slot and reader B enters while it's taken, once A unlocks B is
still blocking the writer with no owner recorded.  We'd also need extra
sync in up_read() so the owner task can't exit under PE.

Keeping a full reader list on the rwsem lets us hand off to the next
reader, but puts lock/list contention on every down_read()/up_read().

Happy to hear if you have a cleaner way around that!

Thanks,
Peng
