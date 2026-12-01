Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306C5606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0nVwN/dH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UMumtKlR1cSy+339J/hx5Bk+u6fSlMVM1r6kKFO00/Q=; b=0nVwN/dHEtUW49n2lxRz68lc+3
	yibES3L1jp1LE6bsKb+Ga1/8U9fd5gZ16pMAqClbjbvQFbrRNEQ46O1lxIHVQO2+S9EX0EhdktFyJ
	hzXkwOgYan1nrS4Z1x7W5j/koaebtuqsiD5gwBYVfgPAuQ83uIwcDdd1PyHxgAt9lp9CA7f7jqANV
	4qk/YaLtYgyG2N7QeGBhUprLf3IYaZ+L4jIOZqWawKV0I+n3Ba7HLSXbJJvGABAefYx1a+tQfCcFH
	YzxLDB5mHVcxBrToSN2ECgxOlwhqvo6nrFF6fztSl726+go3mvTYj+nePYaQmHO3ndM9Ttk2LBNYN
	znASjn7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVft-00000009UQB-3MAD;
	Tue, 01 Dec 2026 21:46:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVfs-00000009UPu-2Cos
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 21:46:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A015945027
	for <linux-riscv@lists.infradead.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8334C1F00898
	for <linux-riscv@lists.infradead.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161567;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K3fTBgFEeoiUqz4c5A5Iyko6PMvXI88r0IjL063lm7fued40mbXWdvLqWGi24XEwG
	 4/BcNKCei3ms8Wjc/Ny+zpVsM7lYP9QzZnC6FDN1Oxtqhjpqf5UP2Apy9TaM6UWDND
	 tw7yn40vV9Fgm2blws7hSyKPVl6k/u4+lzVQktCC7OHJN4qEQr0BILHivG8uov/MaF
	 nxIi65ybJpkceVwdMnwN5R4FhfAHzpgp6WEf3u2BpJ9y4CtMSKmCWmm6bZzDoFiAXZ
	 /4x8BD8E0L7XuHN0GttAKtyd53zGGm/nXSUT8EQuN0O2gs4SYbJduAI3ohSOqF0jrE
	 4rorD9VQpg78A==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949dcf80821so862319885a.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 13:46:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjBfid2UtpAGvvguR8pAMhcR4H9UxwZBwCEv7V8Pu0UVU5glRy4Yn2tqbgXIrbt8+7r3n98Lyw2SXbbA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9qOZdsxu/JjBK8Sq0G5/u70AcsYO9suGUnQcIw3VJFHUbLC8Mm
	QlLVpur6Xn2KvC7pk4QDQJbRWqVmgqULvuilAFzVpS4ZWhX97/9wiGlmN1IFbGF2eIRN5M3hp9g
	bZgEbmvx6ofCdLNThI2inB+aGlxl6NgE=
X-Received: by 2002:a05:620a:448e:b0:949:673f:72b8 with SMTP id
 af79cd13be357-949bab7c484mr6588776885a.82.1796161566275; Tue, 01 Dec 2026
 13:46:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-2-song@kernel.org>
 <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
From: Song Liu <song@kernel.org>
Date: Tue, 1 Dec 2026 13:45:54 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
X-Gm-Features: Aa3M54r49r9vyLEjdDfWC1tX6EcCpBukCGA9PCKoevK80h8X1fUKb0drYHdd5N4
Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxMjo0NuKAr0FNIFBldGVyIFppamxzdHJhIDxwZXRlcnpA
aW5mcmFkZWFkLm9yZz4gd3JvdGU6Cj4KPiBPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCAwODoyMTo0
MFBNIC0wODAwLCBTb25nIExpdSB3cm90ZToKPiA+IFRoZSBuYXRpdmUgaW1wbGVtZW50YXRpb25z
IG9mIHNldmVyYWwgcHZfb3BzIGFyZSBzdGF0aWMgaW5saW5lIGZ1bmN0aW9ucwo+ID4gaW4gaGVh
ZGVycy4gcHZfb3BzIHN0b3JlcyB0aGVpciBhZGRyZXNzLCBzbyB3aXRoIENPTkZJR19QQVJBVklS
VF9YWEwgdGhlCj4gPiBjb21waWxlciBlbWl0cyBhbiBvdXQtb2YtbGluZSBjb3B5IG9mIGVhY2gg
b25lLCBhbmQgcHZfb3BzIGNhbGxzIGdvIHRvCj4gPiB0aGF0IGNvcHkuIFRvZGF5IHRoZXNlIGNv
cGllcyBhcmUgbm90IHRyYWNlZCBvbmx5IGJlY2F1c2UgdGhlIGlubGluZQo+ID4gbWFjcm8gaW1w
bGllcyBub3RyYWNlLgo+ID4KPiA+IFNvbWUgY2FsbGVycyBvZiB0aGVzZSBoZWxwZXJzIG11c3Qg
bm90IGJlIHRyYWNlZDoKPiA+IHJlc3RvcmVfcHJvY2Vzc29yX3N0YXRlKCkgaXMgbm90cmFjZSBh
bmQgcnVucyBkdXJpbmcgcmVzdW1lLAo+ID4gX19zd2l0Y2hfdG8oKSBpcyBfX25vdHJhY2VfZnVu
Y2dyYXBoLCBhbmQgYXJjaC94ODYva2VybmVsL2NwdS9jb21tb24uYwo+ID4gYW5kIGFyY2gveDg2
L2tlcm5lbC90c2MuYywgd2hpY2ggY2FsbCBzZXZlcmFsIG9mIHRoZW0sIGFyZSBidWlsdAo+ID4g
d2l0aG91dCAtcGcuCj4gPgo+ID4gTWFyayB0aGVzZSBoZWxwZXJzIG5vdHJhY2UgZXhwbGljaXRs
eSwgbGlrZSBuYXRpdmVfd3JpdGVfbXNyKCkgYW5kCj4gPiBuYXRpdmVfd3JpdGVfbXNyX3NhZmUo
KSBhbHJlYWR5IGFyZSwgc28gdGhleSBzdGF5IHVudHJhY2VkIGlmIGlubGluZSBubwo+ID4gbG9u
Z2VyIGltcGxpZXMgbm90cmFjZS4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UuCj4KPiBJIG11c3Qgc2F5
Li4gSSBoYXRlIHRoaXMgd2l0aCBhIHBhc3Npb24uIFRoaXMgaXMgdW5tYWludGFpbmFibGUgZ2Fy
YmFnZS4KCkZvciB0aGVzZSBoZWFkZXIgZmlsZXMsIHNoYWxsIHdlIGp1c3Qgcy9pbmxpbmUvX19h
bHdheXNfaW5saW5lL2c/CgpUaGFua3MsClNvbmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcmlzY3YK
