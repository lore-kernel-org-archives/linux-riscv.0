Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574D7606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 16:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0hRXGZsR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nY+Bm+8L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:To:
	From:Subject:Cc:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MA96PZeGfXPkZWjIfGXgmIsC5fqbDe7n4hciyhjgWqM=; b=0hRXGZsRvJTeBSqCUvruUoOmWD
	8vHOFm+T+beapxpJo8emihlsCDt2KQF8XDlIGn4enJSrsjMCw+zMzjRGMrjJi0yd/vb7twFlYWGnb
	wa4soe1HWIo7HiivGpVPM21PPz6uh74+F1msb4/nqkorQmlt1vbKwNCLQ/54mk3OvZXAyXJSkMDLV
	nkqXnh7uJ2Z1cK322Pmw8R7mz8Jy5d+sizt2SRHHsgf3amtXwZ1fGEm1EQb5jf1R9Kt0KG2454ElW
	Z0JMT9dHNUHWIFJ5FcVEEtGMCxCSXvpssCibDltF5LKo+65WQnc0G94sdSULQEXpSZky1BTKmmOP8
	fYSsN1WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBE-00000009eLK-0Fyt;
	Tue, 08 Dec 2026 16:36:40 +0000
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayB4-00000009eJV-1BeO
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 16:36:38 +0000
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5f01145a64bso11112e0c.2
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 08:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747788; x=1797352588; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5FbMdFqyS4EQua8wBj+jbEQlSwJZHjEblGVGS2diFi4=;
        b=nY+Bm+8L+qpISinNj1bvSF5imDKysMMN6Mc5WGMdVB0pjJsVocXF5Lsi6gDuZsRE59
         e/2P2sgJkWN6SxlcEAhYsBXIHvkc+n4vyNnTBuDEApXPdBmYW6FGiFzSxk+AhpuT7og7
         asmacaphEhlALfO4E/vLrmgYyZ3CL4+FW/kEzVZOvsjTDOyJmoKUKEd0+b+nj1a9wZYx
         xkF4nDM7i7xxXlYuyG6kLhWdrIBgGcYQzVQSCs3zLlFczbPC7+ThnOuM+1roptBF6Ddz
         YtqoUDXXG7gFOVVzevIC54n0WxtLWgu+1svpq1pcQKmF+I2GCvApys66sbDOh4ioLNuj
         zqtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747788; x=1797352588;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5FbMdFqyS4EQua8wBj+jbEQlSwJZHjEblGVGS2diFi4=;
        b=w7gA6KPa9DzguI5/OYCSEyNzRNSQ9gWF0lOyZwFYfh7URBlct0Q2lTGwR0pBDRCnXI
         7jfGpEiwlA4FzwVsS4RlD6KIhk7dmJdTEO4Ij9e2LxM6Uqd+6QrTvrvRMjEOEfwZVrgL
         0vS2Mn8ezqhWbhP7BXbYLt8GXQuDIKC3HmDDzKG9uKen8UhfwaizM8rd1gkLpRM+oWwP
         jx5OxvWahpVuzG22taaZ5lQIj0oAklVTHTftGxhoD1OoYT5xu8UHYr3nEJXvMrThv9Uu
         o3aOivO/LDQ71fmdtGhPnHGbm4TUUuesXlUrVh8G6kpsLYlYRlw/x4MXuor7rG3C7sUj
         zI/w==
X-Forwarded-Encrypted: i=1; AL+hErHJrrj4nMnknHsiKw8AtQNsKTfeAKJoTBlRtnr03yvjfcuojCDn4YhUibWXI6jwaMxIhRxQHXasMCwxYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFsMAgVLSi8eJPDAQrCWaydRNlKIkObGkzr4193xSDb6FNK+mBC
	I4Jx7rdu8qURvBO0d3n92TQHRD0bWB2D0nWdkvuw0Ot+sBU0Y6X77g6R
X-Gm-Gg: AZFdTZfbB+jMKSOZUQJVi8GUvABUqxv7wsZw8yNKcPNIjlEKOVtnBCY3BuLPlfigCXa
	lpqb9ySRv9QEkyjEibroEYM6xeTvscJb8Qwc4Ao+mw3dMqW+rVi67d8WQ6jL3H9Fx6ty+5GNfVg
	KnSDMXMzFqbP/4J6DDQYOLW/pib+r9S1msGXWB3amhB+/1vh+U01wos/f4kHhwoGAwpAyGFXco2
	Q/qSzGwwrpZrQELOJxMqjRQUt85GtALqOMqX30aUXxrgVAx0y8dQFbPt9kxmS5fIGInpuCEwG8W
	F/7wy8BLZggRGJYCEvH1F5JJGWKdBAGroa/kGFZFaXYliY3vppTnq0sdQzKLt6qG59zv0eyYiBm
	sUM7eHUHE1ykljvbWBZq0hJRUtKhzPigX0u/pyWeuFC+mBBHaDidpc/FCHKLWE4WyV87UqW01HZ
	pS3fLCNYkqFbCfKLbJkwXWM1xKNWji9Zb4dpYE+SiFTb4mMWVBpkK9797NWQVA56ACoEPY8R4Nr
	rQDBJwjZJ1SJz7UN1c1NRYXhYTJ9SaVod5Li3VAHWba7/R3hzaKn+oL2Umjw0q2D3jSgahZiKvo
	85vkos869D860qdOmS2RZse5cU+KSUhlHEWdMkm2xIkqWA5bobncVvmvsfXWN0L++RbIpcpTYGL
	brtoK1zoQYre3Ex8ZktG0R4/LZge9W+49WeWwox268ft0YtziwRYyRu3BIQ==
X-Received: by 2002:a05:6122:3a0b:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5f01d0d6d8fmr12934815e0c.15.1796747788368;
        Tue, 08 Dec 2026 08:36:28 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm9224899e0c.12.2026.12.08.08.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:36:27 -0800 (PST)
Date: Tue, 08 Dec 2026 08:36:26 -0800
Message-Id: <DNFHXM0E20KK.18F2OEWAN901C@gmail.com>
Cc: <oe-kbuild-all@lists.linux.dev>, <pjw@kernel.org>,
 <linux-riscv@lists.infradead.org>
Subject: Re: [linux-next:master 2195/17698] kernel/bpf/arena.c:1082:13:
 sparse: sparse: cast removes address space '__percpu' of expression
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "kernel test robot" <lkp@intel.com>
In-Reply-To: <20261208094343.plvuTIgb-lkp@intel.com>
References: <20261208094343.plvuTIgb-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083630_326350_449DCDFD 
X-CRM114-Status: UNSURE (   5.84  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:52 AM kernel test robot <lkp@intel.com> wrote:
>>> kernel/bpf/arena.c:1082:13: sparse: sparse: cast removes address space '__percpu' of expression

arena.c is fine. The cast is in cmpxchg() on riscv.
Its 4-byte case casts the old value to long.
sparse checks that case for 8-byte pointers too.

arm64 got __force for the same kind of noise in
commit 212dd8477653.

riscv can do the same.

diff --git a/arch/riscv/include/asm/cmpxchg.h b/arch/riscv/include/asm/cmpxchg.h
index 662e160..28ad963 100644
--- a/arch/riscv/include/asm/cmpxchg.h
+++ b/arch/riscv/include/asm/cmpxchg.h
@@ -245,7 +245,8 @@
 		__arch_cmpxchg(".w", ".w" sc_sfx, ".w" cas_sfx,		\
 			       sc_prepend, sc_append,			\
 			       cas_prepend, cas_append,			\
-			       __ret, __ptr, (long)(int)(long), __old, __new);	\
+			       __ret, __ptr, (long)(int)(__force long),	\
+			       __old, __new);				\
 		break;							\
 	case 8:								\
 		__arch_cmpxchg(".d", ".d" sc_sfx, ".d" cas_sfx,		\

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
