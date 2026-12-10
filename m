Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6311606A325
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 20:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EvFvAoR4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1KNumPy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AFgv4l92igjilTA39SWTBP6BjI54MJVOT9nje7Irz38=; b=EvFvAoR4pSrLe3v2P8I7qVAZ13
	IXDYxk5rLvbe7N7syhSkLSrU+h5zkjH3px69tF1nyYaGYoRJbATA1lE4TUX2T4DbvNUrXcb0+9Rwu
	2szQWCzbhX2/bniyFNVr/FvR/GfjESk9nggPDVNqxwccOMWOg1zrdmzZxNmJhLPJkB0Duw/JtOYi1
	H9QTAEmoUigQEgwodTqvkSueufQO5Oz3xN+o4g+fV1eR+8IWC5G/lFUWQSMA74feTxr4LiofYF5uz
	RSHeXUZ1CmIcnz1XW1rnTD7Po3IEPcrpmzxASvpBFBCr/QfHDa7MLcfE6eUirQXj6TE8sW3U15SK2
	UIpv7U8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkxA-0000000GZAh-19JU;
	Thu, 10 Dec 2026 20:41:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkx7-0000000GZ9S-0q8V;
	Thu, 10 Dec 2026 20:41:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CE7760CDF;
	Thu, 10 Dec 2026 20:41:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB0F1F0092B;
	Thu, 10 Dec 2026 20:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935280;
	bh=hVY4iyqNrPhdW+V/kGJDBbHMzlbkZ0xKk8yw8qXsi5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d1KNumPyGJIHGGTE0XxhjuWubhDuR8dCI4I8QIXISl3ujCbLscTLFVNZYBkbwIEBn
	 z+53uOJ0naQXXFKyO3NxmPtg87yJ7MDE8TLdanVhVOLSl8O9JJ8LZp9hmqpccXHUbc
	 N3cHNsDExtC35Zm5+gkF5XvCsJaioXdTeZTNeKmIueRHXv+VZxUvXKceD5VBp06wRM
	 oARP3GpAePMdT1avgbVEoJIeeVomVPMlDcHlROibsGdIDWuWyKYbJvW8+VwQQqrQiR
	 uS8VC8KaiSWG4Y0lnAw0yLNysGsNL31h4/lGaJVT8ecMm/w/A8hbgpdCye7iUAwGRf
	 iB0SxlMn5cr/A==
Date: Thu, 10 Dec 2026 14:41:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: linux-kernel@vger.kernel.org, chenhuacai@kernel.org, pjw@kernel.org,
	saravanak@kernel.org, will@kernel.org, devicetree@vger.kernel.org,
	dave.hansen@linux.intel.com, bp@alien8.de, pratyush@kernel.org,
	ruirui.yang@linux.dev, alex@ghiti.fr, kexec@lists.infradead.org,
	baoquan.he@linux.dev, x86@kernel.org, aou@eecs.berkeley.edu,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org, hpa@zytor.com,
	tglx@kernel.org, loongarch@lists.linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, iommu@lists.linux.dev, rppt@kernel.org,
	mark.rutland@arm.com, palmer@dabbelt.com, pasha.tatashin@soleen.com,
	m.szyprowski@samsung.com, mingo@redhat.com, catalin.marinas@arm.com,
	kernel@xen0n.name, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
Message-ID: <179693527817.1877894.12938326880078839236.robh@kernel.org>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 10:49:31 +0800, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.
> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
