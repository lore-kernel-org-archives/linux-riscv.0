Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89B5606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 14:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qoyIP1zr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sgnR6RgX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4BqCtslO67oY4THvEMe6yavxt7i9LuRIUdXEliVaTaM=; b=qoyIP1zrbR+xV9rbmcBLjEUxmg
	iU4wi9HzDJQINP4MI/+dCxjjSmImEH5e8VIfkWfpX4MxAALklVAjlCIQOWTI90iQpgLlyaOmTxOrc
	RqLr3k6GliwHvRBiEjSAjGDc3DRLpTgnEqxQWJxTWRpte4LwVMhWz0Taupf3WWovZEmfdKBFz+FN4
	PZDH7Hw2pseSVEWHOUp/HSqqtB6eH4nVtXPlLI0BBR++Jv1tiLTjeUMjSEHl2ENNd3lt+1EPW2EXN
	vCIhn5pqId7wgyyy4NSSkboq0k9V6Fqe65+hEYFESfI7x6CW7qdUZx+dkoXlv2azPZ+JBC4F6r5o3
	m9al2xAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZU3V-00000000Y8U-0YjJ;
	Fri, 04 Dec 2026 14:14:33 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZU3S-00000000Y7y-2UA2
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 14:14:31 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D1A7514BF;
	Fri,  4 Dec 2026 06:14:26 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4D7343F86F;
	Fri,  4 Dec 2026 06:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796393669; bh=mZjz6aX9klOl7GQKXXKtz4Zca9HU0flC4I88LVca22I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=sgnR6RgXbZvLbydFvSXTCvDkhuCHybvTDYosGHrvyfXni+XYXkcy+1QkA/Zj+O+8C
	 TC9R0TVz4Vxa8X4ll4ZE5bzYwyQFWpxgifAzzq/5vpls4KoZeIFsQLBSP2p2zyDCJV
	 35Sy/W/SWZWrjOLF6eTiC3Y0fhVjkiCbpry1KOzc=
Message-ID: <eaed897d-6f3d-4267-ab42-7c6c9a751939@arm.com>
Date: Fri, 4 Dec 2026 14:14:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/6] iommu/riscv: Enable MSI remapping and IOMMU_DMA
To: Andrew Jones <andrew.jones@linux.dev>, linux-riscv@lists.infradead.org,
 iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca,
 jgg@nvidia.com, joro@8bytes.org, will@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org,
 kevin.tian@intel.com, fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
References: <20261204133106.664239-1-andrew.jones@linux.dev>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261204133106.664239-1-andrew.jones@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_061430_772790_625E3185 
X-CRM114-Status: GOOD (  19.30  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 1:31 pm, Andrew Jones wrote:
> This series adds MSI remapping for IMSIC so a device's MSI target gets
> translated the same way its DMA does, allowing RISC-V to enable IOMMU_DMA
> and paging domains by default.
> 
> The IMSIC MSI target address changes with interrupt affinity, so every
> possible target must be mapped before an affinity change can select it
> in atomic context. The IMSIC driver prepares an ordered list of targets
> with iommu_dma_prepare_msi_list() when allocating an IRQ. DMA-IOMMU maps
> the list into one contiguous IOVA range and caches the base in the domain.
> The MSI descriptor carries the base IOVA and mapping granule, allowing
> IMSIC to compose the target address without allocating memory or looking
> up IOMMU state during affinity changes.
> 
> Ordered-list mappings have their own cache, separate from the existing
> single-page MSI cache. IOVA allocation, mapping and rollback are shared
> between the two paths.
> 
> VFIO and iommufd support from v6[1] is deferred. This series does not
> enable VFIO_IOMMU_TYPE1 or introduce an IOMMU_RESV_SW_MSI reservation.
> I'll look into Nicolin's MSI-window configuration patches[2] in a
> follow-on series and see if I can avoid introducing IOMMU_RESV_SW_MSI
> entirely. Without that reservation, the legacy Type1 backend cannot
> provide the MSI mappings it needs, so I'll try to support existing Type1
> userspace through iommufd's compatibility interface. That path will need
> automatic MSI IOVA allocation, since existing Type1 userspace won't issue
> Nicolin's new ioctls.
> 
> LLM-based coding assistants were used during development for code
> exploration, patch review, test execution, and drafting and editing
> commit messages and this cover letter. I reviewed and finalized all
> resulting code and text. Per-patch Assisted-by tags are omitted in
> light of ongoing discussions about simplifying coding-assistant
> attribution.

Acked-by Robin Murphy <robin.murphy@arm.com>

(FWIW the irqchip patches also look sensible as far as my experience 
there goes...)

> 
> Thanks,
> drew
> 
> [1] https://lore.kernel.org/all/20260925151659.419512-1-andrew.jones@oss.qualcomm.com/
> [2] https://lore.kernel.org/linux-iommu/cover.1760487869.git.nicolinc@nvidia.com/
> 
> v8:
> - Rebased on linux-iommu/next at 052bac986393
> - Added a patch (3/6) to introduce msi_msg_set_addr_iova_offset() in
>    order to avoid duplicating msi_msg_set_addr() [Jason]
> - Addressed Jason's other v7 comments (kzalloc_objs(), 32-bit explanation)
> - Added Jason's r-b's
> 
> 
> Andrew Jones (5):
>    iommu/dma: Prepare MSI physical address lists
>    iommu/dma: Introduce iommu_dma_prepare_msi_list()
>    genirq/msi: Add msi_msg_set_addr_iova_offset()
>    irqchip/riscv-imsic: Add MSI address list
>    irqchip/riscv-imsic: Support IOMMU MSI address lists
> 
> Tomasz Jeznach (1):
>    iommu/dma: Enable IOMMU_DMA for 64-bit RISC-V
> 
>   drivers/iommu/Kconfig                      |  2 +-
>   drivers/iommu/dma-iommu.c                  | 77 ++++++++++++++++++++--
>   drivers/iommu/dma-iommu.h                  | 10 +++
>   drivers/iommu/iommu.c                      | 43 ++++++++++++
>   drivers/irqchip/Kconfig                    |  1 +
>   drivers/irqchip/irq-riscv-imsic-platform.c | 21 ++++--
>   drivers/irqchip/irq-riscv-imsic-state.c    | 32 +++++++++
>   drivers/irqchip/irq-riscv-imsic-state.h    |  3 +
>   include/linux/iommu.h                      |  9 +++
>   include/linux/msi.h                        | 25 ++++---
>   10 files changed, 202 insertions(+), 21 deletions(-)
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
