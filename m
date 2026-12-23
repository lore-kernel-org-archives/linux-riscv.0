Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A1A606A69C
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 06:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00m8t5RK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHQ8rzQA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ga1L/RbrV2NiqV1Hf6cdU/ulJ2QEYnZuPM5vsOA7EYA=; b=00m8t5RK2xmZK8lpxkEm/yElhU
	eDHpstjob17fghsybviLIvo/IR47l7Dm/GyAc+E6CoQUxbbzRA2OyPH6qKGf+bXACV7rG1cFNcD8l
	NpOj4STIYWVjU+i6+n3IwpnvejbrIRfmI/GvpicZH94p9prB8imE8k+hy46IBnPFMkaEkyhWrTVpe
	M+VvIZ17bcE+eatHeW8dXKQu4oaDXJXqjezPXDHFLKjRVft85bNBFaAUc8H3uIocYf87q723ttVeB
	kkCSMsJoBERHkwFToLHrM5u5axFjXwZ5XnRi4HmerfoQbYk59THg3GSxr4S8ebBG2nG/L1wWtnuPx
	JJcxxS1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFPC-0000000CWIv-0hGh;
	Wed, 23 Dec 2026 06:00:54 +0000
Received: from mail-vs1-xe2c.google.com ([2607:f8b0:4864:20::e2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFP9-0000000CWI6-3et8
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 06:00:53 +0000
Received: by mail-vs1-xe2c.google.com with SMTP id ada2fe7eead31-7dd7794a8faso712941137.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 22:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005650; x=1798610450; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
        b=rHQ8rzQAhlgy7CjW8DKNGuZoYVSiUrSfw8azz8sEXJECiGsGPVOMzuN5A+tSfQLTf9
         2Mv8Cqv7HNCoH8YxEl1x+HeVUGKLzNtgIFQyr5dIEMuEV9qwPoY/0fd0HnQoKFbV8psL
         oEzxRIZ7kncuwei78oPbnLHL6aCtQ7CcO0OUq+Zq86Q/h4fby0sgjbAb5Yg1dXBR9vT7
         +VtKEBtVp5mZ0un1baGeEAYp9Z/yUdMP4KidB4ZCm4QuYhkHQRv1jAKBLqWZt0Q+z6dC
         YVzxC0vnColIsftDSliOr/uh6Z5GuwYcy5Xyt9e5aja8nSVBOcPAugLYDwLaEtTDgWwX
         dFQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005650; x=1798610450;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
        b=vqHjy5jBuWwFhPJKwXPZikPQQZvXE7Ju+QkXYNH5cariBjvZ/eFRNac3K6NnIV7Xgb
         abpM6ldwdv5JrmqkuU2TNuyLxmmLqezBOmS3FrGJGzxhLtmR+HGImbYsPNxHHKZK2gnV
         DdsMMAReDct7GD+xmTYlPovRUJzip3nv+sigFfbTGLGJAmE99u6ouLG5tg0OBIbPoXg7
         OXOPtMHm6Vqm2BMIGD70d0qcMGCsXA5gM4/DEyABEWmpC57PlZFWFNugQ5UHteJVtJDw
         xI9vsTVANvlh5nToDiIWPJWWFlEqTpfbXFEVMn9oT+piIgUXuzTHFksE1a1+yoAVwhpm
         Aq4g==
X-Gm-Message-State: AB4q+uEPNzoMhNY1NfOM/ZVhVQzhf5GRRqQBsoQypLXjkGERbh6C1zD1
	XBHNxPhZHS5XIVkW/WVsDrI7qfvmLQgRwfEym1j5Sm0NWkbPU1GGnPv5
X-Gm-Gg: AZFdTZcr75MdZ67mTmXq92oP6o16gbMvgF8mGz47Y9wR2Mxi6MiiCSYHGgnwy09Wpj8
	hGEvV5eYiHFUQ/5PHO11EEcwQiGXyObDC+vJeMrzqJ0JK5W2xozgBLVH0KaDO8wxKsYBhoHm1aB
	l+ViNN8KDEpAnAzK62+DMiXk4ClzCecnne34U0fn4Pn/9rpm1kKhC4Dak3UgyL3bmDi6ZWHPpV9
	QDYiFfCEtROVxRuCdpQ3z6n+W1CMLZ33eZmFKC2WyqCZMgG49unFPEj+08fB378sRkhD0VuRH6r
	HikVsvrgaON2ymjQJhSJnbNiTySDMsP4C6QdmeeOu6+T3z3YbIEgATe9PnuGkiZ9NWk1iClnGuI
	fG7QpKoC4oDWms7Fa9s84eaK8jNtGnWD98TGNdboWvsCOrTkZd7VjOADOkYGJviC4XmKwywzkZq
	mYVJiQ2YM8ZD81OZIpc2tOfcEY1gFadwRAs4zJO5Xpzu5aRjOzAPQO8C/pyxb5v/HvRItsnVxF6
	aaLohoqU8B9jOhZAkFwOJ6wVvI5ySRQ4JqIKljEIWG9xvGrBM5O9DjL/1kZwquOm4Z6vnM3ZfXd
	/I1P61g9PBAbq3jbL0/quBxQfZoZuCAFTv5DvL2tH0aeqYu8b3AC0XwX6lKeVKz4+Wa5E4AIide
	062ggEaPzQHsewdFmuEP3G4x4RtK2v0H8Kh6fu5UglnFpIgHRn3FG2qNB170Z3ag16Zr1dNHMQw
	==
X-Received: by 2002:a05:6102:5049:b0:7da:c675:10cc with SMTP id ada2fe7eead31-7ddc005af7bmr1851153137.21.1798005649961;
        Tue, 22 Dec 2026 22:00:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm2976063241.10.2026.12.22.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:00:48 -0800 (PST)
Date: Tue, 22 Dec 2026 22:00:47 -0800
Message-Id: <DNRVT3C3XMM4.1PQ74PUIDESX3@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "nullKratos" <jorgeekratos@gmail.com>, <bpf@vger.kernel.org>
Cc: <linux-riscv@lists.infradead.org>, <linux-kselftest@vger.kernel.org>,
 <bjorn@kernel.org>, <pulehui@huawei.com>, <shuah@kernel.org>
Subject: Re: [RFC PATCH bpf-next v2 0/6] bpf: Protect instruction pages
 during verification and JIT compilation
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220051_916775_FC1E8ECE 
X-CRM114-Status: UNSURE (   7.87  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:10 PM nullKratos <jorgeekratos@gmail.com> wrote:
> The verifier changes BPF instructions as it resolves map references,
> rewrites context accesses and fixes up helper calls. Today the loader
> leaves the instruction pages writable while those passes run.

Nack. That's a lot of complexity for no real gain in security.
An attacker who can write to kernel memory doesn't need bpf.
And the verified prog still goes through writable memory:

  patch_image_emit()    scratch[] = insnsi[]        <- writable
                        insnsi[] = scratch[]
  JIT                   rw_image[] = native code    <- writable
                        image[] = rw_image[]
                        prog->bpf_func = image      <- stays writable

> The option defaults to off on x86-64, arm64 and riscv64. Small
> programs can cost an extra page. In x86-64 QEMU, memlock for 64
> two-instruction programs rose from 256 KiB to 512 KiB. DirectMap4k
> stayed 6 to 10 MiB above its starting value 30 seconds after close
> in three runs with boot tests disabled. I'd appreciate feedback on
> whether that cost is acceptable for an opt-in setting.

No. Not even as opt-in. It undoes commit e1608f3fa857.
The cost for insns of a JITed prog:

                       today      with the option
  -------------------  ---------  ----------------------------------
  load                 vmalloc()  + TLB flush, direct map split
  rewrite of skb->len  one store  text_mutex on x86-64 and riscv64,
                                  IPI to all CPUs on arm64
  hard-wired branch    one store  text_mutex or IPI
  patch list commit    memcpy()   text_mutex or IPI for every
                                  16 Kbytes of the whole prog
  free                 vfree()    + TLB flush, 2 per page on riscv64

Every entry from bpf_prog_alloc_entries() pays for load and free too.
It pays twice when its insns don't fit in one page.

More batching or bpf_arch_copy_insns() for arm64 won't change
the answer. Every load still calls set_memory_ro().

> All 13 KUnit cases passed on x86-64, arm64 and riscv64. The timer and
> per-CPU selftests passed with KASAN and lockdep at all three hardening
> levels on x86-64.

Patch 1 breaks the build of selftests/bpf and sched_ext progs.

Pls PLEASE be human and teach your bots some sanity.

pw-bot: cr

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
