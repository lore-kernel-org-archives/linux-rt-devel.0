Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433422;
	b=cVfrj6gwcTBGCyReEdDlKmfJeP1TF3PvNWpFjY3ZRPB6haR5cJQ5TjBgGa5byI86OG5M
	 ixsj8MjVnLjXL5WpfIqnOOjyCI3RPzQcFEG2pu9n6JXBcS4FoeJlfjCdJaVlbhvGOLLzZ
	 Gs/IidCP4Chpmh5AQAk05LqKaacVLSFCgEKwom1NFFfwh8sC1NDNlI+ysR2MQneqS9M2k
	 sNs3/DozWU3qRSZS+6vQWe6RNVUr5mA1OB1FgibBcd/+/FSZOa1+HqogbJfEPRmjmJy3h
	 fyWHIkryEPx6H9RHELs8ZcSGp9ITDrpJJyHUbV8RPa3Ginn2brWmx3jWaO6VDPgUBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zQttNUZ7vCESYDXLByYv01tbmW2gYgu4ESHhTWU7l0M=;
	b=mKp0LxWvENgqbmwh9cLAaprLJp5R6MH0tAubHxrDv2ECx+5MXzFzkfRQNCqHFsbl5CiV
	 qdfE4iqDALZTD5Zv2BPBL+rBMtQAr2HFX/1DiaV8s710niSrdOnrursqKoZF1Ta8u/jBZ
	 i4DVa59Dzxg+Fd1OtkAsp+sPoEQz5/RZt9YvXh+leJSOU1InSO6o509vCbfZQyoDnoDsb
	 1HMZl4aSzOkNlNLQ/FrGfm7G6ATWo/JFIwQ9kWw83FyJcNOuWOpktSwk5j7iuXjr0LkOP
	 mlzoqsBH/ZuKjyoCSDz49BY3BZostxL2xDYYlRW92b30T/I4PpznBqD1aFnYZHgjxvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zz3clP07;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D5E606A320;
	Wed, 16 Dec 2026 15:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zz3clP07
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B501F00936;
	Wed, 16 Dec 2026 15:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433422;
	bh=zQttNUZ7vCESYDXLByYv01tbmW2gYgu4ESHhTWU7l0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zz3clP071NaOQ40A3vixrOqIYxUsZy0g2zdfmOqI9khS72xYUl/BtXcg/ewZgOtMy
	 qog8RlNVGCEQQj9LR4X7HE1ie0fSCc1RY4CVxbYZtAbIScG7xDEAifsGC846j82okf
	 hoLcK2nLkaYJP5G+nOSQ2qzTo/L9Pa//+mJzfLTQ+uxy45FEvoFheuyrip8d/ePyJk
	 jzWprDzgjLKCASkLfGDIJSvNcKocOTNhJeD3DRI7fQVvt6/Ph7LmIG4lwxqx+ZPfKQ
	 J+Ep866xfsge4Jc8XjSrTjt3Yl7/+FcmbOgOde2bGb7Ej4wsiYi9FXcGJaRr6O9vca
	 qetrj36/YG8kA==
Date: Wed, 16 Dec 2026 15:03:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, 
	hannes@cmpxchg.org, akpm@linux-foundation.org, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, 
	rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, 
	apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayKeXJm8JEflohvJ@gremlin>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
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
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>

Sigh. NAK. This is annoying.

Firstly, it's -rc7 and the v2 was last sent in July. And it's right before
the holidays.

Secondly, you don't give any numbers or actual use-cases to back anything
up.

Thirdly, I reviewed the v2 and asked for a bunch of things, and you've not
done them. That's just really not how you do upstream, Wandun.

For one you've kept the sysctl that I argued against strongly (...!)

It feels like you've just gone off and reworked this arbitrarily, ignoring
most of the substantive community feedback, and given how limited that time
is that's very annoying.

The fact you talk about PTL locks somehow implying VMA stabilisation
also suggests a worrying lack of understanding here.

And getting Claude to look at this, there's a ton of problems too,
i.e. this version is just broken right now.

As a result, please read
https://docs.kernel.org/process/generated-content.html :

	"If tools permit you to generate a contribution automatically, expect
	 additional scrutiny in proportion to how much of it was generated.

	As with the output of any tooling, the result may be incorrect or
	inappropriate. You are expected to understand and to be able to
	defend everything you submit.

	If you are unable to do so, then do not submit the resulting changes.

	If you do so anyway, maintainers are entitled to reject your series
	without detailed review."

Either way, do please refrain from resending this until next cycle at the
earliest, and then only as an RFC _with feedback addressed properly_.

And ensure you have your own end-to-end understanding of this work, as
above, I am concerned that you do not.

--
Cheers, Lorenzo
