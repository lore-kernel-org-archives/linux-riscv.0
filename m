Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042FB606A330
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 20:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H3AMYf3n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUehFYm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MKptdNCYO1jwlVErFcdKm6gnw9UooFuD7YexA7kCAwc=; b=H3AMYf3nB21kONR2unJLXqgdqb
	kD2EtRCGja/f+J0IE9Exb2mlRNXmMrx9luWX+iU1KDlyKCqjXH80/BfUFXl5GxIwzwNJus8UNbQKC
	oXUuNVz5DhgVNm0Ixs3fVGlCgZO5JdkDt3D19Yx5j652HW5uGBH7RxD6qFxBDP1mCkWpMpN4bZTv4
	/ea4627Idq42qOLPKV008aojFO2sI7Z+JQMnzP4taSJrYWZuPj8eqe46EaBeL6vV6OVOOWTw6pXwh
	vrANVxiYDrTVs3ZXRv6DO7JVlk91ehzC1d+HlWjB4JEQhK2pFu8yZdzDrOyPec9ymJ3Xad9Bihd4H
	t9b5ttyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5w-00000007Bfc-2TpR;
	Mon, 07 Dec 2026 20:13:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5v-00000007Bf9-1osW
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 20:13:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6AD062040;
	Mon,  7 Dec 2026 20:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21F31F00936;
	Mon,  7 Dec 2026 20:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674434;
	bh=IEBUcXm8FbtU67zWqXhHuyQGxgEizBqNREdK9l8eIIE=;
	h=From:Subject:Date:To:Cc;
	b=XUehFYm8GX24qYYB0LOD9dChlw0DvkjRYcz0nYHHjPIzb43U5vZQd29KuAfqJHlb2
	 p9KKQ11NwvcSwddqamm5/isXqvLmwhyvdd+2iF6KPGcV7HZiSwLVKGC3SV/gOlQQvD
	 al12taCsaaHfYaldbkhG7iX64cHVUeA3RcwuU/DnBUm/wQra3W7YHdUahD0dDEsFlF
	 92IUIzaV8oIxUrAgbAGy9brzNt3bdq+SwTmTMiDzuAom3x4gomC43B/tNlvF8bTPXe
	 YAEWSD68Hbu+BaoesgyicMwA3a70KUxut29HAJMSPuE8zZ8L3Jm9kZ0vsw/tBCuaj6
	 VYnO3OKbyExFg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 0/2] mm/vma: ensure VMA flag operations are constant-folded
Date: Mon, 07 Dec 2026 20:13:32 +0000
Message-Id: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqEMAwAwK+EnA3UglvpVxYPNSY14FZpQQTx7
 8LOA+bGJtWkYYQbq5zWbC8Yoe8AeU0lC9mCEdA7/+m9C6R2UWam85dIt5Qb6b4tVjINHFjG2YV
 BFTvAo4ra9b+/0/O85iHGQWsAAAA=
X-Change-ID: 20261207-fix-gcc-vma-flags-folding-5c7ce8b075ff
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3079; i=ljs@kernel.org;
 h=from:subject:message-id; bh=s7SoaQPgIErPx1Gw5cd/0s860CVHR7W+b/k8UANbAHQ=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFheu2JXfP2Pdhbs/mZ4xzn2++N7M7PkDY9te1y8f2z
 ViwcOt8lY5SFgYxLgZZMUWW51/E9weJhM3rvODvBjOHlQlkCAMXpwBMpCeVkWGm0eL3cSKhT/ui
 A0Nb+5fNFNwUzfSheiH/loYa4UsTdjIwMpxS/pBW3TZ1v1+ev0LWYeYrqz0y2Qq5Sv5vuX5v3eU
 7GawA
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

The vma_flags_t helpers are intended to generate the same code as the
vm_flags_t bitwise operations they replace, that is, operations on
compile-time constant flags should result in constants in the generated
code.

Andrii reported [0] that GCC does not do this for mk_vma_flags(), instead
constructing the flags on the stack at runtime. clang does the same in some
cases.

Patch 1 fixes this, and patch 2 does the same for every other VMA flag
helper found to have the same problem, also ensuring that they fold should
vma_flags_t ever grow beyond a single system word.

Patch 1 has a Fixes tag but intentionally no Cc: stable - the generated
code is larger and slower than intended but is correct, and there is no
measured user-visible impact, so this does not meet the bar for stable.

With the series applied:

            | Folds, 1 word | Folds, 2 words | Full build  |      | Boot +
            | -O2  -Os  DBG | -O2  -Os  DBG  | def  allmod | Size | tests
============+===============+================+=============+======+========
x86-64      |  Y    Y    Y  |  Y    Y    Y   |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y    Y    Y   |  Y     d    |  Y   |    -
riscv64     |  Y    Y    Y  |  b    b    b   |  e     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  Y    Y    Y   |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  c    c    c   |  -     -    |  -   |    -
loongarch64 |  a    Y    a  |  b    b    b   |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y    -    -   |  Y     -    |  -   |    -

Y = folds / builds clean / tests pass with every compiler tested
    (GCC >= 11 and clang 23)
- = not tested
a = folds, but GCC 15.3 leaves a dead stack store in one case
b = folds only where inlined into the user
c = folds, but GCC 13.5 leaves an unused stack frame in some cases
d = build error in myri10ge only, which also occurs without this series
e = builds clean, but only nommu_virt_defconfig was built

See patch 2 for details of each.

An x86-64 defconfig vmlinux shrinks by around 5 KB with GCC 16.2 and 8 KB
with GCC 11.5, with clang and arm64 changing by less than 500 bytes.

[0]: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
Lorenzo Stoakes (ARM) (2):
      mm/vma: fix mk_vma_flags() failing to constant-fold
      mm/vma: ensure constant-folding of VMA flag operations

 include/linux/mm.h                | 107 ++++++++++++++++++++++++++------------
 include/linux/mm_types.h          |  13 ++++-
 include/linux/userfaultfd_k.h     |  24 ++++-----
 mm/vma.h                          |   2 +-
 tools/testing/vma/include/dup.h   |  98 ++++++++++++++++++++++++----------
 tools/testing/vma/include/stubs.h |   3 ++
 6 files changed, 173 insertions(+), 74 deletions(-)
---
base-commit: f29bc496032191a1ba7a827124014d40ec2eb8bc
change-id: 20261207-fix-gcc-vma-flags-folding-5c7ce8b075ff

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
