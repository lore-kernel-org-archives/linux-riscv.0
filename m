Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ED2606A32F
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 09:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ha61yaGx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7i/JwAc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F0R2hwMnwap+bDmcKcigFQOOoBbqZiH+VGEr9+m380U=; b=Ha61yaGx1Qnidc0OuDAaEXxJe/
	ByFniM12+50MfmF0yPuSVJldJo/GMYZ7cuyKtds5HNE0Z4DjmE200/JozURYmPw4p1ho00z3fXBAl
	TUDvaxxyaOXzwlD4l+EUbFKwJVLtlkcyurqAvLt+BMzCcPjDuqov3bdSK9iZgbmNRIeWxse4CSX9H
	q+FC8o79NH3MwzMJQw+ooLFWjMFBm+Fj9yQ4T4UX50OxIoRGMQxLRrwgdP+iFVHZaCP8M48a1FC5Q
	vo/+vOYhQvk7ORKnXVGZqPdcQ/7iAJHqbNJ/fXzoQlVVD53buqXcycj4qWhlHeB7ahxzx4zlbFTMr
	TcGoozxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2o5-0000000Dwmn-4BCi;
	Thu, 03 Dec 2026 09:08:53 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2o0-0000000Dwla-1hu3
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 09:08:47 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8a05b210703so6680503b3a.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796288923; x=1796893723; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrrrrkITp3LgL3ZqVudFJjUvoZP5Uqaai97yfkpk3DY=;
        b=U7i/JwAc5Kun1BeR83n1Fzl0ZiWTuJFyPeCPP1moG7O45PwWjdSUl8GEAIym1b45gS
         GtFdNQx5WxTtTLsonoum5BhFzWShkj4uMZGTD1fYdUoYe08aTfvk7bvt8CVa/Qe4aWfH
         uVGsEVoyEmNo/+WTpoabpkq+74jRMZSdSrNTKTi7WYeTxEtpT3SDmsWTVutVADYHn/C8
         VOFyLFIloXUusgkxDd3X+OImaYfohXw/YkqutVKZMtS+Hn2gjYIuPCncDvdKTP5i9Lmt
         O4cuDOhqQLfnbqgpCl0aX09FduraOmSk1U2fZa75GOBZoYFDwPs0mEif1ytB5Z09eTa2
         zPQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288923; x=1796893723;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xrrrrkITp3LgL3ZqVudFJjUvoZP5Uqaai97yfkpk3DY=;
        b=WYIusZdpBN75m8K7xBIwhcTJW5YtJU5mdCNaYCaA/9gOvX34vNQubQA/eWjyOUKcpG
         I4LMADapLeqV5WcTch9YxZ4ddAzSD8eOApmLkA/Qjam81WcaRzU0gcdSCWlKMiyJNWXV
         V8H23csme3nxVVt/Qio8BKUkzEzI1qrioJ9/RsAm243R5+I5ATyt+fBzmGt6ILJA2GKP
         A8bcll9FC5DHU0itLwauMQdiga19lFpvD53f8sqT+uTx134ElMsOe1WjwF2r9n1J63k+
         OUjIroU0+xuhDRCrMkb/x+GKVOSEPG9nvw9N9HZI4ly9peQ5AwljfkJ06KCAOZMiVl28
         u3jw==
X-Forwarded-Encrypted: i=1; AL+hErF0d+kA5gvVjPJYFOk0dymWrM2IfbKKe7KN/2q6xsn9H6CWgZ4ayqJMKOL1rz+3r18rMkZb8N5dh8E1NQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/WdsB4/chOyXixq0vDpGkD5oUSjk8cD/R08HKGGU88lVGqQQ1b
	vDLx6z11TLCPP8o5C66evtsAERxfEtgKxDta60h9FVnIMogCm8gVIbMD
X-Gm-Gg: AZFdTZdaYhN9vr1yZAF+ArK9edW2neiKOsZdfbxIak4tg2PJFEQQ/Pz7MlgmOl4V7+R
	hRnT/iPk2jQow46PKAFgbMDwdp7WvOSCh9dMisFEj7NySyRwIEeA53y2Fph2qPIXLySG8qlSFEk
	8+PcYG/57BnGuvmNFRN8+49Z0vP1fDrwUhb2LUSY4Nsdzl5A4nzKFRFWIIomX3udjnBiUT1gv53
	oG/rUPDp+KwXCpxmdT2QO9TaLEKmckzaPVnV0C8OyahoMxbUBIn7iPYVtkTnjIfoW27GLn1gqpL
	hwo/3zxZdF1yLZi46ztppDD6Sh708sdc5AnMHXUX7aSMLBYaVodZRjTE3aqZF9jAJ4y61Wl9m5+
	VjztcLHepUOhCy1kbvbBMWVwRwiqVzAZKfwpW6x3tV+yFVY4m/o+sHEXzIXfiQY7a6UC3s0HrQd
	kEeERuWmWE2F+v/J5MHugqpZLiYczdyjBWmnqAJ9ZnX9dDKlDExem9kCChgh8EgMzCpav9tKQVB
	Le9+NG9641gy5twLt6mP4UBbkLr7u6D8ELK5GuoMPGBIplBhcbi+fT5dO8jKtBA/XtQjEamxBAL
	nhK/Vr7krPEnTrYODs+vpSFZrtv8vO7SUX+9wXjX5/k0CSRd6I/9UwX0WQMEupo=
X-Received: by 2002:a05:6300:8095:b0:3e2:83d5:191b with SMTP id adf61e73a8af0-4014c25610dmr40548462637.63.1796288922908;
        Thu, 03 Dec 2026 01:08:42 -0800 (PST)
Received: from blinky ([67.174.242.98])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cded0e3cf3bsm12007337a12.7.2026.12.03.01.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:08:42 -0800 (PST)
Date: Thu, 3 Dec 2026 01:08:38 -0800
From: Charlie Jenkins <thecharlesjenkins@gmail.com>
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Oleg Nesterov <oleg@redhat.com>, Andy Chiu <andybnac@gmail.com>,
	Eric Biggers <ebiggers@google.com>, linux-riscv@lists.infradead.org,
	Guobin Zhang <guobin.zhang@intel.com>, dfustini@oss.tenstorrent.com,
	greentime.hu@sifive.com, Anup Patel <anup@brainfault.org>,
	Kaiwen Xue <kaiwenx@rivosinc.com>,
	Deepak Gupta <debug@rivosinc.com>,
	Sergey Matyukevich <geomatsi@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Yicong Yang <yang.yicong@picoheart.com>,
	Ivy Lopez <skunkolee@gmail.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Troy Mitchell <troy.mitchell@linux.dev>,
	Jisheng Zhang <jszhang@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Zong Li <zong.li@sifive.com>, Nam Cao <namcao@linutronix.de>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Yunhui Cui <cuiyunhui@bytedance.com>,
	Yong-Xuan Wang <yongxuan.wang@sifive.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	Zishun Yi <vulab@iscas.ac.cn>
Subject: Re: [EXT] Re: [PATCH v1] riscv: fix missed update on an interrupted
 RMW of regs->status
Message-ID: <axExllv43XmKIvQB@blinky>
References: <20261130220217.2422005-1-tchiu@tenstorrent.com>
 <179619832363.960622.12524807359857218816.b4-review@b4>
 <CAP14cn+WZPGreDuUZukJFwq1ZkgWU=44padK8+_TgLoQk8s10Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAP14cn+WZPGreDuUZukJFwq1ZkgWU=44padK8+_TgLoQk8s10Q@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_010844_487288_620DBC4D 
X-CRM114-Status: GOOD (  62.17  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDU6MzM6MjNQTSAtMDYwMCwgQW5keSBDaGl1IHdyb3Rl
Ogo+IEhpIENoYXJsaWUsCj4gCj4gT24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxOjU44oCvQU0gQ2hh
cmxpZSBKZW5raW5zCj4gPHRoZWNoYXJsZXNqZW5raW5zQGdtYWlsLmNvbT4gd3JvdGU6Cj4gPgo+
ID4gPiBCZWZvcmUgdGhpcyBwYXRjaCwgcHJlZW1wdF9kaXNhYmxlIGlzIG5vdCBlbm91Z2ggdG8g
cHJvdGVjdCB0aGUgU1JfRlMKPiA+ID4gdXBkYXRlIGluIHNpZ25hbCBoYW5kbGluZy4gQXMga2Vy
bmVsLW1vZGUgdmVjdG9yLCB3aGljaCBhbHNvIHVwZGF0ZQo+ID4gPiByZWdzLT5zdGF0dXMsIGlz
IGFsbG93ZWQgaW4gc29mdGlycSBjb250ZXh0IGFuZCBpdCBjYW4gY29tZSByaWdodCBhZnRlcgo+
ID4gPiBzZXJ2aW5nIGFuIGludGVycnVwdC4KPiA+ID4KPiA+ID4gTW92ZSBTUl9GUyBhbmQgU1Jf
VlMgaW50byBpdHMgb3duIHNlcGFyYXRlIGZpZWxkIGluIHB0X3JlZ3Mgc28gdGhhdAo+ID4gPiBS
TVcgb2YgU1JfRlMgZG9lcyBub3QgbmVlZCB0byBjYXJyeSB0aGUgc2FtZSBzeW5jaHJvbml6YXRp
b24gcHJpbWl0aXZlCj4gPiA+IGFzIG5vbi1hdG9taWMgdXBkYXRlIG9mIFNSX1ZTLiBBbHNvLCBl
eHBvcnQgdmVuZG9yJ3MgYWx0ZXJuYXRpdmUgbWFjcm9zCj4gPiA+IHNvIHRoYXQgdGhleSBjYW4g
YmUgcmV1c2VkIGluIGFzc2VtYmx5IGNvZGUuCj4gPiA+Cj4gPiA+IENDOiBHdW9iaW4gWmhhbmcg
PGd1b2Jpbi56aGFuZ0BpbnRlbC5jb20+Cj4gPiA+IEZpeGVzOiA5NTY4OTViOWQ4ZjcgKCJyaXNj
djogdmVjdG9yOiBtYWtlIFZlY3RvciBhbHdheXMgYXZhaWxhYmxlIGZvciBzb2Z0aXJxIGNvbnRl
eHQiKQo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBBbmR5IENoaXUgPHRjaGl1QHRlbnN0b3JyZW50LmNv
bT4KPiA+ID4KPiA+ID4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vY3NyLmgg
Yi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Nzci5oCj4gPiA+IGluZGV4IDYyMWY4NGQxODk4Zi4u
NzFjN2ZkOWQ4ZjI2IDEwMDY0NAo+ID4gPiAtLS0gYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Nz
ci5oCj4gPiA+ICsrKyBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vY3NyLmgKPiA+ID4gQEAgLTI3
LDYgKzI3LDE0IEBACj4gPiA+ICAjZGVmaW5lIFNSX0VMUCAgICAgICAgICAgICAgIFNSX1NQRUxQ
Cj4gPiA+ICAjZW5kaWYKPiA+ID4KPiA+ID4gKyNkZWZpbmUgU1JfT0ZGICAgICAgICAgICAgICAg
X0FDKDB4MDAwMDAwMDAsIFVMKQo+ID4gPiArI2RlZmluZSBTUl9JTklUSUFMICAgX0FDKDB4MDAw
MDAwMDEsIFVMKQo+ID4gPiArI2RlZmluZSBTUl9DTEVBTiAgICAgX0FDKDB4MDAwMDAwMDIsIFVM
KQo+ID4gPiArI2RlZmluZSBTUl9ESVJUWSAgICAgX0FDKDB4MDAwMDAwMDMsIFVMKQo+ID4gPiAr
I2RlZmluZSBTUl9WU19USEVBRF9TSElGVCAgICAgICAgICAgIDIzCj4gPiA+ICsjZGVmaW5lIFNS
X1ZTX1NISUZUICAgICAgICAgICAgICAgICAgOQo+ID4gPiArI2RlZmluZSBTUl9GU19TSElGVCAg
ICAgICAgICAgICAgICAgIDEzCj4gPiA+ICsKPiA+ID4gICNkZWZpbmUgU1JfRlMgICAgICAgICAg
ICAgICAgX0FDKDB4MDAwMDYwMDAsIFVMKSAvKiBGbG9hdGluZy1wb2ludCBTdGF0dXMgKi8KPiA+
ID4gICNkZWZpbmUgU1JfRlNfT0ZGICAgIF9BQygweDAwMDAwMDAwLCBVTCkKPiA+ID4gICNkZWZp
bmUgU1JfRlNfSU5JVElBTCAgICAgICAgX0FDKDB4MDAwMDIwMDAsIFVMKQo+ID4gPiBAQCAtNTIs
NiArNjAsNyBAQAo+ID4gPiAgI2RlZmluZSBTUl9YU19ESVJUWSAgX0FDKDB4MDAwMTgwMDAsIFVM
KQo+ID4gPgo+ID4gPiAgI2RlZmluZSBTUl9GU19WUyAgICAgKFNSX0ZTIHwgU1JfVlMpIC8qIFZl
Y3RvciBhbmQgRmxvYXRpbmctUG9pbnQgVW5pdCAqLwo+ID4gPiArI2RlZmluZSBTUl9GU19WU19U
SEVBRCAgICAgICAoU1JfRlMgfCBTUl9WU19USEVBRCkKPiA+ID4KPiA+ID4gICNpZm5kZWYgQ09O
RklHXzY0QklUCj4gPiA+ICAjZGVmaW5lIFNSX1NEICAgICAgICAgICAgICAgIF9BQygweDgwMDAw
MDAwLCBVTCkgLyogRlMvVlMvWFMgZGlydHkgKi8KPiA+ID4gZGlmZiAtLWdpdCBhL2FyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vcHRyYWNlLmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3B0cmFjZS5o
Cj4gPiA+IGluZGV4IGFkZGM4MTg4MTUyZi4uYTU2NDk4MDU1MjE4IDEwMDY0NAo+ID4gPiAtLS0g
YS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3B0cmFjZS5oCj4gPiA+ICsrKyBiL2FyY2gvcmlzY3Yv
aW5jbHVkZS9hc20vcHRyYWNlLmgKPiA+ID4gQEAgLTQ5LDYgKzQ5LDggQEAgc3RydWN0IHB0X3Jl
Z3Mgewo+ID4gPiAgICAgICB1bnNpZ25lZCBsb25nIHQ2Owo+ID4gPiAgICAgICAvKiBTdXBlcnZp
c29yL01hY2hpbmUgQ1NScyAqLwo+ID4gPiAgICAgICB1bnNpZ25lZCBsb25nIHN0YXR1czsKPiA+
ID4gKyAgICAgdTggc3JfdnM7Cj4gPiA+ICsgICAgIHU4IHNyX2ZzOwo+ID4gPiAgICAgICB1bnNp
Z25lZCBsb25nIGJhZGFkZHI7Cj4gPiA+ICAgICAgIHVuc2lnbmVkIGxvbmcgY2F1c2U7Cj4gPiA+
ICAgICAgIC8qIGEwIHZhbHVlIGJlZm9yZSB0aGUgc3lzY2FsbCAqLwo+ID4gPiBkaWZmIC0tZ2l0
IGEvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9zd2l0Y2hfdG8uaCBiL2FyY2gvcmlzY3YvaW5jbHVk
ZS9hc20vc3dpdGNoX3RvLmgKPiA+ID4gaW5kZXggOTcwZjg5OTM1ZjBlLi42MTU4OGY3YjAzY2Yg
MTAwNjQ0Cj4gPiA+IC0tLSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vc3dpdGNoX3RvLmgKPiA+
ID4gKysrIGIvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9zd2l0Y2hfdG8uaAo+ID4gPiBAQCAtMjIs
MjEgKzIyLDE5IEBAIGV4dGVybiB2b2lkIF9fZnN0YXRlX3Jlc3RvcmUoc3RydWN0IHRhc2tfc3Ry
dWN0ICpyZXN0b3JlX2Zyb20pOwo+ID4gPgo+ID4gPiAgc3RhdGljIGlubGluZSB2b2lkIF9fZnN0
YXRlX2NsZWFuKHN0cnVjdCBwdF9yZWdzICpyZWdzKQo+ID4gPiAgewo+ID4gPiAtICAgICByZWdz
LT5zdGF0dXMgPSAocmVncy0+c3RhdHVzICYgflNSX0ZTKSB8IFNSX0ZTX0NMRUFOOwo+ID4gPiAr
ICAgICByZWdzLT5zcl9mcyA9IFNSX0NMRUFOOwo+ID4gPiAgfQo+ID4gPgo+ID4gPiAgc3RhdGlj
IGlubGluZSB2b2lkIGZzdGF0ZV9vZmYoc3RydWN0IHRhc2tfc3RydWN0ICp0YXNrLAo+ID4gPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IHB0X3JlZ3MgKnJlZ3MpCj4gPiA+ICB7
Cj4gPiA+IC0gICAgIHByZWVtcHRfZGlzYWJsZSgpOwo+ID4gPiAtICAgICByZWdzLT5zdGF0dXMg
PSAocmVncy0+c3RhdHVzICYgflNSX0ZTKSB8IFNSX0ZTX09GRjsKPiA+ID4gLSAgICAgcHJlZW1w
dF9lbmFibGUoKTsKPiA+ID4gKyAgICAgcmVncy0+c3JfZnMgPSBTUl9GU19PRkY7Cj4gPiBJIHRo
aW5rIHRoZXNlIG9wZXJhdGlvbnMgbWlnaHQgYmUgYWJsZSB0byBiZSBkb25lIGF0b21pY2FsbHkg
YW5kIHRoZW4gd2UKPiA+IGRvbid0IG5lZWQgdG8gZGlzYWJsZSBwcmVlbXB0aW9uIG9yIHNwbGl0
IHRoZXNlIGF3YXkgZnJvbSBzc3RhdHVzIGZvcgo+ID4gY2xlYW4vb2ZmLgo+ID4KPiA+IF9fZnN0
YXRlX2NsZWFuIGlzIG9ubHkgZXZlciBlbnRlcmVkIHdoZW4gaW5pdGlhbCwgY2xlYW4sIG9yIGRp
cnR5Lgo+ID4KPiA+IFRoZXJlIGlzIGEgc2luZ2xlIGVudHJ5IHBvaW50IHdoZW4gcmVncy0+c3Rh
dHVzPWluaXRpYWwgYW5kIHRoYXQgaXMKPiA+IHN0YXJ0X3RocmVhZCgpLCB3aGljaCBpbW1lZGlh
dGVseSBnb2VzIG9uIHRvIGNhbGwgZnN0YXRlX3Jlc3RvcmUoKSB3aGljaAo+ID4gc2V0cyByZWdz
LT5zdGF0dXMgdG8gY2xlYW4uIFNvIGFzIGl0IHN0YW5kcywgSSBkb24ndCB0aGluayB0aGVyZSBp
cyBhbnkKPiA+IGZ1bmN0aW9uYWwgZGlmZmVyZW5jZSBiZXR3ZWVuIGluaXRpYWwgYW5kIGNsZWFu
LiBXZSBjb3VsZCBqdXN0IGhhdmUgYWxsCj4gPiB0aHJlYWRzIHN0YXJ0IGF0IGNsZWFuIGFuZCBn
ZXQgcmlkIG9mIHNldHRpbmcgaXQgdG8gaW5pdGlhbCBpbiB0aGUgZmlyc3QKPiA+IHBsYWNlLiBU
aGUgc2VtYW50aWNzIG9mIGhhdmluZyBhIHRocmVhZCBzdGFydCBvZmYgYXMgImluaXRpYWwiIG9u
bHkgdG8KPiA+IGltbWVkaWF0ZWx5IGhhdmUgcmVnaXN0ZXJzIHJlc3RvcmVkIHNlZW1zIG9mZiB0
byBtZSBhbnl3YXksIEkgd291bGQKPiA+IGV4cGVjdCAiaW5pdGlhbCIgdG8gYmUgc29tZSBkZWZh
dWx0IGZwIHZhbHVlcyBpbnN0ZWFkIG9mIHBhcmVudCBmcAo+ID4gdmFsdWVzIGFzIGl0IGlzIGJl
aW5nIHVzZWQgaGVyZS4KPiA+Cj4gPiBXaGVuIF9fZnN0YXRlX2NsZWFuIGlzIGVudGVyZWQgd2l0
aCByZWdzLT5zdGF0dXM9Y2xlYW4vZGlydHkgYSBzaW1wbGUKPiA+IGF0b21pYyBhbmQgb2YgfjB4
MjAwMCBjYW4gYmUgcGVyZm9ybWVkIHRvIGFycml2ZSBhdCBjbGVhbiBhZ2Fpbi4KPiA+Cj4gCj4g
VGhhbmtzIGZvciB0aGUgZmVlZGJhY2shIFRoZSBpZGVhIHdvcmtzIGZvciBTUl9GUyBhcyBpdCBz
aG91bGQgcmVhbGx5Cj4gYmUgc3dpbmdpbmcgYmV0d2VlbiAiZGlydHkiIGFuZCAiY2xlYW4iLiBV
c2luZyBhbW8gb3BlcmF0aW9ucyBvbiBTUl9WUwo+IGRvZXMgbm90IGhlbHAgYXMgYW4gb25naW5n
IHNlcmllcyBpcyBtYWtpbmcgImluaXRpYWwiIGFzIGEgdmFsaWQgc3RhdGUKPiBbMV0sIGUuZy4g
dG8gb3B0aW1pemUgY29udGV4dCB0cmFja2luZyBvbiB0aGUgc3lzY2FsbCBwYXRoLgoKQXd3IG9r
YXkgSSBkaWRuJ3QgcmVhbGl6ZSB0aGF0IHBhdGNoIHdhcyBkb2luZyB0aGF0ISBJIGRpZCBqdXN0
IGxvb2sgYXQKdGhhdCBzZXJpZXMgYW5kIEkgdGhpbmsgaXQncyBwb3NzaWJsZSB0byBtYWtlIHRo
ZXNlIGlkZWFzIG5vdCBjb25mbGljdC4KWW91IGFyZSB1c2luZyBJTklUSUFMIHdpbGwgdGhlIGdv
YWwgb2YgYXZvaWRpbmcgdW5lY2Vzc2FyeSBzYXZlL3Jlc3RvcmVzCndoaWNoIHRpZXMgcGVyZmVj
dGx5IHNpbmNlIHRoZSBzYXZlL3Jlc3RvcmUgcGF0aHMgdGhhdCBhcmUgc2V0dGluZyB0aGUKVlMg
Yml0cyBjYW4gYmUgYnlwYXNzZWQgc28gd2UgYXZvaWQgdGhlIGlzc3VlIG9mIG5lZWRpbmcgdG8g
dHJhbnNpdGlvbgpmcm9tIElOSVRJQUwtPkNMRUFOLiBJIGd1ZXNzIG15IHBvaW50IGlzIHRoYXQg
SSBkb24ndCB0aGluayBpdCBtYWtlcwpzZW1hbnRpYyBzZW5zZSB0byBiZSBhYmxlIHRvIHRyYW5z
aXRpb24gZnJvbSBJTklUSUFMLT5DTEVBTi4gSU5JVElBTApzaG91bGQgc3RheSBJTklUSUFMIHVu
dGlsIHRoZXJlIGlzIHN0YXRlIHRoYXQgbmVlZHMgdG8gYmUgcmVzdG9yZWQgYW5kCnRoZW4gaXQg
Y2FuIHRyYW5zaXRpb24gdG8gRElSVFkgYmVmb3JlIHRyYW5zaXRpb25pbmcgdG8gQ0xFQU4uIEl0
IGxvb2tzCmxpa2UgaG93IHlvdSBhcmUgY3VycmVudGx5IHVzaW5nIGl0LCBJTklUSUFMIHdpbGwg
YmUgcGVyc2lzdGVkIGFjcm9zcwp0aGUgc3lzY2FsbCBwYXRoIGFuZCBub3QgdHJhbnNpdGlvbiBh
dCBhbGwgc2luY2UgaXQgd2lsbCBiZSBkaXNjYXJkZWQgYXQKdGhlIGVuZCBhbnl3YXlzIHdoaWNo
IG1ha2VzIHNlbnNlLgoKPiBNb3N0IFNSX1ZTCj4gYml0IG9wcyBhcmUgcHJvcGVybHkgZ3VhcmRl
ZCwgb25lIHRoaW5nIHRoYXQgaXMgbWlzc2luZyBvbiB0aGUgY3VycmVudAo+IGNvZGUgaXMgYXQg
X19yZXN0b3JlX3Zfc3RhdGUoKSBpbiBzaWdyZXR1cm4uIFRoZXJlZm9yZSwgdG8gZnVsbHkgYWRv
cHQKPiB0aGlzIGFwcHJvYWNoLCB3ZSBjYW4gZG8gc29tZXRoaW5nIGxpa2U6Cj4gLSBVc2UgQU1P
IGZvciBTUl9GUyBjbGVhbmluZwo+IC0gVXNlIHRoZSBsZWdhY3kgd2F5IHRvIG9wZXJhdGUgb24g
U1JfVlMKPiAtIEd1YXJkIHRoZSB2c3RhdGUgY2xlYXJpbmcgb3AgYXQgc2lncmV0dXJuIHdpdGgK
PiBnZXQvcHV0X2NwdV92ZWN0b3JfY29udGV4dCgpLCBhbmQgZmluZCBhbnkgbGVmdG92ZXIgY29k
ZSB0aGF0IGRvZXMgbm90Cj4gcHJvcGVybHkgZ3VhcmQgaXQKPiAKPiBBTU8gc3RvcmUgb24gc29t
ZSBzeXN0ZW1zIG1heSBub3QgYmUgYXMgZmFzdCBhcyBhIHJlZ3VsYXIgc3RvcmUsIHRoYXQKPiBj
b3VsZCBiZSBzb21ldGhpbmcgd29ydGggYmVuY2htYXJraW5nCgpUaGlua2luZyBhYm91dCB0aGlz
IG1vcmUsIHRoaXMgZG9lcyBub3QgbmVlZCB0byBiZSBhdG9taWMuIFRvIG1ha2UgdGhhdApjbGFp
bSBJIGZlZWwgdGhlIG5lZWQgdG8gZ2l2ZSBhIHBvdGVudGlhbGx5IG92ZXIgdGhvdWdodCBleHBs
YW5hdGlvbi4KVGhlIGNvbmRpdGlvbiB3ZSBjYXJlIGFib3V0IGlzIHRoYXQgd2UgYXJlIG5vdCBt
aXNzaW5nIGEgcmVzdG9yZS4gT3VyCmdvYWwgaXMgdG8gZ3VhcmFudGVlIHRoYXQgZXZlcnl0aW1l
IHRoZXJlIGlzIGEgc2F2ZSwgdGhhdCBhIHJlc3RvcmUKZm9sbG93cy4gSXQgd291bGQgYmUgZnVu
Y3Rpb25hbGx5IGFjY2VwdGFibGUgaWYgdGhlcmUgYXJlIG11bHRpcGxlCmR1cGxpY2F0ZWQgc2F2
ZXMuIEJ1dCB0aGlzIGlzIG5vdCBhIHJhY2UgdGhhdCB3ZSBhcmUgY29uY2VybmVkIGFib3V0CmJl
Y2F1c2UgdGhlIHR3byBjYXNlcyB0aGF0IHdlIHNlZSB3aGVuIHdlIGFyZSBjaGFuZ2luZyB0aGUg
RlMvVlMgYml0cwphcmUgMSkgc2F2ZS9yZXN0b3JlIGhhcHBlbnMgb24gdGhlIHNhbWUgY29yZSBz
byBvcmRlcmluZyB3aWxsIGJlIGNvcnJlY3QKMikgc2F2ZSBoYXBwZW5zIG9uIG9uZSBjb3JlLCBn
ZXRzIG1pZ3JhdGVkIHRvIGFub3RoZXIgY29yZSwgcmVzdG9yZQpoYXBwZW5zIGJ1dCBkdXJpbmcg
dGhlIG1pZ3JhdGlvbiBmbHVzaGluZyBpcyBkb25lIHNvIG5vIGNvbmNlcm4gdGhlcmUKZWl0aGVy
LiBUaGUgYWN0dWFsIHJhY2Ugd2UgYXJlIHNlZWluZyBpcyB0aGF0IGJldHdlZW4gcmVhZGluZyB0
aGUgc3RhdHVzCmJpdCBhbmQgZG9pbmcgdGhlIE9SIG9wZXJhdGlvbiBhbmQgdGhlbiB3cml0aW5n
IGJhY2ssIHRoYXQgdGhlCnVuZGVybHlpbmcgc3RhdHVzIHJlZ2lzdGVyIGNoYW5nZXMgYW5kIHdl
IG92ZXJ3cml0ZSBpbnRlcm1lZGlhdGUKY2hhbmdlcy4gV2UgY2FuIGF2b2lkIHRoaXMgdGVhcmlu
ZyBieSB1c2luZyBXUklURV9PTkNFL1JFQURfT05DRSBhbmQgd2UKZG8gbm90IG5lZWQgYXRvbWlj
cy4KCj4gCj4gWzFdOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjExMTExODQzNTku
MTIzOTgyMS0xLXRjaGl1QHRlbnN0b3JyZW50LmNvbS8KPiAKPiBQbGVhc2UgbGV0IG1lIGtub3cg
aWYgeW91IGhhdmUgYW55IHByZWZlcmVuY2UsIHRoYW5rcyEKCk15IGhlc2l0YW5jeSBhcm91bmQg
YWRkaW5nIHRvIHB0X3JlZ3MgaXMgdGhhdCBpdCBkb2VzIGVuZCB1cCBlYXRpbmcgdXAKc29tZSBr
ZXJuZWwgc3RhY2sgc3BhY2Ugd2hpY2ggaXMgcHJlY2lvdXMgYW5kIEkgYW0gbm90IGNvbmZpZGVu
dCBpdCBpcwpuZWNlc3NhcnksIGFuZCBJIHdvdWxkIGxpa2UgdG8gYWRkIHRvIHB0X3JlZ3Mgb25s
eSBpZiBpdCBpcyBuZWNlc3NhcnkuCgotIENoYXJsaWUKCj4gCj4gQ2hlZXJzLAo+IEFuZHkKPiAK
PiA+IF9fZnN0YXRlX29mZiBwcmV2aW91c2x5IGhhcyB0aGUgc29tZXdoYXQgc2lsbHkgb3BlcmF0
aW9uIG9mCj4gPiAiKHJlZ3MtPnN0YXR1cyAmIH5TUl9GUykgfCBTUl9GU19PRkYiIHdoaWNoIGlz
IHRoZSBzYW1lIGFzICJyZWdzLT5zdGF0dXMKPiA+ICYgflNSX0ZTIiBzaW5jZSBTUl9GU19PRkYg
aXMgMC4gQW4gYXRvbWljIGFuZCBjYW4gcmVwcmVzZW50IHRoaXMgYXMKPiA+IHdlbGwuCj4gPgo+
ID4gVGhlIHNhbWUgaWRlYSBzaG91bGQgYmUgdHJ1ZSBmb3IgdmVjdG9yLgo+ID4KPiA+IExldCBt
ZSBrbm93IGlmIEkgYW0gbWlzc2luZyBzb21lIGNvbmRpdGlvbiBoZXJlIDopCj4gPgo+ID4gLS0K
PiA+IC0gQ2hhcmxpZQo+ID4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
