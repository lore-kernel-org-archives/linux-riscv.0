Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5EE606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQNan1hQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LUsqXQLEmtP9mHJ8CtS2gcmmE7/P+uN7v5dheJe/2F8=; b=sQNan1hQaLUBucax2/oCjdfT3W
	rRUBaYDCZ/uyBxaxaZ3EbSUdXxybMJu3RngAlMNYwB7tOhtFlHxcB7IN8nMc0qG4Nqn2hdD46bkmG
	G5a3LnXvENcu1TTBrir8xVEaEhZHOtiZ96DLYKhn8/YZXygz1tI8KzWQz76TW7Cdoa9OGN7FcXFRm
	SaGSmve4FMK5Q0vXAu71G+4TcErta+r0q5WPnFbc0saP+BHA/I2VMseOkABiFWUk9dI26UGCxzcbV
	ozggS72ryevNsL+t/DUugaJeOlZIpvqszxGGbhxZ7iNyMaQttgoIphsL5Ec8auZGcG5CUqZlwDCbf
	CRyWC9OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmd-0000000GxBI-2mLm;
	Fri, 04 Dec 2026 07:32:43 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNko-0000000Gwpy-3YdX;
	Fri, 04 Dec 2026 07:31:36 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=U8zj+5BvQsPpZP9hVXy5CFUPx8mYNQ2hRKp+Ev2Pge+KOrJeQkrNkIer/6PHYomdvJQYck
	cioi/5v8Ef/iPhZR1htYyzVF6oYNhWaBb4gJ/cXzHZ+cXVd5DY4dzRkYPmCtOsK3YHq7B7
	w0Vkmj773+DESRQsVnxtrR7ocfaiddqsrUd8fpcdsBTvwni+9rkRVzCg629P7yJ1c8bZQW
	3XinIj8nLg6x4Iim2kX8yjuQ4aTao5vFlkQiuq5sEpoDrD+gkuihxnnnG/ZHdlHA9XFXF4
	U+SjsH3FZz46IviRmFqLR56j/iW0g+7hSW7fWWreZsty5fLLrqwF2eryqLvKMw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=2fAXk9qheEKyFNhsoikmbnFbZRSjGo88zzoFWGjCumrxQb1Bu2mCjT8dgYfxqkNciiBDrQ
	304l5LQ87Xu20RDg==
Date: Fri, 04 Dec 2026 08:30:28 +0100
Subject: [PATCH 1/9] csky/vdso: Remove all gettimeofday() remnants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-1-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1166;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=P1bBpiVY/SEYbt+H7ZyVFUAWqX0Sm2B4mUcTfRXPTUs=;
 b=Voh8OOp7KZwfrG2/WkL1FQEysLk7Wf9RYNRDs+QiqmHzmIhX94uP61uksM0WxNS0DlisG+3by
 g+mWwXmMc1HCe+X/bBt6cY6OJJRuJvYyRjuEa8jBATI8Xjw2GqyCPel
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_584858_F7B20A87 
X-CRM114-Status: UNSURE (   6.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIENTS1kgdkRTTyBkb2VzIG5vdCBzdXBwb3J0IGdldHRpbWVvZmRheSgpIGFueW1vcmUuCgpS
ZW1vdmUgdGhlIHJlbWFpbmluZywgZGVhZCBidWlsZCBpbnRlZ3JhdGlvbnMuCgpGaXhlczogY2Yx
MjQ2OTYwMGZlICgiY3NreS92ZHNvOiBSZW1vdmUgZ2V0dGltZW9mZGF5KCkgYW5kIGZyaWVuZHMg
ZnJvbSBWRFNPIikKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFdlacOfc2NodWggPHRob21hcy53ZWlz
c3NjaHVoQGxpbnV0cm9uaXguZGU+Ci0tLQogYXJjaC9jc2t5L2tlcm5lbC92ZHNvL01ha2VmaWxl
IHwgOSArLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgOCBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS9hcmNoL2Nza3kva2VybmVsL3Zkc28vTWFrZWZpbGUgYi9hcmNo
L2Nza3kva2VybmVsL3Zkc28vTWFrZWZpbGUKaW5kZXggYTMwNDIyODdhMDcwLi43N2M3MDg1MTMx
OGEgMTAwNjQ0Ci0tLSBhL2FyY2gvY3NreS9rZXJuZWwvdmRzby9NYWtlZmlsZQorKysgYi9hcmNo
L2Nza3kva2VybmVsL3Zkc28vTWFrZWZpbGUKQEAgLTEsMTkgKzEsMTIgQEAKICMgU1BEWC1MaWNl
bnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb25seQogCi0jIEluY2x1ZGUgdGhlIGdlbmVyaWMgTWFr
ZWZpbGUgdG8gY2hlY2sgdGhlIGJ1aWx0IHZkc28uCi1pbmNsdWRlICQoc3JjdHJlZSkvbGliL3Zk
c28vTWFrZWZpbGUuaW5jbHVkZQotCiAjIFN5bWJvbHMgcHJlc2VudCBpbiB0aGUgdmRzbwogdmRz
by1zeW1zICArPSBydF9zaWdyZXR1cm4KIAogIyBGaWxlcyB0byBsaW5rIGludG8gdGhlIHZkc28K
IG9iai12ZHNvID0gJChwYXRzdWJzdCAlLCAlLm8sICQodmRzby1zeW1zKSkgbm90ZS5vCiAKLWlm
bmVxICgkKGMtZ2V0dGltZW9mZGF5LXkpLCkKLQlDRkxBR1NfdmdldHRpbWVvZmRheS5vICs9IC1p
bmNsdWRlICQoYy1nZXR0aW1lb2ZkYXkteSkKLWVuZGlmCi0KLWNjZmxhZ3MteSA6PSAtZm5vLXN0
YWNrLXByb3RlY3RvciAtREJVSUxEX1ZEU08zMgorY2NmbGFncy15IDo9IC1mbm8tc3RhY2stcHJv
dGVjdG9yCiAKICMgQnVpbGQgcnVsZXMKIHRhcmdldHMgOj0gJChvYmotdmRzbykgdmRzby5zbyB2
ZHNvLnNvLmRiZyB2ZHNvLmxkcyB2ZHNvLWR1bW15Lm8KCi0tIAoyLjU2LjEKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5n
IGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
