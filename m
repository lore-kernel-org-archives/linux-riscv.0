Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C4E606A32F
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MkjH1hYx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1RqdxH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=98eh/rX2GEuof2sdnpQQFvuY8kxU4fuR9Zrf9LgskY4=; b=MkjH1hYxIX0t2AFCwMOBkxK0SZ
	2ch+RRVEYiai0iILGqu0QO5sCjB7eA0XMH0q82XnfPdHhPRBQWu+6bk9vXWgXwFJb7+ruSdaTlumi
	1RTr12Dk8kaX3zEhRFY6wnvFfOLDYB4h14EBkyyHkNvscqbljHKkGe2dPX6wj0REEFgYV03hvbNTQ
	/MqnUIgfACe83vqV74WA82H/jVU1Bv8I30eJXLfoFiyccwmiqtjY7xNk3DRHn0o02r92HHAVZnwlD
	wMVjpfcR2aYUUBg9Tl7QyBLz1mdsZqYotjFYRG8w3xlVQ1Gmo7mZNkRk7Qh8ArHXHsaQigYPo3XRB
	f5jt5SRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0M-00000005eOA-3puA;
	Sun, 13 Dec 2026 20:17:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzt-00000005e9H-0Fzq;
	Sun, 13 Dec 2026 20:16:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB98844E0D;
	Sun, 13 Dec 2026 20:16:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27771F01565;
	Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193000;
	bh=f5y5YKyExVyMsJPzrDRHccwdfNVRNSK+rrWB9kEQZ+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T1RqdxH3nbAlcyceSglxsd03UlHd6lE3Z61Mntahxj1TPphVsekhDA53pcg5cn+q3
	 v6CdAZLzY4/l/Ib+tFTUgFBKaASoxMsRrY5j/KeRElLNWv5R4AhNXfVueyXgEq6RxW
	 f8A7HxFE8/kYAIzLKIT3APtlnOYV25rabcgy6i2ooMr9crouokBaNj2Q4c9Bw2oz+g
	 gdhBOQpPaUBAGsrCJlZ/i4OXNzB6bQ2VwcvOkM4kywklkSmTAI2AajhU3ESco6Jh/8
	 63Z44A031G9M5YbXoHyViK5WX1F6+YZZhOcXybSb8co4Ff4BSN7RhcUy1evqVDK75o
	 3RpZazyeJ+p4g==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	palmer@dabbelt.com,
	pjw@kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	cyan@meta.com,
	alex@ghiti.fr,
	emil.renner.berthing@canonical.com,
	masahiroy@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u-boot@lists.denx.de
Subject: Re: [PATCH v2 0/2] arm64,riscv: boot: emit standard LZ4 frame for Image.lz4
Date: Sun, 13 Dec 2026 20:15:39 +0000
Message-ID: <179717961062.1334241.11443982487283503419.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
References: <20261124065650.1968930-1-leeonion.muyu@gmail.com> <20261126030233.2546274-1-leeonion.muyu@gmail.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 11:02:31 +0800, Ping Li wrote:
> The shared cmd_lz4 rule in scripts/Makefile.lib passes -l to the lz4
> tool, producing the legacy LZ4 format (magic 0x184C2102).  The only
> in-kernel lz4 decompressor, lib/decompress_unlz4, understands exactly
> this legacy format, and all of its users - the self-extracting images
> of other architectures (which compress their payloads with the
> *_with_size variants) and the lz4-compressed initramfs - keep working
> through the unchanged shared rule.
> 
> [...]

Applied arm64 change to arm64 (for-next/boot), thanks!

[1/2] arm64: boot: emit standard LZ4 frame for Image.lz4
      https://git.kernel.org/arm64/c/d5afcc877f1d

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
