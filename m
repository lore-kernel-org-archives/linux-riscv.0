Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A8A606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 12:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ipN+NNiN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=EXbTxAq4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:Date:From:Cc:In-Reply-To:
	Message-Id:Mime-Version:Subject:To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SGBex3wJOMGMEHCcJpkYnOxm+3L4TSwGiNznegCKGF0=; b=ipN+NNiNrFUlJ9/C1Pa6ph0Cex
	ex8wfvK5VHeRhMgY4JOC3Dnwh2Vih0lQiMioarnIyy6V5jheU4UW4W0GmwgIKznReRXevw9WoF6co
	k/NcoG2CWGErF8NZgl9kvXrdfvV72TJmFibe/rmW0wtgC4/2Dg5+fR/3xSrxGBh1F1XlYMf9lQzEo
	MJEGvTQGmq3olz9DJDVe3ZZ2GIEDyz/wZcGaAJlCeL1mpWiIJ17120mgIPWhoe8LGYPS+HP0Lt7Jg
	/gre8UbiPr7QFjvy/IKj7lPAzgB/Wtc12s62V0ue554U8u3pQqw+jufsohtVagVGZSReAJ4hv3LTG
	+DAOdPDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh48v-0000000GLLK-1ClS;
	Fri, 25 Dec 2026 12:11:29 +0000
Received: from va-2-35.ptr.blmpb.com ([209.127.231.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh48r-0000000GLKo-3fwU
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 12:11:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1798200679; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=aMfiCbFleXImObe8LdKISjGS/Vfr6Np+Ni/S/ATEgng=;
 b=EXbTxAq4eGhL8ox/tUPQ1mapgivlOOUnU/vqwx6efl2omLeDlmmPsecBM2FqxNUpDkc1+C
 CuGNpjjvujik3m6e9mluGjra5lD38U8drqgvwWuu2/f6ZdMatS36ELmbMjV86uVwapdnS6
 YoAIavway8Q9NyuFuQXHlev1dSjlpnn4VN46PoJrrSACS/6DavE/z5r4johl9BGqSxAkpj
 FPaWz4fpjmziZGIdKp3xAb7FOumqqpSNnl9ZVdtFkXnzkN+tcH2W4lrzju3vGj9S0c3cx+
 hkv7mMBwoZymSY+YUiDEkxxv1PyxbUqKgLB0RgB/XFd77/AreL5Yo7U3uOx0oQ==
To: "yunhui cui" <cuiyunhui@bytedance.com>
Subject: Re: [External] [PATCH v8 1/4] riscv: Make get_insn public for instruction fault handling
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2e5d65+090107+lists.infradead.org+yang.yicong@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Message-Id: <af705779-766f-44f8-8e01-5fd9083cd0d2@picoheart.com>
In-Reply-To: <CAEEQ3w=HSrZMT9Cwo7fqctHnAErsBLA3dKNEY59f=4L8JMJB5g@mail.gmail.com>
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Fri, 25 Dec 2026 20:11:16 +0800
Content-Language: en-US
Cc: <yang.yicong@picoheart.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <linux-riscv@lists.infradead.org>, 
	<conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <gaohan@iscas.ac.cn>, <jszhang@kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Date: Fri, 25 Dec 2026 20:11:15 +0800
References: <20261207150604.44872-1-yang.yicong@picoheart.com> <20261207150604.44872-2-yang.yicong@picoheart.com> <CAEEQ3w=HSrZMT9Cwo7fqctHnAErsBLA3dKNEY59f=4L8JMJB5g@mail.gmail.com>
User-Agent: Mozilla Thunderbird
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_041126_132561_8AED2AE6 
X-CRM114-Status: UNSURE (   9.11  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMi8yNSAxNjo0NywgeXVuaHVpIGN1aSB3cm90ZToKPiBIaSBZaWNvbmcsCj4gCj4g
T24gTW9uLCBEZWMgNywgMjAyNiBhdCAxMTowNuKAr1BNIFlpY29uZyBZYW5nIDx5YW5nLnlpY29u
Z0BwaWNvaGVhcnQuY29tPiB3cm90ZToKPj4KPj4gQ3VycmVudGx5IHR3byBwbGFjZXMgKHZlY3Rv
ciBhbmQgbWlzYWxpZ25lZCBsb2FkL3N0b3JlKSBuZWVkCj4+IHRvIGdldCBmYXVsdCBpbnN0cnVj
dGlvbnMgZm9yIGhhbmRsaW5nIGFuZCB0aGV5IGltcGxlbWVudCB0aGUKPj4gZnVuY3Rpb24gc2Vw
YXJhdGVseS4gVGhpcyBpcyBhIGNvbW1vbiBmdW5jdGlvbiBzbyBtYWtlCj4+IGdldF9pbnNuKCkg
cHVibGljIGluIGFzbS9pbnNuLmggZm9yIGRvaW5nIHRoaXMgam9iIHRvIG1ha2UgaXQKPj4gbGVz
cyBmcmFnaWxlIGFuZCBpbXByb3ZlIHRoZSBtYWludGFpbmFiaWxpdHkuCj4+Cj4+IEFsc28gZml4
IGEgYnVnIHRoYXQgQm8gR2FuIG5vdGljZWQ6IGdldF91c2VyKCkgaXMgaW5zdWZmaWNpZW50Cj4+
IGluIHRoaXMgY2FzZSBzaW5jZSBpdCdzIHBvc3NpYmxlIGZvciB0aGUgaW5zdHJ1Y3Rpb24gc2Vn
bWVudAo+PiBtYXBwZWQgYXMgZXhlY3V0ZS1vbmx5IGFuZCBnZXRfdXNlcigpIGRvZXNuJ3QgaGF2
ZSBwZXJtaXNzaW9ucwo+PiB0byBsb2FkIGl0LiBUaGUgYXJjaGl0ZWN0dXJlIHByb3ZpZGVzIHNz
dGF0dXMuTVhSIGZvciBoYW5kbGluZwo+PiB0aGlzIHNvIHNldCBNWFIgd2hlbiByZWFkaW5nIHVz
ZXJzcGFjZSBpbnN0cnVjdGlvbi4gQWxsb3cgdGhlCj4+IHBhZ2UgZmF1bHQgZnJvbSBnZXRfaW5z
bigpIG9uIGV4ZWN1dGUtb25seSBwYWdlIGFzIHdlbGwuCj4+Cj4gCj4gQ291bGQgeW91IGFkZCBh
IHByZXAgcGF0Y2ggaW4gdGhlIG5leHQgcmV2aXNpb24gdG8gY2xlYXIgcC0+dGhyZWFkLnN1bQo+
IGluIGNvcHlfdGhyZWFkKCk/IEEgY2hpbGQgY2FuIGluaGVyaXQgYSBzdGFsZSBTUl9TVU0gYml0
IGZyb20gaXRzIHBhcmVudAo+IGFuZCByZXN0b3JlIGl0IG9uIGl0cyBmaXJzdCBzd2l0Y2gtaW4u
IFRoaXMgcHJlZGF0ZXMgdGhlIHNlcmllcyBhbmQKPiBnb2VzIGJhY2sgdG8gNzg4YWE2NGMwMWYx
ICgicmlzY3Y6IHNhdmUgdGhlIFNSX1NVTSBzdGF0dXMgb3ZlciBzd2l0Y2hlcyIpLgo+IAoKSXQg
bG9va3MgbGlrZSB0aGlzIGNhbiBoYXBwZW4gaW4gdGhlIHZlY3Rvcml6ZWQgdW5zYWZlX2NvcHlf
e2Zyb20sIHRvfV91c2VyKCkKcGF0aCwgd2hlcmUgYSB0YXNrIG1heSBiZSBzY2hlZHVsZWQgb3V0
IHdpdGggU1JfU1VNIHNldC4gSSdsbCBpbmNsdWRlIHlvdXIgZml4CmluIHRoZSBzZXJpZXMgYW5k
IHJlYmFzZSBteSBwYXRjaGVzIG9uIHRvcCBvZiBpdC4KCnRoYW5rcy4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
