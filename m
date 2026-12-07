Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5442606A332
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=chB9Qjm9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dBNiniRd5rGzViittR61/TnnmW1GzthNioskhDA6GVU=; b=chB9Qjm9xA8mGTSkChm9WtwpvZ
	vEKmf8By97ZtlGw3moHc79wZj6/R7yV9RGuvvc5btKxfAAQ5BMiNDWmn5Bl09Z85V822QYnO0E2pz
	dgqcIZGOV401Fveyqi0Iouq84+obJnLcuLpElRs4RcBm/ghlQ97tyWz1svLVXEPamRChLHk2FAkr5
	KOSzURyYKF+DN2J1GWlWvvjLDcwzWAOatHO2WdTdwZkXTUky+M+5ks6wsjkxryyDZf3FJb7tE7Opd
	RQdLSl2cvqmhJN3Axu0C1IxWnVqiOmCf55FqGGL7QZVs57ixt9J7XGJUZRyHjKvOj/TeCtCrSs40Q
	I1zyZ9DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUb-00000004zlO-3oRx;
	Mon, 07 Dec 2026 08:54:41 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUY-00000004ziC-2pYK;
	Mon, 07 Dec 2026 08:54:40 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=gpp5s2nDqqvuXCqLCBtXIQHbF20HlbwgpE2Y6CZ1twsTmE/7p41maa8j6f719AE5Kr4Fpm
	tjj0+NRwMdD1nPdKZv9IrDFxDGT3Jhxt6mqm9TIEDPmb0EED38+k8EX1I0NYtmnYUhHJOP
	yvoJQfIN/E41uV+N3slBvw4J6ZXU+/7NjBnu2eLLnpcnHT7rt6/sonWvxmgcKG1PaP9QA2
	fKpGB19ffXv182LoKoK+fKBMVoy6Ns6HUmNADRTYbfi/lQhlY6Vc+jhDlgdgXwZkgxGaCg
	TEhIwV6cpXLrdJ4YlsgaJmsAO0p8+sMosDOToUW3o8LtbTJnAz9R3ZYf4t8e+g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=NC98ej4YW+vKzgofKcEZVq1ZgaWFLEraIU/3Kf+F4E2jEp8K+5TgSOPA8HIzLXEliX5trC
	oJSNRW/bORNnHrBQ==
Subject: [PATCH v2 0/4] clocksource: Drop the inclusion of
 asm/clocksource.h
Date: Mon, 07 Dec 2026 09:54:19 +0100
Message-Id: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbU07mAZdeQ/DAtupTMSWtNBgC
 He3krhz+V7y318hUWRKcKlWiJQ5cfAF8FCB6Tv/IMG2MKBErVDWItsURJdewgzBPFOYoyEhtXZ
 no9CitFCmYyTHy569tYV7TlOI7/0lq6/9BU//g1kJKbTrqKm1w0bfrwP7eYrB83K0BO22bR9w2
 s63vAAAAA==
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=1953;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=EJE7Hp0Zs4E9OtpjG0d2WLeLidLniaLUVkhWAs/ypp4=;
 b=ov3Jc3eSQWEbTWaEpe1CaWuAAabA6AGVxFERRjiWPNHqRZ8wVGVRBWkfaZkBA8Ve+w9db5F85
 2V2OQ5MIYCABfyKCykNOO65qw3ICNchlXgBiHks/zey8HKXSIQiAqYU
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005438_856819_B6523A95 
X-CRM114-Status: UNSURE (   6.84  )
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

T25seSB4ODYgcmVxdWlyZXMgYXNtL2Nsb2Nrc291cmNlLmguIEFzIHRoZSBnZW5lcmljIHZEU08g
aW5mcmFzdHJ1Y3R1cmUKaW5jbHVkZXMgdGhpcyBoZWFkZXIgYWxsIG90aGVyIGFyY2hpdGVjdHVy
ZXMgYXJlIGZvcmNlIHRvIHByb3ZpZGUgaXQuCkJ1dCBvbiB4ODYgYWxsIHVzZXJzIG9mIHRoZSBo
ZWFkZXIgYWxyZWFkeSBpbmNsdWRlIGl0IGV4cGxpY2l0bHksCm1ha2luZyB0aGUgaW5jbHVzaW9u
IGZyb20gbGludXgvY2xvY2tzb3VyY2UuaCB1bm5lY2Vzc2FyeS4KCkRyb3AgdGhlIGluY2x1c2lv
biBvZiBhc20vY2xvY2tzb3VyY2UuaCBmcm9tIGxpbnV4L2Nsb2Nrc291cmNlLmguCgpBbHNvIHJl
bW92ZSBhbGwgdGhlIG5vdyB1bnVzZWQgYXJjaGl0ZWN0dXJlLXNwZWNpZmljIGZpbGVzLgoKU2ln
bmVkLW9mZi1ieTogVGhvbWFzIFdlacOfc2NodWggPHRob21hcy53ZWlzc3NjaHVoQGxpbnV0cm9u
aXguZGU+Ci0tLQpDaGFuZ2VzIGluIHYyOgotIEF2b2lkIGJ1aWxkIGJyZWFrYWdlIGZvciBoeXBl
cnZfdGltZXIuYyB3aXRoIGEgbmV3IGNvbW1pdC4KLSBQaWNrIHVwIFJldmlld2VkLWJ5IGZyb20g
Q2hyaXN0b3BoZS4KLSBMaW5rIHRvIHYxOiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEy
MDQtdmRzby1hc20tY2xvY2tzb3VyY2UtdjEtMC02ZmFlODM2ZjI4NmJAbGludXRyb25peC5kZQoK
LS0tClRob21hcyBXZWnDn3NjaHVoICg0KToKICAgICAgTUlQUzogdmRzbzogRHJvcCB0aGUgaW5j
bHVzaW9uIG9mIGFzbS9jbG9ja3NvdXJjZS5oCiAgICAgIHg4Ni92ZHNvOiBEcm9wIHRoZSBpbmNs
dXNpb24gb2YgYXNtL3Zkc28vY2xvY2tzb3VyY2UuaAogICAgICBjbG9ja3NvdXJjZTogaHlwZXIt
djogRXhwbGljaXRseSBpbmNsdWRlIGFzbS9jbG9ja3NvdXJjZS5oCiAgICAgIGNsb2Nrc291cmNl
OiBEcm9wIHRoZSBpbmNsdXNpb24gb2YgYXNtL2Nsb2Nrc291cmNlLmgKCiBhcmNoL2FybS9pbmNs
dWRlL2FzbS9jbG9ja3NvdXJjZS5oICAgICAgICB8ICA3IC0tLS0tLS0KIGFyY2gvYXJtNjQvaW5j
bHVkZS9hc20vY2xvY2tzb3VyY2UuaCAgICAgIHwgIDcgLS0tLS0tLQogYXJjaC9jc2t5L2luY2x1
ZGUvYXNtL2Nsb2Nrc291cmNlLmggICAgICAgfCAgOCAtLS0tLS0tLQogYXJjaC9sb29uZ2FyY2gv
aW5jbHVkZS9hc20vY2xvY2tzb3VyY2UuaCAgfCAxMiAtLS0tLS0tLS0tLS0KIGFyY2gvbWlwcy9p
bmNsdWRlL2FzbS9jbG9ja3NvdXJjZS5oICAgICAgIHwgMTEgLS0tLS0tLS0tLS0KIGFyY2gvbWlw
cy9pbmNsdWRlL2FzbS92ZHNvL2dldHRpbWVvZmRheS5oIHwgIDEgLQogYXJjaC9wb3dlcnBjL2lu
Y2x1ZGUvYXNtL2Nsb2Nrc291cmNlLmggICAgfCAgNyAtLS0tLS0tCiBhcmNoL3Jpc2N2L2luY2x1
ZGUvYXNtL2Nsb2Nrc291cmNlLmggICAgICB8ICA3IC0tLS0tLS0KIGFyY2gvczM5MC9pbmNsdWRl
L2FzbS9jbG9ja3NvdXJjZS5oICAgICAgIHwgIDcgLS0tLS0tLQogYXJjaC9zcGFyYy9pbmNsdWRl
L2FzbS9jbG9ja3NvdXJjZS5oICAgICAgfCAgOCAtLS0tLS0tLQogYXJjaC94ODYvaW5jbHVkZS9h
c20vY2xvY2tzb3VyY2UuaCAgICAgICAgfCAgMiAtLQogZHJpdmVycy9jbG9ja3NvdXJjZS9oeXBl
cnZfdGltZXIuYyAgICAgICAgfCAgMSArCiBpbmNsdWRlL2xpbnV4L2Nsb2Nrc291cmNlLmggICAg
ICAgICAgICAgICB8ICA0IC0tLS0KIDEzIGZpbGVzIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCA4
MSBkZWxldGlvbnMoLSkKLS0tCmJhc2UtY29tbWl0OiA1ODcyOTkzMmZhZTZmNmMyYzMyNmI4MmY0
Y2YxYWQ1NDg5YTdmZjk2CmNoYW5nZS1pZDogMjAyNjEyMDMtdmRzby1hc20tY2xvY2tzb3VyY2Ut
MDY2ZjljMTJkMjBkCgpCZXN0IHJlZ2FyZHMsCi0tICAKVGhvbWFzIFdlacOfc2NodWggPHRob21h
cy53ZWlzc3NjaHVoQGxpbnV0cm9uaXguZGU+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
