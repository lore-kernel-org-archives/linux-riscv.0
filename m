Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10695606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 14:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i3ZBA8V+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgeVVlsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8r8OF0DxFr/Q5DduHfB26dJyciJmHPQKXY1KD1bkX+o=; b=i3ZBA8V+y/+B7BGgpb+oaVM2lz
	sl56xLbL8jzgv3J64FwdrNfjdw3k4iFQMow2A+dIC7c+dFVrpllnMTSBv7AS28GYtgao20Wl86FRA
	aE4TuZIxmgjd0289bROZV//MK39GizX2VNUP8f9feSxOhS+KqVHb/xKg+iD3l/FeONGx1gPaDWpYU
	ih52Vj3zhk+28ONkY1tSmMokQgfAbv7kLmjozNn/4Fwt3YF4vkmPLfGC1cCJaVFTGjAxDM6DcKRCz
	DHOurkcmHlVQDL2JSmomzIbK/JDJhIfkUjWg8x5/NAsjvBo9RA2RHdblpN0oVwVg7aB7j0fGIdb4O
	WqzxSZ1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuuY-00000005uMB-1Gm7;
	Wed, 30 Dec 2026 14:44:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuuX-00000005uM3-1C1Z
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 14:44:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D8DF60252;
	Wed, 30 Dec 2026 14:44:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798641856;
	b=P36wM9mU5XLPYNQLgOVOuRTfP+pxNNBSOauEApiruTVOzuy3DaPSdUWmw6qidIrU96wh
	 g9M9QI1Fxk8Qr6NSHq8OH5lMe+6OCgwIxjX0+PlNr1JGT6c+YjJFxNqiocw81fCUygqPT
	 wxBopphCJx0frXnc5/HTKDfTqR8Um/NngMrzrP2dYnT12ZcrpwTmSwnxcJcPfjiCLeWwG
	 q9nbF0Zl5lbjuO672scJD9Y0O9uEukSxJzNAxNx+PKe8YCk9iLmBt2i5FjX76Z5hoTHn3
	 Zi45iMzvczmwKuGLRA9g6c+y28ueAF/8pSf7+xWqukqx/m8wyW6dZQ6mnbR21TRsJow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798641856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0Xxfr7yx6kjUNFLLp2P41zpOC50+UI9uCyhUyEO65dM=;
	b=GRwTymVEXX5jpCkYkT5pSOmow7Xosn0x8EdWQUoPah/PfRvbRumxSyerjh+xYhHp8rGe
	 XLpnPreNcT5JKBXuHKbkLN+3smm2VaNiNmRrCtd1PSSeMMtrl+ISQIpDOtEY4JBvmV71m
	 dq45u+Ztg/gKpegGLtQL6zKrKg/wNB0Iz9UYBYRGHszmyRNFZjUx4u3VUYKyHtDl2x84t
	 yGgJgXG7XWXvshbS6/yphFCwbGha0zKLlefxhns3iewCUVaO2O6MyHwOvYbeUsQuhpEj4
	 d+kbDfbPZLB67+YrOMfVtP2SleuNsiUbP4lrqd3tSbEqwdCnN1eVOPLbL4Mryt1j/lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F9341F000D9;
	Wed, 30 Dec 2026 14:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641856;
	bh=0Xxfr7yx6kjUNFLLp2P41zpOC50+UI9uCyhUyEO65dM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mgeVVlsJ7aP5+03fpb0OOhmBjMgjBZ09iBmwE5Xsxb1qMl2BmNiNXwJCTNNovfyih
	 IOaN09NSqlF0809fLWLJQ0uYFIRS5TWM1YyFHtmmHciyf9L8lEhAMIiMpwwfvPf4Vk
	 vtp4ccv8pI0hDWhlRsWk4wUVQW3quh6K2U6RtakSsFlgNC83AmrjSmj2Tt8tf3KU2r
	 DUNYpoIZK4qmiPjQjp/lNu6bhuzu9tsvbSMuXF/1Fh4ZL8+RV594uW7Ceo0jkcUffI
	 UXMDhLcRbtcTeXm5kk20tatPFJ8LoO/L4xgTr4JoFjGcJioiMe6c7zYC8U3GaKjRTM
	 psNHVT/V0w4Zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C60858B5D;
	Wed, 30 Dec 2026 14:44:15 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:44:14 +0200
Subject: [PATCH v2] riscv: uaccess: only clear the tag bits for user
 accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-p-20-v2-1-d8b020396058@akamai.com>
X-B4-Tracking: v=1; b=H4sIAL0YNWsC/zWNyw6CMBBFf4XM2pp2mtDqyv8wLAZaZDRQ0iLRk
 P67POLyJOeeu0DykX2Ca7FA9DMnDsMKeCqg6Wh4eMFuZUCJpUK0YhQohdZKytoYQulgVcfoW/7
 smXt1cHrXT99M23YzOk5TiN/9Z1ab909ejuSshBKWStdqKo1Be6MX9cTnJvRQ5Zx/V3AYRKsAA
 AA=
X-Change-ID: 20261228-p-20-33100b77a20d
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Jisheng Zhang <jszhang@kernel.org>, Cyril Bur <cyrilbur@tenstorrent.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 =?utf-8?q?Cl=C3=A9ment_L=C3=A9ger?= <clement.leger@linux.dev>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 Arad Cohen <arcohen@akamai.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798641854; l=7639;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=5qJ4FM09wFcLlDT3KtlfSdbrqLXZNnYf5hJYKanfGLw=;
 b=ougsLH7oQeqHj5yzS/uo1lzO7zXuMjjAvosc+x+8SXjkMReFbxbP8d/ifaMyGnV42bcjKC8Pm
 TyJj+9MuZjdBUY2hwVKH33DLZtjoHXksmw/CPERzyibWUP0OFdxHl+o
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: smorag@akamai.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

With the tagged address ABI, a user access can go to another address
than the one that was checked:

- user_access_begin() checks the pointer with access_ok(), which looks
  at untagged_addr(ptr), but arch_unsafe_get_user(),
  arch_unsafe_put_user(), unsafe_copy_to_user() and
  unsafe_copy_from_user() then access the raw pointer. As described in
  commit 405290be962b ("riscv: futex: untag the user pointer before the
  atomic access"), supervisor accesses are not pointer-masked, so with
  Sv57 and PMLEN=16 the tagged pointer can name a kernel address. These
  accessors are used by generic code such as strncpy_from_user() and
  put_cmsg() on pointers passed in by user space. Before commit
  19500c6dbc5c ("riscv: implement user_access_begin() and families"),
  the generic fallbacks used __get_user() and __put_user(), which untag
  the pointer.

- raw_copy_{to,from}_user(), __get_user(), __put_user() and clear_user()
  access untagged_addr(ptr), which is sign-extended. That is right for
  the pointer that was passed to access_ok(). But
  perf_ustack_task_size() only compares the user stack pointer with
  TASK_SIZE, and copy_from_user_nofault() calls __access_ok() with the
  raw pointer. With Sv57 and PMLEN=16, the sign extension can turn an
  address that passed such a check into a kernel address.

Add a helper that only clears the tag bits, and use it for all of these
accesses. For a pointer that passed access_ok() it gives the same
address as untagged_addr(), because the sign bit is 0. The unsafe
accessors must not use untagged_addr() either: rseq_update_user_cs()
only compares abort_ip with TASK_SIZE before it reads the signature.

In the unsafe get/put helpers the pointer is untagged into a local
variable, so the argument is evaluated only once. This also fixes
compat_get_bitmap() and compat_put_bitmap(), which pass umask++: without
CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS, the pointer is incremented twice
today, so select() from a 32-bit program uses the wrong words of its
bitmaps.

Found with an AI-assisted code review (Claude Code) by reading the code,
not reproduced. The fix and this message were written with AI
assistance.

Fixes: 2e1743085887 ("riscv: Add support for the tagged address ABI")
Fixes: 19500c6dbc5c ("riscv: implement user_access_begin() and families")
Fixes: ca1a66cdd685 ("riscv: uaccess: do not do misaligned accesses in get/put_user()")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Please do not apply v1. It used untagged_addr() in the unsafe accessors
as well, so rseq_update_user_cs() could have read a kernel address.

Compile-tested only, not booted (riscv64 defconfig with
CONFIG_RISCV_ISA_SUPM=y and rv32_defconfig, files that use the
accessors). I have no system with pointer masking. A test would be very
welcome.

restore_user_shstk() also uses the raw pointer after access_ok(). That
is not changed here.

Changes in v2:
- only clear the tag bits instead of sign-extending the address
- do the same in the other user accessors
- describe the effect on 32-bit programs, which v1 fixed as well
- new subject and description
- Link to v1: https://patch.msgid.link/20261229-p-20-v1-1-8a6df3a67728@akamai.com
---
 arch/riscv/include/asm/uaccess.h | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..6faf0725b0d8 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -40,8 +40,22 @@ static inline unsigned long __untagged_addr_remote(struct mm_struct *mm, unsigne
 })
 
 #define access_ok(addr, size) likely(__access_ok(untagged_addr(addr), size))
+
+/*
+ * Clear the tag bits of a user pointer for the access itself. This does not
+ * sign-extend like untagged_addr(), which can turn a user address that was
+ * not checked with access_ok() into a kernel address. For a pointer that
+ * passed access_ok() the result is the same.
+ */
+#define __uaccess_addr(ptr) ({							\
+	unsigned long __ua = (__force unsigned long)(ptr);			\
+	if (riscv_has_extension_unlikely(RISCV_ISA_EXT_SUPM))			\
+		__ua &= -1UL >> current->mm->context.pmlen;			\
+	(__force __typeof__(ptr))__ua;						\
+})
 #else
 #define untagged_addr(addr) (addr)
+#define __uaccess_addr(ptr) (ptr)
 #endif
 
 /*
@@ -245,7 +259,7 @@ __gu_failed:								\
  */
 #define __get_user(x, ptr)					\
 ({								\
-	const __typeof__(*(ptr)) __user *__gu_ptr = untagged_addr(ptr); \
+	const __typeof__(*(ptr)) __user *__gu_ptr = __uaccess_addr(ptr); \
 	long __gu_err = 0;					\
 	__typeof__(x) __gu_val;					\
 								\
@@ -376,7 +390,7 @@ err_label:							\
  */
 #define __put_user(x, ptr)					\
 ({								\
-	__typeof__(*(ptr)) __user *__gu_ptr = untagged_addr(ptr); \
+	__typeof__(*(ptr)) __user *__gu_ptr = __uaccess_addr(ptr); \
 	__typeof__(*__gu_ptr) __val = (x);			\
 	long __pu_err = 0;					\
 								\
@@ -423,13 +437,13 @@ unsigned long __must_check __asm_copy_from_user(void *to,
 static inline unsigned long
 raw_copy_from_user(void *to, const void __user *from, unsigned long n)
 {
-	return __asm_copy_from_user(to, untagged_addr(from), n);
+	return __asm_copy_from_user(to, __uaccess_addr(from), n);
 }
 
 static inline unsigned long
 raw_copy_to_user(void __user *to, const void *from, unsigned long n)
 {
-	return __asm_copy_to_user(untagged_addr(to), from, n);
+	return __asm_copy_to_user(__uaccess_addr(to), from, n);
 }
 
 extern long strncpy_from_user(char *dest, const char __user *src, long count);
@@ -444,7 +458,7 @@ unsigned long __must_check clear_user(void __user *to, unsigned long n)
 {
 	might_fault();
 	return access_ok(to, n) ?
-		__clear_user(untagged_addr(to), n) : n;
+		__clear_user(__uaccess_addr(to), n) : n;
 }
 
 #define arch_get_kernel_nofault(dst, src, type, err_label)			\
@@ -469,22 +483,28 @@ static inline void user_access_restore(unsigned long enabled) { }
 /*
  * We want the unsafe accessors to always be inlined and use
  * the error labels - thus the macro games.
+ *
+ * user_access_begin() only checks the untagged pointer, so clear the tag
+ * bits here as well.
  */
-#define arch_unsafe_put_user(x, ptr, label)				\
-	__put_user_nocheck(x, (ptr), label)
+#define arch_unsafe_put_user(x, ptr, label)	do {			\
+	__typeof__(*(ptr)) __user *__pu_uptr = __uaccess_addr(ptr);	\
+	__put_user_nocheck(x, __pu_uptr, label);			\
+} while (0)
 
 #define arch_unsafe_get_user(x, ptr, label)	do {			\
+	const __typeof__(*(ptr)) __user *__gu_uptr = __uaccess_addr(ptr); \
 	__inttype(*(ptr)) __gu_val;					\
-	__get_user_nocheck(__gu_val, (ptr), label);			\
+	__get_user_nocheck(__gu_val, __gu_uptr, label);			\
 	(x) = (__force __typeof__(*(ptr)))__gu_val;			\
 } while (0)
 
 #define unsafe_copy_to_user(_dst, _src, _len, label)			\
-	if (__asm_copy_to_user_sum_enabled(_dst, _src, _len))		\
+	if (__asm_copy_to_user_sum_enabled(__uaccess_addr(_dst), _src, _len)) \
 		goto label;
 
 #define unsafe_copy_from_user(_dst, _src, _len, label)			\
-	if (__asm_copy_from_user_sum_enabled(_dst, _src, _len))		\
+	if (__asm_copy_from_user_sum_enabled(_dst, __uaccess_addr(_src), _len)) \
 		goto label;
 
 #else /* CONFIG_MMU */

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-20-33100b77a20d

Best regards,
--  
Shahak Morag <smorag@akamai.com>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
