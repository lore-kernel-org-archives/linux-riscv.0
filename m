Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDB5606A31C
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=flHeAWbh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DmgK2IGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xwij9le8qrShqfYuHVuOPZn7axe7/SIQDLIczkMUjag=; b=flHeAWbh60NXHntdhZ4bdyQ8l9
	OdphL+vqx9yIDNMGqO5F42mFV44sr8BY0iWk0wC0aaKEVbIKdup+uhGQaxZZ9p34Sjs76K8bvPEjO
	X0nkwiq1TJqTdUrn3eilGoHk4sJfN/rakig+7Qb4bbIusygA9Fv+JnIART+AVHyGas1r4ZFHo567h
	9Tfzh7gfBuweP7qiDyLsYqmmKam/Dsi8ESPY71wQVCADKdUeTukRyb4j3VPNSWj/5hqNqFHAAOtzD
	+mMzvyOLF61dk6t/DsE6VQ8DPMstqkeNHLMUBYLe+X79kQuoisERDJKbQmX00CRTvBvWj8FRv4+Xz
	GTLnH9eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeQd-000000074WR-0NVG;
	Mon, 07 Dec 2026 19:31:15 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeQZ-000000074Ut-1TEC
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 19:31:13 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-55be673e029so42071cf.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=o58CvpfMYQ9Lnn5IwAhTlrPPs9DHL64IU/kbpVFIX9fRCuUngZVQcNjl0tJ13YwJkE
         cAMubCBUOCUB5iXp6nIHd+7Pi27VXHREtDGUSMLwCtVIN3vd8iyvHuzHguQoUMbhy/Kf
         sHmWcKGaXTKTXr2sF3Mt4Mhl8de8dj/FVM51tb4IXCipM+VgQcjvQcvX3guaGXCpXYeG
         vYuBCI84CzY2wyngf8PCpJSO0vys0tM0gwOzqrH18uvXgdG+mp6G7LHB2jE9Z3L3jeyO
         V/B8qiQoHCaIeUMKRJtAzPYir86UQGmqke4qeikb+04WAV9HVPaGOn4z2Nd+c9cxweuc
         Vx6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=/xOvPd6h1GUGKMUHpVrtuFSqvHsLiRvzz8i85pSgKAI=;
        b=sM4Gv+RDlvYy2mIgHI29h0UYdVJKWF3LUUNoq2nBO/cz/U0t/N3f4hAWLRCUpVWxLl
         9RkzPFDfzM/GiCqdURt4QkTHrMqAXul7fR1/5QATUrNWzxBU6eGIGgdNiAa4nTCRiLMV
         /aFKvXApNTRn+yQcNyJYM3GzKqP4Mwpnj+jrLhdZpSwx0BlXxE2T8X3ngqzd62l6az1+
         EqH+i2Dm5HkzNsQiHlFo4fI3UFzR7kScRaAdYRl6VaL2EYYpYAxlhti6p+ZiOO4v+EtT
         E3MaLARrGm3sMhObIj0T0NXfVLVncuyw1wMf+APmwL5WVidQBX4KpeDewjPw7a0OYqrc
         Wk/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=DmgK2IGgXpBX6yOWXyG180xqGw0mSbscbk7+uOjYhGvdRozklHyI/z08tJynTjvo+s
         jCl/xXmTnzp9YLA7lIbou1NAM0kDUAYK6ubcmGDvv4sDbl25Kdsh9r+1mHv+PAkPGZZx
         DH6eqNV48nKTHdaRu+uvdpXJDSqOtcx0WTjnMNIYzPPI/CAk9FfSGIW53frx9Un0TfLJ
         xIldTK8oNSeq3AsYQ4Dr/65XRFU5gOcGKR44kDony8+e8emnXKtYxIlA8sIZ2LK43A8O
         95RZx10LjpNLOCvwpLk58V8Hw4MmlPU8PPApJOy+DYFvVXWw/YLyGC6gGEv8qyUu78Oj
         V7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=GEQhl+bQSSW30MjSZ6aMIfDKVa61OcL4BudWq4Laum5AOwphP3qKX/G2yzSLyPoOcV
         DaycYZv09Jw+VjzIChCHMGdXrFjMwAFiSY/egufMYWNycGR8x+mEiK+UlDt6rbRsgUxu
         tmBRJhz/MXtWbXscZLA2HZ0tIzXayk4AdPwUdPectveqq+Hvg6RVQ3Sg2hIbEPvp5HV2
         dV3FzoCrbvm52JEjlmG+A034ky+M+UKBxcPys+ZxpyvjZnPkp184mC1DR0TAvt7KuOM+
         iO50D/iRvL6sApdVovDEyrIbiosCQ44f/+CAwT2mzm2TeNZghyw3AfLvaT6hpKx1VUtr
         zX8g==
X-Forwarded-Encrypted: i=1; AL+hErE3PxZpSaBT68dOLqUqgRGBEJx/NP6/l00KEymYQTLokZUNaBQJDyDk/NCHbHp/YRrZsQFKgN/K9gZBMQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+h0krBj/5EwEWUjSnSSdQGxyWoOhDTOsxrE/4nKrFfT8v11U72
	rW9osCwcyNj4LEYOkCQp6fwgJSZtuxXyyLEhUFVk45ZEzU0MsNFG5SBistp+EAcJ5twTUleNdtn
	nqpr2yMnGITyBzBRdRiSZqeWcuV5JW5VDcx5xZXlr
X-Gm-Gg: AZFdTZfr0fD4uQkW/mRP7hE7XPoX1rbVRq+w/9i+6Ksfuw/+82EsIGXRgySWxGcE7Oc
	zcqbLeAj8Dpkg/W+JJknz+FBTCNPsZaURnalZACUXCc4Paxzad+05SWUZ8IlOiUi06YMCtxEXPr
	bdqg9ZccitfBXl/+zXn47C+BC93xRlvzZTLuGmyILJ3LsvCzLYix43RTP7cd8seQ6TIGaxSDecc
	53F+3ACgO9os5SqDqVR3UKS0EELrjHs4VA1vu+eIhDcbumIQDDNuccxs3ATOVz9wOppq8mvaFn8
	hs5/CQ5WvqPkEJQYDEtPFqF8vS82SEw4CNuiEOp5zuNmzPOuxjla5dJyNRFDKc3nU55kZr6mktv
	/T8DElM5+kXXLMCLexfh3Maik1Qhq4+pd5UM1FB4Gi5eDpvzlRX+zK+PJkEpxJwxC7ZA=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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
X-CRM114-CacheID: sfid-20261207_113111_390081_7270CBFC 
X-CRM114-Status: GOOD (  12.17  )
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
