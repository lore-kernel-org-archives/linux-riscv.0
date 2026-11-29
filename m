Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449C8606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEUkp7+o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Z9pTMC3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lizKtOa5dKCShM8/gPF6P7j5v/9d9zcV0XiqkNb2Nqc=; b=MEUkp7+o2zdonPcYmg8dlkZLpD
	sqCQKRpR7ylxZJhJ6D1qK1F1+MrO1TEfgDkxNnCHJMfgXEx+LjedOgX+xhW62+N2fhKQVFrPQGaye
	vXzS+RxgsUSPWVftwSiAu2MaIn10u+TYysld4Q4Oig0GvAjtaWFVywFXyOrlAWeordlMv0L5xR+VV
	mVm2Ya/1NW4+d7DeIGKmtXK0WdclgYrimFTIMOYI0z+GcsncrN85+JqD1EoQV7Iwf1PRh2EpYdelX
	QAuY2r+yE60ldxGT88JjPlCzIENEOJWumKwczueC9TcBbQfokjKT38QZsdEj4pCCm/JvaXE4x8ure
	BUbN/vqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVZy-00000001XL9-0ENf;
	Sun, 29 Nov 2026 03:27:54 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVZs-00000001XJw-2EJh
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:27:49 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo146586f8f.0
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 19:27:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795922866; cv=none;
        d=google.com; s=arc-20260327;
        b=aNich6YSAsF+l/2oQdqqgveAxtaULSp+d0a88TWAzvHktPqLzUpXS/J6DeiNtR0Yzb
         c8ikhVjR5303n7O1VUDPlzUqZ3VG/YnDi+B+1lj3HHeMvMUkyNNw6s9gK7VJDgiWqm7Q
         ztcrwugnhllAn61A62jsPsHdS1KnASrOnQa0S6f92NkgjJ+UgKSstSUFUVIPY2jjzFmE
         IUeofcsUF89rCJVtNA+msOXu/CkI57mfdYrXNvRfZJebvlaBdGQoU8es78IpLhArP1Y+
         asJlK0CRCWE0rddbP8SrFRg1c+31BAnXq8OqmsLEVEBrMXjD+tdCB+cK4rtop7A+Q0ky
         8PWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
        fh=SId759ZliWdc1FpRmk/Rlwt3ZRGWQfTkXKnZVKYREQk=;
        b=lJK0pr9ezTtfSqnwzTe3YBxmzMhDXu0adpej73SyjIM2yz+XXB9MmgbR1pNdG3J/p0
         6kKtB+KVmW1eGfDiVLy8FyE9jDjOvcFeY0G/URGxbyHCK+Os/yPNTjvF3y7Kx5UJs0tE
         60m9TvkJeB4PKlCz9JvHPUbyQm+bjJfdk32oAZ1YiMgcLjs8RHuz2500kaubUrEfabh1
         hGCtNIOph0mY2TosPiXKZGBiyx/54jjjpPP1AgpctQk34tE9ljzS+udDfP+5nZ21Fqrr
         3QUs6vQo2QVOGEPDdK0QHTwHIZKizkDqhIzsiiLdZzfEUwJCdC4M/TBC9U8lu5vhVXzt
         S1Ig==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795922866; x=1796527666; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
        b=Z9pTMC3vExNWMBs7sl8WIb51GOCKWDfs8r8iPniRiK3rQR7e/rukSV99rPgNzFgeWJ
         s5AiqcQbee5WcPLkVz+Fd3locdmyA3+BzcIF5kKYavsb8DdSbCUyllSoCoRbZYWajtg9
         yQtSYAXhZigMWeGsJ4H7bmTa82Hp3ABqLel0oWiTU+EqNY/zQOrTnOsUaofr4ENc24ec
         J/7A7oYqchORVSByi0kCVcFx4KbZ05+yGoBSgtg95FTWHCNAEqVT4C6K6ckfICoisePw
         XmMrEtoaEvwwdJbXnIGVM0YFbhLUF+P2+1DrymsJ1EuuPXqjaiSZXDKp0OtIaHLKVvIg
         oIMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795922866; x=1796527666;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
        b=mVzXT0OXaC638ovneQ8EXieJbYaAQ/hwuRo3+n27RVG+qLpqkDt4+rwO1Gye5FbgIo
         lewXZKHAKU6cJNpqQNnZHOFQR3EfbDmUL2QtBy2U2HGrRkFGI3vhirUYsW9X3nzchXEP
         FWhesVndloPCxPhk94Bls85B4fi/k9IEY10nve+h6Qjg9KjULq9wFKu7nOuYFSrL4BIx
         xI8zdtJAsEHjNiNBbIfVkHfaqUx090BzMePyGVkw/Pb+nDU4H1dlwWRHLPMvpaI42Xvx
         /yrAKoZxozmnOR9Afan1IsTCy225JSQYmT7h/hl0RCIcmirFVMneEdmE30EnCSv2XSko
         VLgQ==
X-Forwarded-Encrypted: i=1; AL+hErGJJwVVtp2onr0+UVYCrSSKlV/246GVvYzoG1zL4Yz+7QJUAZtStkL25V/MCqax1CkaD0g667RJMrv3Pw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9b5Sg2YXhgroxbjXuXpHMJw3z0Dvu5RN3OBHY1knV7izV9g+Go
	G2Aw+yisrgpjcoYYUDF8QjVHDcS4mE8OYt68a2XRPtLufu78X8J/PMmNkHEiI14Yfh/6K1pdPUz
	S5gGc/YUjd7khTa1nEB5PWHelC2C82A62f0GEdxCxyQ==
X-Gm-Gg: AZFdTZeb6xXTpF5ta4Uxn4Z1lNbZh+M6FirDpzcFerSLKyyRsagn3eRNF2JwM+4HFRI
	W9CO4jgT9u2wpcVv3hibvdE4OcF3cbu0TSHmCyeF+NqOFlb8W0Kw+jsc0BnSR5uaeLUFsXcDvgG
	E0CwpQMUhDZTUHh9zRaFajeL7vTrvbbV9MDJfL3oIahPgzGdjzztXtQYBN4oUN2nnvhjKYVNjiY
	XVP0godorX6IXQMGh2Z8oviSR0ILepK91VrH3bx+qTU7B37nF0J4sAeQwjEWOGddPwxNpdLMrFB
	6JkRnOszjaLXUJAIotpkOX6IOvb2oEaJcHONCoevEvEEkmQtJ/czbdAxO60c7FILpeti6FgwxM0
	uXO9wDMJvOlc/zsapLpta1rSQ0K1h5TmSOUqp6JGqWUt88WzfxqwsjYqikuzublHggals2E2qf0
	nDuuMc0RqjZazlJfE4swPYrRKaY/yqpTXFXTyXnlrzRwJ1kfKOXiS7OPYi
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id
 ffacd0b85a97d-4aa4e01e2e6mr70714563f8f.2.1795922865701; Sat, 28 Nov 2026
 19:27:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126145530.634759-1-shankar.c@oss.qualcomm.com>
In-Reply-To: <20261126145530.634759-1-shankar.c@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 08:57:34 +0530
X-Gm-Features: Aa3M54pzGcOEIAS0AjHbMXdr-S-dm-0pHYGnBTop6o6VQGko2na9P7-vc3kDB94
Message-ID: <CAAhSdy38a1gJ5z3OsO=Utmt3Ny-=G5yHwb68aOCszTpyeAEM1Q@mail.gmail.com>
Subject: Re: [PATCH] irqchip/riscv-imsic: Use the global config for ACPI
 fwnode lookup
To: Shankar C <shankar.c@oss.qualcomm.com>
Cc: tglx@kernel.org, radu@rendec.net, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, sunilvl@oss.qualcomm.com, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	shankar@fw64.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_192748_598618_CE3493D2 
X-CRM114-Status: GOOD (  16.04  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgODoyNeKAr1BNIFNoYW5rYXIgQyA8c2hhbmthci5jQG9z
cy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhlIElNU0lDIGZpcm13YXJlIG5vZGUgaXMgYWxy
ZWFkeSBhdmFpbGFibGUgdGhyb3VnaCB0aGUgZ2xvYmFsCj4gY29uZmlndXJhdGlvbiwgc28gdGhl
IHNlcGFyYXRlIEFDUEkgZndub2RlIHBvaW50ZXIgZHVwbGljYXRlcyB0aGF0Cj4gc3RhdGUuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBTaGFua2FyIEMgPHNoYW5rYXIuY0Bvc3MucXVhbGNvbW0uY29tPgo+
IC0tLQo+ICBkcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWltc2ljLWVhcmx5LmMgfCA5ICstLS0t
LS0tLQo+ICBpbmNsdWRlL2xpbnV4L2lycWNoaXAvcmlzY3YtaW1zaWMuaCAgICAgfCA5ICsrKysr
KysrLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkK
Pgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWltc2ljLWVhcmx5LmMg
Yi9kcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWltc2ljLWVhcmx5LmMKPiBpbmRleCAwNjcyNmEw
NjJiNzUuLjBmYjU0ODRkMGNkNyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2lycWNoaXAvaXJxLXJp
c2N2LWltc2ljLWVhcmx5LmMKPiArKysgYi9kcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWltc2lj
LWVhcmx5LmMKPiBAQCAtMjQ4LDE3ICsyNDgsMTAgQEAgSVJRQ0hJUF9ERUNMQVJFKHJpc2N2X2lt
c2ljLCAicmlzY3YsaW1zaWNzIiwgaW1zaWNfZWFybHlfZHRfaW5pdCk7Cj4KPiAgI2lmZGVmIENP
TkZJR19BQ1BJCj4KPiAtc3RhdGljIHN0cnVjdCBmd25vZGVfaGFuZGxlICppbXNpY19hY3BpX2Z3
bm9kZTsKPiAtCj4gLXN0cnVjdCBmd25vZGVfaGFuZGxlICppbXNpY19hY3BpX2dldF9md25vZGUo
c3RydWN0IGRldmljZSAqZGV2KQo+IC17Cj4gLSAgICAgICByZXR1cm4gaW1zaWNfYWNwaV9md25v
ZGU7Cj4gLX0KPiAtRVhQT1JUX1NZTUJPTF9HUEwoaW1zaWNfYWNwaV9nZXRfZndub2RlKTsKPiAt
Cj4gIHN0YXRpYyBpbnQgX19pbml0IGltc2ljX2Vhcmx5X2FjcGlfaW5pdCh1bmlvbiBhY3BpX3N1
YnRhYmxlX2hlYWRlcnMgKmhlYWRlciwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgY29uc3QgdW5zaWduZWQgbG9uZyBlbmQpCj4gIHsKPiArICAgICAgIHN0cnVjdCBm
d25vZGVfaGFuZGxlICppbXNpY19hY3BpX2Z3bm9kZTsKPiAgICAgICAgIHN0cnVjdCBhY3BpX21h
ZHRfaW1zaWMgKmltc2ljID0gKHN0cnVjdCBhY3BpX21hZHRfaW1zaWMgKiloZWFkZXI7Cj4gICAg
ICAgICBpbnQgcmM7Cj4KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC9pcnFjaGlwL3Jpc2N2
LWltc2ljLmggYi9pbmNsdWRlL2xpbnV4L2lycWNoaXAvcmlzY3YtaW1zaWMuaAo+IGluZGV4IGI3
YmUxYWFkNzc3NC4uNjkyYmUyMzIxMDQ2IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvbGludXgvaXJx
Y2hpcC9yaXNjdi1pbXNpYy5oCj4gKysrIGIvaW5jbHVkZS9saW51eC9pcnFjaGlwL3Jpc2N2LWlt
c2ljLmgKPiBAQCAtOTYsNyArOTYsMTQgQEAgc3RhdGljIGlubGluZSBjb25zdCBzdHJ1Y3QgaW1z
aWNfZ2xvYmFsX2NvbmZpZyAqaW1zaWNfZ2V0X2dsb2JhbF9jb25maWcodm9pZCkKPgo+ICAjaWYg
SVNfRU5BQkxFRChDT05GSUdfQUNQSSkgJiYgSVNfRU5BQkxFRChDT05GSUdfUklTQ1ZfSU1TSUMp
Cj4gIGludCBpbXNpY19wbGF0Zm9ybV9hY3BpX3Byb2JlKHN0cnVjdCBmd25vZGVfaGFuZGxlICpm
d25vZGUpOwo+IC1zdHJ1Y3QgZndub2RlX2hhbmRsZSAqaW1zaWNfYWNwaV9nZXRfZndub2RlKHN0
cnVjdCBkZXZpY2UgKmRldik7Cj4gKwo+ICtzdGF0aWMgaW5saW5lIHN0cnVjdCBmd25vZGVfaGFu
ZGxlICppbXNpY19hY3BpX2dldF9md25vZGUoc3RydWN0IGRldmljZSAqZGV2KQo+ICt7Cj4gKyAg
ICAgICBpZiAoaW1zaWNfZ2V0X2dsb2JhbF9jb25maWcoKSkKPiArICAgICAgICAgICAgICAgcmV0
dXJuIGltc2ljX2dldF9nbG9iYWxfY29uZmlnKCktPmZ3bm9kZTsKPiArCj4gKyAgICAgICByZXR1
cm4gTlVMTDsKPiArfQoKSW5zdGVhZCBvZiBjYWxsaW5nIGltc2ljX2dldF9nbG9iYWxfY29uZmln
KCkgdHdvIHRpbWVzLCBob3cgYWJvdXQgdGhlIGZvbGxvd2luZzoKCnN0YXRpYyBpbmxpbmUgc3Ry
dWN0IGZ3bm9kZV9oYW5kbGUgKmltc2ljX2FjcGlfZ2V0X2Z3bm9kZShzdHJ1Y3QgZGV2aWNlICpk
ZXYpCnsKICAgIHN0cnVjdCBpbXNpY19nbG9iYWxfY29uZmlnICpnbG9iYWwgPSBpbXNpY19nZXRf
Z2xvYmFsX2NvbmZpZygpOwoKICAgIHJldHVybiAoZ2xvYmFsKSA/IGdsb2JhbC0+Zndub2RlIDog
TlVMTDsKfQoKPiAgI2Vsc2UKPiAgc3RhdGljIGlubGluZSBzdHJ1Y3QgZndub2RlX2hhbmRsZSAq
aW1zaWNfYWNwaV9nZXRfZndub2RlKHN0cnVjdCBkZXZpY2UgKmRldikgeyByZXR1cm4gTlVMTDsg
fQo+ICAjZW5kaWYKPiAtLQo+IDIuNDcuMwo+CgpSZWdhcmRzLApBbnVwCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
