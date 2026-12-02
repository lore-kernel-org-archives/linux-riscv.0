Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF79606A753
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 23:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=McOSr90Z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Fps/uNSb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rwnWRGDmx0aKdCh+XxMGYntajNQYo4MiCgmKf6xPWuw=; b=McOSr90Zu7Iyep1qC6b+iztbJY
	jNNLMJBjp+MVpHiTH6E+H0G/Il691eOTXcef/3ysL+0qVWnRHmIbkRvlIvqspuZj5bJsP+aqyc9MF
	sMTsRUlMwfS+nDOhun38NhMxdI4kzZJQFrAOZ3UT3osA5WzSpKafo7NU0gOJO0xMVaSjJRcE4hxKs
	efK/VBikSXRQirB5/IOdFFbbMBQeyZQoCqGOGJPKafeeVPduEOYzAJxosbx74Hs8Qv7acnsLmSccO
	lkuZ+cT4PmEiuJFvHr6JQszcF3DCYs66icXVof08OLzdUSWRWhyyGp4OiVh0tgKJBEtUZ8601cYmw
	heKVuX/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtpU-0000000D09L-2W6u;
	Wed, 02 Dec 2026 23:33:40 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtpR-0000000D08T-08kY
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 23:33:39 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67990a45e02so14226784d50.3
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 15:33:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254415; cv=none;
        d=google.com; s=arc-20260327;
        b=OH5sKg0xuXGIxdplVj3wT5dti8/iCfNj5nbgUm3oKPMp2ye2kjsr1TuGJlZx8OMZGv
         O9/pSDfhVYgeUBOaw+qQuByMvQwqSDF4sbdvf13OoBgRdLcwB8u5kx5K06XoRFeeXMaV
         5UNRgrE7mndFPyw2+Ffh/MA4F4X786Q9YLgu/bhp8qPvILiwP4CRchY55OE67TWLOMQQ
         4I5mET0EBnf8nd4QJY++TzVm/xE84Lj2BehHwUA7JTPlfRYR+1WgOxe73AdVCg0/HLz4
         Pt4+H3ipnNaYk7ABRUMIu9UwgWjK1Nl1Vy/+hZuMFDygPWm53HGiBJOsDbkiGwMYK9dP
         juow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dZkqjcPj/qi91Mgt+F2wWtWSuaicuO/GBzEAYOifKiI=;
        fh=SK0QA8IqsNea6QpuLHESOHSBkETpv5m2HnbsKtVTOkc=;
        b=WDyoIiX0uZqY/Gxm6s4QYO3ilGX+VfuxJ3CmUOClaK1suONz+zH/HLFQoTNYbo/fV5
         imvuq+IOgM+NzCE57hBKSCeHIHkE/Y9kSBQKG4xrc6VtXgE06skocXNgoWxJjPb1DI55
         h01fLKTQE2cUDnYLb83JNfr+UIpKY3RETOkDHMMaoKKTAyhxEUYmLuhEkh8yEUcn5FZN
         PdG0NWGEXegMN4aBpnicE6l8iGTxjGxfs2v1323PhB/iiKeEibUDyInawjugcq52KSCG
         XwQfG6TqqpAWhWvDJdQaBtAR75rAayWYyFXA2HF7jM5F2gMNYo37ABDaeiK8acw2ipx1
         awEQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1796254415; x=1796859215; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dZkqjcPj/qi91Mgt+F2wWtWSuaicuO/GBzEAYOifKiI=;
        b=Fps/uNSbQnQURLmDia9AAgIYHcTe8m3N9P8aUu8Asd55xWJ9JOKvHyUnci/tZaQ+AA
         se+o5Rdl92vxyOgQKqYCY00NbpPzyUyU85aNPIaaRtViXT2Sp5YtoNMh192nPFReDAf1
         kCG784+Jrjzg2fjNnKJZkSdoyTW7hY5H49HOF5xyT1TUD9VQths1CuRSBmfOv/pzNYFS
         gkcQ5cLNV7iz7lpyD1eP/I49+OHHQw4JrCIaJ6nkHjf8vGSs3kO32l3QB50QOTrpjdJc
         4tzFSDsc70AyncJXQ0r/Zt9mXE9qpjFhCaHZWbxSFn/L1dAXpspDNGbSEfayKuCXitgc
         xuUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254415; x=1796859215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZkqjcPj/qi91Mgt+F2wWtWSuaicuO/GBzEAYOifKiI=;
        b=zd+wYRt/6DnM1N1agzEjh/6bamZjLLjM4K+xNCii4qWZnnfsQI00JlEWbpjc9WRDqa
         Y8jdko8c46Jpq8vcGpw5tqfnzTChnyhR/TbcDSVwltddWTzT69W3TpRdwQFb2eSeZDSd
         cbXJXG8lDx3DdgTfEumRvfPeu7wMhr+bnTxsQgzhrJlaCP51qWKzoAaeP6vKWRouwvoD
         qASGKRLa3SjPfiVgVdW+GrAO/JgKe5AzFeyYO+8WoQvxrhVjIYra34T5y66gBYtmvRaw
         lh8A1P7NRog3XpQB5nv0i6ifoXp6jOt94L+QwNwVsnH4jEL9mn8x7FInYJuMDurDa9vq
         xOLA==
X-Forwarded-Encrypted: i=1; AL+hErHsTQqOiXHft/KdlDd9oGR3n1tjbUTbLJATvfOrycefvlh90pNhjt4FftVU7VJQqh51Kx9Oa0KliI5E5A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/vp33U84Db++eoc4u7AEpMyFyDQ4noXjI39qrxrI1ZDS7JppMh
	5d+zCtLiL3gxYpy8JDpZeWVjX/mIxD1zej1iH+mfunmukl/jr+PKeyLg72Ih4cDRFXMM+JSMkTI
	ItYTEbuFnfAZ0D4zfkJ2M59aHK+NxoKeyxKvFrAsTEw==
X-Gm-Gg: AZFdTZfklslivZd4Gju8/wVgpB5BCazPhmdsq2x/V9lA5kZSm4A7e28/4OFg6iC4o+U
	qiXCXkUVSjL23/sw8t1amdOtZVQc5DSgulQQKeJcLA2ylLHcBda2fXS2TUNle4poLiOiKaGhEKj
	NBusCFha4w0rnrHUzhcPb5Ck+I11FJF+JqTNoUU3+ET7h/jlSYVGGYKRenRSOZtX6d/n1ou1b/s
	mJs4JIQGx5ZwSi7k+OS7c8u7OS+HmrcM9yJ/oQJGk2RNjWbJPZPBDzi9A83ZlBpQfuw+P19kz+p
	vgksdqwwy3hV/LiORE191FjGSE6CNkMU6ozfRPO47EYIMFVzg7HUKKLzt/flxu1l4bONPP7S+Iu
	83YYnuyMYoYc+/OFbdGYmE/KVgKmgUQtrJ3GJjYAtr9Xg
X-Received: by 2002:a05:690e:1488:b0:67d:a7cb:7a1d with SMTP id
 956f58d0204a3-67df444c6camr21155264d50.64.1796254415457; Wed, 02 Dec 2026
 15:33:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130220217.2422005-1-tchiu@tenstorrent.com> <179619832363.960622.12524807359857218816.b4-review@b4>
In-Reply-To: <179619832363.960622.12524807359857218816.b4-review@b4>
From: Andy Chiu <tchiu@tenstorrent.com>
Date: Wed, 2 Dec 2026 17:33:23 -0600
X-Gm-Features: Aa3M54r_bxZDdP_Jo1zdLcQr13Z_BtteS2rxvFYntph_mbNKD9S1AH3w-Kdrs-M
Message-ID: <CAP14cn+WZPGreDuUZukJFwq1ZkgWU=44padK8+_TgLoQk8s10Q@mail.gmail.com>
Subject: Re: [EXT] Re: [PATCH v1] riscv: fix missed update on an interrupted
 RMW of regs->status
To: Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Oleg Nesterov <oleg@redhat.com>, 
	Andy Chiu <andybnac@gmail.com>, Eric Biggers <ebiggers@google.com>, 
	linux-riscv@lists.infradead.org, Guobin Zhang <guobin.zhang@intel.com>, 
	dfustini@oss.tenstorrent.com, greentime.hu@sifive.com, 
	Anup Patel <anup@brainfault.org>, Kaiwen Xue <kaiwenx@rivosinc.com>, 
	Deepak Gupta <debug@rivosinc.com>, Sergey Matyukevich <geomatsi@gmail.com>, 
	Drew Fustini <fustini@kernel.org>, Yicong Yang <yang.yicong@picoheart.com>, 
	Ivy Lopez <skunkolee@gmail.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	Troy Mitchell <troy.mitchell@linux.dev>, Jisheng Zhang <jszhang@kernel.org>, 
	Conor Dooley <conor.dooley@microchip.com>, Zong Li <zong.li@sifive.com>, 
	Nam Cao <namcao@linutronix.de>, Samuel Holland <samuel.holland@sifive.com>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, Yunhui Cui <cuiyunhui@bytedance.com>, 
	Yong-Xuan Wang <yongxuan.wang@sifive.com>, Andrew Jones <andrew.jones@linux.dev>, 
	Zishun Yi <vulab@iscas.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_153337_209846_46653F3C 
X-CRM114-Status: GOOD (  38.96  )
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

SGkgQ2hhcmxpZSwKCk9uIFdlZCwgRGVjIDIsIDIwMjYgYXQgMTo1OOKAr0FNIENoYXJsaWUgSmVu
a2lucwo8dGhlY2hhcmxlc2plbmtpbnNAZ21haWwuY29tPiB3cm90ZToKPgo+ID4gQmVmb3JlIHRo
aXMgcGF0Y2gsIHByZWVtcHRfZGlzYWJsZSBpcyBub3QgZW5vdWdoIHRvIHByb3RlY3QgdGhlIFNS
X0ZTCj4gPiB1cGRhdGUgaW4gc2lnbmFsIGhhbmRsaW5nLiBBcyBrZXJuZWwtbW9kZSB2ZWN0b3Is
IHdoaWNoIGFsc28gdXBkYXRlCj4gPiByZWdzLT5zdGF0dXMsIGlzIGFsbG93ZWQgaW4gc29mdGly
cSBjb250ZXh0IGFuZCBpdCBjYW4gY29tZSByaWdodCBhZnRlcgo+ID4gc2VydmluZyBhbiBpbnRl
cnJ1cHQuCj4gPgo+ID4gTW92ZSBTUl9GUyBhbmQgU1JfVlMgaW50byBpdHMgb3duIHNlcGFyYXRl
IGZpZWxkIGluIHB0X3JlZ3Mgc28gdGhhdAo+ID4gUk1XIG9mIFNSX0ZTIGRvZXMgbm90IG5lZWQg
dG8gY2FycnkgdGhlIHNhbWUgc3luY2hyb25pemF0aW9uIHByaW1pdGl2ZQo+ID4gYXMgbm9uLWF0
b21pYyB1cGRhdGUgb2YgU1JfVlMuIEFsc28sIGV4cG9ydCB2ZW5kb3IncyBhbHRlcm5hdGl2ZSBt
YWNyb3MKPiA+IHNvIHRoYXQgdGhleSBjYW4gYmUgcmV1c2VkIGluIGFzc2VtYmx5IGNvZGUuCj4g
Pgo+ID4gQ0M6IEd1b2JpbiBaaGFuZyA8Z3VvYmluLnpoYW5nQGludGVsLmNvbT4KPiA+IEZpeGVz
OiA5NTY4OTViOWQ4ZjcgKCJyaXNjdjogdmVjdG9yOiBtYWtlIFZlY3RvciBhbHdheXMgYXZhaWxh
YmxlIGZvciBzb2Z0aXJxIGNvbnRleHQiKQo+ID4gU2lnbmVkLW9mZi1ieTogQW5keSBDaGl1IDx0
Y2hpdUB0ZW5zdG9ycmVudC5jb20+Cj4gPgo+ID4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvaW5j
bHVkZS9hc20vY3NyLmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Nzci5oCj4gPiBpbmRleCA2
MjFmODRkMTg5OGYuLjcxYzdmZDlkOGYyNiAxMDA2NDQKPiA+IC0tLSBhL2FyY2gvcmlzY3YvaW5j
bHVkZS9hc20vY3NyLmgKPiA+ICsrKyBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vY3NyLmgKPiA+
IEBAIC0yNyw2ICsyNywxNCBAQAo+ID4gICNkZWZpbmUgU1JfRUxQICAgICAgICAgICAgICAgU1Jf
U1BFTFAKPiA+ICAjZW5kaWYKPiA+Cj4gPiArI2RlZmluZSBTUl9PRkYgICAgICAgICAgICAgICBf
QUMoMHgwMDAwMDAwMCwgVUwpCj4gPiArI2RlZmluZSBTUl9JTklUSUFMICAgX0FDKDB4MDAwMDAw
MDEsIFVMKQo+ID4gKyNkZWZpbmUgU1JfQ0xFQU4gICAgIF9BQygweDAwMDAwMDAyLCBVTCkKPiA+
ICsjZGVmaW5lIFNSX0RJUlRZICAgICBfQUMoMHgwMDAwMDAwMywgVUwpCj4gPiArI2RlZmluZSBT
Ul9WU19USEVBRF9TSElGVCAgICAgICAgICAgIDIzCj4gPiArI2RlZmluZSBTUl9WU19TSElGVCAg
ICAgICAgICAgICAgICAgIDkKPiA+ICsjZGVmaW5lIFNSX0ZTX1NISUZUICAgICAgICAgICAgICAg
ICAgMTMKPiA+ICsKPiA+ICAjZGVmaW5lIFNSX0ZTICAgICAgICAgICAgICAgIF9BQygweDAwMDA2
MDAwLCBVTCkgLyogRmxvYXRpbmctcG9pbnQgU3RhdHVzICovCj4gPiAgI2RlZmluZSBTUl9GU19P
RkYgICAgX0FDKDB4MDAwMDAwMDAsIFVMKQo+ID4gICNkZWZpbmUgU1JfRlNfSU5JVElBTCAgICAg
ICAgX0FDKDB4MDAwMDIwMDAsIFVMKQo+ID4gQEAgLTUyLDYgKzYwLDcgQEAKPiA+ICAjZGVmaW5l
IFNSX1hTX0RJUlRZICBfQUMoMHgwMDAxODAwMCwgVUwpCj4gPgo+ID4gICNkZWZpbmUgU1JfRlNf
VlMgICAgIChTUl9GUyB8IFNSX1ZTKSAvKiBWZWN0b3IgYW5kIEZsb2F0aW5nLVBvaW50IFVuaXQg
Ki8KPiA+ICsjZGVmaW5lIFNSX0ZTX1ZTX1RIRUFEICAgICAgIChTUl9GUyB8IFNSX1ZTX1RIRUFE
KQo+ID4KPiA+ICAjaWZuZGVmIENPTkZJR182NEJJVAo+ID4gICNkZWZpbmUgU1JfU0QgICAgICAg
ICAgICAgICAgX0FDKDB4ODAwMDAwMDAsIFVMKSAvKiBGUy9WUy9YUyBkaXJ0eSAqLwo+ID4gZGlm
ZiAtLWdpdCBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vcHRyYWNlLmggYi9hcmNoL3Jpc2N2L2lu
Y2x1ZGUvYXNtL3B0cmFjZS5oCj4gPiBpbmRleCBhZGRjODE4ODE1MmYuLmE1NjQ5ODA1NTIxOCAx
MDA2NDQKPiA+IC0tLSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vcHRyYWNlLmgKPiA+ICsrKyBi
L2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vcHRyYWNlLmgKPiA+IEBAIC00OSw2ICs0OSw4IEBAIHN0
cnVjdCBwdF9yZWdzIHsKPiA+ICAgICAgIHVuc2lnbmVkIGxvbmcgdDY7Cj4gPiAgICAgICAvKiBT
dXBlcnZpc29yL01hY2hpbmUgQ1NScyAqLwo+ID4gICAgICAgdW5zaWduZWQgbG9uZyBzdGF0dXM7
Cj4gPiArICAgICB1OCBzcl92czsKPiA+ICsgICAgIHU4IHNyX2ZzOwo+ID4gICAgICAgdW5zaWdu
ZWQgbG9uZyBiYWRhZGRyOwo+ID4gICAgICAgdW5zaWduZWQgbG9uZyBjYXVzZTsKPiA+ICAgICAg
IC8qIGEwIHZhbHVlIGJlZm9yZSB0aGUgc3lzY2FsbCAqLwo+ID4gZGlmZiAtLWdpdCBhL2FyY2gv
cmlzY3YvaW5jbHVkZS9hc20vc3dpdGNoX3RvLmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3N3
aXRjaF90by5oCj4gPiBpbmRleCA5NzBmODk5MzVmMGUuLjYxNTg4ZjdiMDNjZiAxMDA2NDQKPiA+
IC0tLSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vc3dpdGNoX3RvLmgKPiA+ICsrKyBiL2FyY2gv
cmlzY3YvaW5jbHVkZS9hc20vc3dpdGNoX3RvLmgKPiA+IEBAIC0yMiwyMSArMjIsMTkgQEAgZXh0
ZXJuIHZvaWQgX19mc3RhdGVfcmVzdG9yZShzdHJ1Y3QgdGFza19zdHJ1Y3QgKnJlc3RvcmVfZnJv
bSk7Cj4gPgo+ID4gIHN0YXRpYyBpbmxpbmUgdm9pZCBfX2ZzdGF0ZV9jbGVhbihzdHJ1Y3QgcHRf
cmVncyAqcmVncykKPiA+ICB7Cj4gPiAtICAgICByZWdzLT5zdGF0dXMgPSAocmVncy0+c3RhdHVz
ICYgflNSX0ZTKSB8IFNSX0ZTX0NMRUFOOwo+ID4gKyAgICAgcmVncy0+c3JfZnMgPSBTUl9DTEVB
TjsKPiA+ICB9Cj4gPgo+ID4gIHN0YXRpYyBpbmxpbmUgdm9pZCBmc3RhdGVfb2ZmKHN0cnVjdCB0
YXNrX3N0cnVjdCAqdGFzaywKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3Qg
cHRfcmVncyAqcmVncykKPiA+ICB7Cj4gPiAtICAgICBwcmVlbXB0X2Rpc2FibGUoKTsKPiA+IC0g
ICAgIHJlZ3MtPnN0YXR1cyA9IChyZWdzLT5zdGF0dXMgJiB+U1JfRlMpIHwgU1JfRlNfT0ZGOwo+
ID4gLSAgICAgcHJlZW1wdF9lbmFibGUoKTsKPiA+ICsgICAgIHJlZ3MtPnNyX2ZzID0gU1JfRlNf
T0ZGOwo+IEkgdGhpbmsgdGhlc2Ugb3BlcmF0aW9ucyBtaWdodCBiZSBhYmxlIHRvIGJlIGRvbmUg
YXRvbWljYWxseSBhbmQgdGhlbiB3ZQo+IGRvbid0IG5lZWQgdG8gZGlzYWJsZSBwcmVlbXB0aW9u
IG9yIHNwbGl0IHRoZXNlIGF3YXkgZnJvbSBzc3RhdHVzIGZvcgo+IGNsZWFuL29mZi4KPgo+IF9f
ZnN0YXRlX2NsZWFuIGlzIG9ubHkgZXZlciBlbnRlcmVkIHdoZW4gaW5pdGlhbCwgY2xlYW4sIG9y
IGRpcnR5Lgo+Cj4gVGhlcmUgaXMgYSBzaW5nbGUgZW50cnkgcG9pbnQgd2hlbiByZWdzLT5zdGF0
dXM9aW5pdGlhbCBhbmQgdGhhdCBpcwo+IHN0YXJ0X3RocmVhZCgpLCB3aGljaCBpbW1lZGlhdGVs
eSBnb2VzIG9uIHRvIGNhbGwgZnN0YXRlX3Jlc3RvcmUoKSB3aGljaAo+IHNldHMgcmVncy0+c3Rh
dHVzIHRvIGNsZWFuLiBTbyBhcyBpdCBzdGFuZHMsIEkgZG9uJ3QgdGhpbmsgdGhlcmUgaXMgYW55
Cj4gZnVuY3Rpb25hbCBkaWZmZXJlbmNlIGJldHdlZW4gaW5pdGlhbCBhbmQgY2xlYW4uIFdlIGNv
dWxkIGp1c3QgaGF2ZSBhbGwKPiB0aHJlYWRzIHN0YXJ0IGF0IGNsZWFuIGFuZCBnZXQgcmlkIG9m
IHNldHRpbmcgaXQgdG8gaW5pdGlhbCBpbiB0aGUgZmlyc3QKPiBwbGFjZS4gVGhlIHNlbWFudGlj
cyBvZiBoYXZpbmcgYSB0aHJlYWQgc3RhcnQgb2ZmIGFzICJpbml0aWFsIiBvbmx5IHRvCj4gaW1t
ZWRpYXRlbHkgaGF2ZSByZWdpc3RlcnMgcmVzdG9yZWQgc2VlbXMgb2ZmIHRvIG1lIGFueXdheSwg
SSB3b3VsZAo+IGV4cGVjdCAiaW5pdGlhbCIgdG8gYmUgc29tZSBkZWZhdWx0IGZwIHZhbHVlcyBp
bnN0ZWFkIG9mIHBhcmVudCBmcAo+IHZhbHVlcyBhcyBpdCBpcyBiZWluZyB1c2VkIGhlcmUuCj4K
PiBXaGVuIF9fZnN0YXRlX2NsZWFuIGlzIGVudGVyZWQgd2l0aCByZWdzLT5zdGF0dXM9Y2xlYW4v
ZGlydHkgYSBzaW1wbGUKPiBhdG9taWMgYW5kIG9mIH4weDIwMDAgY2FuIGJlIHBlcmZvcm1lZCB0
byBhcnJpdmUgYXQgY2xlYW4gYWdhaW4uCj4KClRoYW5rcyBmb3IgdGhlIGZlZWRiYWNrISBUaGUg
aWRlYSB3b3JrcyBmb3IgU1JfRlMgYXMgaXQgc2hvdWxkIHJlYWxseQpiZSBzd2luZ2luZyBiZXR3
ZWVuICJkaXJ0eSIgYW5kICJjbGVhbiIuIFVzaW5nIGFtbyBvcGVyYXRpb25zIG9uIFNSX1ZTCmRv
ZXMgbm90IGhlbHAgYXMgYW4gb25naW5nIHNlcmllcyBpcyBtYWtpbmcgImluaXRpYWwiIGFzIGEg
dmFsaWQgc3RhdGUKWzFdLCBlLmcuIHRvIG9wdGltaXplIGNvbnRleHQgdHJhY2tpbmcgb24gdGhl
IHN5c2NhbGwgcGF0aC4gTW9zdCBTUl9WUwpiaXQgb3BzIGFyZSBwcm9wZXJseSBndWFyZGVkLCBv
bmUgdGhpbmcgdGhhdCBpcyBtaXNzaW5nIG9uIHRoZSBjdXJyZW50CmNvZGUgaXMgYXQgX19yZXN0
b3JlX3Zfc3RhdGUoKSBpbiBzaWdyZXR1cm4uIFRoZXJlZm9yZSwgdG8gZnVsbHkgYWRvcHQKdGhp
cyBhcHByb2FjaCwgd2UgY2FuIGRvIHNvbWV0aGluZyBsaWtlOgotIFVzZSBBTU8gZm9yIFNSX0ZT
IGNsZWFuaW5nCi0gVXNlIHRoZSBsZWdhY3kgd2F5IHRvIG9wZXJhdGUgb24gU1JfVlMKLSBHdWFy
ZCB0aGUgdnN0YXRlIGNsZWFyaW5nIG9wIGF0IHNpZ3JldHVybiB3aXRoCmdldC9wdXRfY3B1X3Zl
Y3Rvcl9jb250ZXh0KCksIGFuZCBmaW5kIGFueSBsZWZ0b3ZlciBjb2RlIHRoYXQgZG9lcyBub3QK
cHJvcGVybHkgZ3VhcmQgaXQKCkFNTyBzdG9yZSBvbiBzb21lIHN5c3RlbXMgbWF5IG5vdCBiZSBh
cyBmYXN0IGFzIGEgcmVndWxhciBzdG9yZSwgdGhhdApjb3VsZCBiZSBzb21ldGhpbmcgd29ydGgg
YmVuY2htYXJraW5nCgpbMV06IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTExMTE4
NDM1OS4xMjM5ODIxLTEtdGNoaXVAdGVuc3RvcnJlbnQuY29tLwoKUGxlYXNlIGxldCBtZSBrbm93
IGlmIHlvdSBoYXZlIGFueSBwcmVmZXJlbmNlLCB0aGFua3MhCgpDaGVlcnMsCkFuZHkKCj4gX19m
c3RhdGVfb2ZmIHByZXZpb3VzbHkgaGFzIHRoZSBzb21ld2hhdCBzaWxseSBvcGVyYXRpb24gb2YK
PiAiKHJlZ3MtPnN0YXR1cyAmIH5TUl9GUykgfCBTUl9GU19PRkYiIHdoaWNoIGlzIHRoZSBzYW1l
IGFzICJyZWdzLT5zdGF0dXMKPiAmIH5TUl9GUyIgc2luY2UgU1JfRlNfT0ZGIGlzIDAuIEFuIGF0
b21pYyBhbmQgY2FuIHJlcHJlc2VudCB0aGlzIGFzCj4gd2VsbC4KPgo+IFRoZSBzYW1lIGlkZWEg
c2hvdWxkIGJlIHRydWUgZm9yIHZlY3Rvci4KPgo+IExldCBtZSBrbm93IGlmIEkgYW0gbWlzc2lu
ZyBzb21lIGNvbmRpdGlvbiBoZXJlIDopCj4KPiAtLQo+IC0gQ2hhcmxpZQo+CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5n
IGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
