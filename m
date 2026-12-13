Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5A0606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 14:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LaAYhEzx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpUVk93d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=thdyYLsENsHtHx5UrglLL+gzJbxRPUwvHEADA0+VOvc=; b=LaAYhEzxyVzWm6GjClauI00dEO
	cIAiiRa2Kg7d1PEOTylW1Py1CvngyATS8VR3mh4JcN1o6J7v1YLnyYxyaWQjRJUSS4Aq6HtRJAfI0
	6yHdtncSLxGk8ORwx/1lW7WMV4AA55BZgJ9bBTl1gYD/UMDbM55/0LhQEXhQueX6xlxA2Co0TT8xq
	Q7MqqW0piephPZWrXxqbWQSm9fqeTq0zatvU+uJfxdaB74y/Gbsc0BRaiiXN6rZrI6KX0dOml3wFy
	TiZCbmjbjRWHZ96/VU5tV60EWCDjTTvsQCi+Rkfkhp7/6ldhV+7LZk60VK0KSTPGkjMjoddMQi1/X
	ow0CUaUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckWf-00000005739-1qbu;
	Sun, 13 Dec 2026 14:26:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckWc-0000000571R-3zUq;
	Sun, 13 Dec 2026 14:26:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1EE07618BA;
	Sun, 13 Dec 2026 14:26:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F73B1F0156D;
	Sun, 13 Dec 2026 14:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171965;
	bh=UZL4Oih+lIQhbvFQe0A3leasKYm4LYExWehpUzWz8Os=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DpUVk93dZ/7VCqteBQSmB+dHs71nVgYcCOmtqdXPiKglG1+c0GaUIlL0cej/PM+hU
	 nqxD3oNtkqF4JXASqoK9aLGIEjw7jbSIxFxYUOYLBKU/Fbrsz74AJiSEbNNZBw/MGL
	 tdEPsQTCaW1xVSX3vL0WOsTJNMiGoFOvtlBJQrF3LnmgwrrT2a0gSeoaeHdLNppb6K
	 /IOkCuEEA3JRrA6uwIQ53gfVZyJwE4pw54DAEaJtx7S/x8qGgidpQP8cCMxy1YCXWi
	 AlC0B1TCHkqRGaGUYYczKGl6BQo4Q/RxcaZHDgSEOI5/s1wkCJqtBPG+BZJ/nXC2oq
	 xza/3QEjsq1tw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v9 11/11] LoongArch: kexec_file: Fix CMA segment
 placement retries
From: Mike Rapoport <rppt@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
 chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
 ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org, 
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
 robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, 
 pratyush@kernel.org, ben@cressey.dev, leitao@debian.org, 
 mpilaniy@redhat.com, yeoreum.yun@arm.com, coiby.xu@gmail.com, 
 Yeking@Red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
 sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, 
 qirui.001@bytedance.com, hui.wang@canonical.com, sohammetha01@gmail.com, 
 guoren@kernel.org, gaohan@iscas.ac.cn, ionut.nechita@windriver.com, 
 vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, arnd@arndb.de, 
 tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
 mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
 thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, 
 mclapinski@google.com, graf@amazon.com, tangyouling@kylinos.cn, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261127100925.3019877-12-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-12-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.6781832429749562516.b4-review@b4>
X-Mailer: b4 0.16.1-dev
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

> The file-based kexec system call places segments with kexec_add_buffer(),
> which takes them from CMA when kexec_alloc_contig() succeeds, to avoid
> copying the payload at kexec time.
> 
> When load_other_segments() cannot place the initrd, the segments of the
> attempt are dropped but their CMA pages are leaked.  Release them with
> kexec_rollback_segments() in the retry loop and in the error path of
> load_other_segments().
> 
> The loop makes progress by advancing buf_min past a segment placed by the
> walk.  kexec_alloc_contig() ignores buf_min, so once the pages of a CMA
> segment are released, the next attempt can get the same region again and
> the retry makes no progress.  Disable CMA for the retry.
> 
> A CMA segment can be anywhere in RAM, so moving buf_min to its end can
> raise the walk's lower bound close to the top of memory and leave the
> retry with too little space for the initrd, failing with -EADDRNOTAVAIL.
> Only advance buf_min for segments found by the walk.
> 
> Tested with a non-crash kexec_file_load() on QEMU virt, 2 GiB RAM and
> cma=64M@0xe8000000, which leaves only 64 MiB above the CMA area.
> 
> Before the fix:
> 	The retry leaks the CMA pages and kexec_file_load() returns
> 	-EADDRNOTAVAIL even though RAM below CMA is free.
> 
> After the fix:
> 	The kernel and initrd are placed below CMA and the second
> 	kernel boots.
> 
> Fixes: 55d990f0084c ("LoongArch: Add EFI binary support for kexec_file")
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Cc: Sourabh Jain <sourabhjain@linux.ibm.com>
> Cc: Kees Cook <kees@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Link: https://sashiko.dev/#/patchset/20260729031235.2840255-1-ruanjinjie%40huawei.com
> ---
>  arch/loongarch/kernel/kexec_efi.c          | 12 ++++++++----
>  arch/loongarch/kernel/machine_kexec_file.c |  2 +-
>  2 files changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/arch/loongarch/kernel/kexec_efi.c b/arch/loongarch/kernel/kexec_efi.c
> index 4824c47907ac1..1fbd0ee1deb61 100644
> --- a/arch/loongarch/kernel/kexec_efi.c
> +++ b/arch/loongarch/kernel/kexec_efi.c
> @@ -82,11 +82,15 @@ static void *efi_kexec_load(struct kimage *image,
>  			break;
>  
>  		/*
> -		 * We couldn't find space for the other segments; erase the
> -		 * kernel segment and try the next available hole.
> +		 * kexec_alloc_contig() ignores buf_min and always returns
> +		 * CMA memory, so disable it and keep buf_min.
>  		 */
> -		image->nr_segments -= 1;
> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +		if (image->segment_cma[kernel_segment_number])
> +			image->no_cma = true;

Same as arm64: please fix the comment wording and note that no_cma
stays set for the rest of the load.

-- 
Sincerely yours,
Mike.


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
