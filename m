Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD29606A335
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 09:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D8hfEY9w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8Tx3bXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ix41AGeuy1pzVeGUiHiAt+28m9G9nV9i+7lkRn8jA2A=; b=D8hfEY9wikh8ipxxUACJzoj+Ny
	snPgGJPJwPADJx5Wdza+9dk64HEuwALFmA/0lK41bdbNnrUpq3YWoUZp4LaQV2XMINXs1H+cDKr6m
	Wbts/uK3oSvUNhi+PFhkWM3rHussST/288NKiWsPSFwtyPp/B0J2cZkD3g8QCUErMrZgvHYNFvqO2
	rC3yTyzCQ+TgDmCN/P3DxSXHvY0u2LFbK4LlvyTwDqOKWsBOmmiL2isuassOjILlnNHT5MKb8xc+a
	EC6kbziG3Ms0YD6WiM5B88ttI0D3RKvyDMZ2+mRMbs1pWbJD7vstsQ4URABd+5AUd2ryTG2aR0seu
	dMEVGKuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Rq-0000000E3jT-1AS5;
	Thu, 03 Dec 2026 09:49:54 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RX-0000000E3bw-2Wpd
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 09:49:47 +0000
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f14313e64eso20709745ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 01:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291374; x=1796896174; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=B8Tx3bXkRHAqOMkkJ32fdZVnxouN2YgtkchRkH167+NpDPwYUFxdzthwivUGzLCAVk
         UU6/UAU0hAv0Nl5HPKk8yzP78bBjmfX5SuELARpXSpZKtycln7KvmzlJd72fPOqlbryf
         jOJ+y2PCaDzShjsFGSnYE1brpxloaYb29TcQ0N+JF+wdeOtNgcQV0h73rcgvZh2Vh7OE
         Fnp4FBHa1YwkFtL699Zi04+8KofvlP0RG7OE/UMeUpS04B+sZ3ii98vPq37fIda6OBMG
         ko7N1SeRs2JoFQoycf4vcln5LQOQqrXocrBRcPnFN5asvmMr+01el2+G8i18j1tSFRC7
         DZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291374; x=1796896174;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=Gv+Ra3GLzfW3vDAI07/8hrkbRK7YizsIn9WEfPmr98tMALUMF2tPKA8OfboBwCAw4c
         j13Uso2ID8Sgi2Yo8jq1m7bjmz84HD/62NAtMNWxWvJW1yWmFt7o0YZxOcgBkvLFNCiB
         191+OLnU3JK/6wKHl74Hgmajc8njzcnFP7I+YEwoLfAGYFI/rQL5h0ForzurJ9sMfSj+
         Ryu4JxZTRQR2SWViBHQMevtMF0VM59Ltrh87+DmQagFxeZWrgZ67d6UL9r46iexjMFFK
         ItnrJVqupVPqN+ahLEqTWO6JRe9FfPwH/t4G0XY6RCFPieIr8Lmx85RD5h6JM/ZbHamj
         wf6Q==
X-Forwarded-Encrypted: i=1; AL+hErFIuYN5vT9Cap3q2fR4IYe95K4EWulnl8EPuvXFwVAbn6266V8jkZ46JOLPdg3FC9TaZYtDX1+5VBdoIw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/XLBu4ff/PAB7wfB9CgaA/D0QwB47BOQOyEKZmqfc3Pc/owwOu
	2CdpFsLJ6F5AJRmNe0yw8XgN+VBz+U+Ese0CJSrhoVnqK+m9OetvOOKt
X-Gm-Gg: AZFdTZcxJUeDd6VdXIMgCt/RyXwfriPkPk+STLQ/355+M78I3LJsqO/GzBSuoDm3XDf
	41jvjY/fhQk0cunQYiaY1JyXc1WxviaqhIjGfzTtx0I562RLRP/1AyapnLIdlncfb0bzu7rVghp
	BLa/jNDPW8BL3okx0yvXnGlck2GQ+SeiSw5+ZVdPT48uTwiReRyt522TVq5nQ6eak2lWuyZl8ee
	whidZrMipZ1IWbRUxKGejqP81RokQlkkkYIvcfXn7ZIuRNIvP2/XTEWArcnsCs0OyV31a3sO9Zu
	KBsVx+OVYrfKz/PT22tTIVz4HUm/TlfQh6L7qo4u65gEZCOCG2wXh+BJgKIJVjAwsfF72zvaNUO
	mufZXigpHNp5QAYkQKHdiM+2MtH9oXmuJadidy5kRSZ3YydEsndt6hJWXs5VycBG41iOOENIgKg
	RZugCzNhI5fsnsq5dYPzqs3+RYE7S76pXBHPttgb4vI9qNWg5OaoP/rhY9zL/MjNGYlSK6SgKDR
	hsvdukggiIteeALg+oMgg7IQ4dPwps7Tmq6XlM2i2+HpCccruDTyu7V92QkjeI/1UVj6+RXEcJM
	vZxM6TRCahclYYca8qHsApBesFRYabS48YSoEEcV6z1T4Fo3
X-Received: by 2002:a17:903:987:b0:2f1:7311:e4bc with SMTP id d9443c01a7336-2f17311e633mr58757725ad.18.1796291374219;
        Thu, 03 Dec 2026 01:49:34 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15f6c27cfsm47337065ad.35.2026.12.03.01.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:49:33 -0800 (PST)
Date: Thu, 3 Dec 2026 17:48:52 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, 
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ben@cressey.dev, leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
	sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com, 
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, 
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
	mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
	thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com, 
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014935_654412_C02594BC 
X-CRM114-Status: GOOD (  30.89  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..a6f07c33fc40 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  
>  	return fdt;
>  }
> +
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt)
> +{
> +	void *new_fdt;
> +	int ret;
> +
> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
> +					       image->initrd_buf_len,
> +					       cmdline, 0);
> +	if (!new_fdt) {
> +		pr_err("Preparing for new dtb failed\n");
> +		return -EINVAL;
> +	}
> +
> +	fdt_pack(new_fdt);
> +
> +	kbuf->buffer = new_fdt;
> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret) {
> +		kvfree(new_fdt);
> +		return ret;
> +	}
> +
> +	*fdt = new_fdt;
> +
> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
> index bac11e940e74..491046a90ffa 100644
> --- a/include/linux/kexec.h
> +++ b/include/linux/kexec.h
> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>  
>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges);
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
> +#endif
>  
>  #ifndef arch_kexec_apply_relocations_add
>  /*
> diff --git a/include/linux/of.h b/include/linux/of.h
> index 44d83133a65a..5934097e7a21 100644
> --- a/include/linux/of.h
> +++ b/include/linux/of.h
> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>  
>  struct kimage;
> +struct kexec_buf;
>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  				   unsigned long initrd_load_addr,
>  				   unsigned long initrd_len,
>  				   const char *cmdline, size_t extra_fdt_size);
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt);
>  #else /* CONFIG_OF */
>  
>  static inline void of_core_init(void)
> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
> index 1f128c6e6fa3..66f389346c2b 100644
> --- a/kernel/kexec_file.c
> +++ b/kernel/kexec_file.c
> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>  	image->elf_headers_sz = 0;
>  }
>  
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges)
> +{
> +	int ret;
> +
> +	/*
> +	 * The header does not depend on where the segments are placed, so
> +	 * the loaders' placement retries can reuse the same build.
> +	 */
> +	if (image->elf_headers)
> +		return 0;

The header is now built only at the first attempt and reused afterwards,
if new memory is hotplugged after that build, the reused header would miss
the newly added memory and the resulting vmcore would not cover it, is that
right?

Thanks,
Wandun
> +
> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
> +				    &image->elf_headers_sz, nr_ranges);
> +	if (ret)
> +		pr_err("Preparing elf core header failed\n");
> +
> +	return ret;
> +}
> +
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->elf_headers;
> +	kbuf->bufsz = image->elf_headers_sz;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	image->elf_load_addr = kbuf->mem;
> +
> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +#endif /* CONFIG_CRASH_DUMP */
> +
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->initrd_buf;
> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +
>  /*
>   * Free up memory used by kernel, initrd, and command line. This is temporary
>   * memory allocation which is not needed any more after these buffers have
> -- 
> 2.34.1
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
