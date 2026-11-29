Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50BF606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 05:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DFwPgp2m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gJgVFS5D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eh915VYiTS/NaSsj/gAeZcKDi4eDxKC8Yhn0UYHEoN0=; b=DFwPgp2moQnCzpGKzlZcrI6SnH
	oKEs7LEWyaQL9j1jRaBYhbCukCA0kdJ5Ig7Tgk+QwRcjFHryffqPLXpM5EojN2svdksndVRVYoviM
	ezRZIUwFPih9ntPK2/4UKqF1FTzeY2KXtmoHFdvKS2Jv4+/+6MVBeKmLIC66HFbP7LVeQ+gppFKch
	8vSek6DT5DW774TIQfD8fgJi24Pvju7HueJwwzup5FnYbLHSV+SxLOCM3u4SbWUt0GA9W+Gdms0Et
	x/Vg+SU6tcq8QuZofdG4Av3ckcASI/dX1F1l3p/rxDmftwQz+YK5MVwnrrM0kPW+6A9JWCQeAv+hT
	o2Ozziww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXSL-00000001bKi-2qu3;
	Sun, 29 Nov 2026 05:28:09 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXSJ-00000001bJz-2B5P
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 05:28:08 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-49412eb1474so6171343f8f.3
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 21:28:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930085; cv=none;
        d=google.com; s=arc-20260327;
        b=hwx6ATWQPkZyHeR8Nhxpc3HtPkAl7w69Vox71rxYU1ACxBFptNjzJpWTWiW4oQlyjB
         tYlb+4PItJaBoG0Z7R6ftxdfw910/aczdiIxZw0p9wWTydftQmy/E4z2cQpdA58NyRWn
         47IVfid6EXgOgoNwRmOKUEALkk/rvMqXwYQLhuYCHCRNonH94Vstjl9xQN7ScKcgDYZU
         5YldMMcBronpvKFl6vvylOceLdHHVw4ve+AsAeDksd7rg57M5dz1LIXrx1j/etkPIOAj
         54vzpoyOq+VfQAFk4sFP0OYz2PQ/IeXbNET+vNt44X5DUeu01+mIKnaE9OQMhmKEAYJL
         +KHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        fh=LQVMM2q8Yvp2eS+gGYDBWAqgyqlZxzM0qTkuJvCByUQ=;
        b=qmPEJEQ8Fu8ZAoguAHMm+RtQ8vP0mkut0zL6glfFdlh0ZsYJlCXST7IcluGz+f9ILJ
         oHU1Q1nJFquW+G/qtJnMNS/KnpAAwM2fwqN7jY/o2aey7D5OnK0JwauNQCy0y3aUfYL0
         Y5T4e4MQ64QtSMFCg3o61CbHwSl3TyyqS7LQXKyJyRVjO2T1T8zZ9PyEx+dYErfCMFF6
         YkVgqfYZght1bk0a0H3GdPzSaL0UYpz3KBoJ2cxNhemBv4IF5Vy6Ws5iOsZEyOEKdNDL
         DsQ0cMA+8kNSTQFe4DzTTLipdDDUcFuXhN8b9uJ6SZxOKp90UYF1P/IY0gQp8uzbuPBH
         jysg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795930085; x=1796534885; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=gJgVFS5DKS81bDlQNBtwvbT7xCnyd2BsbZ7v5nqqKcmz2wlRMJgcejXffXI/FkCQzR
         u6aRxKGI9qbhYscP01vi70TesYcj4DLibP0aRTFept9QfXaNmSIC3ahBPbVNOOGea+8H
         YugdGtOc3QwvoJT/hhu1C0cc84AqCixQMRI9mk3gI8Wa9+wbaC/r9yVu63at4vZwRKWm
         YGRQz+xgvKclgjHrzJf+j4qZKxL/hHWulagRDEL9Wr8YNMsu2fgaRte3kyajnv4a3kAR
         XdEl2SfPGxlmqcvRZPlstO6GWWbIwSwGTMzc6iKQFILy0ZN9xXM1S9IVhk1DY0m5WSsV
         VrBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930085; x=1796534885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=RAbB23rWc5qvpxHtN7V7JaPutLgKctYmTiHKUHEQb3kwfBDiCQmkPad/HWi/A3XEWy
         6LlkVJVB+KbbKZbaHZq21Il0qnEyW3WafCjEQohorbUeb1Z1JN3EKRcnW1MGjfs2xgPY
         XX2fFbzafibhTyMKXTr5a8I4xkIsuFeH7LH+WPiKhujBkg7d7DKFsuPD+jcE2rJSNVD6
         P1xFk6fmKYMMO72UG6bukRPr8J2wG62bOfQ+Cdh2an+/uFTfXd68utwKGmdo395IRfJ8
         PC1LN9PvxJpTpt8ERza/MLcJi6JhIufZQ1wzBiq4o2rM0KFlY6mTPL+QlSZK5AGIdsRm
         Ea1A==
X-Forwarded-Encrypted: i=1; AL+hErHqffim3Oc/YbJnDGTWYAx00rfazb9/PX1kIxN5qJbyVZcIJZXf7/3D8jBiipB7EuUUAxoXWSvS8A6ZOw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/PfEN1re1eYrS5R1dDNbZuBzDZeAS1AEe3cfhVSLdMcm6eWYGn
	ABuVP7zteAKl08xxUtg4M6khVeg5esXDh7PdH4I4CMSgtEwaTSZTr/6Juxd6Q+ekguJxNDIoa6j
	HZGTgaTDvzGtD+/y6rLtrIgR1+iY41wji4PWey+J7og==
X-Gm-Gg: AZFdTZcfXoEdJ2rH6xuxRtADP4dQY0qRw+Q8B9kr8i53fgLw6kSavnqUw5SU+U42Dpp
	uHMK2WqLITcOt2JnB/yB+8MuIZSKNpFhPI2/I/9cyHx5SxgGpK2PvBQ2pXLtznS5cyZi41+7vVx
	nK80ugAnRNPImKS0yjhaQIao7Y0visb4ETOZxCB82fzWW0LmrXgbyb56XyH5Wf8EV4RllHcvmzg
	BxeNvHbWH0akxSb0lrh3ZOd02wbfxWmMuR/P7eHQ9rGcVsSr9HVyhV+PMpbnwjFHl46JTNRQm/9
	zVZJH23ICrLaX0h3q9Q8czl3agt/lR76ylBDCOKu/udkSXMcjLrelX59eG9gvHPteLuzLqSR+SM
	T1tGaNt/hBUDTZzfxOktAhZ30n+ZaCTRYn9XWI24xMjNXkM1eKvg6d5wj/FvpseFqvz8IUfvi30
	UTuL0y7w/DspS/JZRj8uCpG1mQhcq/rYc8dy8g7k/5RorsEtzI//BtIfiv
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4aba58de987mr58927214f8f.0.1795930085440; Sat, 28 Nov 2026
 21:28:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
In-Reply-To: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:57:53 +0530
X-Gm-Features: Aa3M54rW7Q9V6BD_mvxCU9PzCBB7X6o8Y197f4Rn4h1YUuvvQsbebK3q5w-UfD4
Message-ID: <CAAhSdy1XFMQDja52KKYA9VOfQ313PdMSYFBPaxjXwL_rXBT-fA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] RISC-V: KVM: Preserve resident guest Vector state
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Xiaochun Yu <yxcnew@outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_212807_623591_9A2FCEF9 
X-CRM114-Status: GOOD (  23.96  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5keSwKCk9uIFR1ZSwgT2N0IDI3LCAyMDI2IGF0IDY6NTLigK9QTSBzbGFjayB1cCA8eXhj
bmV3QG91dGxvb2suY29tPiB3cm90ZToKPgo+IEZyb206IFhpYW9jaHVuIFl1IDx5eGNuZXdAb3V0
bG9vay5jb20+Cj4KPiBrdm1fYXJjaF92Y3B1X3B1dCgpIHNhdmVzIHRoZSBndWVzdCBWZWN0b3Ig
c3RhdGUgYW5kIHJlc3RvcmVzIHRoZSBob3N0Cj4gcmVnaXN0ZXIgZmlsZS4gQSBsYXRlciB2Q1BV
IGxvYWQgb24gdGhlIHNhbWUgaGFydCBzYXZlcyB0aGUgaG9zdCBhZ2FpbiBhbmQKPiByZXF1ZXN0
cyBhIGZ1bGwgZ3Vlc3QgcmVzdG9yZSwgZXZlbiB3aGVuIG5vIGhvc3QgdXNlciB0b3VjaGVkIHRo
ZSBWZWN0b3IKPiBkYXRhIHJlZ2lzdGVycyBpbiBiZXR3ZWVuLgo+Cj4gVGhpcyBSRkMga2VlcHMg
dGhlIGd1ZXN0IFZlY3RvciByZWdpc3RlciBmaWxlIHJlc2lkZW50IGFjcm9zcyBhIHZDUFUKPiBw
dXQvbG9hZCBwYWlyIHdoZW4gaXQgaXMgc2FmZSB0byBkbyBzby4gQSBtYXRjaGluZyBsb2FkIHJl
c3RvcmVzIG9ubHkgdGhlCj4gY29udHJvbCBDU1JzOyBhbGwgdW5jZXJ0YWluIGNhc2VzIHJldGFp
biB0aGUgZXhpc3RpbmcgZnVsbC1yZXN0b3JlIHBhdGguCj4KPiBUaGUgc2VyaWVzIGlzIGludGVu
dGlvbmFsbHkgY29uc2VydmF0aXZlOgo+Cj4gLSBldmVyeSBkaXJ0eSB2Q1BVIHB1dCBzdGlsbCBz
YXZlcyB0aGUgZ3Vlc3Qgc3RhdGUsIHNvIGd1ZXN0IG1lbW9yeSByZW1haW5zCj4gICBhdXRob3Jp
dGF0aXZlIGZvciBtaWdyYXRpb24gYW5kIHVzZXJzcGFjZSBhY2Nlc3M7Cj4gLSBhIHBlci1oYXJ0
IG93bmVyIHJlY29yZHMgYW4gb3BhcXVlIHZDUFUgaWRlbnRpdHksIGFuIGFsbG9jYXRpb24gY29v
a2llIGFuZCBhCj4gICBzdGF0ZSBnZW5lcmF0aW9uLCB3aXRob3V0IHJldGFpbmluZyBhIGRlcmVm
ZXJlbmNlYWJsZSB2Q1BVIHBvaW50ZXI7Cj4gLSB0YXNrIFZlY3RvciBzYXZlL3Jlc3RvcmUvZGlz
Y2FyZCwga2VybmVsLW1vZGUgVmVjdG9yIHVzZSwgcHJlZW1wdGlibGUga2VybmVsCj4gICBWZWN0
b3IgdGFzayByZXN1bWUgYW5kIENQVSBzdGF0ZSBjaGFuZ2VzIGludmFsaWRhdGUgYSByZXNpZGVu
dCBndWVzdCBiZWZvcmUKPiAgIHRoZSByZWdpc3RlcnMgY2FuIGJlIHJldXNlZDsKPiAtIHJlc2V0
LCBkaXJ0eSBzYXZlcyBhbmQgS1ZNX1NFVF9PTkVfUkVHIGFkdmFuY2UgdGhlIGdlbmVyYXRpb247
Cj4gLSBLVk1fU0VUX09ORV9SRUcgYWR2YW5jZXMgdGhlIGdlbmVyYXRpb24gYmVmb3JlIGNvcHlf
ZnJvbV91c2VyKCksIGJlY2F1c2UgYQo+ICAgcGFydGlhbCBjb3B5IGNhbiBtb2RpZnkgdGhlIGRl
c3RpbmF0aW9uIGFuZCBzdGlsbCByZXR1cm4gRUZBVUxUOwo+IC0gdGhlIG9wdGltaXphdGlvbiBp
cyBndWFyZGVkIGJ5IGEgcmVhZC1vbmx5IG1vZHVsZSBwYXJhbWV0ZXIgYW5kIGRlZmF1bHRzIHRv
Cj4gICBkaXNhYmxlZC4gVGhlIGdlbmVyaWMgaW52YWxpZGF0aW9uIHNpdGVzIGFyZSBndWFyZGVk
IGJ5IGEgc3RhdGljIGtleS4KPgo+IFBhdGNoIDEgZXN0YWJsaXNoZXMgdGhlIGdlbmVyaWMgaW52
YWxpZGF0aW9uIGJvdW5kYXJ5IHdpdGhvdXQgY2hhbmdpbmcgS1ZNCj4gYmVoYXZpb3IuIFBhdGNo
IDIgYWRkcyB0aGUgb3duZXIgdHJhY2tpbmcsIENTUi1vbmx5IHJlc3RvcmUgYW5kIHRyYWNlcG9p
bnRzLgo+IFBhdGNoIDMgYWRkcyBmb2N1c2VkIGxpZmV0aW1lLCBPTkVfUkVHIGFuZCBwYXJ0aWFs
LWZhdWx0IHJlZ3Jlc3Npb24gdGVzdHMuCj4KPiBUaGlzIHNlcmllcyBjdXJyZW50bHkgZGVwZW5k
cyBvbiB0aGUgc2VwYXJhdGVseSBwb3N0ZWQgYnVpbGQgZml4Ogo+Cj4gICBNZXNzYWdlLUlEOiA8
T1NRUFIwMU1CNjMyNkRERTlDMkYzOTBFQTNGMEY0NDRFQzI2NjJAT1NRUFIwMU1CNjMyNi5hcGNw
cmQwMS5wcm9kLmV4Y2hhbmdlbGFicy5jb20+Cj4gICBMaW5rOiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9hbGwvT1NRUFIwMU1CNjMyNkRERTlDMkYzOTBFQTNGMEY0NDRFQzI2NjJAT1NRUFIwMU1C
NjMyNi5hcGNwcmQwMS5wcm9kLmV4Y2hhbmdlbGFicy5jb20vCj4KPiBaZSBIdWFuZyA8emUuaHVh
bmdAb3NzLnF1YWxjb21tLmNvbT4gaW5kZXBlbmRlbnRseSB0ZXN0ZWQgdGhhdCBwcmVyZXF1aXNp
dGUKPiB3aXRoIEdDQyAxNi4yLjEgYW5kIENsYW5nIDIzLjEuMyBhbmQgc3VwcGxpZWQgYSBUZXN0
ZWQtYnkgdGFnIGluIHRoaXMgcmVwbHk6Cj4KPiAgIExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2FsbC9ETUNCUVNKMEIyMkEuMlREWEFYUEpOUFpMMkBvc3MucXVhbGNvbW0uY29tLwo+Cj4g
VmFsaWRhdGlvbiBvbiBUb3J2YWxkcyBtYXN0ZXIgMjFhN2Y0NGZkMDc2Ogo+Cj4gLSBDT05GSUdf
UklTQ1ZfSVNBX1Y9eSwgQ09ORklHX0tWTT1tOiBmdWxsIEltYWdlICsgbW9kdWxlcyBidWlsZDsK
PiAtIENPTkZJR19SSVNDVl9JU0FfVj1uLCBDT05GSUdfS1ZNPW06IGZ1bGwgSW1hZ2UgKyBtb2R1
bGVzIGJ1aWxkOwo+IC0gbGlmZXRpbWUsIE9ORV9SRUcgYW5kIHBhcnRpYWwtZmF1bHQgdGVzdHMg
cGFzcyB3aXRoIHRoZSBmYXN0IHBhdGggZGlzYWJsZWQKPiAgIGFuZCBlbmFibGVkOwo+IC0gbmVz
dGVkIEtWTS9SVlYgc21va2UgcGFzc2VzIDMvMyB3aXRoIHRoZSBmYXN0IHBhdGggZW5hYmxlZDsK
PiAtIHRoZSBzbW9rZSB0cmFjZSByZWNvcmRlZCA3ODUgb3duZXIgaGl0cywgNzg0IENTUi1vbmx5
IHJlc3RvcmVzIGFuZCBlaWdodAo+ICAgY29uc2VydmF0aXZlIGZ1bGwgZmFsbGJhY2tzLCB3aXRo
IG5vIHRyYWNlLWJ1ZmZlciBvdmVyd3JpdGU7Cj4gLSBubyBlbWVyZ2VuY3ksIGFsZXJ0LCBjcml0
aWNhbCBvciBlcnJvciBtZXNzYWdlcyB3ZXJlIHByZXNlbnQgaW4gZG1lc2cuCj4KPiBEZXZlbG9w
bWVudCBub3RlOiBPcGVuQUkgQ29kZXggd2FzIHVzZWQgaW4gYW4gZXh0ZW5kZWQgaW50ZXJhY3Rp
dmUgc2Vzc2lvbiB0bwo+IGFzc2lzdCB3aXRoIHNvdXJjZSBhbmFseXNpcywgaW1wbGVtZW50YXRp
b24gYW5kIHNlbGZ0ZXN0IGRyYWZ0aW5nLCBleHBlcmltZW50Cj4gb3JjaGVzdHJhdGlvbiwgcGF0
Y2ggcmV2aWV3IGFuZCBjaGFuZ2Vsb2cgcHJlcGFyYXRpb24uIFRoZSBwcm9tcHRzIGZvY3VzZWQg
b24KPiBtb2RlbGluZyBwZXItaGFydCBvd25lcnNoaXAgYXMgYSBjYWNoZS12YWxpZGl0eSBwcm9i
bGVtLCBlbnVtZXJhdGluZyBWZWN0b3IKPiByZWdpc3RlciBpbnZhbGlkYXRpb24gYm91bmRhcmll
cywgcmVwcm9kdWNpbmcgcGFydGlhbCBLVk1fU0VUX09ORV9SRUcgd3JpdGVzCj4gYW5kIHJldmll
d2luZyB0aGUgcmVzdWx0aW5nIHBhdGNoZXMuIFRoZSBidWlsZCBhbmQgcnVudGltZSByZXN1bHRz
IGFib3ZlIHdlcmUKPiBjb2xsZWN0ZWQgZnJvbSB0aGUgc3RhdGVkIHRlc3QgZW52aXJvbm1lbnQg
cmF0aGVyIHRoYW4gaW5mZXJyZWQgYnkgdGhlIG1vZGVsLgo+Cj4gVGhlIG5lc3RlZCBRRU1VIHJl
c3VsdCBkZW1vbnN0cmF0ZXMgZnVuY3Rpb25hbCBiZWhhdmlvciBhbmQgZXZlbnQgY291bnRzIG9u
bHk7Cj4gaXQgaXMgbm90IHByZXNlbnRlZCBhcyBhIHBlcmZvcm1hbmNlIHJlc3VsdC4gSGFyZHdh
cmUgcGVyZm9ybWFuY2UgbWVhc3VyZW1lbnQKPiByZW1haW5zIGZ1dHVyZSB3b3JrLgo+Cj4gRmVl
ZGJhY2sgaXMgZXNwZWNpYWxseSB3ZWxjb21lIG9uIHdoZXRoZXIgdGhlIGdlbmVyaWMgaW52YWxp
ZGF0aW9uIGNhbGxiYWNrIGlzCj4gYW4gYWNjZXB0YWJsZSBSSVNDLVYgVmVjdG9yL0tWTSBib3Vu
ZGFyeSwgd2hldGhlciB0aGUgZGVmYXVsdC1vZmYgbW9kdWxlCj4gcGFyYW1ldGVyIGlzIHVzZWZ1
bCBmb3IgdGhlIGZpcnN0IHZlcnNpb24sIGFuZCB3aGV0aGVyIHRoZSBiZWhhdmlvciBwYXRjaAo+
IHNob3VsZCBiZSBzcGxpdCBmdXJ0aGVyIGFmdGVyIHRoZSBpbnRlcmZhY2UgZGlyZWN0aW9uIGlz
IGFncmVlZC4KPgo+IFhpYW9jaHVuIFl1ICgzKToKPiAgIHJpc2N2OiB2ZWN0b3I6IEFkZCBhIGd1
ZXN0IG93bmVyIGludmFsaWRhdGlvbiBob29rCj4gICBSSVNDLVY6IEtWTTogUHJlc2VydmUgZ3Vl
c3QgVmVjdG9yIHN0YXRlIGFjcm9zcyB2Q1BVIHB1dC9sb2FkCj4gICBLVk06IHJpc2N2OiBzZWxm
dGVzdHM6IEFkZCBWZWN0b3Igb3duZXIgcmVncmVzc2lvbiB0ZXN0cwo+Cj4gIGFyY2gvcmlzY3Yv
aW5jbHVkZS9hc20va3ZtX2hvc3QuaCAgICAgICAgICAgICB8ICAgNCArCj4gIGFyY2gvcmlzY3Yv
aW5jbHVkZS9hc20va3ZtX3ZjcHVfdmVjdG9yLmggICAgICB8ICA1NCArKystCj4gIGFyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vcHJvY2Vzc29yLmggICAgICAgICAgICB8ICAgMSArCj4gIGFyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vdmVjdG9yLmggICAgICAgICAgICAgICB8ICAzMSArKysKPiAgYXJjaC9y
aXNjdi9rZXJuZWwva2VybmVsX21vZGVfdmVjdG9yLmMgICAgICAgIHwgIDM4ICsrKwo+ICBhcmNo
L3Jpc2N2L2t2bS90cmFjZS5oICAgICAgICAgICAgICAgICAgICAgICAgfCAgOTggKysrKysrKwo+
ICBhcmNoL3Jpc2N2L2t2bS92Y3B1LmMgICAgICAgICAgICAgICAgICAgICAgICAgfCAgNTQgKysr
LQo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3ZlY3Rvci5jICAgICAgICAgICAgICAgICAgfCAyNTIg
KysrKysrKysrKysrKysrKystCj4gIHRvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2t2bS9NYWtlZmls
ZS5rdm0gICAgICB8ICAgMyArCj4gIC4uLi9rdm0vcmlzY3YvdmVjdG9yX293bmVyX2ZhdWx0X3Rl
c3QuYyAgICAgICB8IDE0NyArKysrKysrKysrCj4gIC4uLi9rdm0vcmlzY3YvdmVjdG9yX293bmVy
X2xpZmV0aW1lX3Rlc3QuYyAgICB8IDEyNyArKysrKysrKysKPiAgLi4uL2t2bS9yaXNjdi92ZWN0
b3Jfb3duZXJfb25lcmVnX3Rlc3QuYyAgICAgIHwgMTkxICsrKysrKysrKysrKysKPiAgMTIgZmls
ZXMgY2hhbmdlZCwgOTc2IGluc2VydGlvbnMoKyksIDI0IGRlbGV0aW9ucygtKQo+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMva3ZtL3Jpc2N2L3ZlY3Rvcl9vd25l
cl9mYXVsdF90ZXN0LmMKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IHRvb2xzL3Rlc3Rpbmcvc2VsZnRl
c3RzL2t2bS9yaXNjdi92ZWN0b3Jfb3duZXJfbGlmZXRpbWVfdGVzdC5jCj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9rdm0vcmlzY3YvdmVjdG9yX293bmVyX29u
ZXJlZ190ZXN0LmMKPgo+Cj4gYmFzZS1jb21taXQ6IDIxYTdmNDRmZDA3NjVmY2M1MTk0MTMwYjI4
NzY3Nzg2ZWJhMWQxZTcKPiBwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IDM3MGYwNDY4ZWNkNDM1NDk1
MGFiMDc1MTYyMDU4ZTRiN2MzMTc2OGIKPiAtLQo+IDIuNDMuMAoKV2UgbmVlZCBtb3JlIHJldmll
d3Mgb24gdGhpcyBvbmUuIENhbiB5b3UgcGxlYXNlIGhhdmUgYSBsb29rIGF0IHRoaXMgc2VyaWVz
ID8KClJlZ2FyZHMsCkFudXAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
