Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82831606A335
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y/4SEITp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d4+8GkqVfmnnxYawWKMtZSlhGw3P4WJkyE/t8cNtcfw=; b=y/4SEITpBDNB8m/f+og5iYmBJ1
	Sevt0EH02/09WOyo1yvBDH5FiFVlzlfH9mDNzJPiFCCuw33YiDVTL5znXmjfpUP5MpO9ZToq/P0ef
	3BNfe565YVEXifSxwURCi8HJ6qzaWFWeWIJNycp5YHQ8vboaor0yYZDyxRP9F00Dwcs5B3DulypW4
	YYaOYZEMuAllr9Q7bDXSPIz430OoR/rt7zRo6XYxSc5HI4KBr3ORZkBYhTsEh/vRIHcy3hobwbMmx
	lbObub8EzAocB3XbVZ9MY9MHT26hajj9Ba+5OkZrRIDIxapervDM0Csp+OvlWCjxtON5z0Rgdhx7i
	HUxEGyJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNiT-0000000Gvto-3Bdm;
	Fri, 04 Dec 2026 07:28:26 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhF-0000000Gvc1-2ikT;
	Fri, 04 Dec 2026 07:27:34 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=OwqEsquHVwMv+IG5YE818EeaOqGhl3j/wJJOZ7duWNRtEEMzCyyAU5o1u7p44kgE3M/KV0
	BFg25ahJcmX1T/plhIHWPu6mP79LPYGgt2aWDJkkoX+KzD1OHBPisFf1AxPgl7MF1M3iqN
	NMfEIu6thI9SteZDExYKnApxToNlneMKx2JxYbQfENxOUmiyKmAnKVcuQeG8RyQRF+Jtqc
	yXCqdMuaP11CqRsBIbHapJJHHmYx84IlDmLiTzFw2z5D0WuqQ0STEQzr+TepPt7aKRmGt2
	FBIKvrfryzlm/zZIV4Du1KtYQxR1wLP8aBscS8OQoBLrM2gMzelTbTFCWugdIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=uvBIECabIP6w1B0tbKFRAFscgFSWJf8wsqrEcWoRLy7rTxLs2G52DYx+4FPfxRAnCsLF9W
	7LK7e9gyaCR5R+DA==
Date: Fri, 04 Dec 2026 08:26:07 +0100
Subject: [PATCH 1/3] MIPS: vdso: Drop the include of asm/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-asm-clocksource-v1-1-6fae836f286b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=638;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=MHPPDGGVJpLEsrznQRM/BEAZGXldL5lY1EXw5Lwd44U=;
 b=gT3MA6tmqvmZLJXs935CEOvdIfqCrWsW1iVFeMC3DmOBmjo6AS0DKj9uzWd7j12CDNTHXaWIo
 4tnYbAyyBViDK1+LFw+Le6zfYKu5wr49U/GPo11fY1ikZLdu3QDdClD
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232711_856020_430C3809 
X-CRM114-Status: UNSURE (   7.24  )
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

VGhlIGluY2x1c2lvbiBpcyBub3QgbmVjZXNzYXJ5IGFuZCB0aGUgaGVhZGVyIHdpbGwgZ28gYXdh
eSBzb29uLgoKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFdlacOfc2NodWggPHRob21hcy53ZWlzc3Nj
aHVoQGxpbnV0cm9uaXguZGU+Ci0tLQogYXJjaC9taXBzL2luY2x1ZGUvYXNtL3Zkc28vZ2V0dGlt
ZW9mZGF5LmggfCAxIC0KIDEgZmlsZSBjaGFuZ2VkLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvYXJjaC9taXBzL2luY2x1ZGUvYXNtL3Zkc28vZ2V0dGltZW9mZGF5LmggYi9hcmNoL21pcHMv
aW5jbHVkZS9hc20vdmRzby9nZXR0aW1lb2ZkYXkuaAppbmRleCAzMmQyZDE3M2ZkYzAuLjgwN2Nk
ZGQwOTBjZSAxMDA2NDQKLS0tIGEvYXJjaC9taXBzL2luY2x1ZGUvYXNtL3Zkc28vZ2V0dGltZW9m
ZGF5LmgKKysrIGIvYXJjaC9taXBzL2luY2x1ZGUvYXNtL3Zkc28vZ2V0dGltZW9mZGF5LmgKQEAg
LTE0LDcgKzE0LDYgQEAKICNpZm5kZWYgX19BU1NFTUJMRVJfXwogCiAjaW5jbHVkZSA8YXNtL3Zk
c28vdmRzby5oPgotI2luY2x1ZGUgPGFzbS9jbG9ja3NvdXJjZS5oPgogI2luY2x1ZGUgPGFzbS91
bmlzdGQuaD4KICNpbmNsdWRlIDxhc20vdmRzby5oPgogCgotLSAKMi41Ni4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
