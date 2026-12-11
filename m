Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496ED606A327
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 01:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rk4EoMO/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/22vyR2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h6wQr+jnvLUplhJPltR8zTGVYhWrvgyJs1V8WuOLPQU=; b=Rk4EoMO/fXp68TfXR9drDLUbgG
	levqYEzWz9FU/ge/V+1gt6rlTOFgG6OidGxnierl2MM+5ziS2GEOKKbQ/9HgJ0dNzSeYC2Rll+wCL
	4vJuOUB4FLBdpCsJKDwCrLAV2PbQkc0rhIEf2DXhckNN5pTZXdFq8D8cbyRADwlb+v3O7ecrVmoCJ
	sPk9fxpmCtoa9pS96TGGYB0t9tAEQhmC0A8Vif2QfE+ErGyYkNHWI6oKAE/FjmKmXK/DccrH5nZLw
	l5Zg4qJdZTpSSVqr8knFfQAleW56KFmIudqZBPfeIjiLWKwePNO5daPPO2BXiouqhGafN/15CHSMD
	fYAx7MBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpNV-0000000Gzre-3hRD;
	Fri, 11 Dec 2026 01:24:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpNU-0000000GzrI-2pzU
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 01:24:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 190A740F0C;
	Fri, 11 Dec 2026 01:24:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0711F00A06;
	Fri, 11 Dec 2026 01:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952292;
	bh=1dughUo8xt+Sx9rMLwCBNoDwB5MWug+c5UVO/Q1WXXU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=N/22vyR2UtuDJT29mgU2db5E0TtdeZkTiCNAdCeHOYMzHNFtrohTtDjI0bpJp3Cp8
	 4uj99IXDCWrWRDkr/hNVvMODu/X5NiQewRS9RVRZrt/GJp1gPMRdi1HbHrQXW8ASuq
	 dk68N6yGXPSF2cd4aCdhVGKe7dlgam/zsaV6AZmjSacECbdlbJ9pr+qszAp7MkQmvB
	 +Dmv05yqj6FR/G/md87AOEBa1iQVt7vuf6e1PQ/teGZHi6Ii1PioQqbhWYBnthlYb7
	 qz/FSibU4iePublkKkJWdZWt+yfW6syyuPYSiPaCSWjNuyDrvSRSZ6xMJnW6G4MoDn
	 dMN2+AVhk1B1Q==
Date: Thu, 10 Dec 2026 18:24:50 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
    Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
    Michael Neuling <mikey@neuling.org>, 
    Raj Vishwanathan4 <rvishwanathan@mips.com>, 
    Aleksandar Rikalo <arikalo@gmail.com>, linux-riscv@lists.infradead.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: errata: mips: Skip vendor extension lookup during
 early alternatives
In-Reply-To: <20261119024310.37980-1-kmehltretter@gmail.com>
Message-ID: <aa2fa7fc-41b2-cfd5-6656-688e10bcba0a@kernel.org>
References: <20261119024310.37980-1-kmehltretter@gmail.com>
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

On Thu, 19 Nov 2026, Karl Mehltretter wrote:

> When an enabled erratum selects RISCV_ALTERNATIVE_EARLY,
> apply_early_boot_alternatives() calls the MIPS errata callback from
> setup_vm() with the MMU disabled. Each enabled P8700 probe calls
> riscv_isa_vendor_extension_available() before rejecting
> RISCV_ALTERNATIVES_EARLY_BOOT, although neither workaround is applied in
> that stage.
> 
> KASAN instrumentation in __riscv_isa_vendor_extension_available() reads
> shadow memory with satp=0. On QEMU's mips-p8700 model and on a Boston
> board with a MIPS P8700 CPU under KASAN_INLINE, this faults during early
> boot before console output starts.
> 
> Move the existing early-stage rejection before the extension lookup in both
> probes. All later stages retain their existing lookup and patch selection.
> 
> Fixes: 0b0ca959d206 ("riscv: errata: Fix the PAUSE Opcode for MIPS P8700")
> Fixes: 2cf0b2992203 ("riscv: Add ERRATA_MIPS_P8700_WFI to replace WFI with mips.pause")
> Tested-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Thanks, queued for v7.5.


- Paul


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
