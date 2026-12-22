Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048FF606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o3lXTN81;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=gxSlTnc9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0SS8AiViAvqvkPozj1RAcPg5gRUPBxm4nTSp5XNKKq0=; b=o3lXTN81Lltt9y8XYpN2XHSVPe
	zHR/721p/GWEDIam8ljs2vbty403qPrNO1odEbMlfDiWHMCN8/iMoKVNGF/l+AaDXlWUMG4ZsSGsY
	q83q3zELfm6nYfW6bpCgLZjqMRSqige5dPDfdxECV5np+NvzXgBr5B0+tWJF7T+5Y3GA3B3ynuGR6
	/1kJHQmPisCrk0DIC5M0iGcBLN8eOfkrqw6nty5g/tixDHK0BpUij8dbYh7sk5h4vgHVehkmhU2ln
	dp6GUPd8ig44ornrA0dpIuwdXaqK21J2er5NN5HhrwbsFn5GUylcXNEKp2Hww/nd2XuNQ3HFpHNad
	BTG82h9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfww6-0000000AMxW-1V0A;
	Tue, 22 Dec 2026 10:17:38 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfww4-0000000AMx8-10nH
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:17:37 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797934641; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Irupcfsvj7foGJozjPyesDRSNxIhpa3AnWY+i3XzAnPqDpXTLgZUCI0Bg2z7TYqNes5iCT3yzbTFoHOpws7O1WDP4of4eqLFW/lj9g5TX7SCZ+5PLxmfHEpYloWsr0//o5OvqIoUQDObvETHrWr/KXsrziCYxa1C0rclxiAgD3E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797934641; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z0TD41UKY3VZ+ytRtPIcpMllDz05PcKHv4+ZtB2u8vY=; 
	b=JYvpDnnVmKmkyPC2APupENomWSJgnsU9z3RRBVJAtPS10o/tGFiUGHV6jq+B1mRzYq2jbK5Kpw26TPwO+kpa8URCsj6QrdyVNc0vhdrBpNFs14ISSirel27+BtOWw4GndKbUpqXlNLdJ/Hm8pEO78NrdqozAmncTYpBWZO9bX6w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=gxSlTnc9og535cetIH5dQk1RdzFKBj6fd48Up9Y+T5AplfgQ8p9pnW/pAkO55khRwt+RvABxy/qpnsQBx1XV8TfUBNNXm6U5LXX34GOGL2tvqJSXr8ppIs/NJ/BWMYlW8tPRnCGKTrWrm/pTujy+BB++aCOy3rIUrSt5mVHZ9nhVioxCeqKpM0xgLFIBeC4acMMlWP62lT1GGu2z6DRdl60a2Ij3YLsp4q8uTc8FHg8JzbyqX1LrEicKAbXuxULa6/U0tmiLG6Rmjiv0q4IAE8LP0fR5Zy/u4h1wd98b21Pz2v6aQjA6hstowYsvq4Bt32oqpCMd18F0AdrTROqJ6Q==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=z0TD41UKY3VZ+ytRtPIcpMllDz05PcKHv4+ZtB2u8vY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797934640344913.8679247583575;
	Tue, 22 Dec 2026 02:17:20 -0800 (PST)
Message-ID: <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT
 supervisor timer compare registers
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>, Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
 Inochi Amaoto <inochiama@gmail.com>,  Paul Walmsley	 <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann	 <arnd@arndb.de>, Guo Ren
 <guoren@kernel.org>, Daniel Lezcano	 <daniel.lezcano@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Peter Zijlstra	 <peterz@infradead.org>, Chen
 Wang <unicorn_wang@outlook.com>, Inochi Amaoto	 <inochiama@outlook.com>,
 devicetree@vger.kernel.org, 	linux-riscv@lists.infradead.org,
 sophgo@lists.linux.dev, 	linux-kernel@vger.kernel.org, Yao Zi
 <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>
Date: Tue, 22 Dec 2026 18:17:12 +0800
In-Reply-To: <20261222-rational-cassowary-of-influence-f0dd19@quoll>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
	 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
	 <20261222-rational-cassowary-of-influence-f0dd19@quoll>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021736_354505_50CD7A20 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMjLkuoznmoQgMTE6MDggKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMDU6NTg6NTlQTSArMDgwMCwgSGFuIEdh
byB3cm90ZToKPiA+ICsgIHJlZzoKPiA+ICsgICAgaXRlbXM6Cj4gPiArICAgICAgLSBkZXNjcmlw
dGlvbjogU3VwZXJ2aXNvciB0aW1lciBjb21wYXJlIHJlZ2lzdGVycywgb25lIDY0LWJpdAo+ID4g
KyAgICAgICAgICByZWdpc3RlciBmb3IgZWFjaCBoYXJ0Cj4gPiArCj4gPiArICBpbnRlcnJ1cHRz
LWV4dGVuZGVkOgo+IAo+IGludGVycnVwdHMgaW5zdGVhZAo+IAo+ID4gKyAgICBkZXNjcmlwdGlv
bjoKPiA+ICsgICAgICBFbnRyeSBOIGlzIHRoZSBzdXBlcnZpc29yIHRpbWVyIGludGVycnVwdCBv
ZiB0aGUgaGFydCB3aG9zZSBjb21wYXJlCj4gPiArICAgICAgcmVnaXN0ZXIgaXMgYXQgb2Zmc2V0
IE4gKiA4Lgo+ID4gKyAgICBtaW5JdGVtczogMQo+ID4gKyAgICBtYXhJdGVtczogNDA5NQo+IAo+
IFdoeSBpcyB0aGlzIGZsZXhpYmxlPwoKQW5zd2VyIHRvIGJvdGggcXVlc3Rpb25zOgoKVGhpcyBp
bnRlcnJ1cHRzLWV4dGVuZGVkIGFycmF5IHBvaW50cyB0byBtdWx0aXBsZSBoYXJ0cyAocm91Z2hs
eSBlcXVhbHMgdG8KIkNQVSB0aHJlYWRzIikuCgpTbyB0aGUgZW50cnkgbnVtYmVyIGRlcGVuZHMg
b24gaG93IG1hbnkgaGFydHMgYXJlIHJlYWxseSBjb25maWd1cmVkLCBhbmQKYmVjYXVzZSBlYWNo
IGhhcnQgaGFzIGEgaW50ZWdyYXRlZCBDU1ItYmFzZWQgaW50ZXJydXB0IGRpc3BhdGNoZXIgKG1v
ZGVsbGVkCmluIGludGVycnVwdC1jb250cm9sbGVyL3Jpc2N2LGNwdS1pbnRjLnlhbWwpLCBlYWNo
IGVudHJ5IHdvdWxkIHBvaW50IHRvIGEKZGlmZmVyZW50IGNvbnRyb2xsZXIgKHVubGVzcyBpZiB0
aGlzIGlzIHJlYWxseSBhIHNpbmdsZSBoYXJ0CmNvbmZpZ3VyYXRpb24pLgoKVGhpcyBiaW5kaW5n
IGlzIG5lYXJseSBlcXVhbCB0byB0aW1lci90aGVhZCxjOTAwLWFjbGludC1tdGltZXIueWFtbCAs
CmV4Y2VwdCB0aGF0IGl0J3MgZm9yIGFub3RoZXIgcHJpdmlsZWdlIGxldmVsICh0aHVzIGRpc3Bh
dGNoaW5nIHRvIGRpZmZlcmVudApDUFUgSU5UQyBJRHMpLgoKVGhhbmtzLApJY2Vub3d5Cgo+IAo+
IEJlc3QgcmVnYXJkcywKPiBLcnp5c3p0b2YKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcmlzY3YK
