Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21371606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T2ZJJ3eU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeVyYlhG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ABUtRTcP8GL8SWXTezhO8gDLXhfkBREHZRibtGKwnQ=; b=T2ZJJ3eUIVjNar9dC9bBiri1Bd
	b+T65KqU5wIViiKMwUuG60UxR3/zaI2XmWmaCX5qMzUhNUMSjajdN2jHfx3H9rHjweDyV39w/5us6
	5tAINuDmVYrWi9+32QYe6YFa1B1s/1oVcXePzOMsjuZi6TP2C27KpigFzxuTJteMfSqC/rtFj2n6m
	JWUI3EXLvYebLcE25wmeCDTp0gVHdfbAToaHlvINDHGCkw8zTXBgnMLGVU0nHuNgqR7BUfTWGaymx
	C2/Ft/V/7ufGGPFN0dS0rH1oQIfu75ItdN+7DQVeO2HTJaK/A1D0UHzbA7hGomkLPZgUGY70E98ry
	C4Oz0GXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAx5-00000008bGr-0BLq;
	Mon, 14 Dec 2026 18:39:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAwz-00000008bBj-19iC;
	Mon, 14 Dec 2026 18:39:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BAD440745;
	Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488FA1F0156B;
	Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273544;
	bh=DMnOm0my1ivJ9zNJwFS00pmClgJ4WhxjSgo8rFOss6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CeVyYlhGWiynbTtwhplfdi5QDRuG5Xr684ijmq/eGmp7e4gz3PoR/U5Rp765hptYL
	 sMrEhYmhYsA5Fj//v3QazdwMuteNnfoQMdKPX/qQEB0N3UwMVP2udYS3okObwLNZBr
	 MLhoX3513G4G2PyMt8I2MHIW0I4Kpz32UDK5o4Ng+tg6iBXD3G7c1Ff2pn/2xydy/b
	 aDXCBxYAMEb4wEQ0gEzaK+6o45Z23Mdt5boqZ5fmRhFK33Ex01am8liWB7N37wmIB8
	 riid0FleIGcd2V/jPOemdZwAqXlAYrXWvyxmC9VuBMDaTa/IalpLRB5ctZ+P2doOKz
	 p1H3PNJPdYswg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:15 +0100
Subject: [PATCH RFC 02/10] x86/uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-work-lockdep-nofault-v1-2-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334; i=brauner@kernel.org;
 h=from:subject:message-id; bh=LlkFw82qdtg7lPRV5rhKaTqI44njAh1G3iqWRmOrxOM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDerSWlUf45ko6MFJy8cgisMr/1+/Is1UDmpT
 TNS+aSXdFSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qwAKCRCOsFbVPuyx
 LQZlEADn0B9DlyoHql4BrPhsO6BycbNLNInQxcUf/EcVBvRzvavmKrqym7lqYMD8K3jEOTNiuv0
 ULIipe73rYSt1GbKbksEa/rW+5x9aXZYABZ7WtXroPBMc+x4l1kNGUGK1Hza+FNr4p7mTvNPpdQ
 8SV8yxkkad0Fiku3liONKp6n6DkZo1JKuWJROz5kehhv2TCmAT1khlBsd1WNeLfNY1139ARbRRe
 h1wm12VgfNeib8jinmV9PQj9oTxi2wNNMUfFvRAgEcrTys5UWyQSCIspluWP2P6gBf05xKYQFrz
 a8+BKq1wSZVQKUzlJJ1/LuPunBo09SwXzRFvpMP7pBWdJ1pXi+VPAyq3E0jBiNMLHelqrrODZ2z
 VA6FXBWa4V2he41x7GgTF4Ko7nDftyF/Friq8c1sQGiZgaWJ/IbO/v2LzNTjPsywcBjsEU66RU2
 iV9gcWKvBX1jE9DnNKMIJpQPTHRODFjutEVkqWFHGKnaR+EbqVKYE2V8oyWuV0/DMhMPZCIawBk
 QUhSPYsaG0zF0MZYfebyW3lz8t0wOgDDcuGMTKGITq5DuhCzgyhI75M8RnXIhnpcWmr6sIqn9Kl
 Hf5pEsMrt4U5f1HVZTsdf1LYbqGm2fhadM+qjZ5nHV0wGQdyhR90uUhLUyaOrDMqGHYTqcw3WAF
 TBFCvgpYD2SwR9g==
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

Call might_fault() in user_access_begin() and in
masked_user_access_begin() so that lockdep sees the user accesses that
are done with the unsafe accessors. It has to happen before user access
is enabled.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/x86/include/asm/uaccess.h    | 1 +
 arch/x86/include/asm/uaccess_64.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/include/asm/uaccess.h b/arch/x86/include/asm/uaccess.h
index f4700ad6b5ec..d876982d3de8 100644
--- a/arch/x86/include/asm/uaccess.h
+++ b/arch/x86/include/asm/uaccess.h
@@ -465,6 +465,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
+	might_fault();
 	__uaccess_begin_nospec();
 	return 1;
 }
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..39bfa2fb2587 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -74,6 +74,7 @@ static inline void __user *mask_user_address(const void __user *ptr)
 #define masked_user_access_begin(x) ({				\
 	auto __masked_ptr = (x);				\
 	__masked_ptr = mask_user_address(__masked_ptr);		\
+	might_fault();						\
 	__uaccess_begin(); __masked_ptr; })
 
 /*

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
