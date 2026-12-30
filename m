Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26CD606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 13:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L7uLec8+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktwnmSEQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gXvjn42Fq8RNis0xCVf+85nMqYGC6/5adH1pZjlXEvI=; b=L7uLec8+n4zYxjzA4Ncd3HPtN9
	4vm5NsvkCbeTbeZY8FWjBkGt4HG4SE8y+AXyVF9KsThuOhgy3Mn0dCC1AhPx6FUfXbWosmApDPkog
	ZdT+Yw8mDxopZVRh1z49X7lWHd43JCrphmS9xKRVqr4vhDjnKTGGZukaC2EgGKfyFlh2EyaAy6WDs
	1KOh4uTsSkiv5sZn9EyhqVkq9+DmVsvA9drfWrHJKuJC5Pp9LpUdcartJgs5vb3I7w04213NAdzsK
	fBqOoFwiF14hJGzCu2vEsx4fEvBxJ4cSeOkPBrU7up9c0BLRG4Ht515+wPM+Rc/d+pPc0D1Dz40xs
	dHpCn7tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitw3-00000005nVa-38Lp;
	Wed, 30 Dec 2026 13:41:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitw3-00000005nVL-0Kic
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 13:41:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 726F94470A
	for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 13:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 596C51F00936
	for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 13:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638106;
	bh=wrg1gtIjDOHboa7ngArd3YcgSKL1flgL1gVZZ9Cx/go=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ktwnmSEQomzzD2zo8s9hhB2t1BLRZU+pzxFZZNPLh9qVzOd1dcWJD/ol7ZrjIHKLT
	 d6Zh3jaw/n64nCctA4SqLL5MNwNx16p72/uUOXoiUzdiNrtPg/kWLJpZwmfB0pgMPV
	 fGgHMBCrhWSxGCGjsFNQTp/D1HDkzSRet/pn4J3eDb2kq0Lf7HxceU04NqQY7VM1gG
	 yPFzj5L36tbGxDmUwfeBsACx8Kj+Wvi4oGgIE7TE1J1BEIvEuWhFLp9VVN/4rrA6df
	 hC98zJgQVNDDGPLfQhXpQtFGapCQjcXh9hxinaLtXeRonvJhIDGEqlXbZyJfZ6Anxm
	 hxcx4IafhsYEQ==
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4652084f8f.0
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 05:41:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFMJIdap5XYeMnp9bzMgAy5PrQMpk8bzzHsv0ZYfecZIYqLFsFzRx4RrpA4XP0iG+Nn2YLNgu7L51QJqg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG7lVmH9oQBptgeSSqqUzd8FZjuW1mJdqEBGrCLQAyO/pYnKt+w
	Lu2HtAWbx1bKeHxY3XZN8pEw/xcBJzA12nu7ra/U3dlzOHDy6NQhmY64V9iZem4/bU40BFz948b
	XDvA2xuA5NRpthjXVjkDWmNQYpV+aDmo=
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id
 ffacd0b85a97d-4f13f54033emr35439368f8f.42.1798638104728; Wed, 30 Dec 2026
 05:41:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev> <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
In-Reply-To: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 30 Dec 2026 21:41:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS_1OzXXFGmQfWipPvFjnt_X2zr9VaqdDuwZpziVpOq5w@mail.gmail.com>
X-Gm-Features: Aa3M54qZTSpM1PS5qbK4ydas9y8VkZEfWta2T4gM9f6mWm4gvgaRXQcSSgBxOCM
Message-ID: <CAJF2gTS_1OzXXFGmQfWipPvFjnt_X2zr9VaqdDuwZpziVpOq5w@mail.gmail.com>
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
Cc: muchun.song@linux.dev, akpm@linux-foundation.org, alex@ghiti.fr, 
	anup@brainfault.org, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	david@kernel.org, jszhang@kernel.org, kvm-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, palmer@dabbelt.com, pjw@kernel.org, 
	rppt@kernel.org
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

T24gV2VkLCBEZWMgMzAsIDIwMjYgYXQgOTozNOKAr1BNIEZhbmd5dSBZdSAoWHVhblRpZSkKPGZh
bmd5dS55dUBsaW51eC5hbGliYWJhLmNvbT4gd3JvdGU6Cj4KPiBUaGFua3MgZm9yIHlvdXIgZmVl
ZGJhY2suCj4KPiA+RG8geW91IGhhdmUgYW55IHBlcmZvcm1hbmNlIGRhdGEgdG8gc3VwcG9ydCB0
aGlzPyBBcyBhIGRpc3RyaWJ1dGlvbgo+ID52ZW5kb3IsIGl0J3MgaGFyZCB0byBkZWNpZGUgd2hl
dGhlciB0byBlbmFibGUgYSBidWlsZC10aW1lIGNvbmZpZwo+ID50aWVkIHRvIHNwZWNpZmljIGhh
cmR3YXJlIGJlaGF2aW9yLCBzaW5jZSBpdCBicmVha3MgdGhlIGdlbmVyaWMgbmF0dXJlCj4gPm9m
IGEgZGlzdHJvIGtlcm5lbC4KPiA+Cj4KPiBJIGRvbid0IGhhdmUgcGVyZm9ybWFuY2UgZGF0YSBm
cm9tIHJlYWwgaGFyZHdhcmUgeWV0LiBJIGhvcGUgdG8gZ2V0Cj4gYWNjZXNzIHRvIHN1aXRhYmxl
IGhhcmR3YXJlIGluIHRoZSBmdXR1cmUgdG8gZXZhbHVhdGUgdGhlIHBvdGVudGlhbAo+IHBlcmZv
cm1hbmNlIGdhaW5zIGZyb20gdGhpcyBvcHRpbWl6YXRpb24uCj4KPiA+SWYgdGhlIHdvcnN0IGNh
c2Ugb24gdW5zdXBwb3J0ZWQgaGFyZHdhcmUgaXMgc2ltcGx5IG5vIGJlbmVmaXQgKG5vCj4gPnJl
Z3Jlc3Npb24gb3IgZnVuY3Rpb25hbCBpc3N1ZXMpLCB3aHkgbm90IGp1c3QgZW5hYmxlIGl0IGJ5
IGRlZmF1bHQ/Cj4gPk90aGVyd2lzZSwgaWYgaXQgY2FuIGh1cnQgY2VydGFpbiBpbXBsZW1lbnRh
dGlvbnMsIGhhbmRsaW5nIGl0IGR5bmFtaWNhbGx5Cj4gPmF0IHJ1bnRpbWUgKGUuZy4sIHZpYSBh
biBleHRlbnNpb24gb3IgZXJyYXRhKSB3b3VsZCBiZSBtdWNoIGJldHRlcgo+ID50aGFuIGFkZGlu
ZyBhIGRlZmF1bHQtb2ZmIEtjb25maWcuCj4gPgo+Cj4gUmVnYXJkaW5nIHRoZSBLY29uZmlnIG9w
dGlvbiwgdGhlIFJJU0MtViBQcml2aWxlZ2VkIEFyY2hpdGVjdHVyZSwKPiBTZWN0aW9uIDExLjEu
My4xLCBBZGRyZXNzaW5nIGFuZCBNZW1vcnkgUHJvdGVjdGlvbiBbMV0sIHN0YXRlcyB0aGF0Ogo+
Cj4gICAiRm9yIG5vbi1sZWFmIFBURXMsIHRoZSBnbG9iYWwgc2V0dGluZyBpbXBsaWVzIHRoYXQg
YWxsIG1hcHBpbmdzCj4gICBpbiB0aGUgc3Vic2VxdWVudCBsZXZlbHMgb2YgdGhlIHBhZ2UgdGFi
bGUgYXJlIGdsb2JhbC4gTm90ZSB0aGF0Cj4gICBmYWlsaW5nIHRvIG1hcmsgYSBnbG9iYWwgbWFw
cGluZyBhcyBnbG9iYWwgbWVyZWx5IHJlZHVjZXMgcGVyZm9ybWFuY2UiCj4KPiBTZXR0aW5nIHRo
ZSBHIGJpdCBpbiBhIG5vbi1sZWFmIFBURSBpcyBhbHJlYWR5IGRlZmluZWQgYnkgdGhlCj4gYXJj
aGl0ZWN0dXJlIGFuZCBkb2VzIG5vdCByZXF1aXJlIGFuIGFkZGl0aW9uYWwgSVNBIGV4dGVuc2lv
bi4KQWdyZWVkLiBJIGRvbid0IHNlZSBhIG5lZWQgZm9yIGEgc2VwYXJhdGUgS2NvbmZpZyBvcHRp
b24gaGVyZS4gV2UKc2hvdWxkIHNldCB0aGUgRyBiaXQgaW4gbm9uLWxlYWYgUFRFcyB1bmNvbmRp
dGlvbmFsbHkgZm9yIHNoYXJlZAprZXJuZWwgbWFwcGluZ3MuIElmIGFueSBoYXJkd2FyZSBpc3N1
ZXMgYXJpc2UsIHdlIGNhbiBoYW5kbGUgdGhlbQp0aHJvdWdoIHRoZSBleGlzdGluZyBlcnJhdGEg
ZnJhbWV3b3JrLgoKPgo+IEZvciBpbXBsZW1lbnRhdGlvbnMgdGhhdCBkbyBub3QgdGFrZSBhZHZh
bnRhZ2Ugb2YgdGhlIEcgYml0IGluCj4gbm9uLWxlYWYgUFRFcyB0byByZXVzZSBjYWNoZWQgcGFn
ZSB0YWJsZSBlbnRyaWVzIGFjcm9zcyBBU0lEcywgSQo+IHdvdWxkIGV4cGVjdCB0aGlzIGNoYW5n
ZSB0byBoYXZlIG5vIGZ1bmN0aW9uYWwgaW1wYWN0IG9yIHBlcmZvcm1hbmNlCj4gcGVuYWx0eS4K
Pgo+IEdpdmVuIHRoYXQsIEknbSBpbmNsaW5lZCB0byBkcm9wIENPTkZJR19SSVNDVl9OT05MRUFG
X0cgYW5kIGVuYWJsZQo+IHRoaXMgb3B0aW1pemF0aW9uIHVuY29uZGl0aW9uYWxseSBmb3IgdGhl
IHNlbGVjdGVkIHNoYXJlZCBrZXJuZWwKPiBtYXBwaW5ncyBvbiBSVjY0IHdpdGggYW4gTU1VLgo+
Cj4gSSdkIGFsc28gbGlrZSB0byBoZWFyIHdoYXQgb3RoZXJzIHRoaW5rIGFib3V0IHRoaXMgYXBw
cm9hY2guCj4KPiBbMV0gaHR0cHM6Ly9kb2NzLnJpc2N2Lm9yZy9yZWZlcmVuY2UvaXNhL3YyMDI2
MDEyMC9wcml2L3N1cGVydmlzb3IuaHRtbCN0cmFuc2xhdGlvbgo+Cj4gVGhhbmtzLAo+IEZhbmd5
dQo+Cj4gPlRoYW5rcywKPiA+TXVjaHVuCgotLSAKQmVzdCBSZWdhcmRzCiBHVU8gUmVuCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
