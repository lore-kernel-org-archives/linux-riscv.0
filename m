Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCBF606A338
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5AS7ZCnm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d+ppeO46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W7DhfA/BZ88FEYmSi+n2uaOZoGAUUsCa1yN+6lUwgS4=; b=5AS7ZCnml4pEPsS9pWBt+Uogvr
	fanay0WI3oRD3wsyGV3gAXfzrvjUIlBx+z+/mEQKxao5sl/MKmyyMnHRofbBexW9O0+fOYsHO5pfn
	44NQktjB+imq1U0Jis2wUreJ2GTGKOmzTC/UARx3dRyTOt4Vi662Dj18/Ab7LP0s/nMexS4rwyZ19
	NGMIfOQ51jM3DNeGY10g0tTp8yra4n0/NLkLFdJYSg8KN+cppf+RtDcfQZOilIq/nYkO6vYDRn4lQ
	4dP3AsLo9FyzPkYi3VysIP4zjBohFMKi2rLG8SYtdz7XnUNc7B8KoBxqWidz2LQ918GExWkKMmrj4
	SVtcj0rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOdx-00000004Rzd-1U5W;
	Mon, 07 Dec 2026 02:39:57 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOdr-00000004Rwy-3EqR
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:39:56 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4830257c88.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611190; x=1797215990; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=d+ppeO46xU2Oc3Pz8vaXgajgKT/Jmn1EKoB1XnNEJAnoDkWvfGmSEBY5VRuBcDjHQ7
         j4nJqglROBSjCow4u8/CRs9gxi5PXhK9ApC9xJeGo/Ub5QlhOzi/8HwFmGwcjWBxXKv0
         J4RFA1Qis+A/d9SRslEmIqWAPC9c4r8WlMDpYKZVKmBCeCPA9NE0FotLfe+JFkrcifHa
         /DDbtkZYzPJG0nZJXOpFXA8adpD1PW7m/Ye7tMtdEM3eteNoC//BGD1x4rM64ajuY+QX
         nNIsVT00FiXdlhkS/5z1fy3gbNFLAvrPISGFNlHsX6wtWNysEvK+ffeDB8YkjDbO/1OO
         6xCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611190; x=1797215990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=ba0rrUf9FIFOxvo/nxixdZ0OQBoczM0I0Z4EezfKH2ybFCBRr2O2FpIKnui2wjzVd6
         fdt/DicBRfu3gOx9WjIJlvscFPE5QHtGUMN/4mgDbR3d6ML9Rvi6qI9jvcLcPYkHedgs
         voqFWpgI9TlFrI8PnDgAP8s5lxq2+jxj5gHCZ2/TxVCe0HfSZ5gEo9z9av3hR+kHIVyP
         EIgZV5UtHPPO2DJfK4WpsKGiH0vy2/zzy6uHVvzfOayduZBwUyjw+V8RhaUeP35QJN6M
         PbTejP2VgzpVCE399nW/WGUze/WK2AFZLA90bwDJr3HDkaZW09gqagQ9JX3Xz1WJTGkA
         pkZw==
X-Forwarded-Encrypted: i=1; AL+hErGPpVe8TzDKcO27loAGIQZ7356NVqcV7ofDe+tB+kbL+l47/asrr0Vjc2Yj4hEDn7Zshn8gaMe6MLoI7Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHhVtCwL6+InJ5EDVgaJqZCRE8EEg5v6358SoDOElmqX/wJ/pWU
	P7DC27rWOMdzPBuy5x84eKg2AxWyXo13pEW52OGFjcXn4o+2Ibaa6dQw7azps+h07KA=
X-Gm-Gg: AZFdTZeU2wUwhj/UAl8hX82SJTt4RZXTWil6CgJNZbFqkz7L6QWQTsQHQarbMKnYSov
	jfQhcMK5/cQ+D9Pbgve2tvFmwSbVzYBIOFrBd/y5eOoRi4MzFheE2uUckBuxiCcwJGk0vUZe/76
	mkfgL4muXAIS/BHLLiJN8PViUj+G1gtiWSXpy3umMWfycxuqUldluRDCRFFxknPLfulNkddVSu+
	IZsLFsSWLYgE5bYyyuwJtPLmwBQr9c/MbMNUdmap36SzRKUgkjQAyf5M3v1PpFdHw+ANhVB8X7s
	c6d5vITLvNKk6XAaejWS54CbdZvrszvJCOVF/+8FW4GirURcVuTlyJZZdC/M1nNl4tkWZOfwiLF
	3sXvqMc2lEjQueSoT/UVpsjaFm64Oqk5geLyCAxbAU61QvrpmlyWENLeuNTz9RVH1mcHSH0kZHf
	H8SFIxLGS8tZLomz3jIETI8tHgyP48oMBLTyYsM/F1Z+bpzCBMpnU8edhUnRp6/kAmIRdWT9E5O
	WaZnvorn1bDowS70kfIhyqK4nD518sUX5zChVtkQZKtqxns+bHV5VkP20pKBgFgBAIeScxL4+qg
	3Lq7EF00If/XKjAiSzaR3GJcZeECZsLoRBlflsHAMRPtLPVfIqNrlvWHYDuqATMaNjDqCA==
X-Received: by 2002:a05:693c:88c4:10b0:389:9f1e:2354 with SMTP id 5a478bee46e88-3899f1e4bdfmr1352254eec.34.1796611190011;
        Sun, 06 Dec 2026 18:39:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:49 -0800 (PST)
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
Subject: [PATCH v13 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Mon,  7 Dec 2026 10:35:51 +0800
Message-Id: <20261207023553.4591-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183951_816086_1DAC64E9 
X-CRM114-Status: UNSURE (   9.31  )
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

Apply the recoverable per-CPU address handling to compare-and-exchange
operations so they do not require local interrupt masking. Use AMOCAS
where available and LR/SC otherwise, keeping the API usable without
optional Zacas support.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 126 ++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 18dcf921814cf..fc8b0c69e13f4 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -289,6 +290,113 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		const long cmp = (long)(s##sz)(u##sz)old;		\
+		unsigned long rc;					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sfx " %[rc], %[new], 0(%[addr])\n"	\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret), [rc] "=&r" (rc)		\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [old] "r" (cmp),		\
+			  [new] "r" ((u##sz)new)			\
+			: "memory");					\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_CMPXCHG_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d)
+#endif
+
+/*
+ * Use XLEN-wide masks to clear the upper bits of an RV64 sign-extended
+ * LR.W result before comparing a high byte or halfword.
+ */
+#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		__PCPU_OP_CONTEXT();					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas, +zabha\n"		\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
+		const unsigned long old_field =				\
+			(old & field_mask) << shift;			\
+		const unsigned long new_field =				\
+			(new & field_mask) << shift;			\
+		unsigned long ret32, tmp;				\
+									\
+		__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"		\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n",			\
+			ret32, tmp, pcp32,				\
+			[mask] "r" (mask), [old] "r" (old_field),	\
+			[new] "r" (new_field), [inv_mask] "r" (~mask));	\
+									\
+		ret = (ret32 & mask) >> shift;				\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_8_16_CMPXCHG_CASE(8, .b)
+__PERCPU_8_16_CMPXCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -352,6 +460,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -359,6 +483,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
