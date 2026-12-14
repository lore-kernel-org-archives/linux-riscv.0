Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA28D606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mgy6Dx5X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ERmDGWBo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YAeCYY1V8BF33qTKlMyZy4a1w4sMfn7Yi+33N4bKBtc=; b=Mgy6Dx5XmL4cJVirON5IhPH3aS
	FzaYmLsFn/felEC16jmzEbe5pxUVGn8jGp8GpZ2yli2K9AH1fH2XfrWN3Y2gG96a7X7ye1G4/CoP4
	Sl/qKTB+3AzL2x/qMpBNmHInrY8moIiK7UKk/jpiJ0umSZj1aBv3pzB2ESHu89tuAwm2mE8RhOu1r
	GwR1Kzr6ZvuKYPUKti6MsgZzGvi6hrKlEbGTfaTn+w7UGBWcK+3f/kUu6dRCmlfl/Q8q3HU7IEPz/
	DUocBZWQGUR5BvVGpTUMLAAgWchCYayzUMYyTb3aLIZcKD5uNrkP5FHRaPpCPhripmpOf7CSt8eY0
	35+HIDqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFai-00000009A4E-0TgQ;
	Mon, 14 Dec 2026 23:36:24 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFae-00000009A3X-0gFu
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:36:22 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso49400a12.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291377; x=1797896177; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=ERmDGWBow7YwESgCUz39cIMuJPh/TgIIvmLg4XP68oZUycPPCHu1HhRonY16FNos2q
         SVO3gcZtKUmjv7t9RuNJji18T2IZx7kjZ7FdXBCiIEdEbammz/bRhK/I8SyHOY1LN111
         LrcykHlvLBaTN8Hhptocwhn8rE/YrDp0Yercc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291377; x=1797896177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=VBKJLUbFO1EXrL7KMnHXaqm/u0dvINkquen496aIfcWMN0daTOPx2rq0z2qfWkTTdN
         1zz+At14dhEWKTrHuyxp7Sga7+eLBcHnQAY7Qn2vD3Jjn3w1kUZ97CNVR7FDPyxiQcPS
         rSUtBmaATHjCdrgYMpJY+8kohR/GKqB1wsiQb1d9cE2NICRLT06ilIJHsOUKdVKAzX9E
         eWJk/K9waAIUomr4OsGFnALoxcLv9R3gkpeYtTmJKwBz6OntmDMr0n2JUoiFMsGICe5S
         MDK8CGix6+GjMu3J2xKcOjuEngEA03y5OK0/GDqIqCAHQMZJ8Ruqt5T3MLXqHJ2Mwo1P
         5xTQ==
X-Forwarded-Encrypted: i=1; AL+hErHvkcJUfDbKaS1pxNxIkbrZDKiWrlIalfWLgyNMyTYnQhKg5xWWyVDSuejJDP8ycwavojhNZQE26OUy4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGSqKvDYv4u357BjgrBYbJfmJZ36kjFDbzHFafPpLujYt2EXq5u
	/Czw9aOOrh+8ZoYCm8DkM2buYxLGAGwFhSFaxIquZkIPbE1B3NUx5GSSSpJFsrIlzD8mDqj1006
	SxuDIONI=
X-Gm-Gg: AZFdTZfyr8rLEJY+TX8EKLUFGkBrVen7scVayNHk/narQmJAtBaJtcHeLKvCFYUyxPh
	a7daj5UsbbMxdvjW3PwbW5Ls8u7N3A4QkYWnotXc6ENRYCcJSt+7Qcu1grJwruc0SjywNcJB0Zz
	+Rbe0257Rbkf+UVMnU5vCRRsd0VhX/fUk89YcXicWbr77dyNIVEi9jhlwWUuRaqSrPYwJ7L07XJ
	9wTbcWUCOCBroTUi0w4q34pGA9JKDAgkBEat5GgpGuWVT7FXTfjuyoe2D5+IeePdfI98Dd2fxD3
	+qc1+hrItCCwRyvteCap93mQMEMdDgJFTfNJVy7T9jff84FxL6DD19UIga9dvJGOXuUh+TagPNf
	dvuCs2DHz1sZznbI/TnuroHCk+jvjlm+oD1fbw1ateCUPNUaeOO9DixyvyxhO8wlQUHBBQr6Aal
	PjoKVQma1Fp4wn9O3FvmwPne4mzdOXBveLe89KiHhMFWRCVv9kEbQCC5TKELZbyJRuKUxDpxXRF
	LP6vF/7JvS2udP7HTL5FeauXyQOhD+xqFASr1UknSMp/a7pK6jU3+lb8F3u6fx7AV5eQ2LseOQp
	wZh11Ce/03rQufH4gu1pHj2vR5m1FKUK9LHZrbZUZ6FgUa1A7PkzqMoPLLDqdRw/sZJDleHcgBA
	LZe8=
X-Received: by 2002:a05:6402:a3ca:b0:6bb:20c0:48f1 with SMTP id 4fb4d7f45d1cf-6c5cdc728fbmr2179883a12.31.1797291377543;
        Mon, 14 Dec 2026 15:36:17 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com. [209.85.218.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm76422a12.0.2026.12.14.15.36.16
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso24823366b.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:36:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8adrVy5wgCbvhneF2uDNOi53q30WH5FLwINZQw6uqm3O5E8X5rWUjsZVt2NFODKCP3RMfA5Z80DFn6A==@lists.infradead.org
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153620_509360_4EAFB385 
X-CRM114-Status: GOOD (  11.62  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
