Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CD4606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ASp/2T21;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3z/ThcI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eEAcKQRTmc1hnOilMh/saA1V72PerLW2KqbFIvIHv7Q=; b=ASp/2T21cPZqqxR1wEWY2ycYay
	UNdWvG2o02vn8kWrQb16UGWXlYLutgv9PoUJMexE0UljOA0J9dIfCkVXcFQx312JRwHWN9Zo+rwHk
	gfjlT0+vvHbmWxtj3OZUqkFW6/WoFMNrxMo1IruM+XrAwSAOJaeLPaWm0qW375pG00Nr3ztrsbGIK
	GOIlOe4e2qtFT8uG8ZYTE73+wYiiCyjCzU0IwZ8SmsXODZwL2dJfCuvgBXQZeWnYT62ITdsgrfCVu
	EtQ61AU/xDywuVCJCWzRZykTeIfB3gDMi1M+fYZVNCG+um//atfy83+H/9pMzq55gQ0xpiwIleIW1
	6+yyGq5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxZ-00000008c4q-2h36;
	Mon, 14 Dec 2026 18:39:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxR-00000008bpH-0TQi;
	Mon, 14 Dec 2026 18:39:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFAE141290;
	Mon, 14 Dec 2026 18:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3011B1F00936;
	Mon, 14 Dec 2026 18:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273572;
	bh=xQjxCMceSRQB0JNxkEqN916qTMK7NOQZmUaObf2xaMA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k3z/ThcItSbKQtVmYCPhzcfXk+uyhvBB++WhKUazRqbG33p5FeaP030JGIWX5wE0K
	 aZAMwlzIJyCvIgeG4fea+VZW8pHaPDoz5oICC+XF+EdjceoykFv8uCCXmJ7Mm2TvHT
	 zGpzG9Tb7D5LF+zMjjDBeXPYPgSDtrgUQx0KJwHp77CSDbIbbKIH6FD4yPFD88kDP/
	 vMVlH66ju1WbY07qIO6EJx09C2sblNeJWw2FJ9Nuhkju4uUccnXgSb5CPxppmO5tWW
	 Fq8QnY65h+n+KW2MxAl+zo62BW00sy6p39FGHjzLZwmXNqqUyKegv0bX+x8bqCD2EF
	 KMCepJyLlEHnQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:21 +0100
Subject: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1023; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nkZtUlzQ7tVh4uMAJ7AnlOOhomRKTAeuInDhI9hnRcY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe1nEo8IBHx9+Hon962YPiNMP77bHlQoG+yv
 v643GGBUniJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3tQAKCRCOsFbVPuyx
 LV2tD/93t2ORdKSBvaUs1Q4AtmQEZJ0QyIAmEWOzAgbEhEyOyo1zz1ARlyT71b3uChm1NxYxnLY
 E7jEYfmXdUXtXnsoQAq1XcMeY2gY2/rRWTVC1XKFz2H0Wlfh3Z9FrcpAfDYOPhvbOhlvIErFJs6
 A0HP7BBdc+Tcf59i00SbxaaTNgzE3FBieOA6dZevaoWqUoZO7f9s9Xw32ZEhKPcOoAWI3aAg1bG
 YSqw2LXt2VAXhoJOHuAAbWPCiQ5HDeH3tF7a+bcDxQaHujuKp02zBGLOX4+M7AHfxzQr2m3+NmI
 xzyzixz6tTOc04usZq1aVmc6carGioX1hh4YuaZ2VYV1SXiadXCejNelujPqz9xuyzb+BWWDM04
 RjuyZsxaZyORKdMenWE8NARLzuENYg8pIGoPvLWkARTIeQoaj2n/C6Jk2QUX2RXgg0haq5QLb6Z
 cjooy70i6bwkpQjFkEikvibpklCxQ+xyUhWEeBhD3L6Jiq0Wh2LR84CSX60iA71kBzbQt4jwnwK
 GjJ81e++OZEUHkTVGl8WwVCHLe9oSspMoZoFVcoJ2lj1lt1Hf4rdB3ZVFoNHhkA4JssA1X7d+ZH
 h/C1y2IVjHhlNSb52OkzA4gRQCsVQZqcKoxJnVUr+XabPX5Fz9pt3b+1VTWJoSq+JV5u3uY6/Tn
 YhKSdtUEMvkjLkQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

might_fault() takes mmap_lock for lockdep and so does everything else
that may fault in user memory, e.g., gup. And whoever waits for
mmap_lock may wait for as long as a page fault of another task takes.

Give mmap_lock LD_WAIT_FAULT as its wait type. Lockdep now complains
when mmap_lock is taken or might_fault() is called under a lock that
was marked with lockdep_set_nofault().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed37152..4ddea7118c6e 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1083,6 +1083,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
 static void mmap_init_lock(struct mm_struct *mm)
 {
 	init_rwsem(&mm->mmap_lock);
+	/* Waiting for mmap_lock can take as long as a page fault. */
+	lockdep_set_wait_type(&mm->mmap_lock, LD_WAIT_FAULT);
 	mm_lock_seqcount_init(mm);
 	rcuwait_init(&mm->vma_writer_wait);
 }

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
