Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B11606A33C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=crEZl/qL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Xa/MQ/MT;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/h9LTX8e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1vlNzLM+20WyhIWgLX4tfP2juK99snO/TQSeXOeWz9A=; b=crEZl/qLcOISSlbA7GoAmh0Rrp
	G7y21nVryL7IAjviKOMWZVVtPTGmZ0TJvR79tZcu6MfBpLL9j+gNHgSa7iaw+7OAcnFkQSBYXUZxB
	9+o91JEXf8n+erZ531Rd63fTlMD/g6RwqsPmL3Z2tVmxvDeOzQRMLxm/cOg48zxSAoqv4AljotlP+
	PP/3Sf8bfdNxDJmJrnfWBeiYLPMhs4+2KQV9brSjyRwC3R0kpl3q3ZTDbjqUKG4z2e2NpZZh5ksNA
	ilEwHgzhYOjqBSOSEeuyQnMXxCMhTwsbfnZpXsiuG+65IwHBwZysD6S5Vxk2tI8Q89zUmp3RQY9on
	yjYGusZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNno-0000000Gxia-32G1;
	Fri, 04 Dec 2026 07:33:56 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNla-0000000GwxC-2nPc;
	Fri, 04 Dec 2026 07:32:11 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vkJ1/EwJIj8UidQsy6/rWvOkoGex6GZzEniRxdkV0OI=;
	b=Xa/MQ/MTcu1irDtFfYkj2kGRUMsDQno0Fvm2hBN5PvC5NTCfu53xNl+bTYOlIS0b+QfxCh
	DK1JpNCIDZMvxkegVU15kfBCjvJ1vsLqcmKeOdClMgzjrqCTHkyGbP/CIIjPHNQCPvB3uF
	YpzQxBQZ8NGOaPhP30J4M/kDGjdvE6eSNYaVN6MEsoEeYLs6O9dJ2JdhNU80VHTEBM34C4
	6QOfP+NUsIjsm6BiPl4eSxSuU/46OBiGOhR6Yssc+s2JOcCIWbFhdicF3wphioxE7OuWEe
	uD3pydG9dWj9co17uK9C4l/aTc5QP23Qy50RsLbjq7AxOK9yhjV2NDOEYw+LSw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vkJ1/EwJIj8UidQsy6/rWvOkoGex6GZzEniRxdkV0OI=;
	b=/h9LTX8eIlmwezynPWXDF5P0VacnehDhFM8MIFklo3Vlw4geVbAv+vim1BodK1ZWRUBRHO
	IXrZALtMmcHXErBg==
Date: Fri, 04 Dec 2026 08:30:34 +0100
Subject: [PATCH 7/9] riscv: vdso: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-7-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2070;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=Q3524/AxOzC7BFisMYWZaf6p2BnE65HaNi4U13abOqI=;
 b=ELHYcS1PbdTKNziwrdbqG19/JNLG9PtHA9woTAO6DhLs7JrS1ui49kl9kJznFAzQlEmLPrKjA
 hqLOJhlCN+hAegZIAMD46VePN4jIIhAc9tGKC7VyefcjmDeRapwr9rg
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233153_422409_141019A0 
X-CRM114-Status: UNSURE (   7.37  )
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
V2Vpw59zY2h1aCA8dGhvbWFzLndlaXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBhcmNoL3Jp
c2N2L2tlcm5lbC92ZHNvL01ha2VmaWxlICAgICAgICB8IDEwICsrLS0tLS0tLS0KIGFyY2gvcmlz
Y3Yva2VybmVsL3Zkc28vZ2V0cmFuZG9tLmMgICAgIHwgIDIgKysKIGFyY2gvcmlzY3Yva2VybmVs
L3Zkc28vdmdldHRpbWVvZmRheS5jIHwgIDIgKysKIDMgZmlsZXMgY2hhbmdlZCwgNiBpbnNlcnRp
b25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva2VybmVsL3Zk
c28vTWFrZWZpbGUgYi9hcmNoL3Jpc2N2L2tlcm5lbC92ZHNvL01ha2VmaWxlCmluZGV4IGMwMjMw
NDZhM2ZkNy4uZjljZTI1OTg0YmZmIDEwMDY0NAotLS0gYS9hcmNoL3Jpc2N2L2tlcm5lbC92ZHNv
L01ha2VmaWxlCisrKyBiL2FyY2gvcmlzY3Yva2VybmVsL3Zkc28vTWFrZWZpbGUKQEAgLTQ0LDE0
ICs0NCw4IEBAIGFzZmxhZ3MteSArPSAkKENGSV9GVUxMKQogCiBjY2ZsYWdzLXJlbW92ZS15ICs9
ICQoQ0NfRkxBR1NfRlRSQUNFKSAkKENDX0ZMQUdTX1NDUykgJChDQ19GTEFHU19MVE8pCiAKLWlm
bmVxICgkKGMtZ2V0dGltZW9mZGF5LXkpLCkKLSAgQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXkubyArPSAt
ZlBJQyAtaW5jbHVkZSAkKGMtZ2V0dGltZW9mZGF5LXkpCi1lbmRpZgotCi1pZm5lcSAoJChjLWdl
dHJhbmRvbS15KSwpCi0gIENGTEFHU19nZXRyYW5kb20ubyArPSAtZlBJQyAtaW5jbHVkZSAkKGMt
Z2V0cmFuZG9tLXkpCi1lbmRpZgotCitDRkxBR1NfdmdldHRpbWVvZmRheS5vICs9IC1mUElDCitD
RkxBR1NfZ2V0cmFuZG9tLm8gKz0gLWZQSUMKIENGTEFHU19od3Byb2JlLm8gKz0gLWZQSUMKIAog
IyBCdWlsZCBydWxlcwpkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rZXJuZWwvdmRzby9nZXRyYW5k
b20uYyBiL2FyY2gvcmlzY3Yva2VybmVsL3Zkc28vZ2V0cmFuZG9tLmMKaW5kZXggZjIxOTIyZThj
ZWJkLi4wNTcxMWEwNGY1NDcgMTAwNjQ0Ci0tLSBhL2FyY2gvcmlzY3Yva2VybmVsL3Zkc28vZ2V0
cmFuZG9tLmMKKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvdmRzby9nZXRyYW5kb20uYwpAQCAtNCw2
ICs0LDggQEAKICAqLwogI2luY2x1ZGUgPGxpbnV4L3R5cGVzLmg+CiAKKyNpbmNsdWRlICIuLi8u
Li8uLi8uLi9saWIvdmRzby9nZXRyYW5kb20uYyIKKwogc3NpemVfdCBfX3Zkc29fZ2V0cmFuZG9t
KHZvaWQgKmJ1ZmZlciwgc2l6ZV90IGxlbiwgdW5zaWduZWQgaW50IGZsYWdzLCB2b2lkICpvcGFx
dWVfc3RhdGUsIHNpemVfdCBvcGFxdWVfbGVuKQogewogCXJldHVybiBfX2N2ZHNvX2dldHJhbmRv
bShidWZmZXIsIGxlbiwgZmxhZ3MsIG9wYXF1ZV9zdGF0ZSwgb3BhcXVlX2xlbik7CmRpZmYgLS1n
aXQgYS9hcmNoL3Jpc2N2L2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYyBiL2FyY2gvcmlzY3Yv
a2VybmVsL3Zkc28vdmdldHRpbWVvZmRheS5jCmluZGV4IGIzNTA1NzgwMjU4NC4uYTcxMzRiNWFl
YmQ2IDEwMDY0NAotLS0gYS9hcmNoL3Jpc2N2L2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYwor
KysgYi9hcmNoL3Jpc2N2L2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYwpAQCAtMTAsNiArMTAs
OCBAQAogI2luY2x1ZGUgPGxpbnV4L3R5cGVzLmg+CiAjaW5jbHVkZSA8dmRzby9nZXR0aW1lLmg+
CiAKKyNpbmNsdWRlICIuLi8uLi8uLi8uLi9saWIvdmRzby9nZXR0aW1lb2ZkYXkuYyIKKwogaW50
IF9fdmRzb19jbG9ja19nZXR0aW1lKGNsb2NraWRfdCBjbG9jaywgc3RydWN0IF9fa2VybmVsX3Rp
bWVzcGVjICp0cykKIHsKIAlyZXR1cm4gX19jdmRzb19jbG9ja19nZXR0aW1lKGNsb2NrLCB0cyk7
CgotLSAKMi41Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
aXNjdgo=
