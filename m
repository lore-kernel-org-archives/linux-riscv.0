Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F14606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hN6nxFSX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDens+tw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QYayuvTGEpze73CswhNHwk+4oSWxUYkcZWzUF0m9k5k=; b=hN6nxFSXk89TGZmIirTwgOT613
	B2/mEBHEjjZNZo0vPw5rKPOKo6f3atZLX/+XcshhgKxJkKbjGclyUOryE4Dye9go7TcBAimtfWJyZ
	81c50WD9jCJtlJ4hNdkleLBXnoeYNyxA+qFIHLUrER62TTo356nKFZP3CVl5YcNifQ4Gs+VkW++yr
	RQX6oYDwmeG5xHp7K1FyDQkJNeqYmuMnTVkLusyRchCZ8r+VSOqgbET96BaXXT7JPvUqKeyP41yS2
	GxtS7+hFqcIVnK4EJZT/7XIromkWj3k79m5JLOnqLHrNszYke3KKRfh2F+smjtF7XtOzehkbAw4gi
	5KMMi7hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxL-00000008bfL-1ZyH;
	Mon, 14 Dec 2026 18:39:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxD-00000008bRX-29vO;
	Mon, 14 Dec 2026 18:39:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E570A6236B;
	Mon, 14 Dec 2026 18:39:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27F41F01564;
	Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273558;
	bh=YfeIwO5bXO6JO5yHntBInJoN88b/DxbDYBKY5uIvdWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EDens+twraeSKivd9WFA6UQ9rux0wXmflRl/gvLv73aYv0WljOyEaV5U+jLJTPuJr
	 Zyfg0SbLiy4x9Nw04zfEyPkp/9CGvChlnDm2e80EgFCgdRHOQ2P/dT9JZp6Qcwr4qG
	 3fSeQX5DZCFV6Z8vYsqAxjLq5TuzDFILJlaPl3jf9rOwbuH48ehnOtqdpV0zxhfy0h
	 oVqJXy3ioR/yoNYsm/bygzPLZAOnVk6TCDRKc9hglg8kxJxSGvNIzCKm6+Dzk14vgS
	 6I4xL5vMTeAvjNsHfMn22aIx/vNNJZFcMM6bbKLrekukruuTZT1kp/jQ5HnKE8mF6y
	 XylWTUHs2ysYg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:18 +0100
Subject: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1025; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0aL8rSh3NOiY0eBE6fHth1MSZK3PtkSumkxHxZ0lEVM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDewW+07tchxYsUhBn/efvHqPT8zGRvPJWqj0
 sjiRxQurSGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3sAAKCRCOsFbVPuyx
 LQD5EADckWADTLg/qo3Bf8WpeP2bIrhTEVeJG7oEoAAQynBfz0CykUfZcqdtCXqCsJqKKuMLBx4
 Kqyls7cIAY4UlwemMA5ytRfOuzPloaUd93+ucVWnK9vhv9zS8aMo0e1Frumzs3yGkF+XqBkBlf/
 tXEs9RLmAhOs28gftZ5U4v47UO9NkJsTjEFSmu6TMSClP16esU26du/N9h8DON99eQF1xejDF7Y
 266xWyhCL8pDGgh44y8IF1VUvbbD9bltcMzW13uYuVRAsHVMdXowpFTkADj+lL+zN7L3NfFjGg7
 qW3CuzbH+jBKV1vqjhkRkS0sPY7k3/OWcgHDfZ2E3PZO4pnQiDybuSaaZWpC6o/5swGBbzGkcpG
 TLYzj+qHZRw7cNFigRDt69IJYJ1qn6w1hY5h64y5zON9Ntp7xqlCaVqc+Nli/1Trz8G1SiEo+BG
 DOdCvFl0rcVa4YJYwlSV1LDzs/aBtq+zXvq+Bexq5vBh1kkXK1CubcZzNG3/NGR/Az6y7y72Dzv
 eZOfpygQV1H7SP8imK9DJpYvJHS85JTa391t+E/ziMJtNcLZ+u5a8mwGZIeLR7HcfyKC1Uznwvc
 9HKnORL6/HRwzfWmQp7csSoz14vbmb4KhSOAwWEpVXijvga1vm8rINtC44w3D5FqLWhfNFwpK9f
 3eRrBy6WfiPJkXQ==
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

A page fault in kernel mode takes mmap_lock with mmap_read_trylock()
and only sleeps on it when that fails. Lockdep doesn't record a
dependency for a trylock. So it only learns that the locks of the
faulting task are held across mmap_lock when the fault happens to race
with a writer.

Use might_lock_read() before the trylock. The fault may sleep on
mmap_lock after all.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 mm/mmap_lock.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 83b7d3ded0dc..9cf9706c872b 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 
 static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct pt_regs *regs)
 {
+	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */
+	if (regs && !user_mode(regs))
+		might_lock_read(&mm->mmap_lock);
+
 	if (likely(mmap_read_trylock(mm)))
 		return true;
 

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
