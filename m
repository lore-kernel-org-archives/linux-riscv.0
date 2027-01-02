Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEEE606A31F
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 13:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkNs3nHq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+f8bm7S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gTyMTtFy/MTdm8OcUJkF6NWnaZ4kffQDaG2xxkXlFPI=; b=nkNs3nHqEkLncsrZ7rn1Csc1xw
	LZRLN5Ui2cMjLu59bGHa9MAIXfZvSCpVDlIzqVUCiVU9RqQmUbgPvlq4G1z5cjqGC/BUg9pmkA4iy
	rAzyo0OsSD0Lt/faa4Lgdq840zWtC5F3J32BKxEfGYZVKUascYG6SEyUDZbFMPX4VdMj60Xyjfmzs
	gnu4UabcO8VfBKZzfzICq0SOHQqubN+iuEFe3Vc8M6Vjh30YjCFgTmfUZczN+JiYCzehzvZyn1d4Y
	HoC/idr1IocCRKGGe7Tj834lNSlv8+Yj5aIMSS5lHozoBjxwlFuf5ZmwXSw0lE7smO9Cqz4PCpq0Q
	wJyMF53A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzHC-00000002Z4m-2rVz;
	Sat, 02 Jan 2027 13:36:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzHB-00000002Z4f-1d0O
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 13:36:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 7B1FC41502;
	Sat,  2 Jan 2027 13:36:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D725C1F000C4;
	Sat,  2 Jan 2027 13:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896963;
	bh=HO/9xcFsHnvcmZYbvWwLOv3aALSJngOj4V+JJ0FJPbQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N+f8bm7SUsodtmHo0uayMyPxsyjc2b80VqgsnU3KXtubM3cM6Hc1pXCBDSv3Q/CRq
	 HcpGqMgysh+PUapaZ6AP2E5Jp3/Kxt/cZPqBslu5K5KRlIQL3FkXvhYMkfseQvDuBP
	 6mPPDH5d8NmI7s1ZXAtfs1deD2xZVnnUD9bPy9kY7RU3FjWRr+BXFR/PyhbZ026mQk
	 HCN4z7lAqO8BpK6buOtquMcy/HQGeTL16yetrlBGVvRJ5hRDG4uQna13lT+p557KbJ
	 rr+3X6Yzrytu9Zg/k7FmQREd9q9R0wayN5D9eeUh2Tk3emkjAl/wk9abjX4dyMOYKy
	 ppghMd27i6qNA==
Date: Sat, 2 Jan 2027 15:35:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH RFC v6 09/10] x86/efi: Reserve the pages allocated by
 efi_vtpm_proxy_load()
Message-ID: <azj9P0NFrsCxLYf5@kernel.org>
References: <20270102125027.2306243-1-jarkko@kernel.org>
 <20270102125027.2306243-10-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270102125027.2306243-10-jarkko@kernel.org>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 02, 2027 at 02:50:26PM +0200, Jarkko Sakkinen wrote:
> The kernel can reuse EFI_LOADER_DATA pages before vtpm_module_init()
> runs. These pages hold the TPM 2.0 emulator, a statically linked 64-bit
> ELF executable.
> 
> Reserve the pages containing struct linux_efi_vtpm_proxy and its data in
> two steps:
> 
> 1. validate_vtpm_proxy() checks the table in efi_init(), as efi_init()
>    unmaps the EFI memory map when runtime services are disabled.
> 2. efi_vtpm_proxy_reserve() calls memblock_reserve_kern() right after
>    e820__memblock_setup(). By then the E820 table has been trimmed, e.g.
>    by mtrr_trim_uncached_memory(), and .brk has been reserved, so pages
>    outside the direct map and overlaps with .brk are refused.
> 
> Refuse a table below 1 MiB. reserve_real_mode() reserves that range
> permanently, but the driver would release the pages to the page allocator.
> 
> Refuse the table when SME is active. The EFI stub writes it before memory
> encryption is enabled, so the kernel would read garbage through its
> encrypted mappings.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I won't send update for this but this addresses the single remaining
Sashiko issue:

diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
index 099064cfa348..3ba3ba958d32 100644
--- a/arch/x86/kernel/setup.c
+++ b/arch/x86/kernel/setup.c
@@ -1079,7 +1079,6 @@ void __init setup_arch(char **cmdline_p)
        cleanup_highmap();

        e820__memblock_setup();
-       efi_vtpm_proxy_reserve();

        /*
         * Needs to run after memblock setup because it needs the physical
@@ -1088,6 +1087,7 @@ void __init setup_arch(char **cmdline_p)
        mem_encrypt_setup_arch();
        cc_random_init();

+       efi_vtpm_proxy_reserve();
        efi_find_mirror();
        efi_esrt_init();
        efi_mokvar_table_init();

Also I change the wording just a bit commit message, and abstract out 
TPM 2.0 emulator, as it is a specific payload.

Br, Jarkko

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
