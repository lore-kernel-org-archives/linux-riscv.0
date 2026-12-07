Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EB3606A32F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 03:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQSzR1Kb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si0bn3gz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qJ3XgvqgJxfOvkCUBIQSrkuAj0umwJqVr9MeRBrlA0o=; b=MQSzR1Kbrhp/uVnyOYY7bm0rtJ
	QjHSw3J4jJnpkqv3B/aDNc9+13EtoxYpGRpkw0pEpnP8vtVPsXZ8IjBIkZa5EsCh1rUVrUtAUu4pA
	BrgfJBIOEAp8SNJ9xmCXfb1MDW2+/eIJ6y6ZDETwZtyrIVt01hGPtdtQjG1/Z5bR88osii71xCBVy
	1Jx3hOew0aXd0aPk1UoDD/DNsw1wI9ZvdQCFVNA8UrXbZ10IZ7+r3NBqw6FzcTOBpp17Xm6yEob56
	vVT5sASDFukPe4pkL2viBylSWZqPRUGPS7QQm6YAyRI516wEoqISvUrKeu/Nagmpfz8O5gZW/KiHC
	2bn6DNDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPAW-00000004WVG-0TGs;
	Mon, 07 Dec 2026 03:13:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPAU-00000004WV7-3Tz1
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 03:13:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46BC944DE7;
	Mon,  7 Dec 2026 03:13:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4621F0093B;
	Mon,  7 Dec 2026 03:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613214;
	bh=WzM3DZwF24ObhlSLfemuaZp5gjcz6zJR2vYdAow4DSY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Si0bn3gz/26Yq0+EH57tpp4C2iMO03uUKxTRfbwkMkuBqON8c83+EBq6lk0wOVEpO
	 7qdyXmh5Mw9FSoH7v6H6664lPsFNsE0OXn4CgGYm1c1QfnMXo8wuRHMptSIHtghPzE
	 AofcvpvPiW9v8jUk0+kDyVVeSlxl+g9HJI9cD6BOL15cInWGs1tDggdFz7BdH8MmHG
	 n0bw96ZY8XRzkB/8cBRxP4KQtFIWQ91c21HP+lCUwKPOXL2cAZn5fFMfEjV2iyOstP
	 sQSqQ3cBPdBupdWrUJ4syI166HVK7ux6XPerBE+DuaPVhDkGIg35iLDQY7iXxiQ5jp
	 hktsmRR9pun9w==
Content-Type: multipart/mixed; boundary="===============5002509378178249333=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a0e4739a2f8419f78aee9bf4ebe5f4c631bc5d47fb7c926f29e0af752153d8b8@mail.kernel.org>
In-Reply-To: <20261207023553.4591-4-cuiyunhui@bytedance.com>
References: <20261207023553.4591-4-cuiyunhui@bytedance.com>
Subject: Re: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
From: bot+bpf-ci@kernel.org
To: cuiyunhui@bytedance.com,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,dennis@kernel.org,tj@kernel.org,cl@gentwo.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,bjorn@kernel.org,pulehui@huawei.com,puranjay@kernel.org,broonie@kernel.org,cuiyunhui@bytedance.com,dave@stgolabs.net,david.laight.linux@gmail.com,jszhang@kernel.org,tglx@kernel.org,conor.dooley@microchip.com,thuth@redhat.com,ajones@ventanamicro.com,ben.dooks@codethink.co.uk,rkrcmar@ventanamicro.com,samuel.holland@sifive.com,zong.li@sifive.com,debug@rivosinc.com,seanwascoding@gmail.com,andybnac@gmail.com,menglong8.dong@gmail.com,cyrilbur@tenstorrent.com,wangruikang@iscas.ac.cn,atishp@rivosinc.com,apatel@ventanamicro.com,arnd@arndb.de,nathan@kernel.org,nick.desaulniers+lkml@gmail.com,morbo@google.com,justinstitt@google.c
 om,qingfang.deng@siflower.com.cn,linux-riscv@lists.infradead.org,linux-kernel@vger.kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-arch@vger.kernel.org,llvm@lists.linux.dev
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 03:13:29 +0000 (UTC)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5002509378178249333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv: add common helpers for preemptible this_cpu operations

TL;DR: Not a bug, but the '.option arch, +a' wrapper in the new riscv percpu
AMO helpers may be unnecessary; only the Zabha callers might need an option
string.

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> +#ifdef CONFIG_AS_HAS_OPTION_ARCH
> +#define __PCPU_AMO_OPTION(isa)					\
> +	".option arch, +" isa "\n"
> +#else
> +#define __PCPU_AMO_OPTION(isa)
> +#endif

[ ... ]

> +#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
> +static __always_inline unsigned long					\
> +__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
> +{									\
> +	u##sz tmp;							\
> +									\
> +	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\

This isn't a bug, but is the '.option arch, +a' wrapper needed here, along
with the CONFIG_AS_HAS_OPTION_ARCH #else branch that exists to support it?

arch/riscv/Makefile always builds with -march=rv32ima or rv64ima, so '+a'
does not change anything for these native width AMOs.

The Zabha users are already under IS_ENABLED(CONFIG_RISCV_ISA_ZABHA),
which depends on TOOLCHAIN_HAS_ZABHA and so on AS_HAS_OPTION_ARCH.
Neighbouring code in cmpxchg.h emits a plain amoswap in __arch_xchg() and
writes '.option arch, +zabha' inline in __arch_xchg_masked().

Could __PERCPU_AMO take an optional option string so that only the Zabha
callers emit '.option arch, +zabha'?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47737943077
--===============5002509378178249333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5002509378178249333==--

