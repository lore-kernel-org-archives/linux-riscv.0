Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C226F606A333
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PzlBRFFg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SE3itLr/;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V7wRV7Am
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ug5n+YQ83+d6s0KNtwgv2mZ1gzgDQiCFNgM6Q+M79jo=; b=PzlBRFFgkLiN1BlB55B+/hvX9C
	dC8EM8gOXT3fCG1h7Ck7MiLzAbcqFMOYtXiN6QTbp8Q42zL0D0AhszBiBdWmnYqMsUMtODCrmnpXZ
	vuIrPjftb2xMiUZOc4z0zHUQRMLScYhQao2koResT0qGEW1jJk3P/MKvN4Fpm+nvbOfnCYToi/lyu
	BZ+27hknmiGo72GRfXR06KIdTqms/9FZQjR32r8L47iMtCMfMIPOCVBZAu4gujlpkRiWSryjJpD6T
	5gznz9tjPFiFGP1XJXaGslGOkXcR4kJuH3Y5vDOgb4OuU/9sHZflBkdhRLQVESsnKOYYjyQiGjkuj
	UUrJpDnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUb-00000004zl7-2Ox8;
	Mon, 07 Dec 2026 08:54:41 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUY-00000004ziE-30Tt;
	Mon, 07 Dec 2026 08:54:40 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=SE3itLr/Kps8zInA26K7kUhb7BHFBFz3o3dHnkv/WykbcXDoTMo3+efgEsfNIzfngea1XU
	mFC75gdtmPvXiH4eiB6VwkrtYThUq7U1uLwvUSQ00bZt8kR4n/1HoA6SDamvCKJn3VrD9u
	MxFYyH3rfC6cwi7E9HP3fALbazvx56y4j9oYk+3qGXNvJCJ7OOJLCU0coew7Gjb9O1bJdF
	kDcR5A0FKeuJ1LQKZsL3kyodvBTvKW0b/ZuQIuZwZef4jZ9osn5gGv4PZOUHNyg/5/DW0V
	D38Fw8nJVLNHuf7fv7EzgHTxtaE/Nva6yQnB2qcxRRJ/vW/zgXq+9QAGSZ+hqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=V7wRV7Am4jShfVSlP+VX7fn2Y46GgDhcwQ1EIX9XjN/UaUGrvpgNqXDHK0nIIORZ7pB4XA
	RMa2Pi0pYZDYEmCg==
Date: Mon, 07 Dec 2026 09:54:20 +0100
Subject: [PATCH v2 1/4] MIPS: vdso: Drop the inclusion of asm/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-vdso-asm-clocksource-v2-1-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
In-Reply-To: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=668;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=WE29pet8h+o4xZqtkKxjV2F6rLOE3Oyw81OfjeLep7Q=;
 b=1wmmvt5YzWqQUuMAqGDW6CDYE+pWzJ46PqK+4gSt008nV6O6Cfd1bBTL81Ezh2O89GNz278Jy
 noJDwvIfHwsByxNvqX1JYC/bp7mbWwCPDThPgsIrsqO/MZsdjjlb0NJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005438_897049_49CDA3C0 
X-CRM114-Status: UNSURE (   6.34  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGluY2x1c2lvbiBpcyBub3QgbmVjZXNzYXJ5LgoKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFdl
acOfc2NodWggPHRob21hcy53ZWlzc3NjaHVoQGxpbnV0cm9uaXguZGU+ClJldmlld2VkLWJ5OiBD
aHJpc3RvcGhlIExlcm95IChDUyBHUk9VUCkgPGNobGVyb3lAa2VybmVsLm9yZz4KLS0tCiBhcmNo
L21pcHMvaW5jbHVkZS9hc20vdmRzby9nZXR0aW1lb2ZkYXkuaCB8IDEgLQogMSBmaWxlIGNoYW5n
ZWQsIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9hcmNoL21pcHMvaW5jbHVkZS9hc20vdmRz
by9nZXR0aW1lb2ZkYXkuaCBiL2FyY2gvbWlwcy9pbmNsdWRlL2FzbS92ZHNvL2dldHRpbWVvZmRh
eS5oCmluZGV4IDMyZDJkMTczZmRjMC4uODA3Y2RkZDA5MGNlIDEwMDY0NAotLS0gYS9hcmNoL21p
cHMvaW5jbHVkZS9hc20vdmRzby9nZXR0aW1lb2ZkYXkuaAorKysgYi9hcmNoL21pcHMvaW5jbHVk
ZS9hc20vdmRzby9nZXR0aW1lb2ZkYXkuaApAQCAtMTQsNyArMTQsNiBAQAogI2lmbmRlZiBfX0FT
U0VNQkxFUl9fCiAKICNpbmNsdWRlIDxhc20vdmRzby92ZHNvLmg+Ci0jaW5jbHVkZSA8YXNtL2Ns
b2Nrc291cmNlLmg+CiAjaW5jbHVkZSA8YXNtL3VuaXN0ZC5oPgogI2luY2x1ZGUgPGFzbS92ZHNv
Lmg+CiAKCi0tIAoyLjU2LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJpc2N2Cg==
