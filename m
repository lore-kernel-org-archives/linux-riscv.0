Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4465606A31C
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 20:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NrJFc5Ph;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it9GKTYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=loRTrQFUHhY8dQUWq/xLAuAd3f/DiqOhLYSlSE5uTUc=; b=NrJFc5Ph1QRzywmZE79/ZKoZqt
	IZImAbNGYgC5q0yGf2PlPqjeKNa1MAemqePK7Q973uLMUwu6gvZn/wXB/oOGtYuaOWimZc039pyka
	WZrV26WQbMJLAziUm0rL20WzviWY3Q9OEQMeeFhnFamaB/G2C67/D8WAZjqP6f/ATyhUyt1urC3vk
	eGz9XbhPjtfOazdeUldCZbVRWrkeBvkf2cMit6QCU2S2cuu9DLkJRPDrG6BVPzMlrbL37QmJ+ugTu
	LBfKP/oUgOpmN7fdN8/I5U5Eb+bXaa4HKGg3tkIPot9M7h5mLcqg1w1th5B99xxVdysZos4AurDGs
	POQz8P1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf62-00000007BiB-39dK;
	Mon, 07 Dec 2026 20:14:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5z-00000007Bgl-1uKc
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 20:14:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEE2F62468;
	Mon,  7 Dec 2026 20:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5E41F00A04;
	Mon,  7 Dec 2026 20:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674438;
	bh=Qg+K8BIJI5U42QO3atU7Jp/pufA3CQ32S2VDpnsjC8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=it9GKTYD3lBPu9JbkNah9hLk/b5sdyq59UWrBj3LUVEj1myBEgObiouSlq91kMoRh
	 /FGLym6TnOasv1ijDhYC5qk18Q2DVTznU2X3G56f1do8yc7eiVQhU9UZo+mrjJpaQb
	 kVWf7W73PfJduVj1pl9vgthQj/J8PaC+np3zABeb+1T/NQvbihBLheBqMHTaCcYZ6b
	 tSDsuCa+oxOb8V5tOOg83hzrcKkmg2SzHiPmxeQhtZ2Q9+2QHUASm7+N9aVzQwyCT5
	 b5Q9voAkQilIELeV/+NduyzQkMHXjIamTKJCzjHFc17PlofrXcKl++1HcmquZku5bW
	 TFHo0NIUnucfA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 07 Dec 2026 20:13:33 +0000
Subject: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
 llvm@lists.linux.dev, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4831; i=ljs@kernel.org;
 h=from:subject:message-id; bh=ZnNobEo5aV/7CcobmTcoKYwsCI/NsEeWKcCZ8Nq1X+E=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFheuMpxcZi3jKH3m5l2XRD1YjN3dGqX1xkRrm00JzS
 zkeXT3fUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgIlUfWNkeN2xUuHBebv1LxVS
 J9yUCMpwS4i2+FMn/VK/6vChTz1WOxh+MS9rYDB12jDlea40j3ZG0G7Wa257tgYKR2+XC8rx6F3
 DCgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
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

The intent of the new VMA flags helpers is that they are equivalent to the
legacy VMA flags interface, i.e. when establishing a constant flag mask,
that the compiler generate a constant value in the assembly.

This, however, is unfortunately broken in some versions of GCC where
arch___set_bit() does a memory clobber which can result in generated
instructions.

Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
which prevents constant-folding regardless of architecture.

clang is also affected, though to a lesser degree, primarily when
CONFIG_CC_OPTIMIZE_FOR_SIZE is set.

Force both the loop unrolling in __mk_vma_flags() and the use of the
generic bit setting API in vma_flags_set_flag() to ensure GCC does the
right thing under these circumstances.

After this patch:

            | Folds         | Full build  |      | Boot +
            | -O2  -Os  DBG | def  allmod | Size | tests
============+===============+=============+======+========
x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  -     -    |  -   |    -
loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y     -    |  -   |    -

Y = mk_vma_flags()/append_vma_flags() of constant bits folds / builds
    clean / tests pass with every compiler tested (GCC >= 11 and clang 23)
- = not tested
a = build error in myri10ge only (GCC 16.2, the only compiler tried),
    the same build error occurs without this patch

bloat-o-meter on defconfig vmlinux:

  x86-64, GCC 11.5  -8254 bytes
  x86-64, GCC 15.3  -4986 bytes
  x86-64, GCC 16.2  -5106 bytes
  x86-64, clang 23   -454 bytes
  arm64, GCC 16.2    +104 bytes
  arm64, clang 23     +29 bytes

Also update the userland VMA tests to reflect the change.

Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/
Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/mm.h                | 6 +++++-
 tools/testing/vma/include/dup.h   | 5 ++++-
 tools/testing/vma/include/stubs.h | 3 +++
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..d0b304e69bc3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -39,6 +39,7 @@
 #include <linux/iommu-debug-pagealloc.h>
 #include <linux/kcsan-checks.h>
 #include <linux/vmemmap-optimization.h>
+#include <linux/unroll.h>
 
 struct mempolicy;
 struct anon_vma;
@@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 {
 	unsigned long *bitmap = flags->__vma_flags;
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
@@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index dc4927d26296..6d850a79f03a 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 {
 	unsigned long *bitmap = ACCESS_PRIVATE(flags, __vma_flags);
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
@@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index ce5df2ede891..c56501e6e8e1 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -31,6 +31,9 @@ struct unmap_desc;
 
 #define data_race(expr) expr
 
+#define unrolled_full
+#define generic___set_bit ___set_bit
+
 #define ASSERT_EXCLUSIVE_WRITER(x)
 
 struct vm_userfaultfd_ctx {};

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
