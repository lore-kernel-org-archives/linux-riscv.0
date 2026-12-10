Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA8D606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 21:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a5IMAy44;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T09PVDIE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WLQpu3NxGGTUIpBEfwztW1JYRdF6vKSFTqD1AJBIgMA=; b=a5IMAy44OFfFa3ydzYC8XSh9HJ
	KHC9KEfyvIvbvypStf975quy0du2i+Wse6MB8ERzSfUmJbBmCtnrVQxvqYmifzTOVUeY74KVrvt+l
	Jl7SUKklsZExSmOa4oz2xsv0ZBKYqBUQ3e46jrfb2CTrKjzPD8e9GcNNlgNrp1TG7bem5/hUbJ7w4
	zhDsvesNRfVK9V10Kf2nQ9WrB7TlWlScH42J8HH+ksTZ5yhniXiZDyhmfrATPn9h9Ty9foUyEvuQb
	seQhOERknPy/T4G1Ko+pn+PNCix/W9mJI36fXM9m39J+0PpMT4X61IT54FIuowgG9yM3KPbN22pV4
	CxOuve1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxQ-0000000Gjlv-374l;
	Thu, 10 Dec 2026 21:45:44 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxO-0000000Gjkp-1VsA
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 21:45:43 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce175672d40so144060a12.0
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 13:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939141; x=1797543941; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=T09PVDIEIkg61hON3pEwnnBEshNH9pTwGAiNf0wPlz4V+xl3d+CbNhDxIb6KDYYMph
         s/Gl6CZdCtBuweSJ4LxRFg5Ij6hUEaw6Eo1ZwqByKQFxGILKpg7V5s4EEB6PusmQ/iOB
         v90Rdo3s3Pj1TRP09YbJ2gUUDaRs4mRmzdqGIw3eKFHmOjHQUTRFlc+nvzxE64fJg4ip
         sphCZiF3Y00zPiFYqHtkYE9UeQZWqOpFqaKF82i6+J1i8mQQtvHduDQktlrQ/zTvdKwR
         T6xAFqkUhInNk3jekFX1Oe+OTIXA/FSlZm8kPTkKciycd2snL0LQkNJ7hBxeWstJ879q
         L4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939141; x=1797543941;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=2G9s+Jsg5f4glhalDriZtwmMNiQrY1VBfo7HcG42eHJMgEMOuEwJWbCW66ELK2dbMf
         KuHuiuAkzO4gDqKXXveRN3CyFME4dMN13mHeIxQaiSb+RdzfIXrivPtlh0ox0CLEt0EQ
         h4B5gHXoCBoH94+7p5e7Wub3ASKF8Ks0o4wBnrXeDrii+izYiaAU3xErqfv6vo2bqjeD
         KxzXc1CmUPzdoys9azYf/++N6dw0vCi/ZlPTEK/+T6NF5ESBqAG61Rk9rxNtln1oPaAp
         /SbOS5V0DSKJWsUBbmQ+aXOe/9cNv6BMEbAzdQynywV5H9/fMLfRnD0gUGBbGb3y5o//
         2hqw==
X-Forwarded-Encrypted: i=1; AL+hErGhLnyevwJAiF6G6UVWligV5moCz/ZepI5cfRutGo5/GFSZ2OYNy1rhL88bLXgzbr3xND/bhTbD4s8+VA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHAHHhQjMceJsGWzRMWHxussq4RZAlSFEyS8rk8v+jXj8kaMhZJ
	Kb1QqlpZrCa4N7f0EccrNcANNHvZMghNiCKemCLTmzZo91Vub3ZDF1dk5nL2e1qdaAo=
X-Gm-Gg: AZFdTZcV4Dx9xaRBZJF1C3qIuML6ow0xq8LZNW/c17ezhWjZWpzzAIhHP2Xrgxhl5li
	icf0qkM/7eHw87yXSDEI5x3gO+ZWVVK+LEy9HkxRtBqspDddkflo76Ne38IjnLgISrEC5MjlvYC
	GhqJ+fwPmBoUnGSXPa+bYIis8vfWxl5PB4RJTdd25Zv7lB/cVA/A8/rhc+GOfbGlOfvCYax/7J2
	quyX07g5vevCtCZDIPNJgmTMzP3GtBJKaPgYitF+Sftp7oatrhrUHMU2GRlRHw4L14iKzQ5Q/qd
	8auVsvrtIRLmtAcIfl1mQ3AOLcA8422GsmOGEporeS2izBqEuwXOaHPDZNwqhNfeObQGCIrQ4Qw
	TGEHMf30yIseXoFdgwRmdmQX3TNIrcKLCsHQss/fj4/9Szt5cM9mp1Fr/E/YRT/z12vmxbxwMLP
	65WWRAUIMiBJeP7hdQwu9J6BCJuB5ZodUZY//+cYQ2UA6aRcDat15o/0NeWKnJ2zXuIw/BdAVWN
	QdkSgA5Rw68bvmpCXn8XwO39+xIiuUaBfZkalFjS7VDhuBxAAhMVCBhV2XxBtb3/hEG5wUc7jxM
	c1DHDK4X5n76wv0D3lQZBavupg==
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr374632a91.8.1796939141353;
        Thu, 10 Dec 2026 13:45:41 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bea306c1sm43419a91.0.2026.12.10.13.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:45:40 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7hik10na8q.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com> <7hik10na8q.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:45:40 -0800
Message-ID: <7hfqw4n723.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_134542_399726_12240383 
X-CRM114-Status: UNSURE (   5.33  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> The slowness is unrelated to this series.
>
> Why the clang-built sha256 is so slow on the FU540 needs further
> investigation.

Found it: the purgatory stack is misaligned with clang, so on the U54
every 8-byte stack access traps to OpenSBI for emulation.  Fix posted
here:

https://lore.kernel.org/r/7hh5gkn74l.fsf@baylibre.com

With that applied, the clang-built purgatory on the HiFive Unleashed is
as fast as the GCC-built one.

Kevin

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
