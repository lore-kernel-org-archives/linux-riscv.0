Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA04B606A682
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 20:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IscnFi/p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=RW6SmoON
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R+iWQEl94HlePhEIRyvtQCtlNzqvJQoojWiSGgGMm6E=; b=IscnFi/pQPPEWn4UPL5CDMJ+2E
	/mHqZgIhXHKnZwPjS69tox4XRqPMqunG8TJDidc1FMYF3BDgqrf+m0LH3difQ3EBYEv+AwbfnJ+QJ
	7nf8ZS3umtiz4vPl3b1IoVdeHTCHhJCpSjQbQKyhA27QPGK2zGTKm3fGI+Rhkz6WX3QnUpmea9Sjp
	7GLtmPRd/uKL1uN+7hW1H9yqO+rZuoxYMwJC7qWWNOeahBTYb/8B+SiST1LdXNrd8D4PJm+qS1/5r
	EjQA5/wA3HDhuMrE+6j6iG4nJpmEZWPdEdSnHL5OUVWenTMzdUmQk3RY3LAodDQxcx2gPt6XcXg5s
	oMzbm0Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZse-00000001R85-0W1X;
	Fri, 04 Dec 2026 20:27:44 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZsH-00000001R5Z-1LeS
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 20:27:28 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b595601695so14507387b3.3
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 12:27:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796416039; cv=none;
        d=google.com; s=arc-20260327;
        b=NLq7nphUkMhPK+42zErYs3FIVIZXEs/jt/4ZI0Ew8RO2/ITRB9EkAHHhwSuEb/abi+
         zRnrqJMmvopvOX96Y+aJ1/fOzVE14s/BjT9MO4PI4/pSqgd8XGdk0qTWNe4twCreS2yU
         6IiIOqE0TyKkYWVNDXImnwyWmyAcY9lEIYl72OoUvBwNtVt1SVYLOeUDNL2fKOqaRnHL
         XWx5MLozg8CSpqkdIu/UB4lUGpsBrQlOYONHPzIUOJ68aLk6+dD1MIOr7bg+vegFKrzK
         NLYdR/iSCZwUyqB2CST3Z5t7SdVVS0xE+WtBxhQi/ZDjQwHvhV7u+BF5pXWPOFZKL6dV
         vITg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XDlNyhwFKys2QYcgpBZ3aQPb16+MEGRlAmUDNf8zHrU=;
        fh=R8gcqNfypAx9P0nlq8KvCzhOVTYfXkMHzr0YMDnwP9s=;
        b=DsGY7B8/DtF5fee3oMMJRxqm/Ke2qePmF3bjprWKbfS5zinK0J2D2cd2NQMgtPzEuj
         HEL9GwXiuKDkJ9lL3xVCn0x0S3HZJgxi17qFgag/fplzXn9Hdzem5RAlK6OyPwLq+s8U
         7go3WtuUm7cTD2tP6GDyxpF03jGR+QVrSJdGGfbkweMMSM18JURdVojnwV7/+zUMLq0h
         p6S+0BMjbM6XITxskPwq7trMZm4zpzv3QTNNeyMawShKzpclg3XxVk7lTyys7zgBp/X4
         dTqmloXnPkjnz+lxsZeUUyt270FhnhANMRSdmWGOP1TM7ZVdIvmm3yzp0RXCMJKouZem
         RzuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1796416039; x=1797020839; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XDlNyhwFKys2QYcgpBZ3aQPb16+MEGRlAmUDNf8zHrU=;
        b=RW6SmoON1n+U96TbPGYipiz7lLnxDWAw47kiJX34sv0cHEeyrgrG3IFXeLB7MzcH1+
         MCBSr+l7d/IVGpXmOi9xKPZhdfi+Ppg8sZbBga2ogAUBLC/6Pdz+KqZeVzXTcYeHUkt9
         MicYpoyOuptsjUaGQFkdbNIof9+W5gR8oedK/oI1B9kaBEzxo3H6iTsA+hX5EkoIwFY4
         o9UppsDyanhMmY0j6IEg4wSenpg9az/Fe7UThpjPBsvomaP0XX0LoGw+GU3oq+yHOFXj
         PNQd2ZtqXtYbczIf2Stu4JkB34muGen5x5/WlaQQAvHOF42i8EYBT3NXdfnZe19RoHCQ
         2ZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416039; x=1797020839;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XDlNyhwFKys2QYcgpBZ3aQPb16+MEGRlAmUDNf8zHrU=;
        b=FOTlWs+BPRe3Z34sYmVoj9rLyxXYYLlGuN+N9r8s0kSL/JIyq77NrtcfGpRKuhOPaM
         nLabm1y3XX8GT77cnGP9s5TMqUiVQdaQdCW9Yg/ZeMyH9fnhlas/1NAMysDfh+uOir3c
         6Y5vd3T+ioNYiuq3URpL5B7fb/LU6jPx5sfMXN3vWWw3V+tPScAdAx3Oxt0ozs/Ra7sg
         056vBFbCngJt/EwxkysguNYcqVstHh3Nf338SWRW2gkvOIvyk5y2Pzo9qhmEoK6BiQJQ
         j4rl2ubspjUMaIHvzTo2ai5bZK4qis6fz4fmRlFOItqGFIa2yEvH+Cch+xo80pZH0Vhp
         NFYw==
X-Forwarded-Encrypted: i=1; AL+hErGk0Cw+EFBHC4cYzXjuVgf9VMisbLOqOzGB1ChGl1BLg390ldQHtJJf+R3b95b8peMNecTwAjayNNTwMA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/Tf3/LpAsBvtdrTmAL4FWqvqH/jaHUockP3DdY+ZlacLPWUjD
	NW/gKD+QjxI+cGyRITz4PEqnllv6R1o4smQW7pcbNEAvCxq8J/9ksv5a+o+Aron4sV7hfrhkDLz
	nwpLUCF4Mb7YmMpD3vVnjrqwe+zJDiMLThMqezYFQyg==
X-Gm-Gg: AZFdTZfdHDqWxLZ8hFxQ+so047MhJSMCUMwpkOfwG0zhtJ2peRyhHO2yDmiehtQEgg4
	tgth1a7bMZnS0bNIzarsH9Fauy+xDRLUbllH10Pu6MBAKxfUOTMq+XYOh5cma5OIA4U/5GJsfL/
	EvHtqmCGkzAYe6Kg7oQr9WBv26XFb5CubUO69XaDzh6IscWGs4AVJm/XssCgBtw4S5GFxk5er9q
	4Q/nIzdKHZA4I4EGP6iOpLNTGlSG3Xd2ptV55zeYyIPixfzQFVVRevxmaaYGWm8pN5a9CDdPMIZ
	9iGC8+rvn48j2IcqUjYAYIdNZdlqSK0EPd7v8oxSRI2O+jp3gYb/ay+6Ij+oiW5EZMl4VTRaI+W
	suO1zzGGybwvCMseQprYxd/uR+P7kC/boASI=
X-Received: by 2002:a05:690c:6810:b0:8b3:504a:42e9 with SMTP id
 00721157ae682-8b66062af44mr13815647b3.10.1796416039197; Fri, 04 Dec 2026
 12:27:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130220217.2422005-1-tchiu@tenstorrent.com>
 <179619832363.960622.12524807359857218816.b4-review@b4> <CAP14cn+WZPGreDuUZukJFwq1ZkgWU=44padK8+_TgLoQk8s10Q@mail.gmail.com>
 <axExllv43XmKIvQB@blinky>
In-Reply-To: <axExllv43XmKIvQB@blinky>
From: Andy Chiu <tchiu@tenstorrent.com>
Date: Fri, 4 Dec 2026 14:27:08 -0600
X-Gm-Features: Aa3M54pV1f6-TKZyKaFoZGFehpjTmCqN5Z5FbcndgOqtwnJ48ZPubDZ_sjlhfis
Message-ID: <CAP14cnKcpv1XWJtuEba9Jct-neACgj18AB63r-N94FK2BpFk3w@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261204_122721_514754_0AFDAB6B 
X-CRM114-Status: GOOD (  71.48  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAzOjA44oCvQU0gQ2hhcmxpZSBKZW5raW5zCjx0aGVjaGFy
bGVzamVua2luc0BnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCBEZWMgMDIsIDIwMjYgYXQg
MDU6MzM6MjNQTSAtMDYwMCwgQW5keSBDaGl1IHdyb3RlOgo+ID4gSGkgQ2hhcmxpZSwKPiA+Cj4g
PiBPbiBXZWQsIERlYyAyLCAyMDI2IGF0IDE6NTjigK9BTSBDaGFybGllIEplbmtpbnMKPiA+IDx0
aGVjaGFybGVzamVua2luc0BnbWFpbC5jb20+IHdyb3RlOgo+ID4gPgo+ID4gPiA+IEJlZm9yZSB0
aGlzIHBhdGNoLCBwcmVlbXB0X2Rpc2FibGUgaXMgbm90IGVub3VnaCB0byBwcm90ZWN0IHRoZSBT
Ul9GUwo+ID4gPiA+IHVwZGF0ZSBpbiBzaWduYWwgaGFuZGxpbmcuIEFzIGtlcm5lbC1tb2RlIHZl
Y3Rvciwgd2hpY2ggYWxzbyB1cGRhdGUKPiA+ID4gPiByZWdzLT5zdGF0dXMsIGlzIGFsbG93ZWQg
aW4gc29mdGlycSBjb250ZXh0IGFuZCBpdCBjYW4gY29tZSByaWdodCBhZnRlcgo+ID4gPiA+IHNl
cnZpbmcgYW4gaW50ZXJydXB0Lgo+ID4gPiA+Cj4gPiA+ID4gTW92ZSBTUl9GUyBhbmQgU1JfVlMg
aW50byBpdHMgb3duIHNlcGFyYXRlIGZpZWxkIGluIHB0X3JlZ3Mgc28gdGhhdAo+ID4gPiA+IFJN
VyBvZiBTUl9GUyBkb2VzIG5vdCBuZWVkIHRvIGNhcnJ5IHRoZSBzYW1lIHN5bmNocm9uaXphdGlv
biBwcmltaXRpdmUKPiA+ID4gPiBhcyBub24tYXRvbWljIHVwZGF0ZSBvZiBTUl9WUy4gQWxzbywg
ZXhwb3J0IHZlbmRvcidzIGFsdGVybmF0aXZlIG1hY3Jvcwo+ID4gPiA+IHNvIHRoYXQgdGhleSBj
YW4gYmUgcmV1c2VkIGluIGFzc2VtYmx5IGNvZGUuCj4gPiA+ID4KPiA+ID4gPiBDQzogR3VvYmlu
IFpoYW5nIDxndW9iaW4uemhhbmdAaW50ZWwuY29tPgo+ID4gPiA+IEZpeGVzOiA5NTY4OTViOWQ4
ZjcgKCJyaXNjdjogdmVjdG9yOiBtYWtlIFZlY3RvciBhbHdheXMgYXZhaWxhYmxlIGZvciBzb2Z0
aXJxIGNvbnRleHQiKQo+ID4gPiA+IFNpZ25lZC1vZmYtYnk6IEFuZHkgQ2hpdSA8dGNoaXVAdGVu
c3RvcnJlbnQuY29tPgo+ID4gPiA+Cj4gPiA+ID4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvaW5j
bHVkZS9hc20vY3NyLmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Nzci5oCj4gPiA+ID4gaW5k
ZXggNjIxZjg0ZDE4OThmLi43MWM3ZmQ5ZDhmMjYgMTAwNjQ0Cj4gPiA+ID4gLS0tIGEvYXJjaC9y
aXNjdi9pbmNsdWRlL2FzbS9jc3IuaAo+ID4gPiA+ICsrKyBiL2FyY2gvcmlzY3YvaW5jbHVkZS9h
c20vY3NyLmgKPiA+ID4gPiBAQCAtMjcsNiArMjcsMTQgQEAKPiA+ID4gPiAgI2RlZmluZSBTUl9F
TFAgICAgICAgICAgICAgICBTUl9TUEVMUAo+ID4gPiA+ICAjZW5kaWYKPiA+ID4gPgo+ID4gPiA+
ICsjZGVmaW5lIFNSX09GRiAgICAgICAgICAgICAgIF9BQygweDAwMDAwMDAwLCBVTCkKPiA+ID4g
PiArI2RlZmluZSBTUl9JTklUSUFMICAgX0FDKDB4MDAwMDAwMDEsIFVMKQo+ID4gPiA+ICsjZGVm
aW5lIFNSX0NMRUFOICAgICBfQUMoMHgwMDAwMDAwMiwgVUwpCj4gPiA+ID4gKyNkZWZpbmUgU1Jf
RElSVFkgICAgIF9BQygweDAwMDAwMDAzLCBVTCkKPiA+ID4gPiArI2RlZmluZSBTUl9WU19USEVB
RF9TSElGVCAgICAgICAgICAgIDIzCj4gPiA+ID4gKyNkZWZpbmUgU1JfVlNfU0hJRlQgICAgICAg
ICAgICAgICAgICA5Cj4gPiA+ID4gKyNkZWZpbmUgU1JfRlNfU0hJRlQgICAgICAgICAgICAgICAg
ICAxMwo+ID4gPiA+ICsKPiA+ID4gPiAgI2RlZmluZSBTUl9GUyAgICAgICAgICAgICAgICBfQUMo
MHgwMDAwNjAwMCwgVUwpIC8qIEZsb2F0aW5nLXBvaW50IFN0YXR1cyAqLwo+ID4gPiA+ICAjZGVm
aW5lIFNSX0ZTX09GRiAgICBfQUMoMHgwMDAwMDAwMCwgVUwpCj4gPiA+ID4gICNkZWZpbmUgU1Jf
RlNfSU5JVElBTCAgICAgICAgX0FDKDB4MDAwMDIwMDAsIFVMKQo+ID4gPiA+IEBAIC01Miw2ICs2
MCw3IEBACj4gPiA+ID4gICNkZWZpbmUgU1JfWFNfRElSVFkgIF9BQygweDAwMDE4MDAwLCBVTCkK
PiA+ID4gPgo+ID4gPiA+ICAjZGVmaW5lIFNSX0ZTX1ZTICAgICAoU1JfRlMgfCBTUl9WUykgLyog
VmVjdG9yIGFuZCBGbG9hdGluZy1Qb2ludCBVbml0ICovCj4gPiA+ID4gKyNkZWZpbmUgU1JfRlNf
VlNfVEhFQUQgICAgICAgKFNSX0ZTIHwgU1JfVlNfVEhFQUQpCj4gPiA+ID4KPiA+ID4gPiAgI2lm
bmRlZiBDT05GSUdfNjRCSVQKPiA+ID4gPiAgI2RlZmluZSBTUl9TRCAgICAgICAgICAgICAgICBf
QUMoMHg4MDAwMDAwMCwgVUwpIC8qIEZTL1ZTL1hTIGRpcnR5ICovCj4gPiA+ID4gZGlmZiAtLWdp
dCBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vcHRyYWNlLmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUv
YXNtL3B0cmFjZS5oCj4gPiA+ID4gaW5kZXggYWRkYzgxODgxNTJmLi5hNTY0OTgwNTUyMTggMTAw
NjQ0Cj4gPiA+ID4gLS0tIGEvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9wdHJhY2UuaAo+ID4gPiA+
ICsrKyBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vcHRyYWNlLmgKPiA+ID4gPiBAQCAtNDksNiAr
NDksOCBAQCBzdHJ1Y3QgcHRfcmVncyB7Cj4gPiA+ID4gICAgICAgdW5zaWduZWQgbG9uZyB0NjsK
PiA+ID4gPiAgICAgICAvKiBTdXBlcnZpc29yL01hY2hpbmUgQ1NScyAqLwo+ID4gPiA+ICAgICAg
IHVuc2lnbmVkIGxvbmcgc3RhdHVzOwo+ID4gPiA+ICsgICAgIHU4IHNyX3ZzOwo+ID4gPiA+ICsg
ICAgIHU4IHNyX2ZzOwo+ID4gPiA+ICAgICAgIHVuc2lnbmVkIGxvbmcgYmFkYWRkcjsKPiA+ID4g
PiAgICAgICB1bnNpZ25lZCBsb25nIGNhdXNlOwo+ID4gPiA+ICAgICAgIC8qIGEwIHZhbHVlIGJl
Zm9yZSB0aGUgc3lzY2FsbCAqLwo+ID4gPiA+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2luY2x1
ZGUvYXNtL3N3aXRjaF90by5oIGIvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9zd2l0Y2hfdG8uaAo+
ID4gPiA+IGluZGV4IDk3MGY4OTkzNWYwZS4uNjE1ODhmN2IwM2NmIDEwMDY0NAo+ID4gPiA+IC0t
LSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vc3dpdGNoX3RvLmgKPiA+ID4gPiArKysgYi9hcmNo
L3Jpc2N2L2luY2x1ZGUvYXNtL3N3aXRjaF90by5oCj4gPiA+ID4gQEAgLTIyLDIxICsyMiwxOSBA
QCBleHRlcm4gdm9pZCBfX2ZzdGF0ZV9yZXN0b3JlKHN0cnVjdCB0YXNrX3N0cnVjdCAqcmVzdG9y
ZV9mcm9tKTsKPiA+ID4gPgo+ID4gPiA+ICBzdGF0aWMgaW5saW5lIHZvaWQgX19mc3RhdGVfY2xl
YW4oc3RydWN0IHB0X3JlZ3MgKnJlZ3MpCj4gPiA+ID4gIHsKPiA+ID4gPiAtICAgICByZWdzLT5z
dGF0dXMgPSAocmVncy0+c3RhdHVzICYgflNSX0ZTKSB8IFNSX0ZTX0NMRUFOOwo+ID4gPiA+ICsg
ICAgIHJlZ3MtPnNyX2ZzID0gU1JfQ0xFQU47Cj4gPiA+ID4gIH0KPiA+ID4gPgo+ID4gPiA+ICBz
dGF0aWMgaW5saW5lIHZvaWQgZnN0YXRlX29mZihzdHJ1Y3QgdGFza19zdHJ1Y3QgKnRhc2ssCj4g
PiA+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBwdF9yZWdzICpyZWdzKQo+
ID4gPiA+ICB7Cj4gPiA+ID4gLSAgICAgcHJlZW1wdF9kaXNhYmxlKCk7Cj4gPiA+ID4gLSAgICAg
cmVncy0+c3RhdHVzID0gKHJlZ3MtPnN0YXR1cyAmIH5TUl9GUykgfCBTUl9GU19PRkY7Cj4gPiA+
ID4gLSAgICAgcHJlZW1wdF9lbmFibGUoKTsKPiA+ID4gPiArICAgICByZWdzLT5zcl9mcyA9IFNS
X0ZTX09GRjsKPiA+ID4gSSB0aGluayB0aGVzZSBvcGVyYXRpb25zIG1pZ2h0IGJlIGFibGUgdG8g
YmUgZG9uZSBhdG9taWNhbGx5IGFuZCB0aGVuIHdlCj4gPiA+IGRvbid0IG5lZWQgdG8gZGlzYWJs
ZSBwcmVlbXB0aW9uIG9yIHNwbGl0IHRoZXNlIGF3YXkgZnJvbSBzc3RhdHVzIGZvcgo+ID4gPiBj
bGVhbi9vZmYuCj4gPiA+Cj4gPiA+IF9fZnN0YXRlX2NsZWFuIGlzIG9ubHkgZXZlciBlbnRlcmVk
IHdoZW4gaW5pdGlhbCwgY2xlYW4sIG9yIGRpcnR5Lgo+ID4gPgo+ID4gPiBUaGVyZSBpcyBhIHNp
bmdsZSBlbnRyeSBwb2ludCB3aGVuIHJlZ3MtPnN0YXR1cz1pbml0aWFsIGFuZCB0aGF0IGlzCj4g
PiA+IHN0YXJ0X3RocmVhZCgpLCB3aGljaCBpbW1lZGlhdGVseSBnb2VzIG9uIHRvIGNhbGwgZnN0
YXRlX3Jlc3RvcmUoKSB3aGljaAo+ID4gPiBzZXRzIHJlZ3MtPnN0YXR1cyB0byBjbGVhbi4gU28g
YXMgaXQgc3RhbmRzLCBJIGRvbid0IHRoaW5rIHRoZXJlIGlzIGFueQo+ID4gPiBmdW5jdGlvbmFs
IGRpZmZlcmVuY2UgYmV0d2VlbiBpbml0aWFsIGFuZCBjbGVhbi4gV2UgY291bGQganVzdCBoYXZl
IGFsbAo+ID4gPiB0aHJlYWRzIHN0YXJ0IGF0IGNsZWFuIGFuZCBnZXQgcmlkIG9mIHNldHRpbmcg
aXQgdG8gaW5pdGlhbCBpbiB0aGUgZmlyc3QKPiA+ID4gcGxhY2UuIFRoZSBzZW1hbnRpY3Mgb2Yg
aGF2aW5nIGEgdGhyZWFkIHN0YXJ0IG9mZiBhcyAiaW5pdGlhbCIgb25seSB0bwo+ID4gPiBpbW1l
ZGlhdGVseSBoYXZlIHJlZ2lzdGVycyByZXN0b3JlZCBzZWVtcyBvZmYgdG8gbWUgYW55d2F5LCBJ
IHdvdWxkCj4gPiA+IGV4cGVjdCAiaW5pdGlhbCIgdG8gYmUgc29tZSBkZWZhdWx0IGZwIHZhbHVl
cyBpbnN0ZWFkIG9mIHBhcmVudCBmcAo+ID4gPiB2YWx1ZXMgYXMgaXQgaXMgYmVpbmcgdXNlZCBo
ZXJlLgo+ID4gPgo+ID4gPiBXaGVuIF9fZnN0YXRlX2NsZWFuIGlzIGVudGVyZWQgd2l0aCByZWdz
LT5zdGF0dXM9Y2xlYW4vZGlydHkgYSBzaW1wbGUKPiA+ID4gYXRvbWljIGFuZCBvZiB+MHgyMDAw
IGNhbiBiZSBwZXJmb3JtZWQgdG8gYXJyaXZlIGF0IGNsZWFuIGFnYWluLgo+ID4gPgo+ID4KPiA+
IFRoYW5rcyBmb3IgdGhlIGZlZWRiYWNrISBUaGUgaWRlYSB3b3JrcyBmb3IgU1JfRlMgYXMgaXQg
c2hvdWxkIHJlYWxseQo+ID4gYmUgc3dpbmdpbmcgYmV0d2VlbiAiZGlydHkiIGFuZCAiY2xlYW4i
LiBVc2luZyBhbW8gb3BlcmF0aW9ucyBvbiBTUl9WUwo+ID4gZG9lcyBub3QgaGVscCBhcyBhbiBv
bmdpbmcgc2VyaWVzIGlzIG1ha2luZyAiaW5pdGlhbCIgYXMgYSB2YWxpZCBzdGF0ZQo+ID4gWzFd
LCBlLmcuIHRvIG9wdGltaXplIGNvbnRleHQgdHJhY2tpbmcgb24gdGhlIHN5c2NhbGwgcGF0aC4K
Pgo+IEF3dyBva2F5IEkgZGlkbid0IHJlYWxpemUgdGhhdCBwYXRjaCB3YXMgZG9pbmcgdGhhdCEg
SSBkaWQganVzdCBsb29rIGF0Cj4gdGhhdCBzZXJpZXMgYW5kIEkgdGhpbmsgaXQncyBwb3NzaWJs
ZSB0byBtYWtlIHRoZXNlIGlkZWFzIG5vdCBjb25mbGljdC4KPiBZb3UgYXJlIHVzaW5nIElOSVRJ
QUwgd2lsbCB0aGUgZ29hbCBvZiBhdm9pZGluZyB1bmVjZXNzYXJ5IHNhdmUvcmVzdG9yZXMKPiB3
aGljaCB0aWVzIHBlcmZlY3RseSBzaW5jZSB0aGUgc2F2ZS9yZXN0b3JlIHBhdGhzIHRoYXQgYXJl
IHNldHRpbmcgdGhlCj4gVlMgYml0cyBjYW4gYmUgYnlwYXNzZWQgc28gd2UgYXZvaWQgdGhlIGlz
c3VlIG9mIG5lZWRpbmcgdG8gdHJhbnNpdGlvbgo+IGZyb20gSU5JVElBTC0+Q0xFQU4uIEkgZ3Vl
c3MgbXkgcG9pbnQgaXMgdGhhdCBJIGRvbid0IHRoaW5rIGl0IG1ha2VzCj4gc2VtYW50aWMgc2Vu
c2UgdG8gYmUgYWJsZSB0byB0cmFuc2l0aW9uIGZyb20gSU5JVElBTC0+Q0xFQU4uIElOSVRJQUwK
PiBzaG91bGQgc3RheSBJTklUSUFMIHVudGlsIHRoZXJlIGlzIHN0YXRlIHRoYXQgbmVlZHMgdG8g
YmUgcmVzdG9yZWQgYW5kCj4gdGhlbiBpdCBjYW4gdHJhbnNpdGlvbiB0byBESVJUWSBiZWZvcmUg
dHJhbnNpdGlvbmluZyB0byBDTEVBTi4gSXQgbG9va3MKPiBsaWtlIGhvdyB5b3UgYXJlIGN1cnJl
bnRseSB1c2luZyBpdCwgSU5JVElBTCB3aWxsIGJlIHBlcnNpc3RlZCBhY3Jvc3MKPiB0aGUgc3lz
Y2FsbCBwYXRoIGFuZCBub3QgdHJhbnNpdGlvbiBhdCBhbGwgc2luY2UgaXQgd2lsbCBiZSBkaXNj
YXJkZWQgYXQKPiB0aGUgZW5kIGFueXdheXMgd2hpY2ggbWFrZXMgc2Vuc2UuCj4KPiA+IE1vc3Qg
U1JfVlMKPiA+IGJpdCBvcHMgYXJlIHByb3Blcmx5IGd1YXJkZWQsIG9uZSB0aGluZyB0aGF0IGlz
IG1pc3Npbmcgb24gdGhlIGN1cnJlbnQKPiA+IGNvZGUgaXMgYXQgX19yZXN0b3JlX3Zfc3RhdGUo
KSBpbiBzaWdyZXR1cm4uIFRoZXJlZm9yZSwgdG8gZnVsbHkgYWRvcHQKPiA+IHRoaXMgYXBwcm9h
Y2gsIHdlIGNhbiBkbyBzb21ldGhpbmcgbGlrZToKPiA+IC0gVXNlIEFNTyBmb3IgU1JfRlMgY2xl
YW5pbmcKPiA+IC0gVXNlIHRoZSBsZWdhY3kgd2F5IHRvIG9wZXJhdGUgb24gU1JfVlMKPiA+IC0g
R3VhcmQgdGhlIHZzdGF0ZSBjbGVhcmluZyBvcCBhdCBzaWdyZXR1cm4gd2l0aAo+ID4gZ2V0L3B1
dF9jcHVfdmVjdG9yX2NvbnRleHQoKSwgYW5kIGZpbmQgYW55IGxlZnRvdmVyIGNvZGUgdGhhdCBk
b2VzIG5vdAo+ID4gcHJvcGVybHkgZ3VhcmQgaXQKPiA+Cj4gPiBBTU8gc3RvcmUgb24gc29tZSBz
eXN0ZW1zIG1heSBub3QgYmUgYXMgZmFzdCBhcyBhIHJlZ3VsYXIgc3RvcmUsIHRoYXQKPiA+IGNv
dWxkIGJlIHNvbWV0aGluZyB3b3J0aCBiZW5jaG1hcmtpbmcKPgo+IFRoaW5raW5nIGFib3V0IHRo
aXMgbW9yZSwgdGhpcyBkb2VzIG5vdCBuZWVkIHRvIGJlIGF0b21pYy4gVG8gbWFrZSB0aGF0Cj4g
Y2xhaW0gSSBmZWVsIHRoZSBuZWVkIHRvIGdpdmUgYSBwb3RlbnRpYWxseSBvdmVyIHRob3VnaHQg
ZXhwbGFuYXRpb24uCj4gVGhlIGNvbmRpdGlvbiB3ZSBjYXJlIGFib3V0IGlzIHRoYXQgd2UgYXJl
IG5vdCBtaXNzaW5nIGEgcmVzdG9yZS4gT3VyCj4gZ29hbCBpcyB0byBndWFyYW50ZWUgdGhhdCBl
dmVyeXRpbWUgdGhlcmUgaXMgYSBzYXZlLCB0aGF0IGEgcmVzdG9yZQo+IGZvbGxvd3MuIEl0IHdv
dWxkIGJlIGZ1bmN0aW9uYWxseSBhY2NlcHRhYmxlIGlmIHRoZXJlIGFyZSBtdWx0aXBsZQo+IGR1
cGxpY2F0ZWQgc2F2ZXMuIEJ1dCB0aGlzIGlzIG5vdCBhIHJhY2UgdGhhdCB3ZSBhcmUgY29uY2Vy
bmVkIGFib3V0CgpVbmZvcnR1bmF0ZWx5IGR1cGxpY2F0ZWQgc2F2ZXMgYXJlIG5vdCBzYWZlIGZv
ciBWZWN0b3IgaW4gaXRzIGN1cnJlbnQKZm9ybS4gVGhlIHZzZXR2bGkgY2xvYmJlcnMgbG11bCwg
dmwsIGVsZW4gYXQgdGhlIGZpcnN0IHNhdmUsIGNhdXNpbmcKdGhlIHNlY29uZCBvbmUgdG8gc2F2
ZSB0aGUgY29ycnVwdGVkIHZlY3RvciBjb25maWd1cmF0aW9uLiBUaG91Z2gKd2hvbGUgcmVnaXN0
ZXIgc3RvcmVzIGNhbiBtaXRpZ2F0ZSB0aGlzLCBJIHdvdWxkIGxpa2UgdG8gYXZvaWQgdGhlbQpi
ZWNhdXNlIHNhdmUvcmVzdG9yZSBvcGVyYXRpb25zIGFyZSB1c3VhbGx5IGV4ZWN1dGVkIGluIGEg
bW9yZQpyZXN0cmljdGVkIGNvbnRleHQuIEJvdW5kaW5nIHNhdmUvcmVzdG9yZSBvcGVyYXRpb25z
IGFsc28gbWFrZXMgdGhlbQplYXNpZXIgdG8gdmVyaWZ5IGFuZCBkZWJ1Zy4KCkFsc28sIGtlcm5l
bC1tb2RlIHZlY3RvciBydW5uaW5nIGluIHRoZSBzb2Z0aXJxIGNvbnRleHQgY2xvYmJlcnMgdGhl
CmxpdmUgcmVnaXN0ZXIsIGlmIHRoZSBzdGFsZSAiZGlydHkiIFNSX1ZTIHN0YXRlIGlzIHdyaXR0
ZW4gYmFjayBpbiBhbgpSTVcgdXBkYXRlIG9mIFNSX0ZTLCB0aGUgc2Vjb25kIHNhdmUgd291bGQg
Y29ycnVwdCB0aGUgY29udGV4dCBtZW1vcnkuCgo+IGJlY2F1c2UgdGhlIHR3byBjYXNlcyB0aGF0
IHdlIHNlZSB3aGVuIHdlIGFyZSBjaGFuZ2luZyB0aGUgRlMvVlMgYml0cwo+IGFyZSAxKSBzYXZl
L3Jlc3RvcmUgaGFwcGVucyBvbiB0aGUgc2FtZSBjb3JlIHNvIG9yZGVyaW5nIHdpbGwgYmUgY29y
cmVjdAo+IDIpIHNhdmUgaGFwcGVucyBvbiBvbmUgY29yZSwgZ2V0cyBtaWdyYXRlZCB0byBhbm90
aGVyIGNvcmUsIHJlc3RvcmUKPiBoYXBwZW5zIGJ1dCBkdXJpbmcgdGhlIG1pZ3JhdGlvbiBmbHVz
aGluZyBpcyBkb25lIHNvIG5vIGNvbmNlcm4gdGhlcmUKPiBlaXRoZXIuIFRoZSBhY3R1YWwgcmFj
ZSB3ZSBhcmUgc2VlaW5nIGlzIHRoYXQgYmV0d2VlbiByZWFkaW5nIHRoZSBzdGF0dXMKPiBiaXQg
YW5kIGRvaW5nIHRoZSBPUiBvcGVyYXRpb24gYW5kIHRoZW4gd3JpdGluZyBiYWNrLCB0aGF0IHRo
ZQo+IHVuZGVybHlpbmcgc3RhdHVzIHJlZ2lzdGVyIGNoYW5nZXMgYW5kIHdlIG92ZXJ3cml0ZSBp
bnRlcm1lZGlhdGUKPiBjaGFuZ2VzLiBXZSBjYW4gYXZvaWQgdGhpcyB0ZWFyaW5nIGJ5IHVzaW5n
IFdSSVRFX09OQ0UvUkVBRF9PTkNFIGFuZCB3ZQo+IGRvIG5vdCBuZWVkIGF0b21pY3MuCj4KCkkg
ZG9udCBzZWUgaG93IFJFQURfT05DRS9XUklURV9PTkNFIHdvdWxkIHdvcmsgaW4gdGhpcyBjb250
ZXh0LiBSTVcgaXMKYSBtdXN0IGlmIHdlIG5lZWQgdG8ga2VlcCBvdGhlciBiaXRzIGludGFjdC4K
Cj4gPgo+ID4gWzFdOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjExMTExODQzNTku
MTIzOTgyMS0xLXRjaGl1QHRlbnN0b3JyZW50LmNvbS8KPiA+Cj4gPiBQbGVhc2UgbGV0IG1lIGtu
b3cgaWYgeW91IGhhdmUgYW55IHByZWZlcmVuY2UsIHRoYW5rcyEKPgo+IE15IGhlc2l0YW5jeSBh
cm91bmQgYWRkaW5nIHRvIHB0X3JlZ3MgaXMgdGhhdCBpdCBkb2VzIGVuZCB1cCBlYXRpbmcgdXAK
PiBzb21lIGtlcm5lbCBzdGFjayBzcGFjZSB3aGljaCBpcyBwcmVjaW91cyBhbmQgSSBhbSBub3Qg
Y29uZmlkZW50IGl0IGlzCj4gbmVjZXNzYXJ5LCBhbmQgSSB3b3VsZCBsaWtlIHRvIGFkZCB0byBw
dF9yZWdzIG9ubHkgaWYgaXQgaXMgbmVjZXNzYXJ5LgoKUGVyaGFwcyBhIGJldHRlciB3YXkgaXMg
dG8gbW92ZSB1c2VyJ3Mgc3JfdnMgaW50byB0aHJlYWQgc3RydWN0IHRvCnByZXZlbnQgb2NjdXB5
aW5nIHRoZSBrZXJuZWwgc3RhY2suIEFkZGluZyAyQiBpbiBwdF9yZWdzIHByb21vdGVzIHRvCjE2
QiBkdWUgdG8gU1RBQ0tfQUxJR04sIGFuZCB0aGF0IGlzIGZvciBlYWNoIGV4Y2VwdGlvbiBlbnRy
eS4KTWVhbndoaWxlLCB3ZSByZWFsbHkgbmVlZCBvbmx5IG9uZSBzcl92cyB0byByZXByZXNlbnQg
dXNlcidzIHZlY3RvcgpzdGF0ZS4gTGlrZXdpc2UsIHdlIGNhbiBtb3ZlIHNyX2ZzIHRoZXJlIGFz
IGEgZGVtb25zdHJhdGlvbiBmb3IgZnV0dXJlCmV4dGVuc2lvbnMgZS5nLiB0byBwdXQgdXNlcidz
IHN0YXR1cyB0aGVyZSBhbmQgdGhlcmVieSBzdWNoIFJNVyBvbmx5Cm5lZWRzIHRvIGNhcnJ5IGl0
cyBvd24gc3luY2hyb25pemF0aW9uIGJhcnJpZXIuCgpDaGVlcnMsCkFuZHkKCj4KPiAtIENoYXJs
aWUKPgo+ID4KPiA+IENoZWVycywKPiA+IEFuZHkKPiA+Cj4gPiA+IF9fZnN0YXRlX29mZiBwcmV2
aW91c2x5IGhhcyB0aGUgc29tZXdoYXQgc2lsbHkgb3BlcmF0aW9uIG9mCj4gPiA+ICIocmVncy0+
c3RhdHVzICYgflNSX0ZTKSB8IFNSX0ZTX09GRiIgd2hpY2ggaXMgdGhlIHNhbWUgYXMgInJlZ3Mt
PnN0YXR1cwo+ID4gPiAmIH5TUl9GUyIgc2luY2UgU1JfRlNfT0ZGIGlzIDAuIEFuIGF0b21pYyBh
bmQgY2FuIHJlcHJlc2VudCB0aGlzIGFzCj4gPiA+IHdlbGwuCj4gPiA+Cj4gPiA+IFRoZSBzYW1l
IGlkZWEgc2hvdWxkIGJlIHRydWUgZm9yIHZlY3Rvci4KPiA+ID4KPiA+ID4gTGV0IG1lIGtub3cg
aWYgSSBhbSBtaXNzaW5nIHNvbWUgY29uZGl0aW9uIGhlcmUgOikKPiA+ID4KPiA+ID4gLS0KPiA+
ID4gLSBDaGFybGllCj4gPiA+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJpc2N2Cg==
