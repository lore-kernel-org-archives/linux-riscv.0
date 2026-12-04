Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BD3606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xB6tgwn6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uSOyOSCv;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0nyOZQHv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jEFVeRQ/U1inBcOFTDn/etWlEJEtOUQuimbmfBLYxUE=; b=xB6tgwn6/MgI/oWg515rsA6xI7
	OYBqJhcLclgqfnjP7IEjMnYhMfUSO85+OF6kApsYdq8w7r48CMHy1FC/FIabzG0K1449R298roSiH
	c6P+3Hs0u8hTkCZVXcvGA4aO9ppra+29nPHavIRBb40qhQGQM99PSa/bD71uHnpm9GKHGJR6HeF95
	1XbkylMWWtOYbBGssY1Xz/IUqr5avtxuoFv4HaLuFZV0UQcLuZlhAnnWMZ7nMcURsTsO1kea7F/Kx
	5s7X/Q9TBdqtLgExHzfOe3fMc11rPKIVM2B8mMQScrOAitWozlSFUy869OaBcDI5/P4G5g5WGLvmD
	zCzrMxmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmc-0000000Gx9R-1kuP;
	Fri, 04 Dec 2026 07:32:42 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNkp-0000000Gwq3-2C51;
	Fri, 04 Dec 2026 07:31:36 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xJOeRkgceIUdpzYP9G/bZ6yca3yDzgtqmhsXCy54I34=;
	b=uSOyOSCvdf6WyiRhOsv3oENIDqTV5i1JOyUv/VBiMvLYS2SO1MdBLe7YAd22gix+V3bMch
	hwp/oYogG0F7oXj9Z8vFhC/QKIp2Q9dMIQXKm4I5e7I02+sJZqDTDZW36oLiERPQmny6cZ
	/f13yH/pNhvN6OwujeJ4tGLL8rg6yIz9ij9e1+m6Tg3qsKdzKNoFCYzECDKQ7EwkQO5C6Z
	b26YxZf7ZWrktZXm76DMpmZYVz3EhvBnDEP9/SK7Eh2C8jbkojFJ/9NtvSzqCbUqItDQgY
	EW2SCGqmdQXf8EdVJcW2+inJptM8RBp9bZrTF/wqIeyeWC3qIr3mWBnMXOaL9A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xJOeRkgceIUdpzYP9G/bZ6yca3yDzgtqmhsXCy54I34=;
	b=0nyOZQHvGy2Uut7mKjdMcTUnev5Nnl7EfuhEtZfItJrtN4nCX1EAJ/gtR88PlyXYSxEZnv
	DJk7dCwMqZZY94Ag==
Date: Fri, 04 Dec 2026 08:30:30 +0100
Subject: [PATCH 3/9] ARM: vdso: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-3-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1359;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=F6UZtDu8SROXoRnM7acOTn3rnASk7trOXcE0iDERwiQ=;
 b=lvJ/odU8deKS6hPBuV4T5pp/33RMReQ4znzsIYvbQnGHzqEwMKlNIePKGplPLVuJrntVu2xPt
 YXKFTMNQk8JBZ1goQzPBdu2F5t9iCc8aEwT8CFj23Yi1C53UiDfz+B3
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_571153_9596E2F9 
X-CRM114-Status: UNSURE (   7.94  )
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

VGhlIGluY2x1c2lvbiBvZiB0aGUgZ2VuZXJpYyB2RFNPIGltcGxlbWVudGF0aW9uIHRocm91Z2gg
Y29tcGlsZXIKYXJndW1lbnRzIGlzIGNvbXBsaWNhdGVkIGFuZCBub24tb2J2aW91cy4KCkRpcmVj
dGx5IGluY2x1ZGUgdGhlIC5jIGZpbGVzIGluc3RlYWQuCgpTaWduZWQtb2ZmLWJ5OiBUaG9tYXMg
V2Vpw59zY2h1aCA8dGhvbWFzLndlaXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBhcmNoL2Fy
bS92ZHNvL01ha2VmaWxlICAgICAgICB8IDQgLS0tLQogYXJjaC9hcm0vdmRzby92Z2V0dGltZW9m
ZGF5LmMgfCAyICsrCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS9hcmNoL2FybS92ZHNvL01ha2VmaWxlIGIvYXJjaC9hcm0vdmRz
by9NYWtlZmlsZQppbmRleCBjZjhjZDM5YWI4MDQuLmMxZGM2NTA2NzJiZiAxMDA2NDQKLS0tIGEv
YXJjaC9hcm0vdmRzby9NYWtlZmlsZQorKysgYi9hcmNoL2FybS92ZHNvL01ha2VmaWxlCkBAIC0y
NywxMSArMjcsNyBAQCBDRkxBR1NfUkVNT1ZFX3Zkc28ubyA9IC1wZwogCiAjIEZvcmNlIC1PMiB0
byBhdm9pZCBsaWJnY2MgZGVwZW5kZW5jaWVzCiBDRkxBR1NfUkVNT1ZFX3ZnZXR0aW1lb2ZkYXku
byA9IC1wZyAtT3MgJChSQU5EU1RSVUNUX0NGTEFHUykgJChLU1RBQ0tfRVJBU0VfQ0ZMQUdTKSAk
KEdDQ19QTFVHSU5TX0NGTEFHUykKLWlmZXEgKCQoYy1nZXR0aW1lb2ZkYXkteSksKQogQ0ZMQUdT
X3ZnZXR0aW1lb2ZkYXkubyA9IC1PMgotZWxzZQotQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXkubyA9IC1P
MiAtaW5jbHVkZSAkKGMtZ2V0dGltZW9mZGF5LXkpCi1lbmRpZgogCiAjIEZvcmNlIGRlcGVuZGVu
Y3kKICQob2JqKS92ZHNvLm8gOiAkKG9iaikvdmRzby5zbwpkaWZmIC0tZ2l0IGEvYXJjaC9hcm0v
dmRzby92Z2V0dGltZW9mZGF5LmMgYi9hcmNoL2FybS92ZHNvL3ZnZXR0aW1lb2ZkYXkuYwppbmRl
eCAzZWViZWRkYmZkMTguLjYxMGYwOTMwMWYzOSAxMDA2NDQKLS0tIGEvYXJjaC9hcm0vdmRzby92
Z2V0dGltZW9mZGF5LmMKKysrIGIvYXJjaC9hcm0vdmRzby92Z2V0dGltZW9mZGF5LmMKQEAgLTEw
LDYgKzEwLDggQEAKICNpbmNsdWRlIDxhc20vdW53aW5kLmg+CiAjaW5jbHVkZSA8dmRzby9nZXR0
aW1lLmg+CiAKKyNpbmNsdWRlICIuLi8uLi8uLi9saWIvdmRzby9nZXR0aW1lb2ZkYXkuYyIKKwog
I2lmZGVmIENPTkZJR19DT01QQVRfMzJCSVRfVElNRQogaW50IF9fdmRzb19jbG9ja19nZXR0aW1l
KGNsb2NraWRfdCBjbG9jaywKIAkJCSBzdHJ1Y3Qgb2xkX3RpbWVzcGVjMzIgKnRzKQoKLS0gCjIu
NTYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
