Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D355606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 13:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aI8PQO2H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=clhmPa9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BhRSR4BBnsOeXE2eloNO1RIBcl2z5soEfT8o1Rr4i5E=; b=aI8PQO2HwWYy07LDPC2Rifip+y
	DC3ujFx2TBGR/d3kJ6v1CzPSndEwxWqmaV/H599yerE+8CzOy3Ws2wKDBjBb0cg5voV0+HvmSKDKT
	Gh+enEUaRSSGI3Q5bf0Cp8KQkbYxENvSXQBQRrEbNAMwpJOEN6NDpux4PTHifbdfrhP52adLreOV/
	7u0EtvGANcxxGHqZT44bFoM7CZZhN5YwVCTd9nv2T+Fn9HYxr2epcNvTji2l7gu+2w+4+kBITOyNm
	JFQD3/kzYB3Kp3R/AWXyyaYouQz2mqE6PfJKmEFQ8P7RjWLVMCYVEyEXNJvYdBH7eeJ4hKI9nQZ7Q
	rXTy5QWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7KA-0000000EqUx-2iPY;
	Thu, 03 Dec 2026 13:58:14 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7K7-0000000EqSv-48wF
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 13:58:13 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8b2382bf051so7524958b3a.3
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306291; x=1796911091; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=clhmPa9kxI4yga7DsREzgT8NhjzZZsPgT579Lu0O68nnP/PflRKuJ0dWSc+wFaYpxM
         MywVOOpergDMMYjAoyDUG9+WreV85kN1lo4fsZ5IGOc0lK0kZGywC5lNZXnAVkrqmbcf
         JUQRL4RjcUh99a6YOXeG4puMmi0/WN8EZmKou96OeZpzGE8BI6UihrtGzc+23G6SZSyL
         gZYVUW8+rrLn/sjlXpCrJpmE+pyRp3AeRoZpj/UEtyPkLEysKmEtfJJ5fo3+QN+XnfOG
         /O+HNXPNbO9pfCX07muGyFvm+yEGX971CWmyajZUkM7cRSJHfGVuSwJnj4BeIs6o2iyW
         fAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306291; x=1796911091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=BOcRxPDb9AZAXIzmF04X7ljEZjAg7kg5U1jA39bWXvELytRUu4ZGUjeBnQMmjAq/L8
         mXfDjtAL4iH6zaaaJSYgxd7WIG0xvYTp9ArS/kAk8F/78oNJuX+zYR/UkWIW8gV29WPD
         D2gjP0WXnJVlEZZ1/OcIVM6oTMk+kq1oTIe1yMVQoaJa2CXWQBqr9nXAmDfiqBMYeirE
         y6AVtV8QkxnoOo8zDxmsjTaAdYUat4sky0Oa53aEN22gvtSZzQiFK5jotcfcqG6STvgd
         AODFcTLbw1Az1ctgssfh72zsFEWu227ZKXHjqKw5zjyd0oGGMIXWSWKHdkRcdRTMeFsR
         6hnw==
X-Forwarded-Encrypted: i=1; AL+hErGIq0bkh2QResfG1lwQwkolIdEuBFWpcH5rwhv4ZcjtrnU1lRyc0CRrgW1dCUAmQBvHyPeohP4mrXLljQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/rmUElqesw7/VYySPiGMEGAHq161G4+x06PoNHBvVHWrmy/sU4
	1f/Z1z5+O7f4yDqO6Xd5dTOdfoSj9ycfcQE6aZaV+cGqHsXpNbQwQ6/4hALdqAC6qGU=
X-Gm-Gg: AZFdTZfdjOsIQFse9QWyIHBc7qY5IAoZkk8dNQwRDgzZadftsgMuljDV9BBsPT5J5FM
	XsXKD4kMSnB4s8g5nidpUuMcyqwgFzZS/Z6ITEvtEofaiCcrYzI3oV2iLWDk2y6lfULqZFGoTgz
	ez54uyaJc6jqD2mpjcnnXdEavpTkZnxNKYkcGS76kmSP6D8zW9jSDIx/wigNOlUz3F9KK8l7kh0
	6uOBtDdjsGHwTPsFeYPfR3PskZk8oxxrFtzFheUOndrbiLdHH5to7NlpwOFojWCR9lKqhj8Fnnu
	N2o7NY36begyG5Y14itQhaX9y/Tz8UC9yYqMOeFsTQIaLMj30q86XCtZHkb23VFaEGXCmXkYy93
	jVYl0oQxudxcsTNtHUqQglNqJj0WMhN5Eq6r+QCtNv0Arc8exgSbGeCxSwXPdAO4KH7wDPLzaPj
	4hbiznfdFih8DcbEpxVgtNO3Qf1Gfoi2Df6MU6y//Wc275azYjtw8HE+tIRwVhMHC2Mfn5OQhbn
	Rpx0OsS/uzTaOuXtmM4PXFdGnF8BKBW2v2t4fBYdAzX7IuY9Q4jVjy5tsBQl2++smqDFfa0zwej
	unkSKWaVZ0tXI9aVCRSSsjnFzngqO2IK97BeCa846hCkfa7zk3pcrLfW80JCBLEM+BsI
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-4014c253962mr41619162637.43.1796306291061;
        Thu, 03 Dec 2026 05:58:11 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:58:10 -0800 (PST)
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
Subject: [PATCH v11 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Thu,  3 Dec 2026 21:53:28 +0800
Message-Id: <20261203135328.32990-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055812_301187_70571E1C 
X-CRM114-Status: UNSURE (   7.95  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
