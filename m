Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7FC606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 09:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vZsvj38Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElA7E6es
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ewkB6W6QJt4CiVFf6IL5qG9c0BZTFa9zbW9tPK/YwNs=; b=vZsvj38QAB3fWkS26eB4s1IeGQ
	HRsPRTw9GMxWrHdq81pXqA/Wgnced54OmIY0tn1Eri8jyfXXkh0l1dJsZTFWKGO9mnH5VIz+zAV51
	cKBZWnRhjYDTQ6YuzlhaFQdIkZQMA/uKjv5cnuAQkcMrYZZxo6IM7oPItfyEz98iKXJkXmI5D6WLG
	hOL3831OEwDHFfSb62zHW7O6rF/QSLOeGOIynbxctJo0D3MsKoiHV+ge50vT7p8/9Jac3la7RVezJ
	UHCjh0Z37zxeJDM0VemibF0prEecR8qLn8DcaPho+iZz6wObiQt79Jmd+k1bQ890WWgJQ0dXOoB3B
	yUd7KUtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarBo-00000008a01-2lt1;
	Tue, 08 Dec 2026 09:08:48 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarBk-00000008ZzQ-2kuu
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 09:08:46 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso38311295e9.1
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720922; x=1797325722; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=ElA7E6esEq0/0okIU8rW90z57p6gif4x5bG61IjMZtHNCuvMplae5s1mXHB1o1PYrN
         rbeYYDUwpAbMHQyg8q71lC7MNXVH1ZyausWZD9iwi9mWnjvJmg6/n2+6IlLIF3Txhv1i
         l48ecWQHBhRGv7WVMme3snBm7u7NDa1bdrF6K2wdgJjMysGk6MxSuIjNbPlOAfHEjAKz
         HGj5kbiCa6rcCRk4F16Faa/HGYaP1Dhq+W4yCR3GDt1NnuwgcN5cr5VlVcSrlpVHXn4u
         CRveq7bvbLpJ9JAT/FqzV3GGbPo9AqJsiv5FJYyjnE3cQCRri2KHeyHU8U/lWjHX/D6t
         G9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720922; x=1797325722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=NaLE3mojca14R7qhPrR0oiNQnPu2q+CStfR8dPBscFiKpnrMU/1g2mNUs587AMmLdz
         TvZGXAuujdld6tyFjBmWhvABqkj5UKcvjjSHZmwm8M5ygQTb1g3Kv0dYa2VEHZNeINoX
         2aHxZpi8kDlaoKWT7lebaIyr9+ujn9ylA8m0KD4K46aNuXm03SKe0nwu2a7X2ZoP0uXX
         jU/V/3fdgiOkhuCRwl1xAiHkz5XKQYZroxafMqAokwxCMVpXH1IS9AsOORDpKz6Qv+WK
         iPScOhXrNqa3fKrXUStDZmkw8mcI4VhDTu24GObqZAI2xk8KJoGysTiqivyCg0Sq80qQ
         HTrQ==
X-Forwarded-Encrypted: i=1; AL+hErGh6VEciMMCm5Wd00F2kF+2FlxJ4Y6ydVW0pTDIsi/IgkxTxLFgBlktDwPh32EkEEaZ7LOptKA1owV7KQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+4qL0uVbwxZ81BxRaXsD/FTqnjMuxZqW8oTp1RhKB4pO9/z5u1
	1JUyApwejF5/pgzrhYdGdAxMBqz9QiL6AZFy3tsQSQ1oeqWVrhhGGlIM
X-Gm-Gg: AZFdTZcWslvmGp7r1RULOuIJ0EWoHL1rviB6zc5OTsrEuYkDxRQ1hxqCO7CkTUsO6/g
	W9aUIgGemV55kCp5clj0kvkYyIjOnvAh867gXoBzwR8N+S+Whtn/RsgQ8xUYIMk9K6N3hV40w3L
	RPW7XkcuhNegO/EVxniBj73jklChpYqKHPo78QPnsUL1B+A0strERToYTyHJE/m8nMnUXUCySg9
	1wS5QNh+MDwKeg4QfA1PxOE+PLulP87SUyAHpaucSB4dpzUbJUHrjKbiANAyBfGJgS3HHqF3egd
	mDyUT0Rq0qzj1Lk5br+/PHW6iXktfcAM3vK1R4R4UzT1WWqrISVMdfIo/3VoHzxGKkZCc4j0HZA
	qQNDBLxAMYbCSr9NRMbJOwjvfHhmMfB4516jGwh7BLxOpawQXxdzm9apjUIeO4gLr5obxcp1NDN
	g2Raoz+WoRL1JZj46OUFaqjc4+B21ozhsSuCnhXW6lA5ax416KXe7eS572qdxD2a2hvm66I7N52
	caq3HE6V2d6jjrb77/Ho4gbWqiIJlEQ8ftulmqJZk29ineuknzDLgS8A8tJS0gBJH//SwJsGx/f
	S54bpe9NnybKyZCckK+4AqQcGn1Cl6FScZm/VOlkT3Y9E6ghWyCcA91pD5+o2p1J
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr246680285e9.35.1796720921501;
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5efecsm63935705e9.15.2026.12.08.01.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Date: Tue, 8 Dec 2026 09:08:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Yunhui Cui <cuiyunhui@bytedance.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
 puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net,
 jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com,
 thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
 rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com,
 debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com,
 menglong8.dong@gmail.com, cyrilbur@tenstorrent.com,
 wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com,
 arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com,
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Message-ID: <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208034923.62248-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
	<20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_010844_766979_EA5619E9 
X-CRM114-Status: GOOD (  17.13  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 11:49:23 +0800
Yunhui Cui <cuiyunhui@bytedance.com> wrote:

> The native-width and subword AMOCAS paths duplicate the per-CPU address
> handling and operand constraints. This is a cleanup suggested in review,
> with no functional change.
> 
> Factor out the shared assembly while preserving the expected-value
> input/output constraint and helper interfaces.
> 
> Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
> Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> preemptible this_cpu cmpxchg operations".
> 
>  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
>  1 file changed, 24 insertions(+), 27 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> index 275abdd1c5a76..1bb2d7e5d992d 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
>  __PERCPU_8_16_XCHG_CASE(8, .b)
>  __PERCPU_8_16_XCHG_CASE(16, .h)
>  
> +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
> +do {									\
> +	__PCPU_OP_CONTEXT();						\
> +									\
> +	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
> +					pcpu_offset)			\
> +		".option push\n"					\
> +		".option arch, +" isa "\n"				\
> +		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
> +		".option pop\n"						\
> +		__PCPU_GPRS_END(gprs)					\
> +		: [gprs] "=m" (__ti->pcpu_gprs),			\
> +		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
> +		  [ret] "+&r" (ret_arg)					\
> +		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
> +		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
> +		: "memory");						\
> +} while (0)
> +

Don't believe everything the AI bots suggest :-)

This adds back hidden arguments.
Something like:
#define AMOCAS(sfx, ...) \
	".option push\n"	\
	".option arch +zacas +zabha\n"	\
	"amocas" #sfx ", " #__VA_ARGS__ "\n"	\
	".option pop\n"
with the define below then having:
	AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
would factor out most of the repeated mess.

Although for grepability passing amocas_sfx through instead of
pasting on the suffix wouldn't do any harm.
In which case the name of the define could be more generic.

The ".option arch" is there to stop the assembler rejecting the opcode.
It can't matter if all the possible extensions are always requested
provided the same version of the assembler adds them all.

David

>  #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
>  static __always_inline unsigned long					\
>  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  			   unsigned long new)				\
>  {									\
> -	__PCPU_OP_CONTEXT();						\
>  	u##sz ret = (u##sz)old;						\
>  									\
>  	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas\n"			\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
>  	} else {							\
> +		__PCPU_OP_CONTEXT();					\
>  		const long cmp = (long)(s##sz)(u##sz)old;		\
>  		unsigned long rc;					\
>  									\
> @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		__PCPU_OP_CONTEXT();					\
> -									\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas, +zabha\n"		\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
> +				(u##sz)new);				\
>  	} else {							\
>  		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
>  		const unsigned long old_field =				\
> @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
>  #undef __PERCPU_8_16_OP_CASE
>  #undef __PERCPU_XCHG_AMO_CASE
>  #undef __PERCPU_8_16_XCHG_CASE
> +#undef __PERCPU_AMOCAS
>  #undef __PERCPU_CMPXCHG_CASE
>  #undef __PERCPU_8_16_CMPXCHG_CASE
>  #undef __PCPU_8_16_LRSC_CONTEXT
> 
> base-commit: 3e9715c757358569d1fadd1231c04667139d0055


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
