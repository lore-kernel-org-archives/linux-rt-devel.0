Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037067;
	b=zIMWcNPu4GyJBZz/tJeYsUQme/ARYJYkZMHxUeWa6/p0kEDFzkPTJ1pwDzjvt5+QkTlc
	 Qs2trs64jSJE2pT9wCaafW32amDbeNHX9hsghmr0ZNXIqartW72gzJtyAZ5Ba49o8yqj8
	 IzW+hjOuD1UI8ieylLvO//uh4eUepD3V93GTfyPI5A4z/uz7FUAq8KPLlu1tM1XpLyUBk
	 8f9Ak32qS/Vuu0FlO7qOEgaZCjRs+1Mw2O35mYmg7WCvb9sY76ByfhBfW8eLblmD9pFVF
	 6yt+mlSWtwrOYqvewVCxSvYqG+7iiPB25fxWLLhBrkohCQj2XQTYNuQ53esOW6yHYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2gGzKx6Rjm8gaLFYa5uW1kNneeIT5JeN6zGsQWQFv7E=;
	b=LXOUi7soPRjO1zrUbyPu1M7uV4AJu4HZZ3LM2ioHPnHKnZ5F3xRDJlvIdBrKwIu4R53Y
	 ZcQQEFjjJS24O3aVIWvVg4mFpSCK6ALOLOeA9EhuKo2TFBlHqGazY1NAlb32pPzAcxE0b
	 Mc3GtSueqCOFmUXifCZ5imNAFYcC8AlPZqvchxbsCvBhnSC1tGsi0yvD9iH++DXhmK9qu
	 Nwa2XAC2WO0YBY1hortoxPot3L7VUYjHgwb/wQOyDZsDseMqpC/Sp57UzatihSDUYeLzf
	 jySzsohftnYKXub4XDV4xg4erOcXpbuOt+WbhbjIV7fqoJ5zFJKL7ocvUjEdgVDhTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPeSj7nE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC86606A6BF;
	Wed, 23 Dec 2026 14:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPeSj7nE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A621F000DA;
	Wed, 23 Dec 2026 14:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037067;
	bh=2gGzKx6Rjm8gaLFYa5uW1kNneeIT5JeN6zGsQWQFv7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JPeSj7nEPs8S8CY5/vST121/ZIh/qbqDbXMRYqVwZ6sO9xCTWBGgPdVlzEyVQ9t8t
	 QSemLmK/N1WjSYGH9tSs2aRq+VwIOXwEWT6/g3VJ1BtOuiXgcukPM5X2UyxU29kDKE
	 V5gWeAJD/NgvntTqYIzmeFIB+P1SWYSGOyfGH4JgxEHERciGKHIkwkchRLJN49CF5m
	 YqLI5sIlyalMoP8Rw0bGi5ejwTQdWudjR90v3BoN7T26fE0oTGwPeuMTELmmyTlUyw
	 oRGXPZlg3BwV60qnoYY2cX3OAEGbF3ukUjydD51/vKmJQqXeCnQaLQmAmaO6FZKpO8
	 0wAFEzEhdqkNg==
Message-ID: <sashiko-outbox-286305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/16] net: ipa: add support for IPA v2.x memory map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-10-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-10-ac7b6601260d@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:44:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: ipa: missing identity IOMMU domain check in SMEM and
  IMEM helpers
- [Medium] net: ipa: missing cache maintenance for non-coherent v2.x
  system window
- [Medium] net: ipa: hardcoded v2.x system window mapped without IOVA
  reservation
- [Low] net: ipa: duplicate v2.x system header table allocations
--

commit bbd8b6b6b0189411bd3c8530090f400f2a812faa
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x memory map

This commit adds IPA v2.x memory map support, including 4-byte alignment
validation, byte-unit SHARED_MEM_SIZE decoding, a 32-bit DMA mask, system
header table setup, an IOMMU mapping for the v2.x system table window, and
physical-address SMEM fallback when no IOMMU is present.

> diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
> index 9a98dd6fee0c1..2441be2c08990 100644
> --- a/drivers/net/ipa/ipa_mem.c
> +++ b/drivers/net/ipa/ipa_mem.c

[ ... ]

> @@ -89,12 +89,23 @@ int ipa_mem_setup(struct ipa *ipa)
>  	/* Get a transaction to define the header memory region and to zero
>  	 * the processing context and modem memory regions.
>  	 */
> -	trans =3D ipa_cmd_trans_alloc(ipa, 4);
> +	trans =3D ipa_cmd_trans_alloc(ipa,
> +				    ipa->version <=3D IPA_VERSION_2_6L ? 6 : 4);
>  	if (!trans) {
>  		dev_err(ipa->dev, "no transaction for memory setup\n");
>  		return -EBUSY;
>  	}
> =20
> +	/* IPA v2.x keeps a header table in system (DRAM) memory as well;
> +	 * tell the hardware where it is before initializing local headers.
> +	 * The WAN route (installed by ipa_table_setup()) uses this table
> +	 * until the first filter-rule install, when ipa_hdr_table_setup()
> +	 * re-arms with its own table - the same zeroed QMAP template, so
> +	 * the handoff is content-neutral.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L)
> +		ipa_cmd_hdr_init_system_add(trans, ipa->system_hdr_addr);

[Severity: Low]
Is a separate system_hdr_virt buffer needed alongside hdr_table_virt?

ipa_mem_config() allocates a 2048-byte zeroed coherent DMA buffer
(ipa->system_hdr_virt) and arms it here, but on the first filter-rule insta=
ll
ipa_hdr_table_setup() allocates a second PAGE_SIZE zeroed buffer
(ipa->hdr_table_virt) and re-issues IPA_CMD_HDR_INIT_SYSTEM.

Neither buffer ever holds non-zero data, and ipa->system_hdr_virt stays
pinned until ipa_mem_deconfig() despite never being used again.  Could both
paths share a single system header table allocation armed once?

[ ... ]

> @@ -584,8 +656,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t siz=
e)
> =20
>  	domain =3D iommu_get_domain_for_dev(dev);
>  	if (!domain) {
> -		dev_err(dev, "no IOMMU domain found for SMEM\n");
> -		return -EINVAL;
> +		/* IPA v2.x has no IOMMU: access SMEM by physical address */
> +		if (ipa->version > IPA_VERSION_2_6L) {
> +			dev_err(dev, "no IOMMU domain found for SMEM\n");
> +			return -EINVAL;
> +		}
> +		ipa->smem_iova =3D qcom_smem_virt_to_phys(virt);
> +		ipa->smem_size =3D size;
> +		return 0;
>  	}
> =20
>  	/* Align the address down and the size up to a page boundary */

[Severity: Medium]
Does ipa_smem_init() fail probe when the device uses an IOMMU_DOMAIN_IDENTI=
TY
domain?

ipa_mem_init() tolerates identity domains via (domain->type &
__IOMMU_DOMAIN_PAGING), but ipa_smem_init() only checks !domain.  Under
iommu.passthrough=3D1, execution falls through to iommu_map(), which trigge=
rs
WARN_ON_ONCE in iommu_map_nosync() and returns -EINVAL, aborting ipa_probe(=
).

ipa_smem_exit(), ipa_imem_init(), and ipa_imem_exit() similarly omit the
__IOMMU_DOMAIN_PAGING check and hit WARN_ON_ONCE in iommu_map_nosync() or
__iommu_unmap().  ipa_imem_init() also lacks the v2.x !domain fallback, so =
an
IOMMU-less v2.x platform with an IMEM/sram region would fail probe.

[ ... ]

> @@ -650,23 +760,107 @@ int ipa_mem_init(struct ipa *ipa, struct platform_=
device *pdev,
>  		 const struct ipa_mem_data *mem_data)

[ ... ]

> +		if (of_dma_is_coherent(dev->of_node))
> +			prot |=3D IOMMU_CACHE;
> +
> +		/* An identity domain leaves DMA untranslated, so there is
> +		 * nothing to map; a blocking domain cannot do DMA at all.
> +		 * Only a paging domain needs the window.
> +		 */
> +		if (domain && (domain->type & __IOMMU_DOMAIN_PAGING)) {
> +			pages =3D kmalloc_array(npages, sizeof(*pages),
> +					      GFP_KERNEL);
> +			if (!pages)
> +				return -ENOMEM;
> +
> +			for (n =3D 0; n < npages; n++) {
> +				struct page *page;
> +
> +				page =3D alloc_pages(GFP_KERNEL | __GFP_ZERO,
> +						   0);
> +				if (!page) {
> +					ret =3D -ENOMEM;
> +					break;
> +				}
> +
> +				ret =3D iommu_map(domain,
> +						IPA_V2_SYSTEM_WINDOW +
> +						(n << PAGE_SHIFT),
> +						page_to_phys(page), PAGE_SIZE,
> +						prot, GFP_KERNEL);

[Severity: Medium]
Can this expose stale DRAM contents to the IPA on a non-coherent v2.x devic=
e?

When of_dma_is_coherent(dev->of_node) is false, prot omits IOMMU_CACHE, so
iommu_map() creates non-cacheable PTEs that bypass CPU caches.  Zeroing with
__GFP_ZERO leaves dirty lines in the CPU cache, so non-coherent hardware can
read stale DRAM contents and later cache evictions can clobber its writes.

The v2.x DT binding leaves dma-coherent optional, and non-coherent platforms
such as msm8996 and msm8953 are supported.  Either clean the pages with
arch_dma_prep_coherent() when IOMMU_CACHE is unset (as
__iommu_dma_alloc_noncontiguous() does) or return an error on probe.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
> index b25babade787e..e712b1e83e523 100644
> --- a/drivers/net/ipa/ipa_mem.h
> +++ b/drivers/net/ipa/ipa_mem.h

[ ... ]

> @@ -45,6 +45,19 @@ struct ipa_mem_data;
>  /* The maximum allowed size for any memory region */
>  #define IPA_MEM_MAX	(2 * PAGE_SIZE)
> =20
> +/* Size of the IPA v2.x system (DRAM) header table */
> +#define IPA_SYSTEM_HDR_SIZE	2048
> +
> +/* Base of the firmware-reserved IPA v2.x system table window in DRAM.
> + *
> + * Nothing in the vendor sources documents this address (all vendor
> + * tables are allocated dynamically), but it matches an SMMU context
> + * fault observed on SDM660 during the initial v2.x porting: the
> + * hardware walks this IOVA range, 0xfd900000 was the faulting
> + * address, and mapping the window here stopped the faults.
> + */
> +#define IPA_V2_SYSTEM_WINDOW	0xfd900000

[Severity: Medium]
Can mapping 1 MiB directly at IPA_V2_SYSTEM_WINDOW collide with DMA-API IOVA
allocations?

ipa_mem_init() calls iommu_map() directly on a DMA-API paging domain at
0xfd900000 without reserving that range in the IOVA allocator.  Because 32-=
bit
iommu_dma_alloc_iova() allocates top-down from 0xfffff000 (38 MiB above the
window), collisions occur whenever the DT reservation is absent or ignored.

For example, qcom,msm8953-ipa uses qcom_iommu_ops, which lacks
.get_resv_regions and silently ignores DT iommu-addresses.  On collision,
arm_lpae_init_pte() either hits WARN_ON and returns -EEXIST or tears down t=
he
L3 page table backing the live window on a 2 MiB block mapping.

Conversely, if a DT reserved-memory node specifies both reg and matching
iommu-addresses for 0xfd900000, the IOMMU core pre-maps it as
IOMMU_RESV_DIRECT before probe, causing ipa_mem_init()'s iommu_map() to hit
WARN_ON and fail probe with -EEXIST.

Hardcoding an undocumented SDM660 fault address for all IPA v2.x revisions
also breaks multi-SoC portability and unconditionally pins 1 MiB of RAM on
v2.x platforms whose firmware does not walk 0xfd900000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D10
