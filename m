Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984177;
	b=r7GkLxIa+707pHgIt1BVz/HE3kPSheOTEkD5IS1vskCg5EmSE8epNnIjAgFYJAiVBgU6
	 aYWxmpOqVp1S27lD7L+4Zea0TVMcReni3xIYZlx5ofFvE/A9N9j4e0BBnM4uzhh7s2qrP
	 3ofFgm51aoYpYE7kGwJTrOZWnVE7SUN9UJirpXcv6PS7wYWHmR3UjU27tMcjW+JchVzRn
	 mEpps+8M+8LCAgFsp7Cl/4NUHUQDtrfAP5dnM/uZt39QfJcWXpHLUGoWpTLWh+rZMpC33
	 UsHwJkuYOEyzSVzMX7WwTN2ZNE1UMuOcCdrzvZDs44EvYwtUdurI/tvLhQHb19oW3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
	b=LZsADI72ZUJXkEeTNTsD5zjAg2SDvYDetHi23Vw++bOg350MOhxiE8PblA8uquNeprzU
	 fh5fTzXzSHZhOvDAezvzpQfw+pR08WoPpINdMQXhXPt2/k1urO5TiWpfjHADWyKUJ/a4I
	 5n8BmHHHvo9EAHDGuUFRtSrn5FETdSgbyUlk3Ila8ibBJdO3hx+Y/8lsa8YXQ0FVdH7sf
	 /3wDSs7LHA0BGhM8sjQLE0trFSJgpvnq36Qs9Oyx2VxyumaYQiwZZvXoT6Ondpnbewu/7
	 hCnWO2GMMY4RRD8lySe811LibcSI6M9DhdhMCeZaT+KzYZvrY9fqXIVZNJt3Z/ycdRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcfoACs9;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BAF606A329
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcfoACs9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so6448369f8f.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984176; x=1796588976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=wcfoACs9+pg1TcbZ+ffq+xBXl/7B0Gw9zh5cJEmqwKDyJ1IerL6LTJjmOyqhGabfVn
         lEBvTabM/0Cn93/lmB3WgXI6mx3hPcy7vj3Nq2x3UtoaF2YulXkL8HScLmTNGqWkNg51
         0ux79xcnnijoDqxGOA24mgjESb1dKZ+ZOoDPztoMmQLzj5yuGrUg2n7R7+vaN/MCYvyw
         md9Yt66Qk9dCLEAF6xK99e6DkKBoqyr4Z4PVX/m1JL/nJSlS4FXqIedG1cd/Pxqfjf96
         7RhnmckAN7NFPVT7v1QlzuWR+xWnAO8KaKnKeDUuj8mfJxj1+jFjwsODjHMrnl0Ywe8w
         6nCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984176; x=1796588976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=AYa3df+kSn9X9ZTzbMdJt/VHSjDkzTFtrJJVmmbKaA7KjRwQaDOC/DfoyCpqSevAvW
         vSnKfJtp+vrmX0uGpvIIDuCE1Ixqe+4gGrKTdXgiDbdAzrDA1XqmPsdmTuwZpJcbWRPG
         ubCndbiqBa23UI5VAiwBTYq9Hn+Fxc+kiPmEnDtAHCPMO6Msf0jPGKmXNtGm65xYL6Bh
         4TXF/AH5ZWauw/GkT/o1ZY02OjskL5go9MoPQBTwaYNsdNPHGjbDPRTTp4HrfkIfqTT+
         M4LWDRqV+8sG4+bHn/rXaI9+15eX25dnDZ3FY1KcYh/8hqmrimMrXl2QU6DjeK/UBqM1
         dIsQ==
X-Forwarded-Encrypted: i=1; AL+hErHlWqhW5DaXZfKTfSH23UWCx1WS5MV1HPSyMxJ4zXxbfHfH1vLzYR//gI4SFAjb0uD0h9HcHGHyqArCt0hjfg==@lists.linux.dev
X-Gm-Message-State: APuU4Z83hqifqWF2tSeUNMj51WTwReZNWc1I3DLsM5f8lK1fQsQEotQI
	SWQtfPNlt4lXSZ8HOtdpMD/CReSHe7shXMXNwdIlkprRpkFjIS/t3ryo
X-Gm-Gg: AZFdTZfmYJgIsQ3FaRlHxK9VGM79T3y3H2j3I8DYQuKqGXUCOo3LJER7fqqa+yW08Vt
	DAougRvme9jr5n91ysH5PnRJaf2ALI5YgNrOIOmGVHuWCWzfcXu/U3EzYice0/1eabk+LDZHxbX
	mEimzwSZ2DXZgono0bvv3IFw/rsb3sZu5Ed+vpYBVyJNZPFkYnpn2AGWlcOZ4c2U0kW57JW3lhd
	wcs8GY0L+/zLv/hCo96gMMYM0JPB2UYxF/L0KxtF8f4nTEoIExruHbYz0WgirwdUVQJb5w9Nz6m
	LCL8TAHn+95W2hhZRBD3aPZCF+lfQP5TFbZPtuOLRjqZOWUVYVQN4h+mxl/WENDkAD9H67Z/w2/
	M/KR/VxxsM5Ap01WWTCAsIgMISAwqomg6HJR9v6FF6MYlyTDKLUkH9fB0RdPkKOh5CnZHLhcM3Q
	gx50F5Iq3PctTAi2jMZgMEPHxNKhJrvzreLKfLyyEzqENiJYqmEdr5T3ZHpvL24hXe1yfjuDkhY
	BTuRJt5UJfXRuRhUi4I5t8TqnGAOsyY4AxwI7llSRQDtYYPeNLKHWgQzVgJ/dojmcOnTjk/MlCt
	tHtJ2GHWbfYwC4mXzs23++dL
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr57320250f8f.45.1795984175656;
        Sun, 29 Nov 2026 12:29:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm56593387f8f.34.2026.11.29.12.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:29:34 -0800 (PST)
Message-ID: <834f8d8e-902f-433d-8cae-bc543fb2a457@gmail.com>
Date: Sun, 29 Nov 2026 21:29:29 +0100
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
