Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B34606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aas1MJlG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5iGTdAB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rvwTqt1atoaNiqFf5SyiINxyysG+92ez7KbTS1pc7N4=; b=aas1MJlGiMgBUGS2KUCTKZlUYG
	GL89gjFbuJtUC7NwA0g0KNT2IoCN3BibN0sTZMk0cl82TFPCMSN7J6jqq8YULhk4mEbOJaKnL4ls7
	I4KwtB0t5VZnsc6WKvfSL0yG+rVa1emUAzxAY2iovJF7buK+uWiK3Ogq4N7XYuQHfFMI0PaT//3cy
	JNv5ji6NmiC3uWOdU8D+rssYlofGQSAGEoG9Mr7vNoapVbKawoFys7K9/6bPTwBnw5T7mbwP0fU2H
	c7yItbTU3Z2r7I3wM13CnRjYoarZeSI1uuiJ0yfuSTEBRu63TcIAauXfmmfz/V2ICr4G06O8rybiu
	ZPE6f/EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeMB-000000073dM-01tz;
	Mon, 07 Dec 2026 19:26:39 +0000
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeM8-000000073cb-0qlr
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 19:26:37 +0000
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-55be673e029so39641cf.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=qVteIpTiVNjRQvz38we/yLTPOvm7AWsZvnMx5o2DiqgACOMld9arNT2fftlqXg3OyU
         fpIYtY54kko4kp0RCMrjAdD+umsNfTcYR2a0Pi9FzyrNIlLp/WZAHPS+DaaCW3v50vzA
         WVWF79krGPye119+VbQteEmgLvCTfH2MnwBcRqBwBiHFg7UDj4FyA/CnmodFbpiCR6Bh
         y/Utt/d3JX0SUIQZDWLhFtqP8I7SqYaqrpIJ4dEd+lzZO0eH8byJlOTwnvmrXqJZH6wo
         uSTVpp1873rOLd3b+Tr80+0hi/t0GEmr4J20XzLlt68pNNAEVyJnMhGuK7gS2AoNRfHU
         WB0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=aQO85koDE041idv3lZbAUZKO2lYrKLIbrUmJUhC1l4w=;
        b=FSXNbQUhf/unt6KCZIeXt7r0HB0wY/qzzk03p7pf04kDKCB/6Pjepmnan9xT+WEJqt
         gii4UbF5dnSTv2zTcSluM9FS+EuHhCNi88b8cuR1qGhpzDkw2X+D6A4ZK8KGKW0Z6SLz
         lV1tvnJyetm1gWiiEDAwrGUcykhjacOyDuqhZA7Jb8wub5vpajjWJNsi+rErLgxoiTZR
         yw1PFLuhtru80eSd7Slb1ny8xGganf9pSrzkDG8enic7B6VztQycBYHNmjBAD+hvFq9Q
         cxH39qTz+34HAyhE2ZcZMcvy5bTXWE8U2owY97ImSHVCO2DTdo390cOzBzxxLX1WsNB/
         oYwA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=X5iGTdABu68yjMB+St+ddRqsX+rREWz/JerLPmSa703YXpvnQF+THLW+Be0DJnXJ+L
         /z4ZWyaKRY1kv9Ld5qQzrp6LZvRdj2OLhEZqr6MWOkeiBbpvxMsmApKCUPqwAHeKxvZb
         fYVVSlSz7vfM4EXeP+QJVE9EWtSrAjZJVbu3qU67bbNMUPVATQX6LzqJJdzCRjc4eWdL
         JmPd/CHuwbWQ7g7SDEB88d1uCU7juUXwhDS8EhOIySIU9kf4SJgkbnAxqMmdboB4imjI
         U/woHl8v5KArHeHw8iv4b72uQDXTj/O0wcGzHdn8nDz1x3Uj+PqYdQWIWFnwcO5ZC1xB
         3v4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=vIuoIa0jLuFLHcp+zJ4qo8A1Xy7thzxnpVwfKyLuRGjL/AMPo5NF7FjAjmT3X915jY
         4snFEkIRjQ5R/IxqtG4f2tMWol7Cy00+nRVc9Ly4JyVu87VT47Z4eoYgQuBEaA4wVs3D
         gDRur8BCafny2dP5GDTm8E4Cy2UCeULT2YKdCq9NnZHsUNJC0SdHi3HzkGLHxHmvARvh
         3ijgNRLX+Oop8t/7mg5h8WiyiLh9Le/pGeNzstRysi0MGwRvdsuOvlLsw9SYX2nGLqlm
         vggUHCOTmTxTHOSvWLpkpcn2lOxZiwsKuaNhAFcpFc2yqMPuD83+A0WxgDONHr5zYrFl
         EHgg==
X-Forwarded-Encrypted: i=1; AL+hErFcqMCV1WIlrH98ezBsuY5rP51YvR1Z11HuTLNMSDFyq7Nobqvc4v0S8db2DurETMCCns5ffSHt5YGAyg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8lUMjwYC4o1Z5OYVFsnkyBnY5NKAOPT6CnSYIpPHPFtyGysi6J
	50wmBHtnrNqKWgMEdpTTL0y5n5MJbRH/67BkSbfVsvB5iYu0uit/2rhb7Cx32f4fKo6PMqzCKOC
	K+cUKRW3wdn7hGMDZNEP9NMJuay8esiF2p5F/ehW4
X-Gm-Gg: AZFdTZdwZWOFp35GCcBlbbjsT46sMiC+ocx8grscF0tgnk1tEfP+OfNe1q74sKEmK4s
	M1VJWFB5hbgA4VBkVvSa8FG5TIqbGjfWjyEnl0VBGesu8S8oRe3Gqo1Y6NlEKTrSogZhS8r5VuV
	oGfgrUBiPUAVkaF15ZQgrd0uAYaj5w+gC0WoAHgX91PbsfRq6XGwEhendpXTxhF2791G5KDBLfE
	z3sTI/dxGyvqkbBMK/JhC4jsLMuIZLGiXx+NOMFoeG39MiLKdC8pqtkidM+OSH/qVPa8DVWWkRe
	VXaYd1q7uIHtlgbThfLU3iDivWWXnUTJF51PX2bqB076RXb8+OuE9iC7aEK92/gkl4SVHJtJlnH
	dNj43FW10l/CQZrU5hwkSUL56jHSzWdR/zTqkFe/i2GVDjxXQHV4a+i5ZmBQB/BKIl68=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112636_256691_9CE325E1 
X-CRM114-Status: GOOD (  16.51  )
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

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
