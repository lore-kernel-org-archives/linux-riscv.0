Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FAA606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T5CkxK50;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bSI4Ga/w;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bg9S2XNe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nqwl9VNsIUu2DBnkYe27DnFLdCE4tC2cQ6U49kh/s+w=; b=T5CkxK50a+mjuWQVFZkYDmhp3E
	wRKCkyPDhI+pK+y34Y0FyGhq1qrez6R3ehL5tREhfSYSYD747E5on7lDGwrP039dxmWsSpYsAlhDY
	SyQ04By7SjuEtp3lZsj5TBTyaB83XcAci9FIISFMDlwmvm5Daz16OpLg0xsde2XajpcCQ7sf5DVRs
	VPYkIpOSuyX5h+BlREuNsoCxdgwamKVBdYOY0cRQ8PrcXGcwvevUhtwNK1EhKoyU9ZVngGuyRpxU/
	4JudeD/ManrHQwIDiYyBNexaODwQ2Ht4eEZyEOwg2o+PO7vwqTGN/61ynTXCyzOXyZ2QrXBcOasEq
	kHqz4FbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUh-00000004zrM-34xH;
	Mon, 07 Dec 2026 08:54:47 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUY-00000004ziT-3UpF;
	Mon, 07 Dec 2026 08:54:41 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=bSI4Ga/wjPFwMEsqi/P5CAI3UAiB7OLCTdvPOWyCpx4S/HlR55k8fc+eSIBvo/TN42lBlx
	JoZxh+ss3zuMCdyOaMQR/JEJaPC/VYfRUl2nN4AIGvBm9xywg1DhqSDx0BYuXjVA8jte6G
	Tm/JAwwL1N+kPJYQuX5xrtmao+m/WHG9pB4eZBmf6rMgQoHnzbFZDFL9fIFBM4uFFT9B3p
	2Y98NMlfZm1jlNxpwee1U2Mi7M6VIBkWaOs/Gs6H8wTVHcoPM9pajFiwscPPV2TIjU08yo
	IDOi7Sr/HMK9ZzxX8p70IelTf0E7QhteBeQnkgyZ2DtZh9zyI5cumz2X75eH/A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=bg9S2XNe3fZJ1wBguqGUrkGCs5sADVcUeFm8aOaCyDMlfueoOKo9FkLpDIZ0V8fLGkQpWN
	t6FWWVcAEl89GxAQ==
Date: Mon, 07 Dec 2026 09:54:22 +0100
Subject: [PATCH v2 3/4] clocksource: hyper-v: Explicitly include
 asm/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-vdso-asm-clocksource-v2-3-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=806;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=+PeVF8F4KZy2THd6xPfCEDSDJO37/2Adi89hMhXqZUg=;
 b=GCkitRxqWhQ2LmCdEZ94Ofn/jwPIjI/DwGzBz4/8WcEnDIO99ShPaQvosMfXDcp/CiTpGmQv6
 XBtC7410ufRAyoSxphH7NRQZJOyx3yBKiThnKX2Fzv8OH6xwQzy4hbC
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005439_029028_24B9F91A 
X-CRM114-Status: UNSURE (   6.63  )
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

VGhlIGRyaXZlciBuZWVkcyB2Y2xvY2tfc2V0X3VzZWQoKSBmcm9tIHg4NidzIGFzbS9jbG9ja3Nv
dXJjZS5oLgpDdXJyZW50bHkgdGhpcyBoZWFkZXIgaXMgaW5jbHVkZWQgdHJhbnNpZW50bHksIGJ1
dCB0aGF0IGluY2x1c2lvbiBpcwphYm91dCB0byBnbyBhd2F5LgoKRXhwbGljaXRseSBpbmNsdWRl
IHRoZSBoZWFkZXIuCgpTaWduZWQtb2ZmLWJ5OiBUaG9tYXMgV2Vpw59zY2h1aCA8dGhvbWFzLndl
aXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBkcml2ZXJzL2Nsb2Nrc291cmNlL2h5cGVydl90
aW1lci5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQg
YS9kcml2ZXJzL2Nsb2Nrc291cmNlL2h5cGVydl90aW1lci5jIGIvZHJpdmVycy9jbG9ja3NvdXJj
ZS9oeXBlcnZfdGltZXIuYwppbmRleCBkZGRmZmY0NThlYmYuLjRhYmI5OGQ5NzgyNyAxMDA2NDQK
LS0tIGEvZHJpdmVycy9jbG9ja3NvdXJjZS9oeXBlcnZfdGltZXIuYworKysgYi9kcml2ZXJzL2Ns
b2Nrc291cmNlL2h5cGVydl90aW1lci5jCkBAIC0yNSw2ICsyNSw3IEBACiAjaW5jbHVkZSA8bGlu
dXgvZXhwb3J0Lmg+CiAjaW5jbHVkZSA8Y2xvY2tzb3VyY2UvaHlwZXJ2X3RpbWVyLmg+CiAjaW5j
bHVkZSA8aHlwZXJ2L2h2aGRrLmg+CisjaW5jbHVkZSA8YXNtL2Nsb2Nrc291cmNlLmg+CiAjaW5j
bHVkZSA8YXNtL21zaHlwZXJ2Lmg+CiAKIHN0YXRpYyBzdHJ1Y3QgY2xvY2tfZXZlbnRfZGV2aWNl
IF9fcGVyY3B1ICpodl9jbG9ja19ldmVudDsKCi0tIAoyLjU2LjEKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QK
bGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
