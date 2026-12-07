Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DFD606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e/gEWEzX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcYCD8nQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ip/CkCAmNvyXVI+2U0lVzTqy8Gd8DeET388CaREJUIM=; b=e/gEWEzXA3QirjQj+ekU+DfDW0
	B/XvouteKeC17NAk9yLmwPIR274ztblPcqKGnGdJBg2T2x4kqhVWolnwKdM+pdyrTjIy+Q7cu4qCB
	E0RxGeb1LVAnStPjf5jpEk3bVXxHE4QyBSfGMN+PFGhCksDKsse+Ag0dhaAffL1VO4RWKVUwx+eLS
	GMqptarxcP7o39uQu7iSTLhVzGmFXaJyfvUrofV+T2IlozErdQsMLKG8c8PkpySItO4GIN7r4KsXk
	6AmWTcq5Z7qZ65qP4jonvl9VNUHFqmpGYcA4mLJ/2wr6eiuqqUkuEGxtgXy2aTTjgrlF20F0Vd9m0
	nnbatjcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH4-0000000735q-1kUn;
	Mon, 07 Dec 2026 19:21:22 +0000
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeH1-0000000732p-1zZs
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 19:21:20 +0000
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-55be673e029so37981cf.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=MoUymWkoKQBgNLlQqM2P07NfuIidyzKyuzkPzIn5D78fWiCkT/djPWltXssrCAWX7Z
         FxXl6pGoY8EuycfMW47/bKwjk9CFOWD2A/m7IruUxh2MjfBjHK3wOyKVy6Z6eW6SzcXr
         hYanpUMp+0qk/TeYYvCNuEFi/EDvg+N4iKOu9mFwz3jyXU2NIWsVB6pdV1DM2J1o8h8T
         kXbw5L7WNpUifwaeS2kqMt4dQWcI632+B4xPcWhpd45vUcGtPaNFslzzncgII9tBS+3I
         R6kGLZIhommh8cd0irXPSdO7ZLEZ2JwWy+q62gu0X8BEoT9tH4ouR7973KO60c0G/iOL
         41FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=J6SLVee48FuNMFoG7+DC13s26rR5mZIrmSoQPmVgnmg=;
        b=AtHcU8QK7pebA/tI6ttZkixyWdmEK0B1dtbCBbGW3FWwmxxH7YyjdZ/a90IEwnJrcF
         +nT2ABCGK624mtGEKwf6UhQ94a1etSRK5WoFIaBa3XMJESJ/eMQ+q95trWo4BSjkJY/l
         fNSMHwtJ/7/EPVulz4SzPq/lkNDSc5xSmFq/2KNt/P+ed8Wx5qF6MYSgbqD8+VOHIO55
         cIfkAsUT2k5+xKW7ngvKEfdeZ4VEELiwXwFiTp/dtLdAFgBE1ZfH7uqlt2u6wE2x4rYy
         Ps41CxYsMhaVWVPNY9h0SuA+APyg7xfslMI5uf8v8kkwdAp9JH3fHYQ+r3ITZ0XMzxSC
         ey4Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=GcYCD8nQ+n/bsdQJ9kzbCTlaBAO8ZueYKy8CQmXYRGjGmHOdVWLmdAVFynJZKMXr7f
         Ct4pAcFwiVmFLXdVOjgK5Y0PS1d+6P4Rr1zTfyIr3UmrcO8A22rtHJHL6cpTwTqTYHH9
         Wbua6jyvTw/b1jvAIN2gNuQd/DrX8Yq4Vd7p8H30WE1mMo1TK33SK8VQTqkvUtgbMzT2
         zDntLhAJ/T4YP/p3+2Ce4pYUVWL08RDk4kduB0ZBehrY7BI7xw4OwkX59hHHU++xeGWc
         KKmFskp7PtjX6237kuTVBnVsqdb/ccm5zrsRqKsvYOtY7oxTze8lK4/jCNqYDM0K2BPp
         z6nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=Os9a5XJnma1XShmIyKCA/TSN2eKxutCiv6XegpAbcR75BHVTix1RRhuDOy0YlIfWTv
         2rDFsSb3sFyKxSmqVLFmsBykH2TkmCcrsF6va1yttek68RPWn9d6v62PQTDK4h6BkeAZ
         owZbv+laDV9JjqDAOtVdoQfYtLcGwwvM8UM+W3FMQ7EGP/0/X3JBobNLI92kP60hhRTU
         0mGLCBdg7Xo5JE9F3ZP9Rr44KY8LFkbNzk5uhIr8Dc5oScfmCBEXMcWPk8+X89/vJ8S2
         Kb5VUBfFJ9a8nPBHHEeDelhOV/eE2l+cCJCNIGS3ui/nSMPYMwGVsFu3iFe0vk3NuTue
         6H/Q==
X-Forwarded-Encrypted: i=1; AL+hErH62peSdWLDnF8DJX7aV7+ULFLnhNFuqF53zRmedo8tEMK5Nm5llEZkyQ+wx+L+fIvRGGXKtqSAhjO3og==@lists.infradead.org
X-Gm-Message-State: APuU4Z9aCA6+lOsPVbEDRbUX1Z2XEVNX8+vRNI1UbB3TPbZPXigXI4VA
	0OBo6ky4uhNcg9PyPSy3Bh2UKpkTkFAMY5e+lw4RG88lx9yrSXRvH0X97ini0z6LE7iO88YTwjy
	yrI1pfXMDbg7FuL4qwBcOQ5K10LwFADF2ZimDnGEv
X-Gm-Gg: AZFdTZd5WTTaTX2l/XXm0dUA6paBW5VKawctWOTqunT3AGQa+fTE/QCwh8zgzvNpeul
	wD3+0V1a97rVxFyVE57GWzosjpiq/2w+DKV9/xQ/bPhFyYuaqwkTDj+7g8kZLuYACXA84hNgaLa
	a/5z97IotCS5hLlKM4pr+seoygVqzAD3DU07Ac4eU8W48GGDey7BcqfiCLImjdWW78uwKdv50ZQ
	qDdKLqWe1EhPcKaYj4zoz6h45b7ojctOTIGBhFBCKKyu2N9yX4fytacEKeeqJjAjHxVqkNDVdN4
	y9kQSuY3AJN+za8Qcz/BDW0nEZda2ACgq0dRhOCehKjAbFTq4O/2RglGyPBn+jrxPGutVeGqVK+
	bZd6sSOcFspeMj9aHSiXTkWam/etE5a/YBQ2lITevkzsMR67OHm9ufAacHJVR0vVv6hg=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112119_520339_3837DFAD 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
