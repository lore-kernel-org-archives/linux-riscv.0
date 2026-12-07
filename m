Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6CD606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sh1oV523;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JvABlDiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UcFYfEvdkmBejFQ3/BBHG3bBWSwk4/SDT7bxXV/Kt2A=; b=Sh1oV523y8gUJWedjt7S1GhOu+
	3RMbntrcRznUvMgNY/ZwZK1rU6SiPSZDUlUE8jFfEDlHnaOa+LKpcuGXoa1gkc3JYJbSNpQbK45rK
	4gGMubJD+7OAjustcTrxNx0SpuefZKTwaGue/KQZXl4lkV4uIGktXFHGI5J316b3My2LZh0NQRU+/
	jTtpg5XZGzLrAwJn7EUgIsU/dflYjA9sq0jKtakmgU+impi9WP6mvRPoqu4T0IJOiuIkUid9md4rj
	U9Af2QHFpgDUNnwSqoDOmXpaNF8X3DVK4xb9PIpgo7jPAa3KboYz75LYVNEt5WTjRgFuaoT+FhjnD
	KBkkMjWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOdg-00000004RsM-10Sd;
	Mon, 07 Dec 2026 02:39:40 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOdb-00000004RqT-0QXE
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:39:39 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38747f42472so4630010eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611174; x=1797215974; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=JvABlDiIF0aL+84kvtD8nCf9s47DsHiNieNdbLuPVppm3yjBSG03uvbStvAU0K/zGs
         S3HE//QSJT1SbKSLkC+0zFh6hu9XpVpW5QdFqiVyQG9Tv+o8DSJI8MeyTjgia/bRNGf0
         aUSPG39Wx6HjoGFvWjoqr9AnCsatcDZTTBAYFuWGDBq8xtohz1Y6kyoWKqyvp0LD7fEr
         TnNLYfWE3XEUu/5x0saWGVmgsg+zgYGw1dHHUdSfJ2S6eeGXBGZscUaKlzaD6wurwxou
         l+oXfkl8hZVOnUMCnXExOsq5MkFFdU6YWf8wpYTNd7l8ePutNgMH99kKpK8u5oI6k5qw
         bkuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611174; x=1797215974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=0t9GmaYoeX9OUCr7mYLEXg2Q5iu0onr322gVf8ow4dT0x9MVv0jPge1HohDy+PCoBw
         UFdX0OSmfG5jbuF18QugomB2IWuI4nijqIX9JyP5eJ2LQOG2x49D9STmLjm34FnatcFB
         jOQ2cZ0hL6ynuyRtNqhfCGbTKkdOhwX36L2VMSovm3qKXoi8VE4lVyYw9gi+ZAf9SjLh
         dp2xQThsLqLK05CVBJF2VlCkhX9U+WATbGnxDqGbm45bbp68Ouzu0kjwDHhCR93iFJjY
         4/ihKEkww7vJqxIdCELPQpF72p0RfQTx0T1Bg1BO8GbJiIf0+F53kkhlFUyJawu+QayR
         nBBQ==
X-Forwarded-Encrypted: i=1; AL+hErEInncwXbu+JvTUorOxkcnYYoYHF3QDtZU02c7N9hX4QYiASz7kLbSZ+TC06DZUVXphicQxJc+YRsrOJQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEsMYZMCIZ3S1CMBAbYxhjrk6zPLPQwqKnegZb+N7CRu/vqNVPY
	QE7LbyAwI8CHT9Dsfe9b2bvpA5eE8ba8ovpW7oHZ/h78DZsgo37xNkltlnpoga87yiY=
X-Gm-Gg: AZFdTZfmtgXm1J7CUpqltrjoUcuLjn6zTI5Yd3wyLfiXT98G4dswziOjGHsqnB3+1Jw
	CNHWipsRdb+trjxgFRzvAZSu0pxPzwndHt6LhDFbgNBInjAfecN/gxbQsAzV8+OPXaMQnQmcHLQ
	MF+IIY/ZrNJ4V39MPOjPLt0aLsoXlQOJObrVtLKEKVVKGoQzeTcTYdm9/J1zbmfroEkHKGGLo4W
	SnDUUOlnhlILYMkgYbbpUlstC6LoBMQjEDGFfKgf+tAJh+bQ0QK2MsVEQhrHSW/DTfKe8uoPnsJ
	Rred16C6Yo3pVZwREERTNl7j/qkhaMDgmGmI0o4cyPuxKadRuRSo4Dzhy32ERLS6KicSvTeA75v
	zHOLsUki/3wfHLwnHx7gkm6PIMKNi7cUNeu+xp00pFk+4BG2Xy7hc2lJhfPi2FSTXxQwz4IqWqg
	NBLeZ1XC2cOSPgEZwumzMD9nG02Dle7YCb0BmYa/rsdzA4WLxcvKNeJijKI2NFgvV7GrNeBk1vl
	wpx9CuLq5ptwVaLkFjxrBkmI84IU/zM81CyrsTJreMHNzf477ThNtJkaAFuky28WAMIUX/1MyD3
	UzhvM7+neA7s6jVOSyaUN7TVIIY47CqTWkqKwKvHVzY6x7qGTKZHFZvT4DpLvpfbcl4=
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr8082101eec.6.1796611173751;
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Mon,  7 Dec 2026 10:35:50 +0800
Message-Id: <20261207023553.4591-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183938_526231_35F0793E 
X-CRM114-Status: UNSURE (   6.77  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cda5c143a7cdc..18dcf921814cf 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -245,6 +245,50 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(64, .d)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	u32 old, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"			\
+		"and %[tmp], %[ret], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[new_field]\n",			\
+		old, tmp, pcp32,					\
+		[inv_mask] "r" (~mask), [new_field] "r" (new_field));	\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -297,11 +341,24 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
