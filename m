Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982886;
	b=r3CEqdu0FHTZfpQzHK+eWhb7yZIg2VG8uN9/6rLBBCv865S8nuK2H8d7LTjxx3KYdVlj
	 kgxmp35dx33JZp5C97J/gG8JAWuQFzXiXot6TgaL4UAt0o0r0InsiHk7/6jWUtZKsbI5D
	 kK44eiFP7gW4M2L1Fn55fXCDyPeg3++QPWKJQx0CugK8774dBPvWXUn8lOkiW6x+qJGeL
	 fUNLg9K72BPRHLKSfqzQaSkup11EvX+Z08UTs/wlcTtf43gMpMglZqlpGc5Hqetn1Y1X6
	 YYIuhiGgxxIEcNnutsNQ9sW2D5qgf7zotyBrbWWnfjQCVGk4dk9JoPynkRxbBZ21zTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
	b=xRLHEAlZIUhixNnJ6JF0gNHpk5bfQ5N3UwCd3PvW/xDqc2YediS9VG+YxL4ENyRfh5Ow
	 H1jvSlMHeI1RpSa8iKzkyarAdckuZtV7Zrti4AE25ax0H29Xm8H8b1sCEJLc1Vt5kzvHV
	 YIYne77yVPTBUelotAQzKYsZphRLffklJwF9Lti4g28Em/RBglo0QaSonSgAQzoR3R4Mo
	 R8r8bi3d23zmkXvICArOO7zXZvLoogC1zd+PvEV2+LWcA++w6cyhJgShIw5bDmwhl6zt8
	 lnPwoucvBwLGuaVMksuWaJikYju7qOIziF+wpA7UrgpcAb6SfHH38YDQ8aLO7Vhbe4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1KzVtv4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D63606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D63606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1KzVtv4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so68672155e9.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982884; x=1796587684; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=j1KzVtv4BWR24wGvw1hB1OvV0clqDZwN/nIdzJZmZEoi8eg1iRT0Vl9RdUvRT/DRFG
         26eBXBG8hbtpCkUTmtPwfr7VYbosPNIdU9yC/Vk3INt9rU9Hy1gp5ZnIxBDASMpWWYQ/
         37XM2j6N5Fg/uwbF1Y79qlYYI+FGNncbw+qor73BoZmLYlyeMQQY859alzlOwBsZX6/K
         3fc6uNjU4VJdQN1eZS5Ky5MznoTVwe7kl1jXy07bBTJKyvxyr09ElYW5K6mAC6lPQ7Rx
         nFvOuV672AsaIUrLlWvKm0KHfhwx1ef8aX2L6fkbSliaqXOTOd0hR2XKPd+JecWi7qWE
         AYMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982884; x=1796587684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=dDotxpyudEUYFylhDPr0NPpaKKh7K1KdAj5DGVuvV17zRt3jeFEwwZutvvSFFsDG2e
         wDnaOBkzElIe9hZCk7CJdcD6Q8VGzqAypXSB1UUnX+/dGROawEbqqpq81WIFw/Ue3xor
         MyZlCbuSvpuqZRz2Iu2bLtM/r4x1Sio9rEtND/Q2FySCnnbrrlv2G9pIUmvpU37xdZjU
         Gd5ZsIRfKO2i0NISf0AYqwaYxcl0z5ZqQ3CACIfIOxvw0LGuLBRMgFYTrNLNPRsCbf17
         eOyZ3dsqwVdvjEcdmZUTjy0c2PtLBNNwbCGpATYviw7Wzoz9WwlPeNhQ+3xtYcEe9IY5
         K0bg==
X-Forwarded-Encrypted: i=1; AL+hErF/HOLWSMehth5bc4KJTXW0zPeuX6siYyoHr1UH44UhKWPvUM1m2mL/8/UKKW6syZwM7QkAkyjxuXkAngv7Yg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8D+1Q4ZUgFAavD7amF69BnHhdS3bWlHxZelYPBgSSzPHB8d/yP
	hddp0L8LdtWVxDvvB/Mhzp0qWKCe+WEH1W5BnktPpASTnX+BZTM1dTjI
X-Gm-Gg: AZFdTZcLGJUa9wTHiLudLJLARBctb8Wq4wKiziXGrpaRoEl1odHcEwxw6UFrefZgB79
	ja8E/ErTe6dB2fA+SVzrSWa0FZiponQJH9IsKuWyus87LtH9y4VAzpmmcFEXX2PfmhIoWDlDTIo
	9IpxeGZgCeufshM+GWHLBt6kJeGOyZH4nKPxBmolE4YwjKewgkZpFBA3VDoFgtJ2x3L8nZIYUzT
	1GKrLobxbhWQRUL47ru7X9GVR8DifS8do+OYBJVwJ8om9yjwTl1tJiw9rlmEVJCly26BUktCDSg
	qtTFNmu4kdY2gDwZdLOStCJeqPf8H1cMBAgSJtsB1lsZiGgXrLVSu0UnW1krZMVZxL4T4X2Xl9K
	RuVJzEmOU5Y1tmUTVJuIrbBFMe5xxLwKnR8jP+3vsgFuJD6dmLw85wKCdMDn7JKR8FJu9bc8Ta+
	/xpux3p3dYFg5YRsAxdXzlkJHNt+CGjh/PUfvNpo7l5SKNa5EvVa+7glE5+KdSt4ArO/IO7o3qU
	O2UiwBlKdd0VrxtvGoZStOfMFPhyN3LzB8DfluU/+/jIp0MNbEOwc0RAAIpbCXPfLzVXiHPXtUa
	Dxk3w954NWnHT8Y3HuudRD5LJGOGhcTbRGCbgqgzcJKZsw==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr653389555e9.35.1795982884129;
        Sun, 29 Nov 2026 12:08:04 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm835478825e9.15.2026.11.29.12.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:08:02 -0800 (PST)
Message-ID: <a68e5d5a-fd96-458b-8d0e-97380dce0f46@gmail.com>
Date: Sun, 29 Nov 2026 21:07:58 +0100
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
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the i_pages
 lock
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
