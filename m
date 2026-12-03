Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA975606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 15:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DlKjIn2K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awvyo+bb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O0DcJqsZWNieb7iuGKwqNg3gV0QBNiIlR9bI8xcEFhA=; b=DlKjIn2KBhI9U344j3mQ9OpBfW
	ePOMOMhq6H1YI6WALq2W9HgNaaLlqrANP3MyzRWAWtgrsXeyA/cseuhkj1OTB44XsrqlU2zySMpV9
	BqS3r4g8uruLdAmiflJgO9v0R+zdmR8PZvpLwB6cSG2ocBOl1gilliEM7D427/MhI3kmTht3QdHI/
	/rU6zxcpRMi/Ce/7OXdHCiSIPGMBnbdW4knJ18yGc2fazm0K9CcD9WmEGWpz0yqMlqR/b7LYcTlUG
	qDwf5lSA7ek/WbFSMSvCKOWW3BdQmjZZNzt74iudDc62G4UQLavdMSlwBNLtNfaqo9x6ehfaFNGMl
	Uoy6wMYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8N0-0000000F41x-29Mo;
	Thu, 03 Dec 2026 15:05:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Mz-0000000F41h-0AKd
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 15:05:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55BCA61EEF;
	Thu,  3 Dec 2026 15:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA6E1F000C1;
	Thu,  3 Dec 2026 15:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310312;
	bh=LBLArspjjhJCpZLMKUxmpvZu/nBWpgLXAzGbzPGVe88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=awvyo+bb3eYdCUPehtiRLFI1BhUumASjddLdmt1bg1rsaTUu7WivvsnIRz8+0huAE
	 OvkJFkrSSNlMefNkzUScSpqrdie+w+crsJhq140FuJ9qSfK/QP4bKjEzdmfkhRPXQx
	 BK1l/EQYRUPL0nBnXZwOCYHPs2WDspONh2VUitStETvuon6c0ZMqUGDT02Mvs3rXlt
	 e2ZG5OblcbFex7Pc9lB0zovbxm+CDUQNX8E6KNoP+pzM0RJUUqZ7coWS2unzv5P175
	 GdFfmh9sNJMuP9D5ZvS41z9ePpk4VdmphyvjeKP5owVEQ0q43Opc04853QQLGEZoQF
	 MZuKfjP2Z/4Rg==
Date: Thu, 3 Dec 2026 15:05:06 +0000
From: Lee Jones <lee@kernel.org>
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <apatel@ventanamicro.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-riscv@lists.infradead.org,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Rahul Pathak <rahul@summations.net>
Subject: Re: [PATCH 03/10] mailbox: riscv-sbi-mpxy: Protect per-CPU shmem
 access with irqsave
Message-ID: <20261203150506.GK98551@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
 <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
 <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAwMyBEZWMgMjAyNiwgUmFodWwgUGF0aGFrIHdyb3RlOgoKPiBPbiBUaHUsIERlYyAz
LCAyMDI2IGF0IDE6NTnigK9QTSBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPiB3cm90ZToKPiA+
Cj4gPiBUaGUgU0JJIE1QWFkgaGVscGVycyBldmFsdWF0ZSB0aGlzX2NwdV9wdHIoJm1weHlfbG9j
YWwpIGJlZm9yZSBjYWxsaW5nCj4gPiBnZXRfY3B1KCksIGFsbG93aW5nIENQVSBtaWdyYXRpb24g
YmV0d2VlbiBjb21wdXRpbmcgdGhlIHBlci1DUFUgcG9pbnRlcgo+ID4gYW5kIGRpc2FibGluZyBw
cmVlbXB0aW9uLiAgVGhleSBhbHNvIGxlYXZlIGxvY2FsIGludGVycnVwdHMgZW5hYmxlZAo+ID4g
d2hpbGUgdXNpbmcgdGhlIHBlci1DUFUgc2hhcmVkIG1lbW9yeSBidWZmZXIsIGFsbG93aW5nIGEg
aGFyZGlycSBjYWxsZXIKPiA+IChzdWNoIGFzIG1ib3hfc2VuZF9tZXNzYWdlKCkgb3IgbXB4eV9t
Ym94X21zaV93cml0ZSgpKSB0byBjbG9iYmVyIHRoZQo+ID4gc2hhcmVkIG1lbW9yeSBidWZmZXIg
bWlkLW9wZXJhdGlvbi4KPiA+Cj4gPiBVc2UgZ3VhcmQoaXJxc2F2ZSkoKSBhY3Jvc3MgYWxsIHBl
ci1DUFUgc2hhcmVkIG1lbW9yeSBoZWxwZXJzIGFuZCBmZXRjaAo+ID4gdGhpc19jcHVfcHRyKCZt
cHh5X2xvY2FsKSBpbnNpZGUgdGhlIElSUS1kaXNhYmxlZCBzZWN0aW9uLgo+ID4KPiA+IEZpeGVz
OiBiZjMwMjJhNGViMTEgKCJtYWlsYm94OiBBZGQgUklTQy1WIFNCSSBtZXNzYWdlIHByb3h5IChN
UFhZKSBiYXNlZCBtYWlsYm94IGRyaXZlciIpCj4gPiBDbG9zZXM6IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9idWcvbGludXgtZDJjMWVlZmUtNDc3Ny00YWQ2LTk0YzUtNTA0ZTM0N2YzYWRkCj4gPiBD
Yzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+ID4gU2lnbmVkLW9mZi1ieTogTGVlIEpvbmVzIDxs
ZWVAa2VybmVsLm9yZz4KPiA+IC0tLQo+ID4KPiAKPiBUaGlzIHBhdGNoIGlzIG5vdCBuZWVkZWQg
YXMgaXRzIGJlaW5nCj4gYWxyZWFkeSB0YWtlbiBjYXJlIGJ5IGVhcmxpZXIgcGF0Y2ggc2VudAo+
IGJ1dCBub3QgeWV0IG1lcmdlZCAtCj4gaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL3BpcGVy
bWFpbC9saW51eC1yaXNjdi8yMDI2LU5vdmVtYmVyLzEwNDAzNC5odG1sCgpOb3RlZC4gIFRoYW5r
cyBmb3IgbGV0dGluZyBtZSBrbm93LgoKLS0gCkxlZSBKb25lcwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
