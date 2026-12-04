Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB47606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YBjGkL5u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IbnXwTgr;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfluqQ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g9PvXWn06cNvCRl8jGVqNt49brn3ylpMRtxicE/pW54=; b=YBjGkL5uA2AIJ9L0IOBBhIkZ/S
	1sifj7LJzUv5PsWY+/E+4fTPXm4xiKuZ2RtxeYoouhS3fxgjC2+mgd4X7rDhQNa2dQLrE7AnK87OJ
	F2w0y1libhhC/cokxeqgQ5PRAElXiWsjXQTlOaAIE9A+qoeINx0l6iGRO9ydAcuXqgisp5z7zX4JH
	L3nIn09aGH29OeskEsR2Gn456X7gOVXvpgbZk0hy+s8GPj54falAJbjMVS0G7l8Lu9ftqjXrkA5hG
	/ApaW7RNji0c7m45rYeeBpoNaqRy86euErFQbnmdHlC0vbZ1zSrAa+zu319FGA9P1eJd2jiBOEMD2
	XUCVVD5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNic-0000000Gvys-3yym;
	Fri, 04 Dec 2026 07:28:35 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhF-0000000Gvc2-3j3h;
	Fri, 04 Dec 2026 07:27:35 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=IbnXwTgrjIf6huwGG/iyv9hcmc+zXmtg/kd5AkMWehU9iUi9cTgTjtz4gem++3uL10+aHa
	3MmLgnlF8irMPlDV8E+vgkT8iEOp9ORx9d1bYvPPKh3S9mU11ta2yR+dcKpz7hnt8LxdY7
	7PGiLQ2lhp3keOTRU/9hyN8uVl63BkSMRYJfyNmn9BOpEgu22Tcbr3AMNntvsnxSIDdfiX
	t6ZL56wlyoZ9dzzgwPtq1SDD6mSNo5+A77QDDvMsfXQjltLAGcwflXuegUhoTFIV5c7nC3
	qAqHOca447Qy6qGWeYNNbHdcXbEi7n6dd/id3mbkriroOMYaDg4dZ3lYICdlIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=tRfluqQ4D/1fTveGylFyA0fpnrnbstwlWnz2OXuA74u0VpgfXrBA/JaHCmygWurmqxoo0U
	S+t1STlsQvl034AQ==
Date: Fri, 04 Dec 2026 08:26:08 +0100
Subject: [PATCH 2/3] x86/vdso: Drop the include of asm/vdso/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-asm-clocksource-v1-2-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=626;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=tWqHvujf/eSmKDUhUIVHH9CHCj0pm51250vWUOWWIj0=;
 b=3sMONXsRh/v5k5OxmdDGshy2l6X37OE2x9ps4udXptSoMManO4AnK8mPDUiU/kIFMi87vqQZh
 LuYOw78xmwtCX8jwHwoo1CJatYJrFogNtqGJuBqEa1UwghDrSdOgGyt
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232711_873530_F8C4E179 
X-CRM114-Status: UNSURE (   5.92  )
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

VGhlIGluY2x1c2lvbiBpcyBub3QgbmVjZXNzYXJ5LgoKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFdl
acOfc2NodWggPHRob21hcy53ZWlzc3NjaHVoQGxpbnV0cm9uaXguZGU+Ci0tLQogYXJjaC94ODYv
aW5jbHVkZS9hc20vY2xvY2tzb3VyY2UuaCB8IDIgLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2FyY2gveDg2L2luY2x1ZGUvYXNtL2Nsb2Nrc291cmNlLmgg
Yi9hcmNoL3g4Ni9pbmNsdWRlL2FzbS9jbG9ja3NvdXJjZS5oCmluZGV4IGRjOWRjN2IzOTExYS4u
NzBmMDk4MWQyMTJjIDEwMDY0NAotLS0gYS9hcmNoL3g4Ni9pbmNsdWRlL2FzbS9jbG9ja3NvdXJj
ZS5oCisrKyBiL2FyY2gveDg2L2luY2x1ZGUvYXNtL2Nsb2Nrc291cmNlLmgKQEAgLTQsOCArNCw2
IEBACiAjaWZuZGVmIF9BU01fWDg2X0NMT0NLU09VUkNFX0gKICNkZWZpbmUgX0FTTV9YODZfQ0xP
Q0tTT1VSQ0VfSAogCi0jaW5jbHVkZSA8YXNtL3Zkc28vY2xvY2tzb3VyY2UuaD4KLQogZXh0ZXJu
IHVuc2lnbmVkIGludCB2Y2xvY2tzX3VzZWQ7CiAKIHN0YXRpYyBpbmxpbmUgYm9vbCB2Y2xvY2tf
d2FzX3VzZWQoaW50IHZjbG9jaykKCi0tIAoyLjU2LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgt
cmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
