Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC3F606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 22:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JRCDDMrN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=IhiZYk5I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=387EOKeVJ1k85eqER0p/4KGm3nKNsLG8VTIuq9v3OVY=; b=JRCDDMrNVUwAwU0LpLw39wdCMy
	L4v2nfYvMSFZm1jOBK9CaSMe/ApmF2+/h3OfRjEY5d9oEprudq7A/n9NRi+AgrnJ3eqGWPI9/ZnUR
	VmfSJk7kxAVpUK9SATX05c7aMHOhgX5aAWYMYP7InDaKRkizAnTxiBUGnC/qTLyIeZu1VL3yssQtu
	wHrJqDe9kM0glfEiA9BG3So9CalRxz0TVLhLZrITY4bnBY/SQlASS5lnmqb7ZB75s65FZy/ula8Z0
	RiwYw8t+alufk5q7JnqvROkfE25B5Ex6/5PD3R/t4SRjw++YcYXndnIKNmJu/idrZKh3LSS35rYl6
	3MaookRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVyw-00000009WfJ-045U;
	Tue, 01 Dec 2026 22:05:50 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVys-00000009Wew-2vgN
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 22:05:48 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-677d35fd1d2so12865996d50.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162745; cv=none;
        d=google.com; s=arc-20260327;
        b=oqToWlj2vuzhui4bK0OAWsp0GJMb1BTSGXfvrtUT1L+RY65WC1NZlqkvs1eLpuWcHk
         YRY2C+UF4SNxEEhp+BgeCIp3jYN5ErUH7lispxyP0TJGZf2uTs9QS0twDeOA1MffUAWB
         gV/nCgZt59cl9xW/xz9Ra8tP0vfipW3geEUC03z9hptvArWBElUcRYCDZL23stPH5Fhq
         YtqVCmLGZ+88oQbWnJv4b9h68In1IuXy1LafZTIn2zSYJZ/h9Lxlml96VfTeU+9clHq5
         gTo14TTP/GG6oAiTaaAD2HvHdgZQTFuhpuTN7SeszD+d0G0BF3AYV7sTuzmA+sWRBilC
         2wNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DhuEnQq2F0NSKtrKSIAHgO0wynvkEEEgE1rF3Ve+d4g=;
        fh=mEGfWun57OVcnn6frrOTDlsrIuKyZ+HBsg4WrV+LsGU=;
        b=aeFv2XYOqbWnmeoxtykhdi1Lv7z7hOaL/ryNrPf4d7669b0xCdI0SLSobtvc3F1ZUN
         h+i6iEQt8b8M+09Jf0NujraN3Iw/4JFgVUjXJShsIQQXu0FnPKO96S+0MRNC1Tl6FAxU
         ppELMCArkcWOhv6duJqQIpBlX8uy97ZCVDe/VaTS0oFv8EZKSBk0lvyIRTocpNhbhMFy
         1JkI+glVYIU4sAU8SPXUUj3eVcdF7/lNFEKURDdR0Dzs/di6g7MqXTP4/zwhoewKqyz8
         02QT8qq2aesGCaEzU3ysHh9+5Vza8I/88NBe2ACbq6+lpO8sOV9cIvTo5al2DJhiUVhT
         U22g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1796162745; x=1796767545; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DhuEnQq2F0NSKtrKSIAHgO0wynvkEEEgE1rF3Ve+d4g=;
        b=IhiZYk5IcjdIXoBOYuoTxbThp7pJOqrjBai4FU2apuyJWfY/Y2xW1tzUTi6lm76t2A
         TVA6mM47OFJI6pfGix7/rfFOH1tEt3onndgVkwEuQgdrZu+JKPdTO6K18owAf3vqeenO
         qEcSMNrbeV8JNel8Bjits2DNJw0bkNgEV78HtkX/MJSfkhQLJEfDaWkeN4iBNBSKiZoP
         j+fvwfCuaL2oMS7L2hnNTritNDnaaaWKiUl8a3YuErb7VTTqX3n3ynYcmTtQvSPgwfUP
         2xwfz1fFOqvcHj0/iiPONjtCOaoeyPKFcyP7SnHru7DOdxSpCH17pMijZnfF3Y/J+v9I
         MTCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162745; x=1796767545;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhuEnQq2F0NSKtrKSIAHgO0wynvkEEEgE1rF3Ve+d4g=;
        b=WV2JsFOGVYX7BEINsmLl0nBXxPzinQ5mwHAkBBg77ZGlw3xVaf3bkCcqgGPcbsJBTa
         b5AxxAi+kg3sJq8y9klMUMc4gD3YE4CCGPHQr756+WOFIKjnhWJkP/f2XBBGP9BG1sQs
         lhEzOtfnzG5XCE7C08aoUG5t/XS04iwTFo5l+35P69S40VHvzeGd6BaNSif+lrrJR15g
         V5R9mshqIuGJk6tAeZFa6y+F2HT77EQ+z5eex0reLKBqCg5LKISk248Ts/bKjtvjr+yN
         Ojimujc+TQttkQ+G/JkdCIvbeTbNzy+2wWYhBZ9Tahw8SA8tsz/uYT75zoLdqUYjMkd5
         4ciw==
X-Forwarded-Encrypted: i=1; AL+hErFuOeyd/X1acVzQcAXeefHlSZucsHZIUBmK8/od7nqBx6L7DKpqEOkNMOKfdT21wqeLbav77ahRbVJ4sg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9eOBfnClW8iKfFzcyuAylSMlA3HD3PLOjw2vAnx5KWMOHjLL5j
	5Ea1yZka4mfrzM/2UNEV255AyXReiW+wlcSjeL4RmS3cxX+IJAWVFoBHBBWdOKss/RGiCyqZXyE
	1m48BWivn9uae2/qEZeWGxIElzNUk2VccElwKCk2MAA==
X-Gm-Gg: AZFdTZcXCyeKCOfzEpkgHxqBklVZBvcf5IZHg6aGVj3xDpArWIX8O35YXOpuymyrPmu
	yMIvB8hZhebnDCsc5xMq9//QDVrGdxjmNrFK5hx6qIP9+3EeJ7WsXZVXtIuNTwupELu68bEtxNg
	L4dswUvcPIBQvVrrLhxuBGKpsFdhEYmoTE5BToXLaCHgXe1snRLXk76QtZ4kbGGUhkOc7S7NKbP
	ifmWRPGTgObK1rZCp9jUv8VBttkFA+5IlBcYn5N3HDwLaKh+PaWJJY5S4EP/COxZpPAPWB75Fgb
	zLmkdZD01RKO/xK9mPqvG83xx/uE1HVBTmdqeGcANtppxuRd9GljwBIaZadjkMssN1CVEUK89ux
	gLN53om0odqp/61IC0IVCqp+Lk8i2eDzxblFO0pyhfRYj0jnNlxtEjjsVvdY/NSWqjEN2wg==
X-Received: by 2002:a05:690e:bc7:b0:67d:bdf4:f432 with SMTP id
 956f58d0204a3-67df42ccf49mr13970210d50.11.1796162744793; Tue, 01 Dec 2026
 14:05:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <MW4PR22MB30489A40B8E92102F2C9EF17E54D2@MW4PR22MB3048.namprd22.prod.outlook.com>
In-Reply-To: <MW4PR22MB30489A40B8E92102F2C9EF17E54D2@MW4PR22MB3048.namprd22.prod.outlook.com>
From: Andy Chiu <tchiu@tenstorrent.com>
Date: Tue, 1 Dec 2026 16:05:33 -0600
X-Gm-Features: Aa3M54rB6hu6eiUsEbapI8OhR07CfoxZRKFfaAH3z6E13MzL_EqHhA_MkwSdxgo
Message-ID: <CAP14cnLegvZWX0qXGxZwfE4hY=d9iXLqOT_gH8P54yJS-rL=pw@mail.gmail.com>
Subject: Re: [EXT] riscv: vector: vcsr (vxrm/vxsat) across syscalls
To: Andrzej Mialkowski <andrzej.mialkowski@aheadcomputing.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Oleg Nesterov <oleg@redhat.com>, 
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, "andybnac@gmail.com" <andybnac@gmail.com>, 
	daichengrong <daichengrong@iscas.ac.cn>, "gdb@sourceware.org" <gdb@sourceware.org>, 
	"dfustini@oss.tenstorrent.com" <dfustini@oss.tenstorrent.com>, 
	"greentime.hu@sifive.com" <greentime.hu@sifive.com>, Yong-Xuan Wang <yongxuan.wang@sifive.com>, 
	Aurelien Jarno <aurelien@aurel32.net>, Anup Patel <anup@brainfault.org>, 
	Guobin Zhang <guobin.zhang@intel.com>, Troy Mitchell <troy.mitchell@linux.dev>, 
	Deepak Gupta <debug@rivosinc.com>, Sergey Matyukevich <geomatsi@gmail.com>, 
	=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_140546_780496_96543EAF 
X-CRM114-Status: GOOD (  31.00  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciBicmluZ2luZyB1cCB0aGlzLCB0aGF0J3MgYSB2YWxpZCBvYnNlcnZhdGlv
bi4gSSB3aWxsIGFkZApjb2RlIHRvIHRoZSBkaXNjYXJkIGZ1bmN0aW9uIHRvIGludmFsaWRhdGUg
dnhybSBhbmQgdnhzYXQgaW4gbXkgbmV4dApyZXZpc2lvbi4gU29tZXRoaW5nIGxpa2U6CgpkaWZm
IC0tZ2l0IGEvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS92ZWN0b3IuaCBiL2FyY2gvcmlzY3YvaW5j
bHVkZS9hc20vdmVjdG9yLmgKaW5kZXggMTMyZWZmZTM3ODExLi5lNmU5MTUzOGI3OTIgMTAwNjQ0
Ci0tLSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vdmVjdG9yLmgKKysrIGIvYXJjaC9yaXNjdi9p
bmNsdWRlL2FzbS92ZWN0b3IuaApAQCAtMjg2LDYgKzI4NiwxMyBAQCBzdGF0aWMgaW5saW5lIHZv
aWQgX19yaXNjdl92X3ZzdGF0ZV9kaXNjYXJkKHZvaWQpCiAgICAgICAgICAgICAgICAidnNldHZs
ICAgICAgICAgJTAsIHgwLCAlMVxuXHQiCiAgICAgICAgICAgICAgICAiLm9wdGlvbiBwb3Bcblx0
IgogICAgICAgICAgICAgICAgOiAiPSZyIiAodmwpIDogInIiICh2dHlwZV9pbnZhbCkpOworCisg
ICAgICAgaWYgKGhhc194dGhlYWR2ZWN0b3IoKSkgeworICAgICAgICAgICAgICAgY3NyX3dyaXRl
KENTUl9WWFJNLCAwKTsKKyAgICAgICAgICAgICAgIGNzcl93cml0ZShDU1JfVlhTQVQsIDApOwor
ICAgICAgIH0gZWxzZSB7CisgICAgICAgICAgICAgICBjc3Jfd3JpdGUoQ1NSX1ZDU1IsIDApOwor
ICAgICAgIH0KIH0KClJlZ2FyZHMsCkFuZHkKCk9uIFR1ZSwgRGVjIDEsIDIwMjYgYXQgOTo1N+KA
r0FNIEFuZHJ6ZWogTWlhbGtvd3NraQo8YW5kcnplai5taWFsa293c2tpQGFoZWFkY29tcHV0aW5n
LmNvbT4gd3JvdGU6Cj4KPiBIaSBBbmR5LAo+Cj4gSSB3b3JrIG9uIHZlY3RvciBjb2RlIG9wdGlt
aXphdGlvbnMuIENvbXBhcmluZyBteSBjb2RlIHdpdGggeW91ciB2Nwo+IHNlcmllcyAicmlzY3Y6
IG9wdGltaXplIG1vZGUgc3dpdGNoIGxhdGVuY3kgZm9yIFZlY3RvciIsIEkgZm91bmQgdGhhdAo+
IHBhdGNoIDMvNiBbMV0gbGVha3MgdmNzciBzdGF0ZSAodnhybS92eHNhdCkgYWNyb3NzIHRoZSBw
cm9jZXNzCj4gYm91bmRhcnkuCj4KPiBJbiB2NywgYSBzeXNjYWxsIG1vdmVzIHRoZSB2ZWN0b3Ig
c3RhdGUgdG8gSU5JVElBTC4gVGhpcyBzdGF0ZSBpcwo+IG5laXRoZXIgc2F2ZWQgYXQgYSBjb250
ZXh0IHN3aXRjaCBub3IgcmVzdG9yZWQgd2hlbiB0aGUgdGFzayBydW5zCj4gYWdhaW47IHRoZSBy
ZXR1cm4gdG8gdXNlciBtb2RlIHJlc2V0cyBtb3N0IG9mIHRoZSB2ZWN0b3Igc3RhdGUgYnV0Cj4g
bGVhdmVzIHZjc3IgZnJvbSB0aGUgbGFzdCB0YXNrLgo+IFRoaXMgaXMgbmV3IHdpdGggdjc6IG1h
aW5saW5lIG1hcmtzIHRoZSBzdGF0ZSBESVJUWSwgc28gdmNzciBpcyBzYXZlZAo+IGFuZCByZXN0
b3JlZC4KPgo+IFRoZSBjb21taXQgbWVzc2FnZSBvZiAzLzYgc2F5czoKPgo+ID4gVGhlIFJJU0Mt
ViB2ZWN0b3Igc3BlY2lmaWNhdGlvbiBzdGF0ZXMgdGhhdCBleGVjdXRpbmcgYSBzeXN0ZW0gY2Fs
bAo+ID4gY2F1c2VzIGFsbCBjYWxsZXItc2F2ZWQgdmVjdG9yIHJlZ2lzdGVycyAodjAtdjMxLCB2
bCwgdnR5cGUpIGFuZCB2c3RhcnQKPiA+IHRvIGJlY29tZSB1bnNwZWNpZmllZC4KPgo+IFRoaXMg
c2VudGVuY2UsIGFuZCB0aGUgbWFpbmxpbmUgYmVoYXZpb3IsIGZvbGxvdyB0aGUgbm9uLWF1dGhv
cml0YXRpdmUKPiBjYWxsaW5nLWNvbnZlbnRpb24gYXBwZW5kaXggb2YgdGhlIFYgc3BlY2lmaWNh
dGlvbiAobGFzdCBjaGFuZ2VkIGluCj4gMjAyMSksIHdoaWNoIGdpdmVzIHZ4cm0gYW5kIHZ4c2F0
IHRocmVhZCBzdG9yYWdlIGR1cmF0aW9uLiBUaGUgcHNBQkkKPiBkcm9wcGVkIHRoYXQgbW9kZWwg
aW4gMjAyMiBbMl1bM106IHZ4cm0gYW5kIHZ4c2F0ICJhcmUgbm90IHByZXNlcnZlZAo+IGFjcm9z
cyBjYWxscyBhbmQgdGhlaXIgdmFsdWVzIGFyZSB1bnNwZWNpZmllZCB1cG9uIGVudHJ5Ii4gVGhl
Cj4gYXBwZW5kaXggYWxzbyBub3RlcyB0aGF0ICJNb3N0IE9TZXMgd2lsbCBjaG9vc2UgdG8gZWl0
aGVyIGxlYXZlIHRoZXNlCj4gcmVnaXN0ZXJzIGludGFjdCBvciByZXNldCB0aGVtIHRvIHRoZWly
IGluaXRpYWwgc3RhdGUgdG8gYXZvaWQgbGVha2luZwo+IGluZm9ybWF0aW9uIGFjcm9zcyBwcm9j
ZXNzIGJvdW5kYXJpZXMiLiBGb3IgdmNzciwgdjcgZG9lcyBuZWl0aGVyLAo+IHdoaWNoIGNhdXNl
cyB0aGUgbGVhay4KPgo+IFRoZSBxdWVzdGlvbiBpcyB3aGF0IHNob3VsZCBoYXBwZW4gd2l0aCB2
Y3NyIGFjcm9zcyBhIHN5c2NhbGwuCj4gTWFpbmxpbmUgcHJlc2VydmVzIGl0LCB3aGljaCB3b3Jr
cywgYnV0IGl0IGdvZXMgYWdhaW5zdCB0aGUgZ2VuZXJhbAo+IHJ1bGUgdGhhdCBhcHBsaWNhdGlv
bnMgc2hvdWxkIG5vdCByZWx5IG9uIHZlY3RvciBzdGF0ZSBhZnRlciBhCj4gc3lzY2FsbC4gQXMg
ZmFyIGFzIEkgY2FuIHNlZSwgdGhlIGJlaGF2aW9yIG9mIHZjc3IgaXMgbm90IGRvY3VtZW50ZWQK
PiBvbiB0aGUga2VybmVsIHNpZGUsIGFuZCBhIGxhdGVyIGNoYW5nZSBjb3VsZCBsZWFkIHRvIG5h
c3R5IGJ1Z3Mgc3VjaAo+IGFzIGFuIHVuZXhwZWN0ZWQgcm91bmRpbmcgbW9kZSBmb3IgcGFydHMg
b2YgYSBjYWxjdWxhdGlvbi4KPgo+IFVzZXIgc3BhY2UgYWxyZWFkeSB0cmVhdHMgdnhybS92eHNh
dCBhcyBub3QgcHJlc2VydmVkOiBjb21waWxlcnMgZm9sbG93Cj4gdGhlIHBzQUJJLCBhbmQgZ2xp
YmMgYW5kIHRoZSBwZW5kaW5nIG11c2wgcGF0Y2ggbGlzdCB0aGVtIGFzIGNsb2JiZXJlZAo+IGJ5
IHN5c2NhbGxzLiBJIHNjYW5uZWQgc291cmNlcyBhbmQgdGhlIGJpbmFyaWVzIG9mIHR3byBkaXN0
cmlidXRpb25zCj4gKEJpYW5idSA0LjAuOCBhbmQgYSBtaW5pbWFsIFVidW50dSAyNi4wNC4xKS4g
SSBkb24ndCBzZWUgY29kZSB0aGF0Cj4gZGVwZW5kcyBvbiB2Y3NyIGJlaW5nIHByZXNlcnZlZC4g
Q29kZSBlaXRoZXIgd3JpdGVzIHZ4cm0gYmVmb3JlIHVzZSwKPiBvciBhc3N1bWVzIGl0IGlzIDAs
IHRoZSB2YWx1ZSBhZnRlciBleGVjICh0aGUgVjggd2FzbSBKSVQsIENyYW5lbGlmdCwKPiBzb21l
IHgyNjUgcm91dGluZXMpLiBUaGUgbGF0dGVyIGlzIHRlY2huaWNhbGx5IG91dHNpZGUgdGhlIHBz
QUJJLCBidXQKPiBpdCBpcyB3aHkgdGhlIHJlc2V0IHZhbHVlIHNob3VsZCBiZSAwLgo+Cj4gSSB3
b3VsZCBzdWdnZXN0IHJlc2V0dGluZyB2Y3NyIHRvIDAgdG9nZXRoZXIgd2l0aCB0aGUgcmVzdCBv
ZiB0aGUKPiBWIHN0YXRlLCBhbmQgdXBkYXRpbmcgdGhlIGRlc2NyaXB0aW9uIGluIHZlY3Rvci5y
c3QuIEl0IGNoYW5nZXMgdGhlCj4gbWFpbmxpbmUgYmVoYXZpb3IsIGJ1dCBtYWtlcyB0aGUga2Vy
bmVsIGNvbnNpc3RlbnQgd2l0aCB0aGUgcHNBQkksCj4gYWxpZ25lZCB3aXRoIHVzZXIgc3BhY2Us
IGFuZCByZW1vdmVzIHRoZSBsZWFrLiBUaGlzIGNhbiBiZSBhIHNlcGFyYXRlCj4gcGF0Y2ggYWdh
aW5zdCBtYWlubGluZTogaXQgcmVxdWlyZXMgYSBzaW5nbGUgQ1NSIHdyaXRlIGluCj4gX19yaXNj
dl92X3ZzdGF0ZV9kaXNjYXJkKCksIHNvIHRoZSBzeXNjYWxsIG92ZXJoZWFkIGlzIG5lZ2xpZ2li
bGUuCj4gdjcgdGhlbiBnZXRzIGl0IG9uIHJlYmFzZSwgYXMgaXQgdXNlcyB0aGUgc2FtZSBmdW5j
dGlvbi4KPiBUaGUgYWx0ZXJuYXRpdmUgaXMgdG8ga2VlcCBwcmVzZXJ2aW5nIHZjc3IsIHdoaWNo
IGRvZXMgbm90IGZlZWwgcmlnaHQKPiB0byBtZS4gUGxlYXNlIGxldCBtZSBrbm93LCBhbmQgSSBj
YW4gc2VuZCB0aGUgcGF0Y2guCj4KPiBTZXBhcmF0ZWx5LCB0aGUga2VybmVsIHRlc3Qgcm9ib3Qg
cmVwb3J0ZWQgYSBidWlsZCBlcnJvciBvbiAzLzYKPiB3aXRob3V0IENPTkZJR19SSVNDVl9JU0Ff
ViAobWlzc2luZyBfX3Jpc2N2X3ZfdnN0YXRlX2NsZWFuKCkgc3R1YiBpbgo+IGFzbS92ZWN0b3Iu
aCk7IGl0IGlzIHN0aWxsIHRoZXJlIGluIHY3Lgo+Cj4gVGhhbmtzLAo+IEFuZHJ6ZWoKPgo+IFsx
XSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjExMTExODQzNTkuMTIzOTgyMS00LXRj
aGl1QHRlbnN0b3JyZW50LmNvbS8KPiBbMl0gaHR0cHM6Ly9naXRodWIuY29tL3Jpc2N2LW5vbi1p
c2EvcmlzY3YtZWxmLXBzYWJpLWRvYy9pc3N1ZXMvMjg3Cj4gWzNdIGh0dHBzOi8vZ2l0aHViLmNv
bS9yaXNjdi1ub24taXNhL3Jpc2N2LWVsZi1wc2FiaS1kb2MvcHVsbC8yOTQKPgo+IFAuUy4gQUkg
ZGlzY2xvc3VyZTogSSB1c2VkIGFuIEFJIGFzc2lzdGFudCBmb3IgdGhlIHNvdXJjZSBzdXJ2ZXks
Cj4gdGVzdGluZyBhbmQgdGhlIGFuYWx5c2lzLCBhbmQgdmVyaWZpZWQgdGhlIGZpbmRpbmdzIG15
c2VsZi4KPgo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2
Cg==
