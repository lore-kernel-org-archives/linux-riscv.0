Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86AF606A330
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N5bQpZWi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d7P8pZUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PoIhzCmYEKg5RWReQTqHeUMyRnKsVImPXomRkrRZ3gY=; b=N5bQpZWiZK3/A3gd6HzjOGRUOE
	iADWq3qs1LVjMDkCCMiI9g29pZMnuy26RpRAbAOOkjA/77DBCfQ14qRFteKpUySdhRuZcIc0XRrc+
	mQEUNpQTwZ76N5d383qXDN8RMCF2PKorDVTx8JkhyacP0+vaTLJWPEgx5x3C3HL5+m1qISEl31qik
	uvbXXpYaRInkGlk6SDLuK/8I12iu8LqOpZhrTW7UUDjrNtNRLtOZCahFYFnrsgGb3GdfkED3pXyXy
	sUvDcXSt5+DODOAvNrH2sb0tjaPI2ZrvhVzBT7n3tTKsJE7of87qzZGfS+cJMdmdPzwwDkkn8BluJ
	u8+ErUCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeNz-0000000740S-1s3T;
	Mon, 07 Dec 2026 19:28:31 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeNu-000000073zh-3spl
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 19:28:29 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-54492d8a988so40631cf.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=T6u+LS8JUKh+59d+x5nQt2qko0+UI/pj9H6GlY4SvRvpczFOc9UjBIfgsZ87vLVkJf
         cIVQfspXnc75eJcSS4e/hQVcJ48AYVSXLAuvfLmpOtJfXZNvVG+zFeLuzf/FdDFoF7Ao
         Z00xXJ5x8LJ6AiLAB5RVQMKsyBMKRoB59BHxf82wGWaUwpvkNTUQAElfpy+6afnB6x7/
         BYUoQo6lSvksm2I9hm9xHK7XJMixd6rguinrTZSS6WfTmBt5j4eoQFl8ojPvQBBcv6Fq
         M9Desq086wi471ZnB0i3o9yEYwxJC4miVUtNlEOR7ds0kg+AgrTi0ldap3dJKPgy8ec6
         dC/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=ZylGiiEnwxseIRY+/KFDk2ZIj0H/cwb7bKRTQTga9hU=;
        b=LxCX7GLUBLlISh1+DfgEZzpkSVuyza+qphG7u7Lc6NQz4+bS0B/+k3fgUlEppGxXh0
         z10UaIw8szLyph/AFg5G4Hbm9+pMlWRKDqjpKKckkQzyUFhkp3oG4lpMqvhhJ5N9uFtw
         3G4/hauIWSPClmAXa93BPyDrxP+qUpFVu+hbTPAKnuXKTQXtyIs6R7tt83N5Lg7ujjoF
         nz+9cgYI+H/1Gee9rlvTFboW8u3V4Vw3YHW7sBt+/dOD7savZy/2zuNDvtEKzJCmmWP5
         2w5uR+GX9O2wWQkviAxKfM2E9Il64Y5T4j0QwP7ml5bc4Qnw8b7MhhNKyj0MMHnpQ1If
         myRQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=d7P8pZUnXIDCdyBVN7SqBf7b1e2p9PRlOJpjlbwBruCdjelK5G/+yAHDZlKhoWN9fy
         P1qGUYdbA+aZ6HNWPjVrPtI8sdq2qi7okQo5D7hEKcrnnanGG3hqVLYFJxLq/0umUBPc
         Z4TiRGaSMq0SfcIXANo8Nv+5ihNdKzkwwlt+caWShGswnSvCNOkloVju+Rqr3tZnXvyj
         yTNYsl4VKhP9c2kjxcFB9i7I8/utAeom56Kp8Z581gZNoW0cXKoC+U6c5kus7WnOq3t6
         yTsasVgoU1P7YClN/ZOcrmbsrUo78765n+AVEYA0begciK6K2wFUJOXO45XR5I28YZpC
         ST3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=L6/cuGGJLiVWahwm7jyCH8F1dl+ndDNLeDT156T9RaYMWY3NdRYUkait0iGjW7v2bE
         CvEQ0FXuEzt+Hhj8p7PpzwGBbLWQYxUQo9XLaT00QUuI/cSWVdUPL9YBDoVHt+/SL3QA
         u8u9lvlg0pBrStMk4VYcCTmPbSnPUE5/o7SYVxCT9Je3mg48VXo4tFm/gRFiNEKd9ITI
         musS+toecVbvtbPt8oRrelcohzwLo+JC0NHVXjFw5bvJgk+Dq3w31i40UlpiPsRzKWkN
         0akcX0QbKMVxM4j6CqpaSk71VRGRZAhfeUtJzDJu0Wheng+abZGaq7YuhZ5MnIHcsI2B
         gcgw==
X-Forwarded-Encrypted: i=1; AL+hErEYwAr4FEiRq5EyZx/fSXnH+bJX807aCCpT1+g2p6yIvkw6jfMvPwSjV7wumUWEoN8y2V1DP8y+ea/HZQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Ji4nD5q3iak1ci7gD6848vCZWRqlTTbHtQDoDjkZsG1P6MDvF
	F0aaQCZUJwAjNhM9xOfGZRQonWRKLPNOGDW2FPFCTtj7xVYMS+AgVxDNCiF/xDDM23q+4RuP7ud
	UFu/CTwr1RsVnLWKRpvFWfU09Dc4ZSI2qyJBW9xNZ
X-Gm-Gg: AZFdTZesBdmQQ0TDKXFpvI+vHfatmbLtK0333W0g/dagoWO93fJm1oXap2QLfp7co2I
	YBRRIBIYfC++lF0WQgbjVyIEoFrDfsrYjCDdcdmV1Q+jt2vRzCUP8iPHJCDLjMdFyqw3Nzl6h6i
	Rs5UJhz7MvaOjVf9cX2jO+GH9tPmVlC5BukvsmTi8a+33/wiVicOuRAbR0KZKLjWS7mnWfQ2W8+
	r78NpIg0ciO+HEoM0feGSGx56R8XF5BCW+TsL3sblujHIZfHVMSwN4Vdi7ihDAPxXuIqu1+bpWU
	V4i3bDmJxaZabKTf2H6wLKk9W599LXk3HIl56KQuMUkRtnQbcxAOal+4Q46UAuiKVxEslSvII42
	vLiuqWtptt1WifC56HWKlBjZN+J8v+vrEwcF1FT19PoqWCEsYlbjenIXPhWDkUfEErc4=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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
X-CRM114-CacheID: sfid-20261207_112828_429880_F2F5104F 
X-CRM114-Status: GOOD (  13.28  )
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
