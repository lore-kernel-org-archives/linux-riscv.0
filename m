Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5FC606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 12:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=USQUB6Wr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PESdglFU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=45wCju5vWMdUl0w2pdDMJ5m2b/EPWosqR8C9KO3HSUg=; b=USQUB6Wrv3NS87/KhY3pWBSawa
	odYMYuOQ1g+9+ckFHYxgVAehvqXKGeqwcndRZf/VpXW/0+eOqJ65r8cP0hqbG/4GBgoCe07CNAj5F
	SWgk8IVYIXOCf66UDQfgQfGuhw4tRKAaaQUc67b7Kl5elojn0ZBCDvkk0uB2LYaVEHsW91W/wsMiT
	hZ0/oSCRzTPBqI/Zykty+vl1Ooi7bqv1y0CsnZGwoT9aVgDx9otQ/PiA+Na6GPaN60T6TFFJKkH5v
	3Z9+YukhSpaDFy+DHAirXei182KxMt+FP+JbkIZInHjl7JNhHso2L+LU7dd6t7nNrofDJ1T44HF9p
	drOFEcwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjm4-0000000BWCf-2PR5;
	Wed, 02 Dec 2026 12:49:28 +0000
Received: from out28-74.mail.aliyun.com ([115.124.28.74])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjm1-0000000BWAV-1qB7
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 12:49:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796215753; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=CVhVKfhNc3ItyKcdcNH0fvbVfk+xfsK/4tmWcOFKqrg=;
	b=PESdglFUBQYLXSsPVSD3J4oNIkSHbW4iZOWkuvKeHSCwEBARADuLfuMmppLWDipPSRa1Qfevt9ioyT4opmg3YV+f2793qoF7N6xzQxoObF5gDTZtUIOS6KWyIdQUwVYxqM4Ij8rBhgunArlk2DiELOK3RV9ZElr6gGYWbETZQHs=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.05745894|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.230421-0.00306398-0.766515;FP=13822528812231646992|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kF..r0t_1796215751;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kF..r0t_1796215751 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 20:49:12 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	x86@kernel.org,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-arch@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 1/5] vdso: Provide a sanitized subset of UAPI types
Date: Wed,  2 Dec 2026 20:49:10 +0800
Message-ID: <20261202124910.63701-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <19a9e94d-0ff4-4461-b3e9-e5b40ef03ceb@message-id.t-8ch.de>
References: <20261201102410.44071-1-fangxy@xiaopeng.com> <19a9e94d-0ff4-4461-b3e9-e5b40ef03ceb@message-id.t-8ch.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_044925_939856_5FACD925 
X-CRM114-Status: GOOD (  14.42  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0wMSAxMjoyODoyNyswMTAwLCBUaG9tYXMgV2Vpw59zY2h1aCB3cm90ZToKPiBJ
IGFtIHJlYWxseSBub3QgYSBmYW4gb2YgYWxsIHRoZSBkdXBsaWNhdGlvbi4KCkZhaXIgZW5vdWdo
LCBjb25zaWRlciB0aGUgc2VyaWVzIHdpdGhkcmF3bi4KCj4gSXQgd291bGQgYmUgbXVjaCBuaWNl
ciBpZiB3ZSBjYW4gYXZvaWQgcHVsbGluZyBpbiB0aGUgbm9uLVVBUEkgaGVhZGVycwo+IHdoZW4g
YnVpbGRpbmcgdGhlIHZEU08uIChBbmQgaGF2ZSBhIGNvbXBpbGUtdGltZSBjaGVjayBlbmZvcmNp
bmcgdGhpcykKCkFncmVlZCwgdGhhdCBpcyB3aGVyZSBJIHdhbnQgdG8gdGFrZSB0aGlzIHRvby4K
Cj4gTWF5YmUgeW91IGNvdWxkIHN0YXJ0IGJ5IGNoaXBwaW5nIGF3YXkgb24gdGhlIGhlYWRlciBk
ZXBlbmRlbmN5IGNoYWlucwo+IHB1bGxpbmcgaW4ga2VybmVsIGhlYWRlcnMgZnJvbSB0aGUgdkRT
TyBidWlsZHMuIFRoZXNlIHdpbGwgbmVlZCB0byBnbwo+IGF3YXkgaW4gYW55IGNhc2UuIEFuZCB3
aGVuIHRoZXkgYXJlIGdvbmUgdGhlIHByb2JsZW0gd2lsbCBoYXZlIGJlY29tZQo+IHNpbXBsZXIg
YW5kIGVhc2llciB0byBkaXNjdXNzLgoKVGhhdCBpcyB3aGVyZSBJIGFtIHN0YXJ0aW5nLiBBIGZp
cnN0IHBhc3Mgb3ZlciB0aGUgeDg2IGJ1aWxkIHN1Z2dlc3RzCnRoYXQgdGhlIHZEU08gc291cmNl
cyBpbmNsdWRlIG9ubHkgYSBoYW5kZnVsIG9mIGtlcm5lbCBoZWFkZXJzCmRpcmVjdGx5OyBtb3N0
IG9mIHRoZSByZXN0IGFycml2ZXMgYmVmb3JlIHRoZSBmaXJzdCBzb3VyY2UgbGluZSBpcwpwYXJz
ZWQsIGZyb20gdGhlIHRocmVlIC1pbmNsdWRlIGZpbGVzIGFuZCAtRF9fS0VSTkVMX18gaW4gdGhl
IHZEU08KY2ZsYWdzLiBUaGUgdWFwaS8gcHJlZml4IGF2b2lkcyBpbmNsdWRlL2xpbnV4LyBidXQg
bm90IHRoZSBhc20KaGVhZGVycy4gSSB3aWxsIHJlcG9ydCBiYWNrIG9uY2UgdGhlIHg4NiBzaWRl
IGlzIGNsZWFyZXIuCgo+IFNvIHRoaXMgdHlwZSBpcyBicm9rZW4gb24geDMyIG5vdz8gSSBhbSBh
d2FyZSB0aGF0IHdlIGRvbid0IHJlYWxseSBidWlsZCB0aGUKPiB4MzIgYW55d2F5cyBhbmQgeDMy
IGlzIG9uIGl0cyB3YXkgb3V0LiBCdXQgdGhpcyBpcyBhIHZlcnkgYnJpdHRsZSBwYXR0ZXJuLgoK
Tm90aGluZyBpcyBicm9rZW4gdG9kYXk6IHRoZSB4MzIgdkRTTyBvYmplY3RzIGFyZSBvYmpjb3B5
J2QgZnJvbSB0aGUKLW02NCBvbmVzLCBzbyBfX2tlcm5lbF9sb25nX3QgcmVzb2x2ZXMgdG8gYSA2
NC1iaXQgbG9uZyBvbiBib3RoIHNpZGVzLgpZb3UgYXJlIHJpZ2h0IGFib3V0IHRoZSBwYXR0ZXJu
LCB0aG91Z2guIElmIHRoZSB0eXBlIGlzIGV2ZXIgdGFrZW4gZnJvbQp0aGUgVUFQSSBoZWFkZXIg
aW5zdGVhZCBvZiBhIGxvY2FsIGNvcHksIHRoZSBndWFyZCBzaG91bGQgZ28gd2l0aCBpdC4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2
IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
