Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC6C606A336
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6EIJWLq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u3Tb4rzt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d7cn2Z6lLb8M7iCxMcLxrtvVOWjc+OnKx3HotivR3vg=; b=K6EIJWLqC5l6/Kzh/VwJvCRfKR
	4R6CXvLY/m/2RFHoM6Z2Bf7jTxnJV/jJkuuyXnNwiatsEH4zTXFOj0Iiy4lPDSehsLNMh+q5Du7q2
	gJKL/XzFR+2cH/baBGUTANhHVN+z8CeKAveQKlLhaw4e7iYNCxsi00csrUR9pW6uN7qtKS4BUh4OX
	GNRtk4ZcSbk+KUwe6bczucHX/Rq7D2iajj77QOxfj9QxquOwVaVZw9lFE6fQRiRFJwdkH8E/CaGVb
	Ej3BcFwX2JGVl1/7nWzh2jGEgWGDxWJBMKOCzLFdj30+Ayky1WpSsFviJLtImghMIp/YlIURnYBBe
	Lxn3H01w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZg-00000006IBW-4AQ2;
	Sun, 20 Dec 2026 14:07:44 +0000
Received: from out-241.mta1.migadu.com ([2001:41d0:203:375::f1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZZ-00000006I3V-49CD
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 14:07:42 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=1L5qSYnoqSkLrHDJrIRvL5V3mDA8KdubAFNFK9JZJp4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775656; v=1; x=1798380456;
 b=u3Tb4rztFeT7MKlAzYHQvS65kbkwzaROFUYBmqVfYveS1JeQ/u0DpyQVpED0V7ONBZ60duVV
 2GUmI3iex37rhLu0MXmKK/DaGSUICeiNcDzjzU/7g4VXDyTAGViVSqTeTKv8qaoCaNqiOv+HgCm
 CSa0sOxcZDnZdD4vvvPFZ+/0=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 650c3c4f8e237d6c;
	Sun, 20 Dec 2026 14:07:35 +0000
X-Mizu-Trace-ID: 650c3c4f8e237d6c
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 4/7] RISCV: KVM: allow returning to guest without updating registers
Date: Sun, 20 Dec 2026 15:07:22 +0100
Message-ID: <20261220140727.1258131-5-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_060738_199887_031710ED 
X-CRM114-Status: GOOD (  13.80  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIGEgc2tpcF9yZWdzX3VwZGF0ZSBmbGFnIHRvIHN0cnVjdCBrdm1fdmNwdV9zYmlfcmV0dXJu
LiBJdCBsZXRzIGFuCmV4dGVuc2lvbiBoYW5kbGVyIHJlc3VtZSB0aGUgZ3Vlc3Qgd2l0aG91dCB1
cGRhdGluZyBzZXBjLCBhMCBvciBhMS4KVGhpcyBpcyBuZWVkZWQgZm9yIFNTRSB3aGljaCBkaXZl
cnQgdGhlIGV4ZWN1dGlvbi4KClNpZ25lZC1vZmYtYnk6IENsw6ltZW50IEzDqWdlciA8Y2xlbWVu
dC5sZWdlckBsaW51eC5kZXY+Ci0tLQogYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9rdm1fdmNwdV9z
YmkuaCB8ICAxICsKIGFyY2gvcmlzY3Yva3ZtL3ZjcHVfc2JpLmMgICAgICAgICAgICAgfCAxMCAr
KysrKysrLS0tCiAyIGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV92Y3B1X3NiaS5oIGIv
YXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9rdm1fdmNwdV9zYmkuaAppbmRleCA3NGVhNGIwZDhlOTIu
LjQwOGE2MzRmNzVmNiAxMDA2NDQKLS0tIGEvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9rdm1fdmNw
dV9zYmkuaAorKysgYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV92Y3B1X3NiaS5oCkBAIC0z
Myw2ICszMyw3IEBAIHN0cnVjdCBrdm1fdmNwdV9zYmlfcmV0dXJuIHsKIAl1bnNpZ25lZCBsb25n
IGVycl92YWw7CiAJc3RydWN0IGt2bV9jcHVfdHJhcCAqdXRyYXA7CiAJYm9vbCB1ZXhpdDsKKwli
b29sIHNraXBfcmVnc191cGRhdGU7CiB9OwogCiBzdHJ1Y3Qga3ZtX3ZjcHVfc2JpX2V4dGVuc2lv
biB7CmRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS92Y3B1X3NiaS5jIGIvYXJjaC9yaXNjdi9r
dm0vdmNwdV9zYmkuYwppbmRleCA1YzA2NWZhNzAxZTIuLmY2NmVhYzQwNDA4NyAxMDA2NDQKLS0t
IGEvYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmkuYworKysgYi9hcmNoL3Jpc2N2L2t2bS92Y3B1X3Ni
aS5jCkBAIC02MjEsMTAgKzYyMSwxNCBAQCBpbnQga3ZtX3Jpc2N2X3ZjcHVfc2JpX2VjYWxsKHN0
cnVjdCBrdm1fdmNwdSAqdmNwdSwgc3RydWN0IGt2bV9ydW4gKnJ1bikKIAogCS8qCiAJICogV2hl
biB0aGUgU0JJIGV4dGVuc2lvbiByZXR1cm5zIGEgTGludXggZXJyb3IgY29kZSwgaXQgZXhpdHMg
dGhlIGlvY3RsCi0JICogbG9vcCBhbmQgZm9yd2FyZHMgdGhlIGVycm9yIHRvIHVzZXJzcGFjZS4K
KwkgKiBsb29wIGFuZCBmb3J3YXJkcyB0aGUgZXJyb3IgdG8gdXNlcnNwYWNlLiBXaGVuIGl0IHNl
dHMKKwkgKiBza2lwX3JlZ3NfdXBkYXRlLCB0aGUgZ3Vlc3QgaXMgcmVzdW1lZCBhcy1pcyBpbnN0
ZWFkOiBrZWVwIHJ1bm5pbmcKKwkgKiB0aGUgdmNwdSBidXQgc2tpcCB0aGUgc2VwYy9hMC9hMSB1
cGRhdGUuCiAJICovCi0JaWYgKHJldCA8IDApIHsKKwlpZiAocmV0IDwgMCB8fCBzYmlfcmV0LnNr
aXBfcmVnc191cGRhdGUpIHsKIAkJbmV4dF9zZXBjID0gZmFsc2U7CisJCWlmIChzYmlfcmV0LnNr
aXBfcmVnc191cGRhdGUpCisJCQlyZXQgPSAxOwogCQlnb3RvIGVjYWxsX2RvbmU7CiAJfQogCkBA
IC02NTAsNyArNjU0LDcgQEAgaW50IGt2bV9yaXNjdl92Y3B1X3NiaV9lY2FsbChzdHJ1Y3Qga3Zt
X3ZjcHUgKnZjcHUsIHN0cnVjdCBrdm1fcnVuICpydW4pCiAJaWYgKG5leHRfc2VwYykKIAkJY3At
PnNlcGMgKz0gNDsKIAkvKiBhMSBzaG91bGQgb25seSBiZSB1cGRhdGVkIHdoZW4gd2UgY29udGlu
dWUgdGhlIGlvY3RsIGxvb3AgKi8KLQlpZiAoIWV4dF9pc192MDEgJiYgcmV0ID09IDEpCisJaWYg
KCFleHRfaXNfdjAxICYmIHJldCA9PSAxICYmICFzYmlfcmV0LnNraXBfcmVnc191cGRhdGUpCiAJ
CWNwLT5hMSA9IHNiaV9yZXQub3V0X3ZhbDsKIAogCXJldHVybiByZXQ7Ci0tIAoyLjU1LjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNj
diBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
