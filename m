Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874553;
	b=GLm97HJhqcT8WFEGbD9B3lyck2f+V64/mPqchBGq2ZTV7WvTv3p1pgqWBjGB0dMI7jTq
	 AN3PYwH3wrru3m9/Dsb9umKRAoqlXN6GlqHeWfog5NkLdr61rPtLxAxSrfdytvcGogpyz
	 DaKte+DVPrL5Q6P7V95xBxA3pO3nKyK7DRKSBdcqmuLmiP/N5dHSYRZrFmPusmAe4tBge
	 EgsnWLnBq63umBGGKntp79ZNu6xqXReBodWNt0KlIBQNW42Y2TC3UZ0+P2fUiS0zrf/zk
	 IxPPTTHXnn6fFUYtwL0FX67QWlCT5i8A0mFmCk2tiR0xMo6ks4mr+ePJutjZ3a8FZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
	b=ZH/GvEVmgilJefNeFutIlUR5mfXZq/G82z+FQU6whuw/lAU5pN1qHJpkGcU1WL463Qaj
	 SPz5kwUu6+g5pl3DRXf3o4RKRqnYWt5jbjEBHDozhtCcgHPw3xbjiu2/wOursWOrySRdn
	 X4MtRYEZ/5b9a2NG4zvZr9nmb+ImALVGUTtnjA0dcqPnMO5L3TZHotlxczYU2k5Ynn8of
	 hoyCitaSNEQbAiliZAXzxixuJM8IrfeXZ6E+w9ckFI2Qf6LTftpBs3b2LuvfFG8RLnnnu
	 lZ+VX+7yEYiie2amMCXWwuXsh57DaS8W9oME5guNbUhP5LfIFoyTFgYoTgTZGKMCW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QSLRo+so;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE8A606A329
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE8A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QSLRo+so
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db6d4054eso1652424d50.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 19:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874552; x=1797479352; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=QSLRo+soEggFcfXegmpzA4KhC8eJ54A4X4ulGbCkBexm2LggWFi81MosSESVfGe8c7
         9iSrRy+pUSRI1xI0l0KdLeRk6gobwdv49/p2+llTcZeA8Ymi3tzq7AADedLVWhvMGPJn
         42Ks644eU+/x28W8boPxoyH/x20ckSsxhtoUw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874552; x=1797479352;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=Kxy23WmXSi+2vmUwM+hAT+5wbVXhr4+5r216ONik7PSOl/kGSz2jwM1ORCRJ2zLcpf
         QU/XrSgPoHVYWO6EL5jWYGAiuaiLn9MyI9CDhG2UrvE+kJrtlh0zYhMkc0lyDvVC3IDg
         1/w6Dq7hqmTlNEbTBd6qb6MfHq9d1nLMzySAy+1Mzy4AoQUCM/ACo3S/HafNjbYPGcTt
         vH6aNoo73bJoatJKQ50WBKPRwKpEIbZ82aeR079Tq82pJs7HB+RITRRZDyOD+IyX8G86
         VreUg5ZqQ03G9nymI+vUQEtCJB1QKwMNBenK5Uo2k2ecdGdltYfOgzJI7o8hR2QZ1DgO
         iOFg==
X-Forwarded-Encrypted: i=1; AL+hErHWksRcv7WzrvfjV6Sh20KvxycpOuRfchRrQ0OW+fsv0ad5mqSjgdjJGG9Zg9JxrY9B2bSP4MRngln4quL9vg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9wN9VwLRJGPrUu9Su1bzyjcz0vD4ViUS70q03nYy0rNMxv7uXd
	gNj6BhleTT4oNO/EBmwZCRcSZDwllT/viCi9Ck2RfAIsOwPT3YBSyjrSXKsmEgyrwpA=
X-Gm-Gg: AZFdTZeZvTDf8Z/1WcqCIggFeukzOBJ78dFB09o27lL6jkIuU5MIwQ7EZUENkvG2dWO
	7aqk6Ha4cxJ6a61PWd/n0blQHRMBmQpkfpLDqqj/M9MlgOTkGBzM4mh8tWywvwbSc9fuYGulzU4
	LUcc9TabgLy+3bz+Tz8Sh3F4OUlxtGBSC/IpUk1+ny4KnWvKesvUzgQHHiMnfMQ/Ub6NMD/yKjG
	2fpRYctMnV6U1t6lz4yIICs8v4u83AGXtKtsixDLb486gKYFqR1RFrinUfXI1im+NEJfdXGpH6w
	E1KqGoE6MMkMB4F7zq7sqNK9UMZtbDvZOHSPMPLVW/kJtsyt4ocNsvEZ9C08CbdtKE+DjisHcGo
	qWig+/GrI727dHN1B5DCm80NWegKFry8KuVpBNadNrt6zKEWrZi8hpcklawbEbT1MuHsXrLbXOk
	V9+4LJSvy39SG8qHMwRW03LUWR/P1ioJplTYQo0kTknOFWQHX3OrTerc7tTeDcnCgB2QeAeLDnQ
	xm8UNnmW1RhNrm5WP1y/vbS4I8A9MuivfbOyQQc1nH/pDtloo9oIM8raCBdOgXg1vctTYWK2RRy
	dlS6MwZYHHjHtQJlbRaW81JTQvZcG3an/9+MengNC6HUG+B6AQ9SVMpnS9vYIo7vvQxyVbyv9Gp
	tzbAwzixjqb9+JTRoj4OSJpj8bTm8PdBpNgurPhSZWxu0NwDHE76X0eeyrUa4PGSQy9pHIukEnW
	SHwktBdRm6zclkuajT+5YJ+H3MRxFQ4Rk3V1+K1auGwaYT/t77LhmuYEtm1lPeRj0gdH0oNqd43
	89/Y6BNlHOejmc3kIk=
X-Received: by 2002:a05:690e:4006:b0:679:941a:5b74 with SMTP id 956f58d0204a3-6802d9272e9mr2501265d50.9.1796874551778;
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13cb2sm2372721d50.21.2026.12.09.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:08 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
Message-ID: <axohNN1Q9qF-xuAy@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Thanks, I've reproduced the WB_DONTCACHE_DIRTY leak with RWF_DONTCACHE
writes on XFS while compaction was running, and have verified that this
patch fixes it.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
