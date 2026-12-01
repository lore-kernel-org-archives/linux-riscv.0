Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FA3606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yo9bBxTi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=MxPVyZ6Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JJ25XNNfQcm4H84tJoAvo/JvkuyqPvpmIM5Gy/l+Xm8=; b=yo9bBxTiwDLivFbK+yFxGeH5xS
	dSEpjkHHyfgA0Rct0Xgbhvqr3rLRcnFTriORL3/KemBKcWelt2znaI5z+pNmyck2q6C+io5XixaLZ
	aa+LGMW6bdC8d8G5rHeMWbDW841Icl9dVZE5HHGMYQbj65sCQXAbPcmM9vhZzOXnWQT9IDNfgf7if
	XDTv3eG94vV7KBN/8gtAIblLKvpp9UifR0OZMpm6jJKS5IU7iMs1ZU+fZNpT6nRfkLtcrdHjfGNbd
	y6b14F900AQQLuJJKI8/j0O/hDcJGT/djSOwwag4UG3iIIoDolcmBwQKV/7h/meXY4xQ2gYei76Dp
	+HLxSTrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM34-00000007asi-0b7S;
	Tue, 01 Dec 2026 11:29:26 +0000
Received: from todd.t-8ch.de ([159.69.126.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM2G-00000007aSj-1U8G
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 11:28:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796124507;
	bh=ZrNlMSLpWkzivb6KS2HylQCSsGRr4/FbVlqqllpZDAM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MxPVyZ6QD5gMb93RtLY7Cg4aPBHoDGcLFaMU3LBp0kfPqB4e5YPAZnv4V+wIbYk3w
	 r0VatawW7B2MFoJmcm9w5tN9KEuexOwSoOqys8a+62EfMPw0eO/9hHjbn4SK75DAeX
	 u6T9T+x3kZ1lAuGczczOXwZUTm06yzAhHR6PnfOA=
Date: Tue, 1 Dec 2026 12:28:27 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, x86@kernel.org, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-arch@vger.kernel.org, linux-riscv@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 1/5] vdso: Provide a sanitized subset of UAPI types
Message-ID: <19a9e94d-0ff4-4461-b3e9-e5b40ef03ceb@message-id.t-8ch.de>
References: <20261201102410.44071-1-fangxy@xiaopeng.com>
 <20261201102410.44071-2-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201102410.44071-2-fangxy@xiaopeng.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032836_862359_D79FA98F 
X-CRM114-Status: GOOD (  29.10  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 18:24:06+0800, Fang Xieyan wrote:
(...)

> ---
> The new header has no users yet, so this patch alone cannot affect any
> build; the x86_64 and arm64 builds in this series verify the consumers.
> A clang -fsyntax-only sparc64 probe that mirrors the include sequence of
> arch/sparc/vdso/vclock_gettime.c (<linux/compiler.h>, <linux/types.h>,
> <vdso/types.h>) compiles cleanly; hardcoding __kernel_suseconds_t as
> long instead fails there with the expected 'long' vs 'int' typedef
> conflict, which is why the type is not mirrored.
> The __kernel_long_t guard is inert in the current tree: no vDSO build
> installs an override (the x86 x32 vDSO objects are objcopy'd from the
> -m64 ones, and no vDSO .cmd file in the x86 or i386 object trees uses
> -mx32, while under __KERNEL__ the x86 uapi posix_types layer is not
> visible), so it only preserves the UAPI convention for a future
> override.
> checkpatch --strict reports 0 errors (the new-typedef and _Bool
> CamelCase warnings are inherent false positives for a types header).
> 
>  include/vdso/types.h | 109 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 109 insertions(+)
>  create mode 100644 include/vdso/types.h
> 
> diff --git a/include/vdso/types.h b/include/vdso/types.h
> new file mode 100644
> index 000000000000..9afaaf22688e
> --- /dev/null
> +++ b/include/vdso/types.h
> @@ -0,0 +1,109 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _VDSO_TYPES_H
> +#define _VDSO_TYPES_H
> +
> +#ifndef __ASSEMBLER__
> +
> +/*
> + * Sanitized subset of the UAPI types for vDSO code.
> + *
> + * The definitions below mirror the UAPI integer and time types
> + * (asm-generic/int-ll64.h, asm-generic/posix_types.h and the clock IDs
> + * from linux/time.h) plus the plain u8..u64 aliases and bool from the
> + * kernel-internal type headers, but they are provided here without
> + * including any of those headers: when building the kernel, those
> + * headers resolve to the kernel-internal include/linux and
> + * include/asm-generic variants, which vDSO code must not depend on.

I am really not a fan of all the duplication.
It would be much nicer if we can avoid pulling in the non-UAPI headers
when building the vDSO. (And have a compile-time check enforcing this)
Also this current version still defers some important questions to the
future without any hints on how they would be resolved.

Maybe you could start by chipping away on the header dependency chains
pulling in kernel headers from the vDSO builds. These will need to go
away in any case. And when they are gone the problem will have become
simpler and easier to discuss.

The same goes for the usage of UAPI types over kernel types:
size_t -> __kernel_size_t, clockid_t -> __kernel_clockid_t, etc.

> + *
> + * The time structs (struct __kernel_timespec, struct __kernel_old_timeval
> + * and struct timezone) are not mirrored here: the vDSO build still pulls
> + * in the UAPI time headers through other kernel headers, so defining them
> + * here would conflict. They continue to come from the UAPI headers until
> + * those remaining dependencies are isolated.
> + *
> + * Keep this header self-contained and in sync with the UAPI ABI.
> + */

(...)

> +typedef int __kernel_clockid_t;
> +typedef __kernel_clockid_t clockid_t;

While we are at it, the vDSO should just use __kernel_clockid_t instead
of clockid_t.

> +
> +typedef long long __kernel_time64_t;
> +
> +/*
> + * Mirror the generic UAPI definitions, which derive from
> + * __kernel_long_t. That type is architecture overridable in the UAPI,
> + * where a macro sentinel guards it so that an architecture can define
> + * the type ahead of the generic one, as x86 does for x32. The same
> + * guard is kept here, although no vDSO build overrides the type today.

So this type is broken on x32 now? I am aware that we don't really build the
x32 anyways and x32 is on its way out. But this is a very brittle pattern.

> + * __kernel_old_time_t simply follows __kernel_long_t; the UAPI has no
> + * separate override for it. __kernel_suseconds_t is deliberately not
> + * mirrored: no vDSO code refers to the type name, it only appears
> + * inside struct __kernel_old_timeval, which still comes from the UAPI
> + * headers (sparc64 overrides it with 'int').

What is the longterm plan here?


(...)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
