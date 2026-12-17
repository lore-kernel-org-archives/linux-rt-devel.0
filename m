Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518033;
	b=YIQoI4GFebfqauHVsFuICG78a3YRRlB7StFh7yIPO7u7YHBSLv1Rt3hXYTE0vkg8zq+3
	 uaYzXTl75Q/ezBoLWOCxMzfe0rY0YUGOKhhxNr5GTrRJsl4Wlct9U2uqu+3Zduk8500zp
	 oQPxvl3HrhgTCx5UXAvDVyXKWKVgJayMUqT3mWgkUKfONE2bftY35dX/aINVrp4OYZD8j
	 hCL6186cco9gh9wiJftA3vCVpfQEuR2beGhER+AOMgsvB/QGLu6Sj7Qh0x+v0G3oG5g2Q
	 jigYW6qai4corz/Cy7n1Alo2pjz3biNXzA+sU2WVBF1IzJO/gIIrT1NUN89BIAk4Vjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IQ93mJjvtTxlodYAwjvg+Ri3MuXkjzYlC6/WjVA2eCY=;
	b=zbHzyGYsc39WRmmElxIQJ6m4mpXtLqJss7gi+C/yZcWtWH7Qwl2pForPprttOYp9TcRj
	 lO9I0M7uZJxNueGoGL4QkoPnAc1G4Uet+BlMZOmguYi+cKwSvUmcJDniwNIC52uJUzY0x
	 hR4FCcSGbtA/qrpvTzgSqZj2/D7JvF8G4Mznyvlb/ZtHZubc/ByIFNsNmzGharr/8NQd5
	 iDHYZt8W7NV1NcnmtmNE1sJkx3JFo/UUlKuFkU7CdkkVrmZ3pdZcLjI8Zvf/MjXejf3pU
	 hpogEo+yEUdOO0esDveoKHPFvHut7MQR1KMifDYPKfSw0DpKzp4AdW9a1k08n0vAcwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQadLLAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAAC606A31D;
	Thu, 17 Dec 2026 14:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQadLLAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE571F00936;
	Thu, 17 Dec 2026 14:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518033;
	bh=IQ93mJjvtTxlodYAwjvg+Ri3MuXkjzYlC6/WjVA2eCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQadLLAr5e9vEWIlfKafhpFB9z08rBYtx5sycJt/FZizajAWv+ehTkOa25HYjBiqv
	 i9+Oig4Rqihnj4U+hMqKId6GMLiHRs7M4b1kWEQTHA4GCfk1FYcWEyfzGD0gMi77R6
	 g708/QjJ4aqqfwcfzODHIJUnXrhMUpPyPxk4TTseAOo4FQCbGU+6MxUvbh1DPzcPQr
	 3WfyWkSXQhTTajU8ByK8h7eruAmatgaVGoTwJpQrbpUOXzFgew8SrjYAjWofwEQ0xn
	 KtPNPtuhUiVl8m1uxz/867Z5/K/td2ZBZe6wB7w4kndor882OSYQg7DrNy86OIZ44Z
	 EMtxS+kw3MMJQ==
Date: Thu, 17 Dec 2026 14:33:43 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Wandun Chen <chenwandun1@gmail.com>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayPyoqXi8Z_zhnge@gremlin>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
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
In-Reply-To: <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>

On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> Why is this so complicated? For try_to_unmap() we already have we already have
> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> restore a missed mlock while at it).
>
> Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> migration entry when walking the VMAs+page tables?

Agreed, but I think the more pertinent question is - why should we bother
looking at this if the author ignores feedback? :)

--
Cheers, Lorenzo
