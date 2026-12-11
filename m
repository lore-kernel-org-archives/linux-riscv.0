Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0303A606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 17:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SsAu9Zd6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z14LxF3U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q5Lc4+2ROi2vbmCWW1PJWRZagShDO+OYNWpAugzDYxA=; b=SsAu9Zd6Zmg+1rOai+anrdx3Mf
	Y41+Mdx8ZG+hN4X8cd0zIIwVV5tmO0RLQLcMIaCcchuCsRPn/fmiIrADxncNaXXW1MOunovjyGCWy
	ahKg631TSEJ0wlLwlXP1XcumXncfE1wVTzRupkb30NP2lDkDx1MvYXpr5XGsWaQG/7sdF/Mpmdj32
	eAHPEflMOeE0/Dzg23sO7Sp9by+xCFYTxYtHK0ikwHHRpdPvM54g09Mp53P7f/TWtE1hbbm5Cfk+Z
	Yeo82VXrB7ujaCxcvmZbPPovekCGzZCP0crQQJdIlveWKl0XhlRAF0IoCVs7mBlQNwl9aSgKicr0G
	bmEvxf6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ZD-00000001UST-1nXa;
	Fri, 11 Dec 2026 17:37:59 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Z8-00000001URN-2mSY
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 17:37:57 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so424622a12.0
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 09:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797010674; x=1797615474; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=Z14LxF3UYWKlMbSAKwFrD75svXyxnJdP4eq9Iqtit6suayveZPCZZFExcCzCT2RJ58
         qE0ZqagYZCGPPXSF1dwpWdOmyRMb6uNwzGs5soKIO+TcuYrkVs4GUDs/OJPX+EEZxyqH
         EUDVXhlV8XLbkplspTzQSm/cMgR4h9W2EHzquUJcyd1kH+g03MEOuDVneFogNeqaDNuR
         urLMlAJ9fcxVUBdKh+p8M0w3xEdVkeBiwNrnhXICSPoxtlhhExJCCnUbPOlb48q2FNeq
         7W5WLyjeE9d1wVlGvnZPWztH8EpFZBFMkN2Sm0/tySiQLOR03RybNw+KPiov7CfM3Q1U
         InUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010674; x=1797615474;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=vrxe8hJxJ+Gj8k4yKzMB9Q+mgGrx1M8AyhSNP8AaNdP2477L2JvDCgFQ1rQzjyHFm7
         gDvAmJ19jt00LS53Cg0XBKb0PT9trwyqHcyGiSaakKUE32KZJlp/sbWwvmlzhs/zEs8W
         kmJSdVgD/8DEGsu3RLblHETVe+Snxp5FcJjWFiTiBvEVT3mMZU8gqC77MtxZMcGCmfHO
         4UpmawUL5w4buPrYz/q+Hfilv/LJ7S0VFhdqBI4sBGU/bF5H8tzAOoT97/VgaXamveEs
         ODcXUZ9EmZiXDB/a8IlwUqfDRCXaF4CPKlB4YH92gfyqQ6V0v/xBhynAJ1ahJbCVI17F
         qMEw==
X-Forwarded-Encrypted: i=1; AL+hErHic1TiI88lBjLwC34i3jl9lOIszQOtxR6F3G521HZsqexKxfRgZMXbHF+x/QVqajK0KXzloyCzybgW0Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEC3BKEBVmSmSI1tTvAlL1i7YFBY64P+jJWD0nLksLiLpsReRoX
	fKqHhDjkC672OYfUUZ/3g0yMg+8O71qHUS4qtaSqelQTbyyTTp5htF/LyQUeOLmq5DA=
X-Gm-Gg: AZFdTZemH2wedgdTHJFzxldO7yNFJYd04sUPNzOl4pFEspxkxsLBFghoZ1yV9J/bW+b
	T4lF5aopFANGfkuF/cvId3R25wx7KpHDjUcGoU5OQ6+NzwAlWU6fGQpd0+VexlBdMWbZW1pH0kP
	GPMcw450fX0RdhbqjjAUV1eWG3wvU/X6RQvMN9ACa08Ox4Pz5YtucqeIey05m0F57y5nNm5bOO1
	NYiCsBq11N3a/cJH8+X+mLIDfyKb7wjo8/EKWsqAeOqPacGkvXnQNcJX5HBjw0aDyefdtcf6+M5
	693UehxHDFc1fulmb9LgWemm/D5x6gpfOcCeAapi6DEbfxR6R5/EGEibUNijrxt50xYv8lTAZ5k
	uExSTqejauyvgltkJ9zQk1HgP4T/xKZ5xYwAKKQrRyH1dbIfmaB9U1EXivYt/z7kkmah/rGFEVe
	htCsfrCXV+NgJB+aT6H+m3E64Qnz9Rjds6oByUecsM76ajBTA2lBgP8YnCxOQzDOQKdNqnu+3tM
	bJtNECj8dSBXEq/ryX7Kvu4XwK9NG3pCidNmVF5LbHwg9noYHZLK8ZFOZ9wft5dAAdmlQCyerwY
	lOlRyLp/yI06s0VfW5fFN17g/0feoCoFoX8jZPdyQnOzCqE=
X-Received: by 2002:a17:90b:4fce:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8ba6e274dmr2479637a91.22.1797010673630;
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf5542b7sm4625166a91.17.2026.12.11.09.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Jiayu Du <duge1256@gmail.com>,
	srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 09:37:52 -0800
Message-ID: <7h7bhfn2fj.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093754_704260_E3EA57B0 
X-CRM114-Status: UNSURE (   4.32  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026, Jiayu Du <duge1256@gmail.com> wrote:
> This series adds read-only NVMEM access to bank 0 and bank 7 of the
> SpacemiT K3 eFuse controller. These banks contain temperature calibration
> parameters and other configuration data.

Tested on a K3 Pico-ITX on top of riscv for-next (v7.4-rc4-26).  Unlike
Iker's early unit, both banks on this board have data (16 nonzero bytes),
the other banks read back as zeroes, and the contents are identical across
re-reads and an unbind/rebind.  

Tested-by: Kevin Hilman <khilman@baylibre.com> # K3 Pico-ITX

Kevin

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
