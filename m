Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AD4606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=syiOMqjt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=C2hxSCCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HzyD45tax/mMyRyRHkJpLoutf/43F/TMULKYHe1Wgt4=; b=syiOMqjtK7o7z4BHDSNjKcCeP/
	LMGB4iRJHcu4eKSJ9fHajQPvXsGB+JkTUQPYGa+6UcjhMbmCH9i4eoR6UPFrLNhw0RscjL+gpCuAm
	n9Yba/sSq9xSY7500NJXUEE3Sr/ivdPdBwphfaTPwyG/z3/7mn6mwuQDeEFxIfEHFS3McshhqZ5RX
	YXffnnyrhXMcZUOn0UZZ5nrOaBEUJnMC1Gxui6GfnPBgq5J2cRByZWGnoNXnzJ3jJ20RSa4BDEjw/
	rZb8Cfd20oSL9AmNNr1epFa2e+1PStz4TzSY6zqn60hq2LS/LEHzRFyM7hYu06VUDgAW9Ew5QQ3hI
	OpTR657w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBc-0000000HGwO-2HVN;
	Fri, 04 Dec 2026 09:02:36 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBX-0000000HGtG-4141
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:02:35 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so309848a12.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374951; x=1796979751; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=C2hxSCCjOVU5/LBQLafvRmTktlbCBOu5vd4il672Hh58Qx0uvqpr3Ej201UcM4lneb
         ymc7+h36qGj3RgZdDGjEe82JT6P4T/gwfTuqhwmewK93LwtxcrhmAj/FQ/BNNjWY3NjL
         OqjdddPA4oHQj+IKakhLywKZGNI7ia9NKNAK1n46H5HOH1pDSqDxOloG1GpvMzXDSkNc
         CFGivpODNB39ttx/qvypM2RnH8USfvlXXnzTP4viDnSR+CtnmdHfcSZIQkWNBA0UYRf5
         iwW0vNX1icsCctgqwwPw8poEzc40nhmE1juM2SKIKbohBSCJTudMfTguDnkx3LjCDuG8
         lsQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374951; x=1796979751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=AdsdEDjiXsBc0F3nYjzlsXDPAltUco5mdtcjFp2CxUAufZUPEPGx09dCGzNBmjdXmj
         YhUJ6+lEMZxLkvkxoXtjxTqil5vrEhVvuIEzmwz5hq/k+m4h5t67JmzdWgLlaxxsuTgF
         krClCAwegBHc/oTUebwIR5rBLKtGmVSu129ZI3QkcMdprJ6Byhok8o0b3TKstMNWW/2+
         ha7m8VLUStCqNeEu7oHoStsiJLc4WVRo59UErV2Vg3fmH4RohcrDJsaxq+rjUEichUop
         mslQHT/HK2o/VBQgJECQvl0oRY/kP99uSV8+iB5l0RAq9/QauZ/ktBu3Hm4stQUNWVfF
         JT0Q==
X-Forwarded-Encrypted: i=1; AL+hErFgswT8CQKlsGDGQ8Yz5YwFhcgIZXBYvAQkp/OvR6hzcenJFqwmX4yI34xxk5eyy1ZjywAOCyMTG6lYUQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9PWfh9xHhgVv6Mb9/aC2/1eA0gkT5y1gwjyaQ5tdaEPOTw7Z0b
	Hhe5HeqXUumasc0WI3udfYMAZCDGM2tVifyisZ30W30Tji7nWwCY84nzcv24y0qOzZM=
X-Gm-Gg: AZFdTZfGaJ1MFm/cT/dZ1iIqT5tI36Rk8awcchEgCmzVl07gjyUTjVamXK11ZTQzTVN
	Z7O0a5+LfJHMSMI06Yt9+IEibnzVF6rSY5Yl1b5gc9/HSzNEiXfZYsOzOXn/j7BjFu3dVl6BQPg
	YMyK1hFQ0fsfsrivjmXamXhKVgnf3dr9D/eiKwXq1chCH9WM0EX0nf1HViJ0pDbarcU9qpW+80y
	1Gc6k9hFTwFTXfkYOhR69/jD1sw+mYusuPEaBquC+0WfotGgj7GO3bzKX0ne3o9Ewx6SeJPJ456
	f/onH0kIOZ3fng4uA5LSEe+y5f32lUQa7P+ROLdGKU656pEaqq855lbD4SzSzGRGuN+BHR4e6fr
	e95JAe0Gw1KTomPTqnNa47I/SGtwDOD2n4XAOZ0Id26Hjxk+VliM7texhTs0IYelub1mkvKbjIC
	OkZlT/mj8o7BGFtiGOXMXqn25wiFE7Q/SIWjRis917DoI1GV4VzDP5v1kIMzUMRSgO2L/dvmXr4
	hx72USuzimcWVQ+rHeHxYT/2ZeXvV76ngBfC8W8ZLbCF8GFuBHgk4dXVXnjlWeuPw79VbWCC7x6
	AeCUOuin4X3SMJ+weaf0EVKi0IDGc7RmLGrfbPu34nQr+oK91aMYlJ6HSLrsQTxvVsI=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr740139a91.13.1796374950639;
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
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
Subject: [PATCH v12 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Fri,  4 Dec 2026 16:58:58 +0800
Message-Id: <20261204085859.42277-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010232_002962_7CFF4097 
X-CRM114-Status: UNSURE (   8.08  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
