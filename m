Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9091A606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+bQ5RD3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXTMXEwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ta9+ONNKOW/MEnTAGhmm69GhKBM1lj6IpZqVKUY75Zg=; b=O+bQ5RD37S5XVdCIB8Cy+hUXe5
	hV3J/zvnXWLUUiN9DQUyfQ/cYwx7GJSTPuZlBOyBOYxxbfXZTNPrCTTEiEBrF0rYL2l8hgSAow/9K
	5Elj4IPiABtrQ1ffZT5uv6A3WVL49XL7P0u/ARR5DEGRVoiO+VcnQjZ/2/+uTyDm5BKQDrATgSkzm
	iMDgsiRwFHP6ATFGzxb2XWZYJrMFcRRZc2gXGUlDeTlKvTSTlmOAkED1xTh+YdeOs9yhXv6S7rWN6
	vn25vbSio+RG6ijprA+1MXkR4qYYq8Ok3c1wNGDYMobDHyZcgq9y60nqx8cvnTDWlAnFl2LTZQs50
	0bVPiBjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAwy-00000008bBO-3ZTQ;
	Mon, 14 Dec 2026 18:39:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAwv-00000008b8t-2m78;
	Mon, 14 Dec 2026 18:39:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D71E60E15;
	Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA42E1F00936;
	Mon, 14 Dec 2026 18:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273540;
	bh=RcvWDp6+HufGXNIyRDEOectjQXhO7+DIZM43I7S/lUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dXTMXEwJbdf9vUpek+5RGiZdu9szEvxqejWT+YrfrPzkpVY0gKxuSpGhxPD07sOAx
	 Fa8DdyOG6wj+O5lE7DMfzx2S9uMyA92R2lyGMqxkRx9d2/8zfL+EUYoThCiteUgRDk
	 9bpqTAc5TTJR0u7ZkGNn7OBbPOSzV7lTIQ+4o9GMwEb+902Vvo5D2KizByuqwa0G+o
	 fvyNBSIjBCH4V2YfB67priiVU9VDvUCbp3osDSLwtPBClkzlPtudIh7EG0WlHlIGbP
	 XaR9xqkgp5b0zBH0ycX0KdYz3pomgXKBBDOBE0uGjoLUjLFupkJawlb7fN6qbiAnqu
	 xz8ftlRX9hBQQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:14 +0100
Subject: [PATCH RFC 01/10] uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-1-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744; i=brauner@kernel.org;
 h=from:subject:message-id; bh=3HbNuylaozcjz+WwRxuy4l68jzrMFVBvSrjkJtpqYzE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeqpkeN6LLHJ7qnNfSH0XLc4A2hhfFYwGl5L
 +xetzcbQiiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qgAKCRCOsFbVPuyx
 LRycEACc3I74fCR5uf/hGlyZ0cH7T31mmA1PN6lpAwBzqnTGZSkxIP3mCiJZkSZugz2mcGkpaU+
 Ne52okWrsM/p+8W2wya7G/K8lBms8ut8LeSOvqZPZsT6+xjZOu2ICxUQ9LOzDAOopEIa3OuwcWm
 mBfkyWTpNLE3NrRkSHmlAdwwRsXmB1d6gtxiuruJxfhCZ7lpX5UsnI2JZAmHpWTOCz0imh+aoWa
 i43GcDc66fA/rH9uKKZvBQ5IXLwPAwtBNBaPOKHDkI6adzrFC6o0enFy4gyohAK9PO2Dd+Awf0F
 UrVT73wgwbN8sGdBW6uZhgX4prBa2p2vGe7q0/dZ6VU5TeJtxwMNjgE3epaTYGgDQyhnKWEu4ys
 bjB+txlDb3Ho5kTzMJ/NIy4gxc4GD2b6MqiICqRWwgtf/Q4ebiVm5GgsB9B6HFR7/WALSpWJ5Zq
 vpa3QDKSJpEkwBmGDlGR6wKmXdzFP+c1i7sx6c6sc66mZqWKZkgg+EirELn0wlfkztD7K2bOk1e
 DqQY8Tp7MOpdHLT9b6tI1ha0te4MRe6CpEUMU45xeIx+WdErYnJlgyrdW0/9ECrFRf72otY+l4i
 YUbIKBpShtUIV1MA4A3WGHGWa8mrBnYJ2ZesKVkx651a+CIwBu19TUf+IS1Nnbs1GFOUld4PUsF
 yVgjm9yJQxCXjSA==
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

get_user(), put_user() and copy_{to,from}_user() call might_fault(). So
lockdep knows that the locks the caller holds might be held across a
page fault. The unsafe accessors don't. A user access that is opened
with user_access_begin() and done with unsafe_get_user() and friends is
invisible to lockdep unless it really faults and the fault has to sleep
on mmap_lock.

filldir() does that so getdents() isn't covered. Neither are poll(),
the signal frame setup, rseq and everything else that uses the scoped
user access helpers.

powerpc has had might_fault() in its user_access_begin() since
commit 7d506ca97b66 ("powerpc/uaccess: Avoid might_fault() when user
access is enabled"). Do the same for the generic fallback. The
architectures that have their own user_access_begin() follow.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/uaccess.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..35bee9c92581 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -685,7 +685,14 @@ do {							\
 #endif /* arch_unsafe_get_user */
 
 #else /* user_access_begin */
-#define user_access_begin(ptr,len) access_ok(ptr, len)
+static __must_check __always_inline bool user_access_begin(const void __user *ptr, size_t len)
+{
+	if (unlikely(!access_ok(ptr, len)))
+		return false;
+	might_fault();
+	return true;
+}
+#define user_access_begin user_access_begin
 #define user_access_end() do { } while (0)
 #define unsafe_op_wrap(op, err) do { if (unlikely(op)) goto err; } while (0)
 #define unsafe_get_user(x,p,e) unsafe_op_wrap(__get_user(x,p),e)

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
