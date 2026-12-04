Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED8C606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EKV+ld/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xEd+G2MA0S/LmsRAQuxriPRXg3qm2IkRCYPBAdV5A0E=; b=3EKV+ld/CBKCx63UWDgrSmbwHJ
	5T1N/GQcITv5xc6l2P4KydaMu3T7ERCEKRyQGXbdxJCvZ3lvvfVAqvo+Ke/NwmhBV/WoAz9wjYRb3
	lp4hjMDU4zngb5RTJpKkEemyk0JUAEvcZFJZrMprVL5+82jHTGSMIHt6Sx5TiUURrXIY/fCMbI+bV
	A+6U1fUAcba5qF9ZXd45vLgnhEtB1SA0iSdrcLyvvnZAKhfEjkQQXUbV6KAptDzlsfGjkndLO2Sk5
	XSWgG8E7HioIwJ05ByU/K1Veap8Z2lPKqiTETXO6wOKheU41lZ4btniVl/xEAL/OWL72koHqFKgqK
	0YXtpvjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmd-0000000GxAl-1A25;
	Fri, 04 Dec 2026 07:32:43 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNko-0000000Gwpk-0G6Q;
	Fri, 04 Dec 2026 07:31:36 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=imf4gRdLPkNSEgpdqgUVlDLe468KybcdnyC3wez9t0qUE2iDkrsSpm4OYGXaqOmPPNuGxY
	RPnFpOYFNpxYQR+f14XjkcBU7Pf0l9WfFvZ360BBwx1u+H9PasJSHv+p6V1ypaH5Nsk296
	NdzTjoseO6q9PN3E4/zLEJEwfvf1e+erPBsTqJBksyve/1PoXgtMojWU7og15G8Cc7FWeN
	TJDhHShhpuu5dw2a38AfCom2bbeM8ueM5x/86m9tihKTSM4Tsu0x3tcnCuv4AQ+oOLCVM8
	QQybrCEResvfmBQerECN90LUb4mLm3rjOxuCaF1sT8vhutAtGZdxd9G2jxkeng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=BJHxzVKyAYN0+yI7rns6AB4c1x//soTyJs0xxee+ZrPBreAzTHRK3kMStHy25PQ9//z0N1
	p4kIfBH/cztpQ6CQ==
Subject: [PATCH 0/9] vdso: Directly include the generic vDSO
 implementations
Date: Fri, 04 Dec 2026 08:30:27 +0100
Message-Id: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MOwqAMBAFryJbu5APWHgVsdDkqQsSJUERJHd3s
 RmYYualgiwo1DcvZdxS5Egqtm0obFNawRLVyRnXWQXfsRy8ImkWWFLYrwjuvDeTmz1gHWl6Ziz
 y/NthrPUDpTEmQmYAAAA=
X-Change-ID: 20261202-vdso-generic-include-6330a2b3ee12
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2294;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=ULQvjIh8REXByvfQnwYSVApqh4zThFcRzhYZGZfBznI=;
 b=eFcIAkzpRFJ5AF1L8nIZ4nfdwrBQ4I0p+ejezRQtNDyl4mXZ8hhuVXipZwNgrlsArchusk+4+
 pmuIr5DTa1LBGGEtvEoqrIgwi3GlB4DoCZRn+hGTzxQWVcuQUFlSOB9
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_501868_4DEE2B9B 
X-CRM114-Status: UNSURE (   4.85  )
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
dGx5IGluY2x1ZGUgdGhlIC5jIGZpbGVzIGluc3RlYWQsIGxpa2UgaXQgaXMgZG9uZSBvbiB4ODYg
YWxyZWFkeS4KClNpZ25lZC1vZmYtYnk6IFRob21hcyBXZWnDn3NjaHVoIDx0aG9tYXMud2Vpc3Nz
Y2h1aEBsaW51dHJvbml4LmRlPgotLS0KVGhvbWFzIFdlacOfc2NodWggKDkpOgogICAgICBjc2t5
L3Zkc286IFJlbW92ZSBhbGwgZ2V0dGltZW9mZGF5KCkgcmVtbmFudHMKICAgICAgYXJtNjQvdmRz
bzogRGlyZWN0bHkgaW5jbHVkZSB0aGUgZ2VuZXJpYyB2RFNPIGltcGxlbWVudGF0aW9ucwogICAg
ICBBUk06IHZkc286ICBEaXJlY3RseSBpbmNsdWRlIHRoZSBnZW5lcmljIHZEU08gaW1wbGVtZW50
YXRpb25zCiAgICAgIExvb25nQXJjaDogdkRTTzogRGlyZWN0bHkgaW5jbHVkZSB0aGUgZ2VuZXJp
YyB2RFNPIGltcGxlbWVudGF0aW9ucwogICAgICBwb3dlcnBjL3Zkc286IERpcmVjdGx5IGluY2x1
ZGUgdGhlIGdlbmVyaWMgdkRTTyBpbXBsZW1lbnRhdGlvbnMKICAgICAgTUlQUzogVkRTTzogRGly
ZWN0bHkgaW5jbHVkZSB0aGUgZ2VuZXJpYyB2RFNPIGltcGxlbWVudGF0aW9ucwogICAgICByaXNj
djogdmRzbzogRGlyZWN0bHkgaW5jbHVkZSB0aGUgZ2VuZXJpYyB2RFNPIGltcGxlbWVudGF0aW9u
cwogICAgICBzMzkwL3Zkc286IERpcmVjdGx5IGluY2x1ZGUgdGhlIGdlbmVyaWMgdkRTTyBpbXBs
ZW1lbnRhdGlvbnMKICAgICAgdmRzbzogRHJvcCB0aGUgb2xkIGluY2x1c2lvbiBtYWNoaW5lcnkK
CiBhcmNoL2FybS92ZHNvL01ha2VmaWxlICAgICAgICAgICAgICAgICAgIHwgIDQgLS0tLQogYXJj
aC9hcm0vdmRzby92Z2V0dGltZW9mZGF5LmMgICAgICAgICAgICB8ICAyICsrCiBhcmNoL2FybTY0
L2tlcm5lbC92ZHNvL01ha2VmaWxlICAgICAgICAgIHwgIDggLS0tLS0tLS0KIGFyY2gvYXJtNjQv
a2VybmVsL3Zkc28vdmdldHJhbmRvbS5jICAgICAgfCAgMiArKwogYXJjaC9hcm02NC9rZXJuZWwv
dmRzby92Z2V0dGltZW9mZGF5LmMgICB8ICAyICsrCiBhcmNoL2FybTY0L2tlcm5lbC92ZHNvMzIv
TWFrZWZpbGUgICAgICAgIHwgIDQgLS0tLQogYXJjaC9hcm02NC9rZXJuZWwvdmRzbzMyL3ZnZXR0
aW1lb2ZkYXkuYyB8ICAyICsrCiBhcmNoL2Nza3kva2VybmVsL3Zkc28vTWFrZWZpbGUgICAgICAg
ICAgIHwgIDkgKy0tLS0tLS0tCiBhcmNoL2xvb25nYXJjaC92ZHNvL01ha2VmaWxlICAgICAgICAg
ICAgIHwgIDggLS0tLS0tLS0KIGFyY2gvbG9vbmdhcmNoL3Zkc28vdmdldHJhbmRvbS5jICAgICAg
ICAgfCAgMiArKwogYXJjaC9sb29uZ2FyY2gvdmRzby92Z2V0dGltZW9mZGF5LmMgICAgICB8ICAy
ICsrCiBhcmNoL21pcHMvdmRzby9NYWtlZmlsZSAgICAgICAgICAgICAgICAgIHwgMTAgKysrLS0t
LS0tLQogYXJjaC9taXBzL3Zkc28vdmdldHRpbWVvZmRheS5jICAgICAgICAgICB8ICAyICsrCiBh
cmNoL3Bvd2VycGMva2VybmVsL3Zkc28vTWFrZWZpbGUgICAgICAgIHwgMTAgKy0tLS0tLS0tLQog
YXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL3ZnZXRyYW5kb20uYyAgICB8ICAyICsrCiBhcmNoL3Bv
d2VycGMva2VybmVsL3Zkc28vdmdldHRpbWVvZmRheS5jIHwgIDIgKysKIGFyY2gvcmlzY3Yva2Vy
bmVsL3Zkc28vTWFrZWZpbGUgICAgICAgICAgfCAxMCArKy0tLS0tLS0tCiBhcmNoL3Jpc2N2L2tl
cm5lbC92ZHNvL2dldHJhbmRvbS5jICAgICAgIHwgIDIgKysKIGFyY2gvcmlzY3Yva2VybmVsL3Zk
c28vdmdldHRpbWVvZmRheS5jICAgfCAgMiArKwogYXJjaC9zMzkwL2tlcm5lbC92ZHNvL01ha2Vm
aWxlICAgICAgICAgICB8ICA0IC0tLS0KIGFyY2gvczM5MC9rZXJuZWwvdmRzby92Z2V0cmFuZG9t
LmMgICAgICAgfCAgMiArKwogbGliL3Zkc28vTWFrZWZpbGUuaW5jbHVkZSAgICAgICAgICAgICAg
ICB8ICA2IC0tLS0tLQogMjIgZmlsZXMgY2hhbmdlZCwgMzEgaW5zZXJ0aW9ucygrKSwgNjYgZGVs
ZXRpb25zKC0pCi0tLQpiYXNlLWNvbW1pdDogYzE4MTM4ZTBmODc5Zjk4YjMwZGUyZTZlMWZmYTkx
NmQyODYzMGMwYQpjaGFuZ2UtaWQ6IDIwMjYxMjAyLXZkc28tZ2VuZXJpYy1pbmNsdWRlLTYzMzBh
MmIzZWUxMgoKQmVzdCByZWdhcmRzLAotLSAgClRob21hcyBXZWnDn3NjaHVoIDx0aG9tYXMud2Vp
c3NzY2h1aEBsaW51dHJvbml4LmRlPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcmlzY3YK
