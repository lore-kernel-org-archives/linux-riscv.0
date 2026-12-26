Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDF3606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 08:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0IjZCWB1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bzvJAPa4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X7PdZA+DAe2mEBEHkKgnwkIXQG6TyKfGTRKB1g969Eg=; b=0IjZCWB1KAXtbIq120Ww48xafh
	ySScbw5I4jNYY4iPLzwKY8WLMLmRehx1ZucKG80Td72bvZuf77eXT6mT94CQQbcIX64tkQD7x6FMs
	/qMTjooEuSQ/sNbV3HUK2bdDWIZhiyJ9Lkxh+YofqUYF5gnK7oYOZGegfbs43zcW8LT02bDvHQ4td
	Yne0BAX2csG6Xc/yzxYrENXEE+f5cl864xRZmaZg7upPWQOheCu9DaosFG9ZOQod7Nx74OswwzTLP
	5oznPOdn9Xea3U0oIqIKVko/EDYUxGo/TOzPjP2g1MSZMAsJvnpDei6giJJ9V/tFf4uK+MQKYuOTc
	b+/ZnCwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNPX-0000000HEFY-3Xpv;
	Sat, 26 Dec 2026 08:45:55 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNPT-0000000HEEH-0yfp
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 08:45:54 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jxGQK5x7qz5B1J6;
	Sat, 26 Dec 2026 16:45:29 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798274729;
	bh=fJy8bsKS9VM0Xrx+N0ijRcS+C84wpgShHC3sbxhBiFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bzvJAPa4hKZCr/qenzdWRtpnxyokQx7QI6r/EaMcVcQKn6/fBjhT4eEbpmVy5D3gM
	 OYiDHwxJbBbDmOQp7GNYZiz3jJF3YepNf/x0xdhP3YjjljKq8sjlT6F33Y7g50t9fR
	 2+DH4sNVRmrRkc1fzFh793AoM0KH1vRIcBoYTh7DVe+oKZEhWvYLnz7XwEuew0UTWf
	 WYzLTghcVlxfoRhjwvwqCLqjx75GAgvIrDoL3ucXr5jst/PMw/+icaRGz0lYyGAfbH
	 psFXgVIuc4bfxBnQJRAYlnvw0ID73l2BzN/0in+W97KQGt30++wHrnsopRRM+Krqjz
	 a0XC1MdnWMcuQ==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
	by mse-fl2.zte.com.cn with SMTP id 6BQ8jQme096674;
	Sat, 26 Dec 2026 16:45:26 +0800 (+08)
	(envelope-from tan.hu@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
	by smtp (Zmail) with SMTP;
	Sat, 26 Dec 2026 16:45:28 +0800
X-Zmail-TransId: 3e816b2f7ea603c-73b28
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: tan.hu@zte.com.cn
From: tan.hu@zte.com.cn
To: guoren@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com,
        dai.hualiang@zte.com.cn, david.laight.linux@gmail.com,
        he.yilin@zte.com.cn, iommu@lists.linux.dev, jia.yunxiang@zte.com.cn,
        jin.qi@zte.com.cn, joro@8bytes.org, li.hao305@sanechips.com.cn,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        liu.qingtao2@zte.com.cn, liu.wenhong35@zte.com.cn,
        lv.yating@zte.com.cn, palmer@dabbelt.com, pjw@kernel.org,
        robin.murphy@arm.com, song.yuna@zte.com.cn, tan.hu@zte.com.cn,
        tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org,
        wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn,
        yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn,
        zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn,
        zong.li@sifive.com
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
Date: Sat, 26 Dec 2026 16:37:21 +0800
Message-ID: <20261226083806.1182153-1-tan.hu@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MAIL: mse-fl2.zte.com.cn 6BQ8jQme096674
X-TLS: YES
X-ENVELOPE-SENDER: tan.hu@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 26 Dec 2026 16:45:29 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2F7EA9.000/4jxGQK5x7qz5B1J6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_004552_330589_733C3487 
X-CRM114-Status: GOOD (  32.39  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBPbiBGcmksIERlYyAyNSwgMjAyNiBhdCAxMToyNuKAr0FNIDx6aGFuZy5jaGVuZzM1QHp0ZS5j
b20uY24+IHdyb3RlOgo+ID4KPiA+IERlYXIgWmhhbnBlbmcgWmhhbmcKPiA+Cj4gPiBIae+8jAo+
ID4KPiA+IFdoeSBkb2VzIHRoZSBwYXRjaCByZW1vdmUgNjQtYml0IGFjY2VzcyA/IFdlIHN1Z2dl
c3QgdGhhdCBhZGRpbmcgdHdvIDMyLWJpdAo+ID4gYWNjZXNzZXMgc3VwcG9ydCBhcyBhbiBvcHRp
b25hbCB3b3JrYXJvdW5kIHdoaWxlIHByZXNlcnZpbmcgdGhlIGV4aXN0aW5nIDY0LWJpdAo+ID4g
YWNjZXNzLCByYXRoZXIgdGhhbiByZW1vdmluZyB0aGVtLgo+ID4KPiA+IDEuIEluIGlzc3VlIFsx
XSAsVmVkIFNoYW5iaG9ndWUgcG9pbnRlZCBvdXQgdGhhdCAiU29mdHdhcmUgbWF5IGFjY2VzcyBh
IDY0LWJpdAo+ID4gcmVnaXN0ZXIgdXNpbmcgZWl0aGVyIGEgNjQtYml0IGFjY2VzcyBvciB0d28g
MzItYml0IGFjY2Vzc2VzLiBUaGlzIGNob2ljZSBpcyBhdmFpbGFibGUKPiA+IHRvIHNvZnR3YXJl
OyBpdCBpcyBub3QgYW4gaW1wbGVtZW50YXRpb24gb3B0aW9uIGZvciBoYXJkd2FyZS4gSGFyZHdh
cmUgbXVzdCBzdXBwb3J0Cj4gPiBhIG5hdHVyYWxseSBhbGlnbmVkIDY0LWJpdCBhY2Nlc3MgdG8g
YSA2NC1iaXQgcmVnaXN0ZXIuIiBIb3dldmVyLCB0aGlzIHBhdGNoIHJlbW92ZXMKPiA+IGFsbCA2
NC1iaXQgYWNjZXNzICwgd2hpY2ggaXMgaW5hcHByb3ByaWF0ZS4KPiA+Cj4gPiAyLiBUaGUgb3Jp
Z2luYWwgUklTQy1WIElPTU1VIGRyaXZlciB1c2VzIDY0LWJpdCBhY2Nlc3MgZnVuY3Rpb25zIGJ5
IGRlZmF1bHQuVGhlCj4gPiB0d28gMzItYml0IGFjY2Vzc2VzIHNob3VsZCBiZSBhIEtDT05GSUcg
b3B0aW9uIG9yIHZlbmRvciBzcGVjaWZpYyBzd2l0Y2guIEFSTQo+ID4gYWRkZWQgYSB3b3JrYXJv
dW5kIGZvciB0d28gMzItYml0IGFjY2Vzc2VzIHJhdGhlciB0aGFuIHJlbW92aW5nIG5hdGl2ZSA2
NC1iaXQKPiA+IGFjY2VzcyBbMl0gLgo+ID4KPiA+IEFib3ZlIGFsbO+8jHdlIHN1Z2dlc3QgdGhh
dCBhZGRpbmcgdHdvIDMyLWJpdCBhY2Nlc3NlcyBzdXBwb3J0IGFzIGFuIG9wdGlvbmFsCj4gPiB3
b3JrYXJvdW5kIHdoaWxlIHByZXNlcnZpbmcgdGhlIGV4aXN0aW5nIDY0LWJpdCBhY2Nlc3MsIHJh
dGhlciB0aGFuIHJlbW92aW5nCj4gPiB0aGVtLgo+IAo+IDEuIFRoZXJlIGlzIG5vIGd1YXJhbnRl
ZSBvZiBzaW5nbGUtY29weSBhdG9taWNpdHkgZm9yIDgtYnl0ZSBhY2Nlc3Nlcwo+IGluIHNwZWMu
IFF1aXRlIHRoZSBjb250cmFyeTogdGhlIHNwZWMgZXhwbGljaXRseSBhbmQgdW5jb25kaXRpb25h
bGx5Cj4gc3RhdGVzIHRoYXQgIldoZXRoZXIgYW4gOC1ieXRlIGFjY2VzcyB0byBhbiBJT01NVSBy
ZWdpc3RlciBpcwo+IHNpbmdsZS1jb3B5IGF0b21pYyBpcyBVTlNQRUNJRklFRCIg4oCUIHdpdGgg
bm8gcXVhbGlmaWNhdGlvbnMsIGFuZCBubwo+IGV4Y2VwdGlvbnMgYXR0YWNoZWQuCj4gCj4gMi4g
VGhlIHBocmFzZSAibWF5IGJlIGFjY2Vzc2VkIiBpbiB0aGF0IHNlbnRlbmNlIGRvZXMgbm90IGlt
cGx5IGFueQo+IHJlcXVpcmVtZW50IHRoYXQgaGFyZHdhcmUgbXVzdCBzdXBwb3J0IDY0LWJpdCBN
TUlPIGFjY2VzcyDigJQgaXQgaXMKPiBwZXJtaXNzaXZlIGxhbmd1YWdlLCBub3QgbWFuZGF0b3J5
Lgo+IE5vdGFibHksIHRoZSB2ZXJ5IG5leHQgc2VudGVuY2UgcmVnYXJkaW5nIDMyLWJpdCBNTUlP
IGFjY2VzcyBzdGF0ZXM6Cj4gIlJlZ2lzdGVycyB0aGF0IGFyZSAzMi1iaXQgd2lkZSBtdXN0IG9u
bHkgYmUgYWNjZXNzZWQgdXNpbmcgYSAzMi1iaXQKPiBhY2Nlc3MuIiBUaGUgY29udHJhc3QgaXMg
dGVsbGluZzogd2hlbiB0aGUgc3BlYyBpbnRlbmRzIHRvIGltcG9zZSBhCj4gc3RyaWN0IHJlcXVp
cmVtZW50LCBpdCB1c2VzIHVuYW1iaWd1b3VzIG5vcm1hdGl2ZSB0ZXJtcyBzdWNoIGFzICJtdXN0
Cj4gb25seSIsIHdoaWNoIGlzIGNvbnNwaWN1b3VzbHkgYWJzZW50IGluIHRoZSA2NC1iaXQgY2Fz
ZS4KPiAKPiAgICBNQVkgICBUaGlzIHdvcmQsIG9yIHRoZSBhZGplY3RpdmUgIk9QVElPTkFMIiwg
bWVhbiB0aGF0IGFuIGl0ZW0gaXMKPiAgICB0cnVseSBvcHRpb25hbC4gIE9uZSB2ZW5kb3IgbWF5
IGNob29zZSB0byBpbmNsdWRlIHRoZSBpdGVtIGJlY2F1c2UgYQo+ICAgIHBhcnRpY3VsYXIgbWFy
a2V0cGxhY2UgcmVxdWlyZXMgaXQgb3IgYmVjYXVzZSB0aGUgdmVuZG9yIGZlZWxzIHRoYXQKPiAg
ICBpdCBlbmhhbmNlcyB0aGUgcHJvZHVjdCB3aGlsZSBhbm90aGVyIHZlbmRvciBtYXkgb21pdCB0
aGUgc2FtZSBpdGVtLgo+ICAgIEFuIGltcGxlbWVudGF0aW9uIHdoaWNoIGRvZXMgbm90IGluY2x1
ZGUgYSBwYXJ0aWN1bGFyIG9wdGlvbiBNVVNUIGJlCj4gICAgcHJlcGFyZWQgdG8gaW50ZXJvcGVy
YXRlIHdpdGggYW5vdGhlciBpbXBsZW1lbnRhdGlvbiB3aGljaCBkb2VzCj4gICAgaW5jbHVkZSB0
aGUgb3B0aW9uLCB0aG91Z2ggcGVyaGFwcyB3aXRoIHJlZHVjZWQgZnVuY3Rpb25hbGl0eS4gSW4g
dGhlCj4gICAgc2FtZSB2ZWluIGFuIGltcGxlbWVudGF0aW9uIHdoaWNoIGRvZXMgaW5jbHVkZSBh
IHBhcnRpY3VsYXIgb3B0aW9uCj4gICAgTVVTVCBiZSBwcmVwYXJlZCB0byBpbnRlcm9wZXJhdGUg
d2l0aCBhbm90aGVyIGltcGxlbWVudGF0aW9uIHdoaWNoCj4gICAgZG9lcyBub3QgaW5jbHVkZSB0
aGUgb3B0aW9uIChleGNlcHQsIG9mIGNvdXJzZSwgZm9yIHRoZSBmZWF0dXJlIHRoZQo+ICAgIG9w
dGlvbiBwcm92aWRlcy4pCj4gCj4gUmVmOiBodHRwczovL3d3dy5yZmMtZWRpdG9yLm9yZy9yZmMv
cmZjMjExOS5odG1sCj4gCj4gLS0gCj4gQmVzdCBSZWdhcmRzCj4gIEdVTyBSZW4KClRoYW5rcyBm
b3IgeW91ciByZXBseS4gIEkgaGF2ZSB0aGUgZm9sbG93aW5nIHF1ZXN0aW9ucy4KCjEuICJBIDQg
Ynl0ZSBhY2Nlc3MgdG8gYW4gSU9NTVUgcmVnaXN0ZXIgbXVzdCBiZSBzaW5nbGUtY29weSBhdG9t
aWMuIgoKVGhlIGF0b21pY2l0eSBvZiBhIHNpbmdsZSA0LWJ5dGUgYWNjZXNzIGRvZXMgbm90IGF1
dG9tYXRpY2FsbHkgbWFrZSB0d28gaW5kZXBlbmRlbnQgCjQtYnl0ZSBhY2Nlc3NlcyBlcXVpdmFs
ZW50IHRvIGEgc2luZ2xlLWNvcHkgYXRvbWljIDgtYnl0ZSBhY2Nlc3MuIFRoZXJlZm9yZSwgYWx0
aG91Z2ggCjQtYnl0ZSBhdG9taWMgYWNjZXNzIGlzIG1hbmRhdG9yeSwgaXQgZG9lcyBub3QgZm9s
bG93IHRoYXQgYW4gOC1ieXRlIGFjY2VzcyBjYW4gbmVjZXNzYXJpbHkgCmJlIHNwbGl0IGludG8g
dHdvIDQtYnl0ZSBhY2Nlc3NlcyBieSBzb2Z0d2FyZSBhcyB0aGUgc2lkZS1lZmZlY3RzLgoKMi4g
IlRoZSA4LWJ5dGUgSU9NTVUgcmVnaXN0ZXJzIGFyZSBkZWZpbmVkIGluIHN1Y2ggYSB3YXkgdGhh
dCBzb2Z0d2FyZSBjYW4gcGVyZm9ybSAKdHdvIGluZGl2aWR1YWwgNC1ieXRlIGFjY2Vzc2VzLCBv
ciBoYXJkd2FyZSBjYW4gcGVyZm9ybSB0d28gaW5kZXBlbmRlbnQgNC1ieXRlIAp0cmFuc2FjdGlv
bnMgcmVzdWx0aW5nIGZyb20gYW4gOC1ieXRlIGFjY2VzcywgdG8gdGhlIGhpZ2ggYW5kIGxvdyBo
YWx2ZXMgb2YgdGhlIHJlZ2lzdGVyLCAKaW4gdGhhdCBvcmRlciwgYXMgbG9uZyBhcyB0aGUgcmVn
aXN0ZXIgc2VtYW50aWNzLCB3aXRoIHJlZ2FyZCB0byBzaWRlLWVmZmVjdHMsIGFyZSByZXNwZWN0
ZWQgCmJldHdlZW4gdGhlIHR3byBzb2Z0d2FyZSBhY2Nlc3Nlcywgb3IgdHdvIGhhcmR3YXJlIHRy
YW5zYWN0aW9ucywgcmVzcGVjdGl2ZWx5LiIKClRoZSBzcGVjaWZpY2F0aW9uIHBlcm1pdHMgc29m
dHdhcmUgdG8gb3BlcmF0ZSBvbiBhIDY0LWJpdCByZWdpc3RlciB1c2luZyB0d28gNC1ieXRlIAph
Y2Nlc3NlcywgcHJvdmlkZWQgdGhhdCB0aGUgc29mdHdhcmUgY2FuIGVuc3VyZSB0aGF0IHRoZSBy
ZWdpc3RlcidzIHNpZGUtZWZmZWN0IHNlbWFudGljcyAKYXJlIHJlc3BlY3RlZCBiZXR3ZWVuIHRo
ZSB0d28gYWNjZXNzZXMuIEhvd2V2ZXIsIGZyb20gdGhlIHNvZnR3YXJlIHBlcnNwZWN0aXZlLCBJ
IGRvIG5vdCAKdGhpbmsgYSBnZW5lcmljIGRyaXZlciBjYW4gZW5zdXJlIHRoYXQgYWxsIGhhcmR3
YXJlIGltcGxlbWVudGF0aW9ucyBuZWNlc3NhcmlseSBiZWhhdmUgCnRoaXMgd2F5LiBBY2NvcmRp
bmcgdG8gdGhlIHNwZWNpZmljYXRpb24sIHRoaXMgYWNjZXNzIHBhdHRlcm4gaXMgbWVyZWx5IG9u
ZSB3YXkgZm9yIGhhcmR3YXJlIAp0byBpbXBsZW1lbnQgYW4gOC1ieXRlIGFjY2VzcywgSXQgZG9l
cyBOT1QgbWVhbiB0aGF0IGhhcmR3YXJlIE1VU1QgZW5zdXJlIHRoZSAKY29ycmVjdG5lc3Mgb2Yg
dHdvIDQtYnl0ZSBhY2Nlc3NlcywgZXNwZWNpYWxseSBpbiBjYXNlcyB3aGVyZSB0aGUgaGFyZHdh
cmUgaGFzIGFscmVhZHkgCmltcGxlbWVudGVkIGF0b21pYyA4LWJ5dGUgYWNjZXNzZXMuCgozLiAi
V2hldGhlciBhbiA4LWJ5dGUgYWNjZXNzIHRvIGFuIElPTU1VIHJlZ2lzdGVyIGlzIHNpbmdsZS1j
b3B5IGF0b21pYyBpcyBVTlNQRUNJRklFRCIgCgpJIHRoaW5rIHRoZSBhdG9taWNpdHkgaGVyZSBp
cyB3aXRoIHJlc3BlY3QgdG8gaGFyZHdhcmUsIGFuZCBzb2Z0d2FyZSBkb2VzIG5vdCBjYXJlIGFi
b3V0IGl0OyAKd2hhdCBzb2Z0d2FyZSBuZWVkcyB0byBjYXJlIGFib3V0IGlzIG9ubHkgd2hldGhl
ciB0aGUgcmVnaXN0ZXIgc2VtYW50aWNzIGNhbiBiZSBzYXRpc2ZpZWQuIApSZWdhcmRsZXNzIG9m
IHdoZXRoZXIgdGhlIGhhcmR3YXJlIHN1cHBvcnRzIGF0b21pYyA4LWJ5dGUgYWNjZXNzZXMsIDgt
Ynl0ZSBhY2Nlc3NlcyBpbiAKc29mdHdhcmUgc2hvdWxkIGJlIGNvbXBsaWFudCBiZWhhdmlvci4g
VGhpcyBjYW4gYmUgc3Vic3RhbnRpYXRlZCBieSB0aGUgd29yZGluZyBvZiB0aGUgCnNwZWNpZmlj
YXRpb24gaXRzZWxmIGFuZCB0aGUgcmVwbHkgIkFueSBoYXJkd2FyZSBpbXBsZW1lbnRhdGlvbiB0
aGF0IGRvZXMgbm90IHN1cHBvcnQgYSAKYWxpZ25lZCA2NGIgYWNjZXNzIHRvIGEgNjRiIHJlZ2lz
dGVyIGlzIG5vdCBjb21wbGlhbnQiIGZyb20gVmVkIFNoYW5iaG9ndWUgYXQgbGluayBbMV0uCgpJ
ZiB0aGUgaGFyZHdhcmUgc3VwcG9ydHMgOC1ieXRlIGF0b21pYyBhY2Nlc3MsIGFuIDgtYnl0ZSBh
Y2Nlc3MgYnkgc29mdHdhcmUgaXMgdW5kb3VidGVkbHkgCmZpbmU7IGlmIHRoZSBoYXJkd2FyZSBk
b2VzIG5vdCBzdXBwb3J0IDgtYnl0ZSBhdG9taWMgYWNjZXNzLCBhcyBpbiBwb2ludCAyIGFib3Zl
LCBpdCBjYW4gYmUgCmltcGxlbWVudGVkIGFzIHR3byA0LWJ5dGUgYWNjZXNzZXMgcHJvdmlkZWQg
Y29ycmVjdG5lc3MgaXMgZ3VhcmFudGVlZC4gSW4gZWl0aGVyIGNhc2UsIApzb2Z0d2FyZSB1c2lu
ZyA4LWJ5dGUgYWNjZXNzZXMgaXMgY29tcGF0aWJsZS4KCjQuICJSZWdpc3RlcnMgdGhhdCBhcmUg
NjQtYml0IHdpZGUgbWF5IGJlIGFjY2Vzc2VkIHVzaW5nIGVpdGhlciBhIDMyLWJpdCBvciBhIDY0
LWJpdCBhY2Nlc3MuIgoKQWNjb3JkaW5nIHRvIHRoZSBzcGVjaWZpY2F0aW9uLCA0LWJ5dGUgYXRv
bWljIGFjY2VzcyBpcyBtYW5kYXRvcnkgZm9yIGhhcmR3YXJlLCBidXQgaGFyZHdhcmUgCmlzIG5v
dCByZXF1aXJlZCB0byBzdXBwb3J0IGFjY2Vzc2luZyBhbiA4LWJ5dGUgcmVnaXN0ZXIgdGhyb3Vn
aCB0d28gNC1ieXRlIGFjY2Vzc2VzIHdoaWNoIHdvdWxkCnJlcXVpcmUgYWRkaXRpb25hbCBkZXNp
Z24gdG8gZW5zdXJlIGNvcnJlY3Qgc2VtYW50aWNzLiBBbHRob3VnaCBzb2Z0d2FyZSBtYXkgY2hv
b3NlIHRvIHVzZSBlaXRoZXIgCjQtYnl0ZSBvciA4LWJ5dGUgYWNjZXNzZXPvvIxidXQgYSA2NC1i
aXQgYWNjZXNzIGJ5IHNvZnR3YXJlIGlzIG5vdCBzdWJqZWN0IHRvIGFueSBhZGRpdGlvbmFsIApj
b25kaXRpb25zIChhcyBpbiBwb2ludCAzIGFib3ZlKSwgd2hlcmVhcyBhIDQtYnl0ZSBhY2Nlc3Mg
Ynkgc29mdHdhcmUgaXMgc3ViamVjdCB0byAKcHJlY29uZGl0aW9ucyAoYXMgaW4gcG9pbnQgMiBh
Ym92ZSkuIAoKVGhlcmVmb3JlLCBmcm9tIGEgY29tcGF0aWJpbGl0eSBwZXJzcGVjdGl2ZSwgSSB0
aGluayB0aGF0IG9uIGEgNjQtYml0IGhhcnQsIHRoZSBkcml2ZXIgc2hvdWxkIAphY2Nlc3MgcmVn
aXN0ZXJzIHVzaW5nIDgtYnl0ZSBhY2Nlc3NlcyBieSBkZWZhdWx0IHRvIGF2b2lkIHJlbHlpbmcg
b24gdGhlIGNvcnJlY3RuZXNzIG9mIHRoZSAKaGFyZHdhcmXigJlzIHNlbWFudGljcyBmb3IgdHdv
IDQtYnl0ZSBhY2Nlc3Nlcy4KClsxXSBodHRwczovL2dpdGh1Yi5jb20vcmlzY3Ytbm9uLWlzYS9y
aXNjdi1pb21tdS9pc3N1ZXMvNzY1I2lzc3VlY29tbWVudC00ODAzMjg0ODI5LgoKQmVzdCBSZWdh
cmRzLgpUYW4gSHUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
