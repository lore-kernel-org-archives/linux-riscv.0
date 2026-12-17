Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC21606A32F
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 19:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dd9q2H5L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T/+Ku5cD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=89GqhVzu139NFFJwQ7G1skej8mYav76NLXI+bSyCzDo=; b=dd9q2H5LqDNIk5VULQiyuG1VIe
	jzDdkOy9Imt8leR2RulrJ86jcfPvVX9DWDvDQq67pkjmG3xE0/+wNMTxMJmrlQ3HocdJOhy+Rdjw9
	BJYbxf3VOC6s2KneeZERkC3iq+XvS33Hf4tTM54JEy7XJSYxX15LPiL8zu8qwELJPccMCcDi3+qT0
	iuuAwtZUA9G5NBYBM66R7jmvMIgspz6mGCFBEkzGLy7X6y2NZniUPV1XGWkAf5F4Bt6xjDqVSwuCq
	9Z3u6TEV9S6kuwH9r97HqOp8VHxPNMXzB6pf5c/Ackjrdma8VdC9nsKLG76cXdkuK7JK/mglGzPy/
	3SH2jy+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHJG-00000000HEL-46xV;
	Thu, 17 Dec 2026 19:38:39 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHJD-00000000HDm-47nT
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 19:38:37 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f146d5607aso19185ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 11:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536315; x=1798141115; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=T/+Ku5cDYfFViSm+1fI/kl43cmEjLzW5vPH8V7qUog8VpMyfir7s/XNJS7+2WJ3QfE
         d5Cw5obVNj5WG5p4qwxDJ4J6VlQ50+jhOiFjhwi8iHHhwgK8EDj6WyINTFcllX+NxM3+
         5BuwakPcVbQ97y+ZZT+CaKIi1gsukmyWKwk0DqxHOaeGmiznM+6+6v5UXLQ2KgaSYuVC
         KcwLzepf1h06dUgKkajBLQ4B0C3U6Pn/sigYB4Oxvjsj77+HivKKIShY+9Bvq/POYaMQ
         mCoZJXuT/tf+L7u0EsYKhbuNYcXWoacxfAWAheBcbbkex1LgO2R/vGhwMFdEsjBckhog
         dRGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536315; x=1798141115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=itae8+GVB/m5aDY+/jtc8j0AwHGIu1s0/pOesyPrXUtIvCs9IRQ/BnxpZ9xVDoaH2t
         K/SLstJhuFK+w78QmyIvyr9lHZzwKa6hAgN59cWHLKgSvrFEOdHnAbVRk50pf7tcoSl3
         D8yOGGqlaiCrnyl9Ke+uDwO5JwW93PUcjClHgF0aH3I3rwOcTQtKksfuvP5p2tEpmZ+X
         eOhOkzKKtAHGWqj1BuyX8nGQLMCxoKB4HaUDriZLgyTIz4vbP+RtprBVc0u/L9ya4e1A
         ESX5dDv+M4ljqaqZylE+zS6MCcr/HeK/47DZgSN4FD51RjGiE69NtELuYi3gAQn39ge+
         HeUg==
X-Forwarded-Encrypted: i=1; AL+hErEa7OXV6dqbuJrdeLfBpTWCMTiwkXEY+GdcehCcp387IOPo5g0qyvH0M/bNEIux6DgTtGenk75J0BDbxQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHZRUu0NL4uTKoSmFPCVvMZ/9oza6x5C2m67QGTs4iueWh0UBzf
	wcqC5XBfgphxbsTrLzAYL3AJUJIMljG31/EnuCJvPUVHrCGPcYbJ2tdarD6FDL/DAQ==
X-Gm-Gg: AZFdTZejmzUsQwEbGbbkkct/WiqbHV5Fw3lRHYjCrHFhyTBJbgB1iCMTpdaA5lBgxCq
	QfHrhQBbc7rfO+LuL2VV1Gg2r4OO8/MFJDuhvdoMcPdTGcPHckx6/gu7nomyBlkKkS4P/Z9+KN0
	N4gRvFY0OF8MCNRDil9+hr+ktLxHIq0ztp8rGwGKPrgtK7cFW2ZKu+8hb/tdKBSiiy8L1qcNMce
	0kA4kChpLeN08WW+91UXSwLQTatKEZoivYWjWTiazPGEtum1DuoPRhcL6q6aGHO9s/D5KVpbPgM
	1cuE294UCiQMLOnJggYUX6K5X5SUWoillT5DSPcphEuy7j8+Am9cBIzfCc86YowdYMplSP5HJN0
	4HjF6CBV4cTY8ALlMoUKkFt/yMxY+6/odWVAHmassULLfgo0oJV2wnoUs4C6mg3IOeQi+LZXET/
	Zcc4E2MA5t4Je9j2M5Y84hfgQoY31a5U5v8kVSU8hsQFQ1QBC/WppIZhTCBZ+voxAhR/SaNHjs7
	IH70nClHu+tkFLc3qexk5KgmXV+NZK/3hHNy3pqprz2kiofsi1sW1ogPH+cXp7HMvihbICfs1vw
	XgjPrXZW00JJ95QorDx3ejz3RcITIMuKQEGdyl9okjfOziex8rXGe3z88AH8oiCaXRAsi521alT
	CD/TTF/ywKdx+
X-Received: by 2002:a17:903:2281:b0:2e6:d25:d874 with SMTP id d9443c01a7336-2f568b62de5mr280985ad.10.1797536314335;
        Thu, 17 Dec 2026 11:38:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm9173964b3a.22.2026.12.17.11.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:33 -0800 (PST)
Date: Thu, 17 Dec 2026 19:38:25 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
Message-ID: <ayQ6Mf7kDU0aYPCF@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_113836_028229_91FC85B6 
X-CRM114-Status: GOOD (  23.62  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:29:23PM +0000, David Matlack wrote:
> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> Build with -fno-stack-protector in this mode, since nolibc does not set
> up the thread pointer that the stack protector reads its canary from.
> With compilers that enable the stack protector by default, e.g. on
> Ubuntu, the binaries would otherwise crash.
> 
> Fix two warnings in init.c that show up now that it is built with -Wall:
> an unused variable, and status possibly being used uninitialized if
> waitpid() fails.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
>  tools/testing/selftests/liveupdate/init.c   |  4 ++--
>  2 files changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 31517a07f531..98982cd236a4 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  
> +# With NOLIBC=1, build the tests that run across kexec, and the init process
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS += liveupdate
> +else
> +TEST_GEN_FILES += init
> +endif
>  
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
> @@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> +ifneq ($(NOLIBC),)
> +CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
> +# nolibc does not set up the thread pointer that the stack protector
> +# reads its canary from.
> +CFLAGS += -fno-stack-protector
> +endif

With LLVM=1, building $(OUTPUT)/init fails to link because clang optimizes
fprintf(stderr, "INIT: ...\n") calls into external calls to fwrite(),
which nolibc defines as static:

  init.c:(.text+0x640): undefined reference to `fwrite'
  make: *** [../lib.mk:230: .../init] Error 1

Since patch 5 switches vmtest.sh from calling "$CROSS_COMPILE"gcc directly
to calling make, this breaks running vmtest.sh / run-vmtests.sh with
LLVM=1 in the environment.

IIUC, adding -ffreestanding to the NOLIBC CFLAGS (similar to 
tools/testing/selftests/vDSO/Makefile) fixes it on x86_64, arm64 &
riscv64, while keeping GCC builds clean.

With that fixed (and the init rule / init.d changes already planned for v3):

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
