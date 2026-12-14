Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275709;
	b=Z/3zFqGIXwf+rjBCr55FC8moNBAGwKD7/2gVD1x/ahD+dIwEJk8PQMI7r4skmxG0EbYz
	 Q1YR+nMDvTwNcjiR51CucK/hPdXMsJ22yx3sqATcP+5//7BLVi0qXquKScUiHMJfpfe54
	 g7VV/DiFq7Z/j2Etgb/nvhOwLyjzOt5T5+C0mcMevKxEpiwB3VHKHzAAFM2pYpKShLjyk
	 jbmNCc49R8wSb4EP+GB2jHjFOpCXeC7ANjAnhVtqoaecnqT7GjC9ifGHdPbOe2dSe6lMc
	 EVbR24cX99lxeba4IYtf0fLfzRDquSaKRaqHdg/SbNOg5ADly4racov716mTdrvmpTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5okHuXaYPxy3HQSnmcPPDL5ueb3QAhzuT9z/EiUwjLI=;
	b=HRqGOmswmjBHeHQFqBnaF1LV1z9X5r6QDjkTAwR9O9trYs4QI4nIWScV/32zGE+X69Yw
	 v6BchxCbFvwWoNJDFF3plLVwCd/zKmzSlAxumsxsyuOl88cbOM8lS6QOZ7UEmSK9onXy3
	 2gP3WF1Xc162m8ssigr3WmtgLxJ/RkVIL27Vvg9QEKedTVFJE1fgs4nWXlwd18UdPbwLb
	 czE0GGpd/owfhDykK/vEpDCJgeqj4E528z+ES5GIsTqOnJqBKAgqLGBZDkCq/TIdJTDGw
	 BOGFdV9HnwDbKVNoPasQQ8IHd0D4tjgcf5ETqoT8cNEbm3SHFRIQ6wlpicLINkfti1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lND2EpNX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C2F606A339;
	Mon, 14 Dec 2026 19:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lND2EpNX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C9C1F01564;
	Mon, 14 Dec 2026 19:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275709;
	bh=5okHuXaYPxy3HQSnmcPPDL5ueb3QAhzuT9z/EiUwjLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lND2EpNX5kwUjd7Gt64p0nR/Q+ifDK4Z3+df6CZv2g9ijRlXswyRWJ5BUu72YwXqI
	 lKDSswO6sW9VKXBJp48abeN4OxWqCuO5pSSR6rq9OQVsn7HDWRgmV90cAGOwHO7Hnm
	 96qG06x2OQ4XCS5RulRjgTmyICbO3/gOnhbc3WWB6rGroqCiNcajNw0qt3DwpiWDOE
	 94xCcuSUGoHGMbxv18WiLEa96aMPEuAOT2BrcR/Qr5o3gS5E8hFAG7fpfLGAW49HLS
	 HGkUsoBUGNlxOKFbnDzixArARKgQVPMnzivq1QFk+RdVU1GPxfu6ithQxR4j5BUUXy
	 4yUPdg7ZfxMmw==
Message-ID: <sashiko-outbox-269341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/16] net: ipa: add support for IPA v2.x memory map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-10-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-10-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:07 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: ipa: missing cache maintenance for non-coherent v2.x
  system window
- [Medium] net: ipa: missing identity IOMMU domain check in SMEM and
  IMEM helpers
- [Medium] net: ipa: hardcoded v2.x system window mapped without IOVA
  reservation
- [Low] net: ipa: missing kernel-doc entry for struct ipa member
  hdr_table_armed
- [Low] net: ipa: unbatched per-page iommu_unmap() loop for v2.x system
  window
--

commit 55acfcbc3f45a0a0e7d727ae627dc54edb89a8d6
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x memory map

This commit adds IPA v2.x memory map support, including byte-unit
SHARED_MEM_SIZE decoding, 4-byte region alignment, a 32-bit DMA mask,
system header table allocation, SMMU mapping of the v2.x system table
window, and physical-address SMEM access without an IOMMU.

> diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
> index f8dc1e8b51cf3..d99b88d264d4d 100644
> --- a/drivers/net/ipa/ipa.h
> +++ b/drivers/net/ipa/ipa.h
> @@ -92,8 +92,8 @@ struct ipa_smp2p;
>   * @system_hdr_addr:	DMA address of the IPA v2.x system header table
>   * @system_hdr_virt:	Virtual address of the IPA v2.x system header table
>   * @system_hdr_size:	Size (bytes) of the IPA v2.x system header table
> - * @system_window_page:	Page for the zeroed window mapped at the IPA v2.x
> - *			system table range
> + * @system_window_pages:	Pages for the zeroed window mapped at the IPA
> + *			v2.x system table range
>   * @endpoint_count:	Number of defined bits in most bitmaps below
>   * @available_count:	Number of defined bits in the available bitmap
>   * @defined:		Bitmap of endpoints defined in config data

[Severity: Low]
In this kernel-doc block for struct ipa, member hdr_table_armed (added by
commit "net: ipa: add support for IPA v2.x commands and table init") is
missing an @hdr_table_armed description, which triggers a W=3D1 kernel-doc
warning.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
> index 9a98dd6fee0c1..90ce76142cd52 100644
> --- a/drivers/net/ipa/ipa_mem.c
> +++ b/drivers/net/ipa/ipa_mem.c

[ ... ]

> @@ -584,8 +654,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t siz=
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
Can ipa_smem_init() fail probe with WARN_ON_ONCE and -EINVAL when the
device is attached to an IOMMU_DOMAIN_IDENTITY domain?

While ipa_mem_init() gates the v2.x system window on
(domain->type & __IOMMU_DOMAIN_PAGING), ipa_smem_init() only checks
!domain and falls through to iommu_map(), which triggers WARN_ON_ONCE and
returns -EINVAL on non-paging domains in iommu_map_nosync().

ipa_smem_exit() and ipa_imem_exit() likewise call iommu_unmap() without
checking __IOMMU_DOMAIN_PAGING, hitting WARN_ON_ONCE in __iommu_unmap().
ipa_imem_init() also omits the __IOMMU_DOMAIN_PAGING check and the v2.x
!domain physical-address fallback if an IMEM/sram region is configured.

[ ... ]

> +/* Release the IPA v2.x system window mapping, if present */
> +static void ipa_mem_window_exit(struct ipa *ipa)
> +{
> +	struct device *dev =3D ipa->dev;
> +	struct iommu_domain *domain;
> +	size_t npages =3D SZ_1M >> PAGE_SHIFT;
> +	size_t n;
> +
> +	if (!ipa->system_window_pages)
> +		return;
> +
> +	domain =3D iommu_get_domain_for_dev(dev);
> +	if (domain) {
> +		for (n =3D 0; n < npages; n++)
> +			iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW +
> +				    (n << PAGE_SHIFT), PAGE_SIZE);
> +	}

[Severity: Low]
Can this loop be replaced with a single
iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW, SZ_1M)?

Each iommu_unmap() call performs a full iommu_iotlb_sync(), so unmapping
256 pages individually issues 256 hardware TLB syncs and 512 SMMU
runtime-PM transitions on arm-smmu and qcom_iommu, whereas iommu_unmap()
can aggregate contiguous mappings in one call.  The partial-unwind loop in
ipa_mem_init() has the same per-page iommu_unmap() pattern and can unmap
(n << PAGE_SHIFT) in one call before freeing the pages.

[ ... ]

> +		int prot =3D IOMMU_READ | IOMMU_WRITE;
> +
> +		/*
> +		 * Map cacheably when the device is DMA-coherent, as the
> +		 * DMA and IOMMU layers do; a non-coherent path would
> +		 * need cache maintenance impossible at a fixed IOVA.
> +		 */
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

[Severity: High]
Can this expose stale RAM contents and corrupt DMA on non-coherent IPA
v2.x devices?

When of_dma_is_coherent() is false, prot omits IOMMU_CACHE so
arm_lpae_prot_to_pte() creates Normal Non-Cacheable mappings that bypass
CPU caches, yet execution proceeds to map pages zeroed through the CPU
write-back cache via __GFP_ZERO without cleaning or invalidating the CPU
cache (for example via arch_dma_prep_coherent(), as
__iommu_dma_alloc_noncontiguous() does).  The IPA hardware can then read
stale pre-allocation DRAM contents while walking IPA_V2_SYSTEM_WINDOW, and
later eviction of dirty CPU zero lines can overwrite hardware writes.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
> index b25babade787e..f032e0a1557df 100644
> --- a/drivers/net/ipa/ipa_mem.h
> +++ b/drivers/net/ipa/ipa_mem.h
> @@ -45,6 +45,12 @@ struct ipa_mem_data;
>  /* The maximum allowed size for any memory region */
>  #define IPA_MEM_MAX	(2 * PAGE_SIZE)
> =20
> +/* Size of the IPA v2.x system (DRAM) header table */
> +#define IPA_SYSTEM_HDR_SIZE	2048
> +
> +/* Base of the firmware-reserved IPA v2.x system table window in DRAM */
> +#define IPA_V2_SYSTEM_WINDOW	0xfd900000

[Severity: Medium]
Can mapping this hardcoded 0xfd900000 window directly with iommu_map() in
ipa_mem_init() collide with DMA-API allocations or pre-mapped reserved
regions?

Without reserving the range in the domain's IOVA allocator, top-down
32-bit DMA allocations from alloc_iova_fast() (starting at 0xffffffff,
38 MiB above 0xfda00000) can overlap the window, causing
arm_lpae_init_pte() to hit WARN_ON and -EEXIST on 4 KiB PTEs or tear down
the L3 table on a 2 MiB block mapping.  Relying on DT iommu-addresses
does not prevent this on qcom_iommu platforms such as msm8953
(qcom_iommu_ops has no .get_resv_regions) or when another device in a
shared IOMMU group initializes the domain first so
iommu_dma_init_domain() skips iova_reserve_iommu_regions().

Conversely, if a DT reserved-memory node provides both reg and matching
iommu-addresses for 0xfd900000, it is pre-mapped as IOMMU_RESV_DIRECT
before probe and ipa_mem_init()'s unconditional iommu_map() fails with
WARN_ON and -EEXIST.  Hardcoding 0xfd900000 and SZ_1M globally also
prevents supporting other IPA v2.x SoCs with different firmware memory
maps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D10
