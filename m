Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310F4606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XKOqdeZD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Tk+Xn7UcW/OBwKUxRKfhyxYEtABuxVltf4TzZ+uLDs=; b=XKOqdeZDXyRFdk0JSn+YZUaQbE
	BtuA78STj6VasJHHi+BcT/TEBfeUTICyNV3H76yNYf65uWEFI4PrUZkbwSIHIzYQq6kFZz6DcD38j
	sFXNqN3E0SshJXvWaplMqKJo0i3RgsHdLiCLpt00ArMoNV6UWLcZlGFAWcgTxieV4EpqbC8upckRC
	0b6EnRGkJytq6E4mIlDHFMlLpyxPYqZK4R+o44ItefTYMPLA69HugZuIrkng/uiDe2fRAUVoP7m90
	HaI6w0Dz83EFaLweOgpKt+9Goci2QYLhdLh9aHczF9C4n4Sd0KMBnsHwPHeL+jZNAjsxrGXOZ0fAk
	75fKj8Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUh-00000004zqJ-19UP;
	Mon, 07 Dec 2026 08:54:47 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUY-00000004ziM-32IX;
	Mon, 07 Dec 2026 08:54:41 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=TO0EmlOrak7xp2MzOMrBSs5uZI/aTINyBiiD+53mSScOSlOiOnZBlL3EuhQEYG4UhDdg9K
	X5FTXidabP4yvjvg8ArbwVsRvzq6SJSihF6cXfymh7sGO+M3A582zUHUt1Vd3Im8RUVmfG
	TOHmCMH6GvrbUOwebRIr8fRlwvwOoufP/+JKzngbRsggk9CaRfjj0INrTYYkDQLGbXzvRi
	XsDBCjb1kRZScBnSjDl98DheevJR5B/5metZs3JPo35duVfXniOyEttBB1uDsM6ZY6HRhd
	+vXRkiO3WNc0aVBSp63FS6XXOjmIjIxkI+bo2Do57ojKg370KIaD8K3oq+28QQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=lAuJFsWCYoJZe2opg78Fhmu29zXt9hEIRfW3t1ePp9MpJbuQxgPZgNQrc+GUeihrEI/0le
	yzTfR+nn4I0rbkAA==
Date: Mon, 07 Dec 2026 09:54:21 +0100
Subject: [PATCH v2 2/4] x86/vdso: Drop the inclusion of
 asm/vdso/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=689;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=3RAP2xIRoMOitNJiQ/PWG0RPhPbv9zhUwuwhtnBbCFw=;
 b=/Sl09fz7Ij7VREMCHSkmyvRrhZWY6/dhWmvXLohFvGtOY75Lbe77pV1zRfL/z+uYAjM4qTWar
 MFmiLTBXRHpAQSuGQaNcfLH0m/NYUDpo4z8EDIiW+Pip4CWxDaZLgUJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005438_904314_634E95D2 
X-CRM114-Status: UNSURE (   5.70  )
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
L3g4Ni9pbmNsdWRlL2FzbS9jbG9ja3NvdXJjZS5oIHwgMiAtLQogMSBmaWxlIGNoYW5nZWQsIDIg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvYXJjaC94ODYvaW5jbHVkZS9hc20vY2xvY2tzb3Vy
Y2UuaCBiL2FyY2gveDg2L2luY2x1ZGUvYXNtL2Nsb2Nrc291cmNlLmgKaW5kZXggZGM5ZGM3YjM5
MTFhLi43MGYwOTgxZDIxMmMgMTAwNjQ0Ci0tLSBhL2FyY2gveDg2L2luY2x1ZGUvYXNtL2Nsb2Nr
c291cmNlLmgKKysrIGIvYXJjaC94ODYvaW5jbHVkZS9hc20vY2xvY2tzb3VyY2UuaApAQCAtNCw4
ICs0LDYgQEAKICNpZm5kZWYgX0FTTV9YODZfQ0xPQ0tTT1VSQ0VfSAogI2RlZmluZSBfQVNNX1g4
Nl9DTE9DS1NPVVJDRV9ICiAKLSNpbmNsdWRlIDxhc20vdmRzby9jbG9ja3NvdXJjZS5oPgotCiBl
eHRlcm4gdW5zaWduZWQgaW50IHZjbG9ja3NfdXNlZDsKIAogc3RhdGljIGlubGluZSBib29sIHZj
bG9ja193YXNfdXNlZChpbnQgdmNsb2NrKQoKLS0gCjIuNTYuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdAps
aW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
