Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EF0606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1CWVWjZL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEyNyN/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FO0vdJ7so7K1fzQ4PKbF2VKkzSmCnyd9ZP/eH0s8XuY=; b=1CWVWjZL8Bhnq/K2WOVfO3snv5
	kI08vD/LVFPszZUMsjYjQWiP/GbeHMZZq5J2y94WAlhvbIa/8LZcoWwlknVnclRsDtzGHaFyYG2Wi
	/A4teFhnvpLCOzP/Qdl2hwdFqI4F9fxPGw2PLCW+Qq/bZ3wpMsxt/q1TNG8zQEWsoas4qioX0Ougg
	0N1EWaYigK2ZwXv/umrPc7oRf1Ck1NVP2nal12X3guZIGPVJDVi1IwdKneb4JsEsJEFKExxrD1tc3
	YiJPyjQJXcXUi/H/X7DrM0XYyMgv143o4Srof/i9lD6LD7erb89lnFXs1j3iD8ep7Tp8mPVgd5/CR
	V1f3WE8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCmh-0000000BBdR-1c4h;
	Wed, 09 Dec 2026 08:12:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCmY-0000000BBc3-2Nrg;
	Wed, 09 Dec 2026 08:12:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B5F740AE2;
	Wed,  9 Dec 2026 08:12:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24DB1F00936;
	Wed,  9 Dec 2026 08:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803929;
	bh=OETnjmqbS7QjQUuLFqDb4H4Ne1ANjfMZzDauUc0PzF4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=PEyNyN/ybqL+TGDVEdGE9aiGaz5A0EhpVOPk/YvehtQAYgm2nYh/05hpVfyHFVdOT
	 S2z4PQMtGz/iH6DiD+2YQTMXYbPAuZ1ezHqAlCdRKKab0nGMftROjhMs662OnOReVQ
	 ZQfYo2RW8e1hn2Nl8AIMIjCT8Br5m5l1VruTNAvLAxOdPVOt7QpAH91TSMQZi6wg1s
	 0IJWD8PVdPDwSSosw6VcoW1ys7VYKIos6C6l+E7y/3WrkS7JI9WnUVADokMmFDAOfY
	 +SQSZrCOV3mjpMtLq3w3RXEgxXh/3P1nGbXR1RIBq+LMT7LlubzLWYnlBlQp77VQGd
	 5E5SrZ0vEvOnA==
Date: Wed, 9 Dec 2026 01:12:02 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 11/20] RISC-V: perf: Restructure the SBI PMU code
In-Reply-To: <20260807-counter_delegation-v9-11-58658104e487@meta.com>
Message-ID: <4b351dd5-6452-f2c1-bda7-0eac1f46a4d4@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-11-58658104e487@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> With Ssccfg/Smcdeleg, supervisor mode can program and access the
> hpmcounters and events directly, without the SBI PMU extension. The SBI
> PMU extension is still required for firmware counters. Restructure the
> existing SBI PMU code so the hpmcounter/event helpers can be shared
> between the SBI and the counter delegation paths that follow.
> 
> The driver, file, module and Kconfig names are intentionally kept
> unchanged to avoid backport churn and userspace breakage (module listings,
> udev rules, cmdline options).
> 
> No functional change intended.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
