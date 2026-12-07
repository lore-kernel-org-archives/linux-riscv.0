Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF721606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oe954ymJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iwWMyiyW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JfAnE394bfphaNpDsED6DXbMQcxo68neJ7lWGbuL7OM=; b=oe954ymJZvxNar7N7C9fYnV4J4
	AkBz/SV7lpsjHcdPegbuhxvmZ0sjYK6Q8Jb71BQlRPuySwMn4UHvRe6XLrEYY+I37hhWPDwVMdCh9
	LHimg1OEE8XSAHAAekt/NMauI6lIPMoVYCkuWYYyOSQlLzrv6D44OGx0kG3T0IijdgCWl8R8dimCp
	O3uZbC4+7/i+3m6Cw0VnqX6qY4hg31pgjjK/EMA2S2MgqJa21B1RqO2RLQx39pvKX/R766SDmiKIV
	ubCniOpDD06Q1eopJWijk91kQ1QXTR0aBhWyWyJIHLilluCQoW7VaXuZcFfFw2CcS2WL2H48VbN7J
	Pnf5GwKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOd7-00000004Rd0-46PB;
	Mon, 07 Dec 2026 02:39:05 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOd6-00000004Ray-08mH
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:39:05 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3874cf36e63so4335052eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611142; x=1797215942; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=iwWMyiyWV/q1Fsc0nGUcWGBeGp1LF0f8P5eoDHqfUmtfJgBY7DvLbLCDrJJLXpqj40
         aMaf6+CHxGWc6wzk3E/aGJfYx2Sf7RqyNaarEgaq7QZLk/tRbBZTUL+xoYSE+FMot51W
         SWgqqx4g7obIxbpAMgMO14qa4US/XQMxp73V/OaIdN5/uB4qgNxyHastEWoCfwSsok0r
         cVyl+F/X/Z09UzOY8YxjKbxZ2ycdzhigsX1qRxVprUBLstWHTCFAOfMwQXBMhHIYNdvo
         /NSpxMEcRNv1qte0dZYZU7MlrkJ7ViaMJub3rbJId2WqseEQwR1hIBPNqWgPL7yqg3K1
         al0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611142; x=1797215942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=kQ7nOjEJIKcaFjBem0e9xF7PNxPSVzk+pVw9dsym1+wdAr+7ZXKBOcKTX/9M0gyoQW
         5N/9TvfZlec4p533tszbwgsIoXsmb0krMAMSgSHjGotu46sw6Jlm/Vs40t47ptbW3kWS
         Qe0vKpdxwck/WWP4g9QKLaSrfRZhl4CtTygtlbZUxSxc1fo9pRzeUJP6gB/FtbddfEfB
         CugZi+B/Gdlk8Zw/PPZJQWiL3yWsp0hbKzP0Rir3eB8Iok+B79CKGS+ngt8+hWm4OR2v
         g3Op6BQYWjDTNP6t5k42PY6dq4ZBRDfoEVPtDmU90HwQ4ZAL1t1LuAnQC86qx/0ppT6T
         U1ig==
X-Forwarded-Encrypted: i=1; AL+hErGHMTSvhRdhLFbM1ILkvjEq0xYJCckHI8kHB6u2n1W+cj1Hm/0hHMmqx5mbIz+1UhJf2+W3kYO2vYQmZg==@lists.infradead.org
X-Gm-Message-State: AB4q+uENiLngkklwXoTOXqv6dtFzDbbJN8wIjO4YIkP0/o1zr/wWc4HK
	STucDUFWO3fvAmycQWJbmwdio6VQaw5s1p03OMteW4nB0QuaudiT15w/2r4N42WQii8=
X-Gm-Gg: AZFdTZfaAKeWH5JRLFxImXdn5B1jioHaD441uSYbitWwLn8qS26NQWd1/zYws+S+Lso
	2jxJeLpGNSc+Vz6epsFy4tVtGrthx4ar7AOw7d04cKny7RFVrFS74nTd/DoYuGY9r7XGghpQ1Pq
	Z407GWVjzMRy2RREnQoMCjJ0B+sfV7aaS1VA8duw4lKoWjAf69cp+8VNrbMtJQ2ruI4wwWwvFyG
	V/Qp3vbmGnhtnivUmAj8WzbAU9KtUYrCrurZahJgYeeFMlKdf6FyqeR8AWaOB2ej16DSgWwxd/9
	4WTD1uGaEm+2OwCvSvhPIHvLnQ9NTuNFE6aqB7p+IY5O+LqvIqllAdC3iOWODN62vxJ0iyQABw6
	ewR/VfQskVdNygWZuWY4RrRT7152ToJSzdxMq8gAtf/t43BpdllcjD56JMilqk8iwMKiWh6mi4K
	Ql1Kc7YA6wMaVVyeZOjp8lZ94vaIYviFtWOMxwGbFIhDRwbLROsx0xIj3GG1oPgrt49/8BXqH7B
	RHojIthb47GD543O5S2CO1iHGTnMbNERTr0j3W1gOyonRSL721CxyU/iaQFfMAYCtkiXkKwR4an
	0Orl3TUwf1RbKIJ26tlvRVPqLySxRxLR2T0QoIypobqJ6eov+r0FUiJk2HWABuy6Yuaj
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr7840395eec.37.1796611141853;
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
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
Subject: [PATCH v13 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Mon,  7 Dec 2026 10:35:48 +0800
Message-Id: <20261207023553.4591-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183904_082644_D2FE5EC2 
X-CRM114-Status: UNSURE (   4.79  )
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b1ae9dd7f8b27..b31bcedbf55dd 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -228,6 +228,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -248,6 +265,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, val)
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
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
