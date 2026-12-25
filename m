Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D7D606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 11:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nvZ5l5YQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdOhL0DK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vkWhplwdZGTSd+WoQmj01GBsNnEFLRjV9tarDoAPQOQ=; b=nvZ5l5YQsPVYFzRdpvk4UTOxfk
	qWM3zXuY9NiRbdMbrWdTiUdsBheT8GROSIkHm2JnqLh3TJxeLc0o6nqQ1NuA7DXrY+tE6urSbRutJ
	opVLozgTgAMSGW4HKCXzz7z9+Tj32YV/jKhVItWtsTf+dbirxppyiUEdUhXKnZoRrm39JVI3O4x6H
	JoJ1u6hza0J4JTU44RbW99q7+nLKO9fZciMrWcIjM/NiD596WsY136URb+x9SdeUHfkzZ4eGIm+V2
	qSumDTsyfiwO8XmlSsNGcGIqD0LiF/C1nqmXz5PyboxenJUqpwcrLVxp9fg0AgcJVzv5/qeY4MRXe
	YpbBfydQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3e1-0000000GJXp-2Taz;
	Fri, 25 Dec 2026 11:39:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3e0-0000000GJXi-1diQ
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 11:39:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A3BC444E4
	for <linux-riscv@lists.infradead.org>; Fri, 25 Dec 2026 11:39:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DEA11F000D9
	for <linux-riscv@lists.infradead.org>; Fri, 25 Dec 2026 11:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198771;
	bh=eQDdmtavO2Lk0245BDxZJG642HRFihKTcbDtvBdCHLY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UdOhL0DKvzmwxzelnfSG55v47Vbfg+q6VRnbVCyePxJlRK0AlR5diykAjiSC2Xg0A
	 scBVwfvCbwSUa+6zZ8ccz3Ryeh4P++S3sfYFt1IOEcHKV7co3a5ElmcrOuuXNgrBXM
	 SE1Qhz/tdT3sbRr3nTno2NTt65dfFR5H8mQRyccGaQo8Uuktt1fRm4JRfE3gKrmBMS
	 HjDRnHi8S4Y19KWWo0SAkvtnn+zZx0tax2G7G2jlDctpNqTaVLIzfh9xHPyDaPmJb+
	 kDdHg2HWw+f+pYdQQaUWb0K02pkzFuJrWZAoOT8juKaFu8NaUL6BCuweJAFmj7y187
	 hX84dC90HwsTg==
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f14dee8137so904739f8f.0
        for <linux-riscv@lists.infradead.org>; Fri, 25 Dec 2026 03:39:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDMZSKdbr3xqN3IhTRVUKJkrEkckkEinf6goqmW0ZvgnYPjXorf8pcDNrD1EmoTwrhpxPRExxFQFDitA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHyFTEy/0kckLf/lYh5ixp+2WKZ0wh0nj4d87Gybj7u1PMvGDhf
	z07B/21DTxas6WhHDgiQIJX0/KRWhbE9rNmiKoHBdq14JkiR67CMxPWivY0AeWfNfuji60tZSGc
	pKZzc868/iXJwJg1B7sy3Dd1Gzou6sPw=
X-Received: by 2002:a05:6000:40c9:b0:4ef:f7c7:a3ff with SMTP id
 ffacd0b85a97d-4f00dbfcee7mr18770741f8f.20.1798198769913; Fri, 25 Dec 2026
 03:39:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
In-Reply-To: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 25 Dec 2026 19:39:17 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
X-Gm-Features: Aa3M54pukMQBhxDG4tFHRVtKttwkdr8AKowdOPryDLS4NSpfpcq3sFX_dsynYoM
Message-ID: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: zhang.cheng35@zte.com.cn
Cc: zhangzhanpeng.jasper@bytedance.com, robin.murphy@arm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	david.laight.linux@gmail.com, wangruikang@iscas.ac.cn, zong.li@sifive.com, 
	cuiyunhui@bytedance.com, yuanzhu@bytedance.com, iommu@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, joro@8bytes.org, will@kernel.org, 
	zhu.chaomin@sanechips.com.cn, li.hao305@sanechips.com.cn, 
	wu.yong11@sanechips.com.cn, tan.hu@zte.com.cn, jia.yunxiang@zte.com.cn, 
	dai.hualiang@zte.com.cn, liu.wenhong35@zte.com.cn, xue.lei1@zte.com.cn, 
	jin.qi@zte.com.cn, liu.qingtao2@zte.com.cn, ye.zhihao1@zte.com.cn, 
	lv.yating@zte.com.cn, he.yilin@zte.com.cn, song.yuna@zte.com.cn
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMjUsIDIwMjYgYXQgMTE6MjbigK9BTSA8emhhbmcuY2hlbmczNUB6dGUuY29t
LmNuPiB3cm90ZToKPgo+IERlYXIgWmhhbnBlbmcgWmhhbmcKPgo+IEhp77yMCj4KPiBXaHkgZG9l
cyB0aGUgcGF0Y2ggcmVtb3ZlIDY0LWJpdCBhY2Nlc3MgPyBXZSBzdWdnZXN0IHRoYXQgYWRkaW5n
IHR3byAzMi1iaXQKPiBhY2Nlc3NlcyBzdXBwb3J0IGFzIGFuIG9wdGlvbmFsIHdvcmthcm91bmQg
d2hpbGUgcHJlc2VydmluZyB0aGUgZXhpc3RpbmcgNjQtYml0Cj4gYWNjZXNzLCByYXRoZXIgdGhh
biByZW1vdmluZyB0aGVtLgo+Cj4gMS4gSW4gaXNzdWUgWzFdICxWZWQgU2hhbmJob2d1ZSBwb2lu
dGVkIG91dCB0aGF0ICJTb2Z0d2FyZSBtYXkgYWNjZXNzIGEgNjQtYml0Cj4gcmVnaXN0ZXIgdXNp
bmcgZWl0aGVyIGEgNjQtYml0IGFjY2VzcyBvciB0d28gMzItYml0IGFjY2Vzc2VzLiBUaGlzIGNo
b2ljZSBpcyBhdmFpbGFibGUKPiB0byBzb2Z0d2FyZTsgaXQgaXMgbm90IGFuIGltcGxlbWVudGF0
aW9uIG9wdGlvbiBmb3IgaGFyZHdhcmUuIEhhcmR3YXJlIG11c3Qgc3VwcG9ydAo+IGEgbmF0dXJh
bGx5IGFsaWduZWQgNjQtYml0IGFjY2VzcyB0byBhIDY0LWJpdCByZWdpc3Rlci4iIEhvd2V2ZXIs
IHRoaXMgcGF0Y2ggcmVtb3Zlcwo+IGFsbCA2NC1iaXQgYWNjZXNzICwgd2hpY2ggaXMgaW5hcHBy
b3ByaWF0ZS4KPgo+IDIuIFRoZSBvcmlnaW5hbCBSSVNDLVYgSU9NTVUgZHJpdmVyIHVzZXMgNjQt
Yml0IGFjY2VzcyBmdW5jdGlvbnMgYnkgZGVmYXVsdC5UaGUKPiB0d28gMzItYml0IGFjY2Vzc2Vz
IHNob3VsZCBiZSBhIEtDT05GSUcgb3B0aW9uIG9yIHZlbmRvciBzcGVjaWZpYyBzd2l0Y2guIEFS
TQo+IGFkZGVkIGEgd29ya2Fyb3VuZCBmb3IgdHdvIDMyLWJpdCBhY2Nlc3NlcyByYXRoZXIgdGhh
biByZW1vdmluZyBuYXRpdmUgNjQtYml0Cj4gYWNjZXNzIFsyXSAuCj4KPiBBYm92ZSBhbGzvvIx3
ZSBzdWdnZXN0IHRoYXQgYWRkaW5nIHR3byAzMi1iaXQgYWNjZXNzZXMgc3VwcG9ydCBhcyBhbiBv
cHRpb25hbAo+IHdvcmthcm91bmQgd2hpbGUgcHJlc2VydmluZyB0aGUgZXhpc3RpbmcgNjQtYml0
IGFjY2VzcywgcmF0aGVyIHRoYW4gcmVtb3ZpbmcKPiB0aGVtLgoKMS4gVGhlcmUgaXMgbm8gZ3Vh
cmFudGVlIG9mIHNpbmdsZS1jb3B5IGF0b21pY2l0eSBmb3IgOC1ieXRlIGFjY2Vzc2VzCmluIHNw
ZWMuIFF1aXRlIHRoZSBjb250cmFyeTogdGhlIHNwZWMgZXhwbGljaXRseSBhbmQgdW5jb25kaXRp
b25hbGx5CnN0YXRlcyB0aGF0ICJXaGV0aGVyIGFuIDgtYnl0ZSBhY2Nlc3MgdG8gYW4gSU9NTVUg
cmVnaXN0ZXIgaXMKc2luZ2xlLWNvcHkgYXRvbWljIGlzIFVOU1BFQ0lGSUVEIiDigJQgd2l0aCBu
byBxdWFsaWZpY2F0aW9ucywgYW5kIG5vCmV4Y2VwdGlvbnMgYXR0YWNoZWQuCgoyLiBUaGUgcGhy
YXNlICJtYXkgYmUgYWNjZXNzZWQiIGluIHRoYXQgc2VudGVuY2UgZG9lcyBub3QgaW1wbHkgYW55
CnJlcXVpcmVtZW50IHRoYXQgaGFyZHdhcmUgbXVzdCBzdXBwb3J0IDY0LWJpdCBNTUlPIGFjY2Vz
cyDigJQgaXQgaXMKcGVybWlzc2l2ZSBsYW5ndWFnZSwgbm90IG1hbmRhdG9yeS4KTm90YWJseSwg
dGhlIHZlcnkgbmV4dCBzZW50ZW5jZSByZWdhcmRpbmcgMzItYml0IE1NSU8gYWNjZXNzIHN0YXRl
czoKIlJlZ2lzdGVycyB0aGF0IGFyZSAzMi1iaXQgd2lkZSBtdXN0IG9ubHkgYmUgYWNjZXNzZWQg
dXNpbmcgYSAzMi1iaXQKYWNjZXNzLiIgVGhlIGNvbnRyYXN0IGlzIHRlbGxpbmc6IHdoZW4gdGhl
IHNwZWMgaW50ZW5kcyB0byBpbXBvc2UgYQpzdHJpY3QgcmVxdWlyZW1lbnQsIGl0IHVzZXMgdW5h
bWJpZ3VvdXMgbm9ybWF0aXZlIHRlcm1zIHN1Y2ggYXMgIm11c3QKb25seSIsIHdoaWNoIGlzIGNv
bnNwaWN1b3VzbHkgYWJzZW50IGluIHRoZSA2NC1iaXQgY2FzZS4KCiAgIE1BWSAgIFRoaXMgd29y
ZCwgb3IgdGhlIGFkamVjdGl2ZSAiT1BUSU9OQUwiLCBtZWFuIHRoYXQgYW4gaXRlbSBpcwogICB0
cnVseSBvcHRpb25hbC4gIE9uZSB2ZW5kb3IgbWF5IGNob29zZSB0byBpbmNsdWRlIHRoZSBpdGVt
IGJlY2F1c2UgYQogICBwYXJ0aWN1bGFyIG1hcmtldHBsYWNlIHJlcXVpcmVzIGl0IG9yIGJlY2F1
c2UgdGhlIHZlbmRvciBmZWVscyB0aGF0CiAgIGl0IGVuaGFuY2VzIHRoZSBwcm9kdWN0IHdoaWxl
IGFub3RoZXIgdmVuZG9yIG1heSBvbWl0IHRoZSBzYW1lIGl0ZW0uCiAgIEFuIGltcGxlbWVudGF0
aW9uIHdoaWNoIGRvZXMgbm90IGluY2x1ZGUgYSBwYXJ0aWN1bGFyIG9wdGlvbiBNVVNUIGJlCiAg
IHByZXBhcmVkIHRvIGludGVyb3BlcmF0ZSB3aXRoIGFub3RoZXIgaW1wbGVtZW50YXRpb24gd2hp
Y2ggZG9lcwogICBpbmNsdWRlIHRoZSBvcHRpb24sIHRob3VnaCBwZXJoYXBzIHdpdGggcmVkdWNl
ZCBmdW5jdGlvbmFsaXR5LiBJbiB0aGUKICAgc2FtZSB2ZWluIGFuIGltcGxlbWVudGF0aW9uIHdo
aWNoIGRvZXMgaW5jbHVkZSBhIHBhcnRpY3VsYXIgb3B0aW9uCiAgIE1VU1QgYmUgcHJlcGFyZWQg
dG8gaW50ZXJvcGVyYXRlIHdpdGggYW5vdGhlciBpbXBsZW1lbnRhdGlvbiB3aGljaAogICBkb2Vz
IG5vdCBpbmNsdWRlIHRoZSBvcHRpb24gKGV4Y2VwdCwgb2YgY291cnNlLCBmb3IgdGhlIGZlYXR1
cmUgdGhlCiAgIG9wdGlvbiBwcm92aWRlcy4pCgpSZWY6IGh0dHBzOi8vd3d3LnJmYy1lZGl0b3Iu
b3JnL3JmYy9yZmMyMTE5Lmh0bWwKCi0tIApCZXN0IFJlZ2FyZHMKIEdVTyBSZW4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
