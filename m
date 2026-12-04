Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7AB606A330
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D3OyQ4+4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gqkjWpfa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Df5p2cDJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zp44sObhRr7mD+aXUfFwTeosInN0sLcUIuIwS9PYFeY=; b=D3OyQ4+4BDi5p0/rFMOC3bY0ce
	mUfwR4jvI6d6VQ13aOdi9zkkGIExNn3DW1zGHHye0/XpmABmabkREp+9CET+QQniMNs0ZNkHjaaRX
	jNytj2pZsFNIk/bjo5gznefmPokS8TKOzSrXHrJrefX23HAhGZOsb4h0DCr6i6rUuTDARZ0WdmJwi
	puVp/ifuuI8375+udYUEoiRPeDRiP5E025F2BYqKY4eRoyF70TczkECi4bKU1+/AuTskfz22Wjq1b
	tBXSAb2qfftmrWzLDkaUFHSROitnD7P/11FjYaThbpnR1/w81rh0Hr11EY/qwR11SwqxS+/S51KPV
	gJSd3Dag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBM-0000000HGjl-0ybB;
	Fri, 04 Dec 2026 09:02:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBL-0000000HGia-1g39
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 09:02:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:To:From:Sender:Reply-To:Cc:
	Content-Type:Content-ID:Content-Description;
	bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=; b=gqkjWpfamimOAHRuqsXJJk5oIg
	QU1S0CTjNWOxCDXsy5GqtPnKZN7GIvYTqTeJUKlI6Bo1uDTpcJzrvMQsCMpE7ymwN7ixbWr1U790o
	5DIC+XD1TBf+xFsPFIWkrdbPcuF8zCc6OPj5W9z+lH/pkTkxALbfCUc2tk2roJacbSYTGJ5TkDhdX
	M00aYt+LJnPlfexfr83n4L421poATKA0UaaSHJv7TaWpdN2jVmRe4v8QNhK2zwQpAiy/JY4f0S7p2
	fUkk7BjOcAwjv2z89Gy1Ul4zPa8Jkj3quVQkaKf9YuKyWWWomsa/YPC590OPaOHTDoFD4Jjyzk7pE
	wdGCz9xg==;
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBI-0000000EC0O-2za9
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:02:18 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so424469a12.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374934; x=1796979734; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=Df5p2cDJ0d4neyxooDlsA/MqnKUnxYYLBEewrre5kQPBwLdVZdcder4BTb1KxjvXkw
         RYX2TbyZFaaYLYnG2tTsF43l8SkGCSSxe3UEYEeEDLjNW1nCfKGfvQuh7R0DMPUZqRbV
         KyHAEHj/C7dE+StQNwgEwwAnT22d73b8SB8DQZQgWA3KzTugpFwyTP4WsGvHLUmG7UP4
         Mdyo8INyylRWGZiQcWsfMxQPxU49VVr6YgjAKL4A/tILk1rUDY6tBN2UGC+jrOlBw2zJ
         tM/ddSbFQk8dVqBQtOrXDbz2AxTJxgpbR04Wq2okIspNWpaOiKmdeyiSyi0xHRC6EBI9
         3TnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374934; x=1796979734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=2DK9AJVf8wCkaUS1xge50ZIv3j4i0NgivZtbHYVuS3BJnTzD8Xc+TvDsvcWGIXZRrN
         I1hYlJIvM4kXmWtFpQOlS1a5nDUbhiAweZDyzJx00c6V1z4WH2fGCnQq00oWLMOFzSJz
         iiJzCC5dnpE3XPLGA24FsqzyzhQTEZK+0fhXiNRjKspUt3Xbw2GXPS27Ahco1BC20Eno
         Cl18EP9s0ynipYHiQ4ZzkBZTkVPmJDaJaqcBc1grlAP8Lu0XkRQrqVqXdFE4VvJWqV9d
         tg/1Ic0nYnc3bS1oDkPBQepuLn4v7zBYnYbOWDmQf8ghb0hzvi4f6tKPcSHvvvEY32xU
         hKxg==
X-Forwarded-Encrypted: i=1; AL+hErELELZV4+7oqcOyqF4B4Zk8eP97/mdJNXvF0HdTbCA6RPTUePSs5r1kQtJhxNZtj21KnKh9yHrDIlToKw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+tTqo5IZ+l0R7CbMF/727WuWOzEadZMH7sFMmx2N+5i3Xz8Wau
	d1ZKbGpxMwkZhfMyBVSwKK5+k/Cm5giIiB6YJej2WACBqMVX2syMS9ZCSpOdibIAg8I=
X-Gm-Gg: AZFdTZf1UsqyC+bjN2O9Uez3lwUaq4VMJSgn31SAtD/+6k2GkUVaQ1mfu2k/jUjlwpu
	dU4fT0gKAqRMxOv1lcPdJMmiBwLkEC6sKX3Z4Me3O3H7gbSqOSTbYNRJi46OU43+blqtxeVo6hC
	m+7I6P9bl0gdYOS0FQF/TROSetuwGZzFTToltDCBAWlgMxT4Cz+e/mn0vUjNhfP+0uZVO1yJgs+
	OWBg4VPptCARIf20VAblAnffP59M4BmTXL5sFa9kVugxsb/Rv2BrxPPVGRYb01zh65LPrScJclL
	+EH20LXBnoCQzT4qWh7+uJKunwJIUxwfpG8txdnMk0biIJkjyRxTB2uKl/madXoX8DTv7lrkDyp
	yIsi88KZHknLbfUVcpJ2kK7t1YzycJycm9Gj+4WgKz4oNN2Yp57juyELZzFGk/oQmE4hhI60C4a
	+XrvTfuWVmPTKHSuQvgYtf2uRKhmpSM4/KXIjAIOabYHdwamv+krPbeJMIKVBq+W6gd2ilo4sgr
	HGr5CaUf09pFBoL2DFNr/Groc6KkEnRJr+uTie3f/YDyWUkUhtX7jKXkbh6IPTh+mLYx/tWN0Vv
	BFAOzNJmVXkfhUmQNxu8aNQ9i7wRj5UuTCsQxoC5Y1Xr7SHwjxDrcTyHh3rCYyXk8Wwc
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr964006a91.59.1796374934174;
        Fri, 04 Dec 2026 01:02:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:13 -0800 (PST)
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
Subject: [PATCH v12 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Fri,  4 Dec 2026 16:58:57 +0800
Message-Id: <20261204085859.42277-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_090216_726640_7983B4E9 
X-CRM114-Status: UNSURE (   8.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d669adf3530d2..f8d174a5cafe1 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -415,6 +415,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END(gprs)
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -494,6 +526,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
