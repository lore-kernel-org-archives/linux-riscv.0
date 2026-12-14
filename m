Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E884606A321
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ge+bukxM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLEUxeR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HTtP5nI6K9J7KBP/V4JC+naSm+P6nsr4RUa+OOLl49E=; b=ge+bukxM+XifM4jSLo1rig1ims
	PmsHi8kQOFpSaqcMp4ZcJiZLiJxsRqaaLY2EESrf/boXKcHdmkq4edShQ0n4QI32dT/9y0rnyVdVr
	dKpvPYyo00MrUDKwvYGAlHxCEYlkTWR+5IdQp/zflqYG1x1gLzPMiljeKVZ8Yr0vENzNJ3IptU9ZO
	G0mO9RDFTgIUlx5JMiNWtqwwbfyG2yRmwQakWlCk61gtFWva8ugWyodD+9lZcmh88cl5pWy4b4SXu
	P5NhaUnqTX+zJD/pDdcXBhvFpQ9MpPXLIHswg7dn3F/4zmzGoWVcTmq/BxDxnUT2kP5FI6AmpvW/1
	2zfL6ShA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxG-00000008bVt-02vy;
	Mon, 14 Dec 2026 18:39:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAx8-00000008bKy-2hbt;
	Mon, 14 Dec 2026 18:39:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C9C440FDB;
	Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABBA1F01564;
	Mon, 14 Dec 2026 18:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273554;
	bh=SiXZJu3suzvqC/N+z/wA7UigHFob8FjlH/RbhxYNh8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZLEUxeR4tlWhA1xidKAVAngz2ltsTyDzo4QCH3tGZPdW8cKNucgn82eo502OrmE1u
	 3fMu7ySjG6o5yhWCors+ulGhv/ehDi5ORCkQiHP2ebijVMl2JaZqqkwkkBfJwXLWyY
	 QasPaGT2aiKOnK54XFbi+rPUPQUCRP6RwlN3Dnqp4YX4LsvY/Xp46LZ9ZFc7MyAWlT
	 GgCd+uD0DIIj+6VzHnOfF0vDRgCFwMjD7ZQpJHA1efxzuae3Fp9fhe2wuHKVGWCSXy
	 k0lFLNjhdKC+bNnOs6/AokQn/ooCSxKHY+ZemO6SEjtMgszgt34M8EHG/9FztHlmwx
	 ZZd3BppDTAGwA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:17 +0100
Subject: [PATCH RFC 04/10] riscv/uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-4-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=712; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RZ0O4wFzUSGvEQ+PWjCIXWxL3Gnqz4Opp++j4AM71Zw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDevLBHcMlyaJgK+lW9TsTaZOSpHSWEnFxO6V
 +pDXt6DSiGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3rwAKCRCOsFbVPuyx
 LXpKEADLi8AmQJnglhvuKTE5RRgMUHP37JcQ/zY1f1Wg46bCN9oYgDfybvagx5107kj/qe0urSJ
 oCqjl50R/tLb/X3609MIkCpcZ1N1yoEhAyjWyp1teebOAQ/3cTK0C+0JSfoQkgJs9YZsyqzbIhU
 AhPnSd4Jq8CvZsHP3kaXr3wOK7N7pGsp9SCHdiSNyMEi0KLzktu7n1qS/QlwYcBcYHb54gfLKdH
 C6IjYOrdFsx7nejJ5n+TIOsc1fu8HtbDSeqlVdx8Hj1FtMJ2GifcQCoCX5xhxUMbcT600dLQ5Hg
 2X/VZvpN6CybpkKsMm60f6KuMUl0BpsWu34IZd8wZ5t0vBrS+XS9Np4IYqKTN9njepPFuUCRibo
 lm371eafwDSzPNP2osKneNknACCYadpz9QprpXokWJOBenDy6ahCRXse29k4enzHadb1qzhyPnD
 FNt8CALXlrXy6Z7aTfFUNc5zI2vFQrG8l03Cz5vF0nIWb4jCxh/oMbOAdpuDe6pB8jfxrtNNS+H
 aXnE62p/5YgsWZPMnV7a+CrBvcYx/TlLQnzzkZGSN/7pxgVIgP/6/AR3TJalsE3dmQ9/rW8MroJ
 kESNuh0tREEclA0LAW5shoUuGvfxdiRIi1jZu/oflhuBIOe0cQcgMSWDPYnDR1UguKLqSdSGUHb
 Kqxk3kvLoZ45JLA==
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

Call might_fault() in user_access_begin() so that lockdep sees the user
accesses that are done with the unsafe accessors.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/riscv/include/asm/uaccess.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..914c82ce23d0 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -457,6 +457,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr, len)))
 		return 0;
+	might_fault();
 	__enable_user_access();
 	return 1;
 }

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
