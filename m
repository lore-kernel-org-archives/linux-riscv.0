Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C09606A685
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=btuHMCsm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PnITpFXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vHmvyERtWNa1NwH+OrFz+lLZvHbmCQ2zAoUNTPIzlNs=; b=btuHMCsmv8JW+wWTAxugwxOgbk
	gR4xcCQWouaPyoNq1OFqRbWOD0a6DuCGMqvAX0ShKNe5x8U9WDAVbIdQDDWcMjaMWEZO6WhLTtQ3K
	IY+zNEFdu+f/HPatXPNQYgs/vLWX8fYSl1JjrTND4hiqWfwyiLoCXY5T1H4T/ledG9HGMcwr8n/9i
	qivyZYNlIz5zRQ1qow49Uo6cJThB1Q0SK+DNis85xTht5GTaEeKv1rnSes+oEfWlXrZmZP4Af0ree
	9mrWSQ4eNBw4C5yK5Sa83s0GP6k5zrUcFTZaAMQWzxO6Xd4h1gvQks6CG2TYC2dumegid44G8ijSA
	7xLy3F3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lE-00000001TnG-45aa;
	Mon, 28 Dec 2026 02:46:56 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lD-00000001Tll-0zQ2
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:46:56 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f7656669f6so27800985ad.3
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426014; x=1799030814; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
        b=PnITpFXcMDpwyn6e5dgAyDyvfTfD4mdwmPZIUVIORUtI4XsZD8BxOGFHh/+Fz8GZFm
         XS3GBfc9c+kosBj8LWjTpba/TUjHnPcUrStWO/IctRRTTpKO3xEYzzfnQp8v8jSJn0n6
         Tfv6kAFcjw1vxcJZRHiIrKiXfu1H82wFyxjpFr43/5jZ8N6t8MEVnhAtMAvTyuXRiHXK
         22jwucokWRCjxxWjx+8lJlZyGZQqtx0d1s0OJNUyOyMlVonqRQ+R3GBtIfZQ/HACzXXA
         6HnPV0+7t9nTcM4OLW2GmHBXPyW2LEcTkO0bLy9Jbo1/qqMinrRH5g9GNodzK8LDw9ld
         ImDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426014; x=1799030814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
        b=c3EaAIhCvG22bPExp0F/DhycdPCCtnf5insSNyehHiWjjUic1jYFBNxqh1IkVXpT8Q
         S5vIi47jsAdKdVOm3lQ+aH0D6sc67Yahk00IfBrtAXekSQKQ86cbU5TB6yQQOXpI7HB9
         CDc+j0CeBKsezsmfq6vHRN0pYq59BTHo9bKtDKcpGP18C4bgnaQ5RqX3yA+70M3fIwwQ
         YLfJ2qok2wjnSZKtqXpC71rQegSTOswj28MRVnLhYm9E2ilSR52WCWWUqwznaO5nKH3k
         aqd8Lts1g/28Y8+osL75HhXCu4xv6LRXzKW78Z3bkOvZglDSUBQZL/uHpWq4/9m7pQ7O
         wmwg==
X-Forwarded-Encrypted: i=1; AL+hErFLimoWOXojWvyOKNoTuwuiC3UT/jcO74pqC09RcRAtANtUQ6Yz3dTpeIu61ZQIQ+rbsHBucIEhG1Djfw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGMVenMQspfDC8zQ9vvl3Bd871LbfY7zFzSrYFaCzD72cQhXjiJ
	eYc5E5exuFZfZ+xa9Daxc7j/5aqJ6STxikux3YlBiJm/e0DGxpG1FIWHiJw/50CJyN0isSUcRiG
	dX7pgtA4=
X-Gm-Gg: AZFdTZfszccXF2nkOvajSCm2cuL8b6BTEbHk1ZOOXhBFIkwx9Qu+EeAQYEDBoZNszBk
	xMW7GQQu9AvOv6wb99wZtW0+wm/xyfOTx2JYTR1IyHJVa9WXgdFRmxp4pZua4zAtpbLrXuZpKde
	LdjuS6la9B0mwjwXZwopJFOWRo3u4aJg9bag0TizlX+K3YYsaVBBXTSoW8GAFKGfUrdqKFrhQ3s
	n0+0yb8cHbjZxNsFswLTwd9OZJ8dkRvyl63z7/dZfkZK+1SXB8WX8hurE/79wTYGosx1KrDtRhz
	svIztZYa0FNC/743iOd+Gd7oHZ9SUkzaHncHOtZAv6lmOuTWJI+Tc85no5TK6tC7zUhtFgEESC4
	laCu93oZGBnoo9sZ/xzMS8RTo/I+pyM22PvCIzzCT/9VLrVi48MtYbzCpCEQuyw/hgEsGdyF05j
	9FXjNyqKak1+rwZirRKQiWble6Axjx3GIDKPkcnTuljbQq7BOgUbxJAyYAM1B8AmyMHIr8JSKqa
	e+W+Raafi74fJc4ff+0LGnAbD2aEslSHPNpJv3b3E+xYji283UeDsVUlZhkpuW/50wzy/2DIgEt
	HMSoTx4AlEAKPL80Fqzj+3r65GAODGft/tzraByyJXyhZHLp/B5Xon85zxpY6bGUMu0/Do1VdDu
	BtqBy91bJ5j3Gvg==
X-Received: by 2002:a17:903:46c8:b0:2f5:9823:8577 with SMTP id d9443c01a7336-2f7723d951fmr144437335ad.59.1798426014284;
        Sun, 27 Dec 2026 18:46:54 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:53 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 1/5] riscv: fpu: Split FP state save and restore into macros
Date: Mon, 28 Dec 2026 10:46:29 +0800
Message-Id: <20261228024633.96310-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184655_281225_6DC56847 
X-CRM114-Status: UNSURE (   7.26  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use assembly macros for saving and restoring FP registers and fcsr so
callers can reuse the sequences with FS already enabled.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/kernel/fpu.S | 40 ++++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index f74f6b60e347f..ae82214ac7a15 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -19,11 +19,7 @@
 #include <asm/csr.h>
 #include <asm/asm-offsets.h>
 
-SYM_FUNC_START(__fstate_save)
-	li  a2,  TASK_THREAD_F0
-	add a0, a0, a2
-	li t1, SR_FS
-	csrs CSR_STATUS, t1
+.macro fstate_save_regs
 	frcsr t0
 	fsd f0,  TASK_THREAD_F0_F0(a0)
 	fsd f1,  TASK_THREAD_F1_F0(a0)
@@ -58,16 +54,9 @@ SYM_FUNC_START(__fstate_save)
 	fsd f30, TASK_THREAD_F30_F0(a0)
 	fsd f31, TASK_THREAD_F31_F0(a0)
 	sw t0, TASK_THREAD_FCSR_F0(a0)
-	csrc CSR_STATUS, t1
-	ret
-SYM_FUNC_END(__fstate_save)
+.endm
 
-SYM_FUNC_START(__fstate_restore)
-	li  a2,  TASK_THREAD_F0
-	add a0, a0, a2
-	li t1, SR_FS
-	lw t0, TASK_THREAD_FCSR_F0(a0)
-	csrs CSR_STATUS, t1
+.macro fstate_restore_regs
 	fld f0,  TASK_THREAD_F0_F0(a0)
 	fld f1,  TASK_THREAD_F1_F0(a0)
 	fld f2,  TASK_THREAD_F2_F0(a0)
@@ -101,6 +90,29 @@ SYM_FUNC_START(__fstate_restore)
 	fld f30, TASK_THREAD_F30_F0(a0)
 	fld f31, TASK_THREAD_F31_F0(a0)
 	fscsr t0
+.endm
+
+SYM_FUNC_START(__fstate_save)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	csrs CSR_STATUS, t1
+	fstate_save_regs
+	csrc CSR_STATUS, t1
+	ret
+SYM_FUNC_END(__fstate_save)
+
+SYM_FUNC_START(__fstate_restore)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	/*
+	 * Keep the saved fcsr load ahead of the FS write so it can issue
+	 * without waiting for the CSR update.
+	 */
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	csrs CSR_STATUS, t1
+	fstate_restore_regs
 	csrc CSR_STATUS, t1
 	ret
 SYM_FUNC_END(__fstate_restore)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
