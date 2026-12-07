Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48EA606A680
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L/RRuofj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gDffOYGK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HzyD45tax/mMyRyRHkJpLoutf/43F/TMULKYHe1Wgt4=; b=L/RRuofj9HvfNRRSnWk5S6vmfn
	7ALcImg7j01xQOORrwZHVRISOlpJvXtnbw/BWUSojf9rzjkUI3fMxE7o7RViTCTip4iuhN2cWu309
	zgH+HHRm9ybqWz6WSofhyWX8LnRUPBpN1aaoubDMKhN/Y9R2uwKxeOo3TLlP0qdRd+fn+dTEOWRSm
	nzMg1VeR1U1VQVV5Fxrfps9xc46CPEZh6h/rzddZ5VbRTeSbDc/03YATSeAlhROMn7p3M7gZbdt06
	moKE5ZCbSxURVTfjj/vXig6Sk1nNnP65LwXNqejpbfYMxhA79Hs1dbV32fwBYFyXN1nqpGgkHmtih
	hA+hMakg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOeU-00000004SGD-2wAF;
	Mon, 07 Dec 2026 02:40:30 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOeP-00000004SCW-154D
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:40:29 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3874cf7625cso3567496eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611224; x=1797216024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=gDffOYGKdmufJ/akKVfifOpoziGszTUMXkNY6dktrKH8PNW/G6ZnLQk8BDgCqFIdh1
         s/gOsDfL4J9SONGDfmFc44uvHWroH0+LrfzjwVxukKN5LVf0O1k7tP2ze5rZJV/2Hs2k
         gwUB3qeQ3y6QN+VnplwklVwFsERpjEHPIDSDd7hGIvzaZncm3Bc1VidVXOAelf8CJCrD
         9mO11JVsCU8EEG9o2mm3cC+4OS+nevII2b3zaYvEJT9HNybo1Sc0uS9Yf+fi+MzPweMy
         Iio2XnQ2pB2rAuiTJWE61HPTJ61MhZY9c711nw7teAQeWK6lLgf+KQlZXBFKbOUkQrLL
         orbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611224; x=1797216024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=kXfs4XfG5b1nM4DKYkob0INbypZPdiDV9sAlhvWtLz6ZVJaCtg3lMWlGWJEsa77aNS
         k0Bje/9YQt37fCKyqO26m4kaqfs8AjhfLXiJf0i/yIuLxYQOEU5AhiJ5K/I+KzqQwnFk
         4U7ZqbXn9SWLoUjWra3cFvlBds2ZeFOAwKZ6Ls2k4wCrBUCnIiW1XbxhBHuMg1CR+WVI
         qKpiGchZJnyn5ngMazKgoO0e973Nc5B4oD+2bPtdo/cGkArtJbF31TMYhRl+gQ0NFAnl
         gJXKhOIXHfBPnIMNZtua5AjH+ipLlhNMaxd8+ZFVosE8rovADsNp4e3mTVNyNZTGtnRG
         H5PQ==
X-Forwarded-Encrypted: i=1; AL+hErGJPit4t11IrsA2h2NA4Ktww5r5FPHxI32dbXVV97oqT4lX6mWMDC9IwiHabsfGu/zz6vP4Ca/UlZJD3Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFiaUHEj43NBvhAMu0jYc0DLLVDhENNkqDeomGcuYgVAnpuzxMe
	RTCjQo+rIs/fzxBiRCwbuP3VAB903fFyi9ZOok2Pjnh2+K+JcrvhF8iFTtbbJFHlURo=
X-Gm-Gg: AZFdTZdNYEkKdcH9Q91c2HgSFTs9bm6wAK/RHoebdCm7wMUcCNE2lZUftOmPWvy1LAq
	jLe1PiIuNsuQTsXLysnCUHtxa1pdY9rVlpZekMGCo086WFfyNpO+524FzYuyfw3Ig9MgExxYGEw
	oUypjCqG9HeeDC2IPqmS9hpKIFo+3w47x+FtetdQ0v6bTwcOttqUd2tD0yTfgdKH0wZIeZ4AnXb
	rAArF7sNQxLmOKIvbg9ALu7iA/9GegS9UTlLi+QR9qz3B5irf7QR07VGWKynW7ULedBy2oFsB5S
	lZFpqHUyg3cycy4kfwZlCCR2EysWHHVN9zUZHHPn9N2qhn+FPM+u+DIrwICzFmfsv07T2IhEjOL
	lys89y2LJVe1eauoHi5ytWvEljx7xRzG/GULW8xCn76E5kTMMv1bzjq5Kv04MFqdTQCiN8Rrlc3
	FDAAVu1O2sA1bdK11sm9io3tq59PobKB8peBj4loZoqb1ziJrtckYej10B3BkDnmD76ebJ41X7u
	q71vAv7TUcPYXRyQttnyVfFsgpciWnV46v/HMHaPYTJqgTl+Fpfb6RYch28Vdf3/lpYV6IokFtN
	F0j8HchGva0wd+Klq2vhmNXK/qifmPMXNPz9WsW9jpN0X+v8jyGRbtJSw41zM7ClO2UtiA==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9697732eec.3.1796611223640;
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.40.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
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
Subject: [PATCH v13 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Mon,  7 Dec 2026 10:35:53 +0800
Message-Id: <20261207023553.4591-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_184025_673861_6EEA416D 
X-CRM114-Status: UNSURE (   7.64  )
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
