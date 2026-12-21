Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659CC606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 12:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpt/nXGG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlkZXCIT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O24zJgvN7hzI6cBAeTVZsC9Td6oGlIU7uVQ0FyVU7+c=; b=zpt/nXGG0PFxGloxnV6SdCzuUA
	QBQZb4YHeWc/UOZS8sEcuGRU3HQpgoT7bW+0USHT4GurlECWlmNALp1RR9xVCIohAthfAuC+vx6i2
	gKFvstu8uC6Rg2qgBnCJJwx4EfT6qby6Lxdk9fGYJkyA8U6NzZHGYIfXjbnxQrmI1J4a8dSf9C1ob
	JnxFh/djHP4MUMm8KxKCoU2ydsm1e1gdACZsNUqKToknL9weP6OpfIO7t88NY0SoEI5P+b6varAW7
	6tykEETVRRKwS0dkt3woP2k+ecn2wZl5/popTLVUn5uQtpZKXCLXz81uQ0/WqMCO545ScjG31vQIW
	+XSBN/CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcGZ-00000007xz6-3s59;
	Mon, 21 Dec 2026 12:13:23 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcFi-00000007xcl-0LKq
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 12:12:35 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c5552e47aa3so580771966b.3
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 04:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855148; x=1798459948; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4pAxWDHgxRp06Mje003jDCIy2nrz/hKAjcms9cH0VI=;
        b=DlkZXCITdYtZGQBnFawTM6xs+7BOSpSLF9F5hPpbacqY33FictVY51IRqcPJc7hneT
         SQVAE5G+9umqtquH5k3SP0qtWBSHNn6tilFZ39yRSV8igSxdE7KH9c8GwmpbhPp95wuS
         QjA92V0wpMdHxTMY46+mIv6VFpXF2+ny5K1Nvjin4g/C7FBBplVZQsPqho7gQwkK3/pw
         XVbC5YhmgoWfCyhy8PueBqwp5Dme+Qsso4PCcFxGKTCw2cjRthbaDMcLfTbIr3z8pLR5
         MxpViwlIOJGLxlUI+BBbM6mKnWjcUYrcPK9wpVfEKP7G0W+44Tx0Lh3fD2UrgwbR//An
         X5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855148; x=1798459948;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4pAxWDHgxRp06Mje003jDCIy2nrz/hKAjcms9cH0VI=;
        b=novwROq1EvUgo6P/ZrwWVBvp75k2WW56aPjGiTcaape4GOg29m5jzt6BafTlXDH36n
         f3AbgunqJ5vuJ/0U5fKRysX54n7Tv0DIog1rityNKNpQc0IEL5+BlL6XBktn+NVolGha
         XFMDGDKuKs2pAA4NblY0lrbi1vAKY1xkpMCnuhhgj8140ix6oKPnGLrFYGJLJHcsLchx
         zPuH4ypVSScHaBC1ebeTvfvsxMObZJiYQ0QMDnwtMp8GryovMafTmgsgbL5/FZax+c9f
         YYkC12Ez4KbI+p2ALi1tnVFhVM7w1gce8wDv81dDUStbB85e0V0ZnjiV0CWNoGsfaAQA
         JSQA==
X-Forwarded-Encrypted: i=1; AL+hErGe6maKvQzu9eHmB/J9rTrnCqgRDuPbKxyIowqM4m8CwxQAdxs78ckZmg8C54ApNhwnFQzHB8xN8u8/JQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFdPNuLusIv6HaN9dVjG3BtwdbLGmqu1z2s5vQH15qBuc+zwArr
	zAiliSOu+Etpf8K/64gg66z9Y0HyWiveLiWtc2mJ96i6quqt+dkKO0ip
X-Gm-Gg: AZFdTZe1XgUKjakJvQIoZ9objeTbSXiADfoSuAIxG/aEQbL/ckL7CojZns7Z0cn9bO/
	i24RzCnWtNjXL2H5a1zQvkazq+AeUaN11ZmB5IxvcsPdQiZDWfd/cF76rXGQ6c68XNa9dNe+oo8
	kDX6/Ij+ywbcwACC37Aye2ibSOT7Yq7/ph4Ay9KtmUcsCMwrsPefaY+n0L98cgRCxYyrJdAxwT9
	B5Z3HoPClFnUxRyF/AJYPzT9yUKuVGXjmOexzo32FWsI0rawbabntZQU1Vwkt+wNzeXskTYh2Wh
	FYh/LSnkCjz76dz26w4ruW4wMC68ScZ8ymTF6qLeVw35Ue20hSD+UOqjsDwNXAirZSQHiikROrV
	AQWqioVvj28InA5+yKX4grB4uoWulK4YpPPGFibJ5QH+7nFp9+kocFjY5jqs2wSbykdkDW2tP6n
	tw75hXcgjrgt0eboYPpjvWZhXL4lZzXos+LedM4E5jDCiLq6j3V+hiAqc1saJlyTidA2BjltOSd
	UxvTVrUM+CHmFCSZLz6G6yEpPx88Z/5qn5E8Ivt35aRVHpW6k2ehkiYA8/R+Z20iBwvKV62mcE9
	JVpnkgKSE9RIu3YE8+SlaoUC71DU8CdziQk1g05zij2oZvw7QYkSrUZR32TOiiuX7VGYvPd+Qlp
	lQIs=
X-Received: by 2002:a17:907:2d90:b0:c52:1ac1:9cbb with SMTP id a640c23a62f3a-c599c068358mr415236166b.0.1797855147882;
        Mon, 21 Dec 2026 04:12:27 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm167187366b.12.2026.12.21.04.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:12:27 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 13:11:40 +0100
Message-ID: <20261221121140.36526-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_041231_536960_BC218553 
X-CRM114-Status: GOOD (  21.37  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIEM5MDggaW1wbGVtZW50cyBaaWNib20sIHNvIHRoZSBrZXJuZWwgdXNlcyBjYm8uY2xlYW4g
YW5kIGZyaWVuZHMgZm9yCmRldmljZXMgdGhhdCBkbyBub3Qgc25vb3AgdGhlIGNhY2hlcy4gQnV0
IG9uIHRoaXMgY29yZSB0aGUgZGF0YSBvZiBhCmNsZWFuIGNhbiBzdGlsbCBiZSBvbiBpdHMgd2F5
IHRvIHRoZSBtZW1vcnkgYWZ0ZXIgYSBmZW5jZSwgYW5kIGV2ZW4KYWZ0ZXIgdGhlIHdyaXRlIHRv
IGEgZGV2aWNlIHJlZ2lzdGVyIHRoYXQgZm9sbG93cyBpdC4gVGhlIGRldmljZSB0aGVuCnJlYWRz
IHdoYXQgd2FzIGluIHRoZSBtZW1vcnkgYmVmb3JlLgoKT24gYSBTaWZsb3dlciBTRjIxSDg4OTgg
YWJvdXQgb25lIG9mIDE0MCwwMDAgcGFja2V0cyBzZW50IGJ5IHRoZSBDUFUKbGVmdCB0aGUgRXRo
ZXJuZXQgcG9ydCB3aXRoIDE2IHRvIDIwMCBieXRlcyBvZiBvbGQgbWVtb3J5IGNvbnRlbnRzLgoK
SW4gZmxvb2RzIG9mIDIwMC1ieXRlIHBhY2tldHMsIHdpdGggdGhpcyBiZXR3ZWVuIGRtYV9tYXBf
c2luZ2xlKCkgYW5kCnRoZSB3cml0ZSBvZiB0aGUgZGVzY3JpcHRvcjoKCiAgbm90aGluZyAgICAg
MjMgYmFkIHBhY2tldHMgb2YgMy40IG1pbGxpb24KICBkbWFfd21iKCkgICAxMyBvZiAxLjQgbWls
bGlvbgogIG1iKCkgICAgICAgICA4IG9mIDEuNCBtaWxsaW9uCiAgdGguc3luYy5zICAgIDAgb2Yg
Mi4wIG1pbGxpb24KClRoZSBjYWNoZSBvcGVyYXRpb25zIGZvciB0aGUgb2xkZXIgVC1IZWFkIGNv
cmVzIGVuZCB3aXRoIHRoLnN5bmMucy4gVGhlCkM5MDggaGFzIHRoZSBzYW1lIGluc3RydWN0aW9u
cywgc28gdXNlIHRoZXNlIG9wZXJhdGlvbnMgdGhlcmUgdG9vLiBUaGV5CnRha2UgcHJlY2VkZW5j
ZSBvdmVyIHRoZSBaaWNib20gb25lcy4gV2l0aCB0aGlzIHBhdGNoIHRoZXJlIHdhcyBubyBiYWQK
cGFja2V0IGluIDMuNSBtaWxsaW9uLgoKQW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB0
byBmaW5kIHRoZSBidWcsIHdyaXRlIHRoZSBwYXRjaCBhbmQKdGVzdCBpdC4KClN1Z2dlc3RlZC1i
eTogUWluZ2ZhbmcgRGVuZyA8cWluZ2ZhbmcuZGVuZ0BsaW51eC5kZXY+ClNpZ25lZC1vZmYtYnk6
IE1hdGV1c3ogVHJ6ZXNpxYRza2kgPG1hdGpzczMzNDZAZ21haWwuY29tPgotLS0KdjM6Ci0gd3Jp
dGUgdGhlIGlkIG9mIHRoZSBDOTA4IHNvIHRoYXQgaXQgZml0cyBpbnRvIHVuc2lnbmVkIGxvbmcg
b24gMzItYml0CiAga2VybmVscyB0b28sIG5vIG90aGVyIGNoYW5nZSAod2FybmluZyBmcm9tIHRo
ZSBrZXJuZWwgdGVzdCByb2JvdCkuCi0gdjI6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4
LXJpc2N2LzIwMjYxMjE5MTMzNjAxLjE2MDAwOTQtMS1tYXRqc3MzMzQ2QGdtYWlsLmNvbS8KCnYy
OgotIHVzZSB0aGUgZXhpc3RpbmcgVC1IZWFkIGNhY2hlIG9wZXJhdGlvbnMgaW5zdGVhZCBvZiBh
IG5ldyBlcnJhdHVtIHRoYXQKICBhZGRzIHRoLnN5bmMucyBhZnRlciB0aGUgWmljYm9tIG9uZXMs
IGFzIHN1Z2dlc3RlZCBieSBRaW5nZmFuZyBEZW5nLgotIHYxOiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9saW51eC1yaXNjdi8yMDI2MTIxODE5NDYxMy4yODk1NDI0LTEtbWF0anNzMzM0NkBnbWFp
bC5jb20vCgpJIGZvdW5kIHRoaXMgd2l0aCBJUHNlYzogdGhlIGJhZCBwYWNrZXRzIGZhaWxlZCB0
aGUgaW50ZWdyaXR5IGNoZWNrLCBhbmQKYSBjYXB0dXJlIHNob3dlZCBvbGQgcGxhaW50ZXh0LCBv
ciBwYXJ0cyBvZiBvbGRlciBwYWNrZXRzLCB3aGVyZSB0aGUKY2lwaGVydGV4dCBzaG91bGQgYmUu
CgpUZXN0ZWQgb24gNi4xOC42OCBvbiBhIEJhbmFuYSBQaSBCUEktUlYyLCB3aXRoIENPTkZJR19S
SVNDVl9JU0FfWklDQk9NCmVuYWJsZWQgdG9vLiBUaGUgc3BlZWQgb2YgTkFUIGFuZCBJUHNlYyBk
aWQgbm90IGNoYW5nZS4gT24gZm9yLW5leHQgSQpvbmx5IGJ1aWx0IGl0LCBiZWNhdXNlIHRoZSBT
b0MgaXMgbm90IHN1cHBvcnRlZCBpbiBtYWlubGluZS4gSSBoYXZlIG5vCm90aGVyIGJvYXJkIHdp
dGggYSBDOTA4IChzdWNoIGFzIHRoZSBLMjMwKSBhbmQgbm8gZXJyYXRhIGRvY3VtZW50IGZyb20K
VC1IZWFkLCBzbyB0aGUgZGVzY3JpcHRpb24gaXMgYmFzZWQgb24gdGhlIHRlc3RzLgoKIGFyY2gv
cmlzY3YvZXJyYXRhL3RoZWFkL2VycmF0YS5jIHwgOCArKysrKysrLQogMSBmaWxlIGNoYW5nZWQs
IDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yv
ZXJyYXRhL3RoZWFkL2VycmF0YS5jIGIvYXJjaC9yaXNjdi9lcnJhdGEvdGhlYWQvZXJyYXRhLmMK
aW5kZXggNmYxYzY4M2YwZWMwLi41ZTU5ODRiODIyNWIgMTAwNjQ0Ci0tLSBhL2FyY2gvcmlzY3Yv
ZXJyYXRhL3RoZWFkL2VycmF0YS5jCisrKyBiL2FyY2gvcmlzY3YvZXJyYXRhL3RoZWFkL2VycmF0
YS5jCkBAIC0yNCw2ICsyNCw4IEBACiAjZGVmaW5lIENTUl9USF9TWFNUQVRVUwkJMHg1YzAKICNk
ZWZpbmUgU1hTVEFUVVNfTUFFRQkJX0FDKDB4MjAwMDAwLCBVTCkKIAorI2RlZmluZSBUSEVBRF9D
OTA4X0FSQ0hfSUQJKEJJVChCSVRTX1BFUl9MT05HIC0gMSkgfCAweDA5MTQwZDAwKQorCiBzdGF0
aWMgYm9vbCBlcnJhdGFfcHJvYmVfbWFlKHVuc2lnbmVkIGludCBzdGFnZSwKIAkJCSAgICAgdW5z
aWduZWQgbG9uZyBhcmNoX2lkLCB1bnNpZ25lZCBsb25nIGltcGlkKQogewpAQCAtMTEyLDcgKzEx
NCwxMSBAQCBzdGF0aWMgYm9vbCBlcnJhdGFfcHJvYmVfY21vKHVuc2lnbmVkIGludCBzdGFnZSwK
IAlpZiAoIUlTX0VOQUJMRUQoQ09ORklHX0VSUkFUQV9USEVBRF9DTU8pKQogCQlyZXR1cm4gZmFs
c2U7CiAKLQlpZiAoYXJjaF9pZCAhPSAwIHx8IGltcGlkICE9IDApCisJLyoKKwkgKiBUaGUgQzkw
OCBhbHNvIGhhcyBaaWNib20sIGJ1dCBhIGZlbmNlIGRvZXMgbm90IHdhaXQgdW50aWwgdGhlIGRh
dGEKKwkgKiBvZiBhIGNhY2hlIGNsZWFuIGhhcyByZWFjaGVkIHRoZSBtZW1vcnkuIHRoLnN5bmMu
cyBkb2VzLgorCSAqLworCWlmIChhcmNoX2lkICE9IFRIRUFEX0M5MDhfQVJDSF9JRCAmJiAoYXJj
aF9pZCAhPSAwIHx8IGltcGlkICE9IDApKQogCQlyZXR1cm4gZmFsc2U7CiAKIAlpZiAoc3RhZ2Ug
PT0gUklTQ1ZfQUxURVJOQVRJVkVTX0VBUkxZX0JPT1QpCgpiYXNlLWNvbW1pdDogNTc4OWYwMzBh
ZDk3NmJlYWE3OGY1MjMxZmNhNmE2YzA0MDk4NTNlYQotLSAKMi40Ny4zCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBs
aXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
