Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECD0606A32F
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8akX8nc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atyFPNZw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RlAdZI+QH24fsTeILDLpnxUd9vcvdwodk0qINT573NU=; b=I8akX8ncLFjwuM9ANr2MQhv6HM
	ZbYIo6mWcTuHIS/GgxGBE/jUzUaL33o3xgcSAY8Rz0JVvFe7+2wpeA+XWNRHOB4dxJtc8YKrI/fSH
	ccG69hwTliBzKr4pv0+d51AyYKr1xuCDSgcnVPyrrPDHFCQRvxFOijE61TU075XGYdevzvQcvKjM7
	tTd15CUaTHun0wNwq2/wD4TPH/R/HqpcK2a6cLZE3ZqGOwyyuM6BrJXyFQ/yeuLyirkWei9JUDnv3
	d0KYarnkyLsVije54d6hlBD7RolPagnoW4Yf2m6ZassKiWTy5zXHcMLhqnfPrBJceSsnj1VRT44SF
	DC3IZWkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCrc-0000000BCQR-2Qja;
	Wed, 09 Dec 2026 08:17:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCrA-0000000BCKw-12wk;
	Wed, 09 Dec 2026 08:17:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AECF544EA5;
	Wed,  9 Dec 2026 08:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856431F00A07;
	Wed,  9 Dec 2026 08:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804215;
	bh=W2NAHQo19BMhHQuDLpYtri2l2QsYGk9Ks27/eAoaDRs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=atyFPNZwSYlB28bZZ/2OrrfasNVG4Hxz6P4ZaHvHAaVAGhIYYL6fuWB1ZUlLMSP8p
	 FYc8vcz4CWzOswLiP/VMmLv/wcb/RnPcGeFD/jo7YHbHjMgsYu6Y/lCc6k9UyrlJ2L
	 z96vuPGIUupASjZdBPvlwdnDFzlG0Mfin2GTBLU/NnppmaL3nfwRj/cvP4+9rxKP1U
	 NqxS+RcaHfvEDwMme5NWYOP5AR6WDpzhLGXsmLfJZJAxPrvhZTalVs3I2FpjRAKIyh
	 5oa/ruRfAq11QWyqiV4VPfX1/GyPIHqG/0ZFjMMD7JJOZSMczxX8VeMsC6vAV0QjE3
	 chXYNrPDJve2g==
Date: Wed, 9 Dec 2026 01:16:52 -0700 (MST)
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
Subject: Re: [PATCH v9 13/20] RISC-V: perf: Add a mechanism to defined legacy
 event encoding
In-Reply-To: <20260807-counter_delegation-v9-13-58658104e487@meta.com>
Message-ID: <408a90ca-9544-1247-0505-180d9dbe6515@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-13-58658104e487@meta.com>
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
> RISC-V ISA doesn't define any standard event encodings or specify
> any event to counter mapping. Thus, event encoding information
> and corresponding counter mapping fot those events needs to be
> provided in the driver for each vendor.
> 
> Add a framework to support that. The individual platform events
> will be added later.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
