Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D42606A338
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUzjtcq+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWpQvPNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8r70zS5ARS21ePLyyLHFUm3EorPjNfXMkbDgwrHDoZM=; b=uUzjtcq+0O3o11qZjoo/i5vPtM
	66JWxtXz8wDQCo+tIR13CXfAx1ULZgcgrMJsdlVo6bjXnYryLFK0Q3gYW1B2auJLkVpj5mfYL7LDV
	qMrXDLo04P77A43SomjSDFXbqeux7COTnrGb19FLiB/JHBul4IMzz8Ga7M2QvPXPA7rj2HaV//X+H
	MQOOc+4csJNlROAIYWGOvHETowuMqu7unBAutZSC6XrcmMCcTNjeU7cNid6SZDMpKcqX28/LxQCID
	6ym3fSW+Kvu66dxGGAhI/DpwdK7pi4MZKEyiIzOWhiCs1eb0hd5NAz6wwslImQzRbEr8YH4hhnGjj
	nBQpx/FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxi-00000008cOl-1stz;
	Mon, 14 Dec 2026 18:39:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxa-00000008c5N-1Opd;
	Mon, 14 Dec 2026 18:39:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4D4A61FC3;
	Mon, 14 Dec 2026 18:39:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF7B1F01564;
	Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273581;
	bh=E4ZOqtNIGgjl3QpMe37R3wtBgTH/QN7O5KjVhJUrYqA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SWpQvPNjdEOqE01VKCKsF8E7qZSANPW5ShF7bClg+Cb26CUUP/YjnskdD8O2ULzRF
	 05uCNqCJsaPKrVtLPXhj/KUnbkRxHOgmd5gFK6VttesH+vXqnXkKrHtA8vXfaYhS+p
	 vyaadKmlHC9LFmfdxBfEBTtw0XqnAB6ZCdDDUjw0blJV/rPrtimZNY3shvShYsIDj+
	 zC2Igvh6tG2yb3HJJrKkmxvkUAiwRaa8T7ocvj1JZpwgKY3iTHTnk/OfuxHj/8E+XP
	 eMjOBAycrbvPFnXC8yGEXQMlnNq8MZK+NbIvGOeosNDLnobYIYKAYBXY5nZ7gQDksJ
	 K8hE6VUfkc1VQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:23 +0100
Subject: [PATCH RFC 10/10] namespace: don't allow page faults under
 namespace_sem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=937; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0cta1I295htukldG0+vE7fdesyajfhH8K5ULcisr1To=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe4OgrWIskMNekAr6ryITHlngnN3lJW9J6om
 8Kgz3Ga1HmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3uAAKCRCOsFbVPuyx
 LbfwD/sE4gUY2jmZWEgY67M305rLv3DdenH1AH6HWC51xZMgPPUHtxo0HsYlvoNKgc2UNmuTmkI
 8EKg994PCHe1/j2inTG5hLnLrExddXcSPU7SQ0kSADVdvcwa2PSudp0uN04JEh4keCsioYrWFwm
 J+OTQWearzQ5ylHx2NZRqZje1PigZeFbeq8f1cLbAbimCFQHA6OeZ53P/UVOmWyl95qNthWGQpw
 G6yKNFPnTDy/yU9dHSNCiRd3+3VHKpHymalDPuvs+jM8yh2M/kFCYv01eZSjo7iS8YnSLrd7dBy
 Jt0k3sg7rFm2ST/BYFsMWGb2BSm1XGE+cdVgNEIG87Kplu1JfyA0Aef1SYbJs4ZEJ7xLvtjmMdW
 bzTrxr/vt2OseZKRuLStqQpp7XLX38qJUMi/xtcwZ0vhUhvrljgzvE7IuE/VXF1SITWXy3LDdF2
 NJMoOKLtBVgdJfEKC5imuSHAMMxZJwmt7MZmK9mFJ6RO39H7TVnF8diXEJim/rgq57DBgSJwvis
 /8KFdKWcSuSPcZbgELzhZgXmebeo8mWC7vAPryQUWEA3G66V3aywynyw5wO1Ve2Ufexo48YyCAY
 u54DXG3Sux+6WY7PwREaUyI0q81NIjrO0yKL9Ikgq4QuDeM+p9DR/XInmTf4gLX8X/4Et/yJ/yp
 HrVZ8D+pwauKRig==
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

namespace_sem is taken by everything that changes or walks the mount
tree. Nothing copies to or from userspace while it is held: statmount()
and listmount() copy out after they dropped it and seq files copy
after ->stop(). Let lockdep make sure that it stays that way.

Note that bpf lsm programs that can sleep run under it via sb_statfs
and sb_show_options. If they read user memory lockdep will splat now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 25e196c05126..7f15b4f206f4 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6481,6 +6481,8 @@ void __init mnt_init(void)
 {
 	int err;
 
+	lockdep_set_nofault(&namespace_sem);
+
 	mnt_cache = kmem_cache_create("mnt_cache", sizeof(struct mount),
 			0, SLAB_HWCACHE_ALIGN|SLAB_PANIC|SLAB_ACCOUNT, NULL);
 

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
