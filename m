Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8EC606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 05:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UPFaUp11;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iscO0ySO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dKf7MtD2oP9ye/e0MVIJHCfcK4JZ0GKmb83goPF2/nw=; b=UPFaUp11eF2esMDgSw5gZ/JAma
	wKQrTIakyBlVF21DhjkLVzpp5YBFIXOu6G3gTmuJ69iseZhasqjEm1W8d5/VkRZwSXru+HkE4H8hR
	RAaS0dWHhrw4uKt3H/E1j0m1+6QIFPjKzo3eQIRN4/QAGzQTJIpBz5wF/2XFGdkywnSAW51Bpn+B8
	W1/wqWyQq19c02aj6qT/iyGNybX9sBQfGrmtIKz62oZfnVAcB1s+Zq0YTgSreyPC5wqPgPvH0Vwvd
	A4xfq65bOYI5MGv9sk2G1ToKucn9+MU2xhh6IUJcuDwC+NxEhjPtH78n8KyJljESWe3Z/E65814df
	pLv118nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXO1-00000001b6L-0k4e;
	Sun, 29 Nov 2026 05:23:41 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXNz-00000001b5R-0cRf
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 05:23:40 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso71382f8f.0
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 21:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929817; cv=none;
        d=google.com; s=arc-20260327;
        b=eU9OXUyzxNYsHJQxwcpgY0WLz5AEKKg7jtnbrrwlQJlEWVeqN4PSnQ5hotp1ITD/0P
         9Hh7hCoQEiE0OS6si3jEqzZCYK5U+WaiPsvm8c0KX+GpVTPKGXvBYoRW1FZltwLYY7Nw
         Qf0jZJoaTF2DClT7g71tLg2a1ejD6hmOx1xvqe1AIhhOO+cUvJhZEzfAvcqmld/Zu1vk
         0WmLL4CsGI95XSYXKX4z2dr3Qyf5vLv6IQHrZxOhegcmjMcWe5nhoNXBzDmUnmkJxNWt
         TSQWdaettCHTXBExcVy1E2QJdZT8c1Ao4WzRNcn4KmmZEd49833xd8bMn4lxCYeLtYOj
         FSqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        fh=HKu9YLVN/IKYl08/qokaRLnblonuDzIhrqX/tsSvqDU=;
        b=VCsgh26igIqcFc/SBea3d6jX0nX7eVfXNm3VbIpjr82th6qO+C+/7HHa7CBGkSLBz2
         Xkq25uXyyAWcGmcIrk449Djm2mi3DzqRzkxeWsoYPAesNFwfwu7dMWkUrtNrEaOd3ZBO
         fwmUBpjJPvqFY0Wh9MTKBWZhrw/qCFRmytn+Xra7+gW9+mrVOSgUl1A1S7jXnY3h2oLl
         ZiBENBtIgBREEs7TMrVkkiH5XASvOpqkQHRFaIU6WRbrmq7NNa8YWfdIlUfa2S76miKG
         agHPafILqIsycA3ffQZYahWc5Z5VzpumNHuXFghpiScvYBLfaEP6JeRBQeBqvTUSvfyn
         +tHA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929817; x=1796534617; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=iscO0ySO/x/UgdAfBmO368/UmDNfXOkLGjA9bn7rcXBLKzZuvgNpGjhoqZPqwHa5hD
         RnCLYUypfP29Ng37o8bGO9kYtJpIkiXCeMQcRvSGHgjNHN0x2P035E5JEipxESywnx/A
         usW1rI9vTstrJj9YiWu+mr4srSWmFZEti3DewO/DtBlhBGPiOrtZFIE7LJ/bEpI2tj0C
         lEQgvgIOd+qQPDjWl8Qtg9seUEU9owcUTZhxUEwlDqq68ZfoZkE8YE6DgSpxADVDwFel
         H4oma4RTsGXv+573Ek64wgDlufGaF6XEveiIgjxHpWOiTszdgZ8oLLItJUwgBzbo6j4M
         CMqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929817; x=1796534617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=rWfVf9TqOwNwaDQv7W5bPPKx2Rwz75sz6x1Z6pBtYmgmatvbAmgcpZKdAkoouyGStU
         kApFmTudsXOvu3Xf8RwnvWCEeJLwVAAAjEnSGPhcN0I/VR2H7zhulqUQRlzJ4EjPS2kg
         4aT0JnzYxHwiqjemVutiOBM/kmRfCpF3CuVqkv9jWEV+OahuiAc3Us9lLqwzIaGHNqrs
         8vc49fyMInVdXszQczXSBsPPJ81T1it99KQuRlzohQOM95CmN9/7JCYUy8yKeh5aSAse
         0HZZORL4/B3pWoViseaUD0U/hyiBLtQTflUISRcvdamnLkBJd0K7rLLuZODw7ZzDBzKL
         NisQ==
X-Forwarded-Encrypted: i=1; AL+hErEOyylmScORPzMvQcrGV71ZVpb5CHzeMBXgmQ6VXSYimYLXHFXmkjJ1NkLrnMnf/z0jQNbxXWM2fggSyg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/jnQ+KtT8mxypFM3KnHEMjYm90oyaa8H/nLeFgBo1GzI+yHg8W
	gGW3tjLEQWdbTLKh3+EXaKjZFYinuCoLwHFeq5VVtz909yZepFjKb/TE7e/cekG7c1iGOx+tSfF
	xogl8Qt8PVibovlqEtmNE7wzVKdPiQgChaDQ/uUKQgw==
X-Gm-Gg: AZFdTZeac0giirpgSMHQuB9SIbVSpbc2OVn9pD9PnlkW8dmSEZ/3om3KxugqaygdmbR
	LCUBgBTtLLLZ6DYr3ajzSUGPSe9gSDHaKGzzyZJ41bnmkgPJVxdquxKIR16uUAklD5VG3Gj7nDo
	Gal8PKFbGdgwGoX0qipGL0FOIN48mVWRNi++F0byWw5g4XY3vjzExUfTWvlUc2V2iYQpDK1d57P
	ksdfBdT0iJCzWQkJr2mncE7qZvC7Alxf5IvdqFpsmW5lx+x/qB8z2x2MK27IxQOVGCvETE00PBk
	idDt2XHsKV+pzpceQF1tMEula+GnBPQGhbzVcKqwpWfxx/Bh3Wpa6qtLQdZvZozdxwxTRdm30Z0
	QlgqOtKGuBKbhVaoLLAyd6dg82wgISvnFJGMGXDV/DfCPMatwCHKCT4+hbqCzBjzHfM3icsGCxJ
	xZIn61jBBhYW4uIQv4gNztHtUYUhHy7Unr8eyJ4BWtTMUguPlQfvdANyr0
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id
 ffacd0b85a97d-4abb83116bdmr65815745f8f.51.1795929817264; Sat, 28 Nov 2026
 21:23:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com> <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
In-Reply-To: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:53:25 +0530
X-Gm-Features: Aa3M54p7Kchy2w0uyIAgx39jMCaEUyW7KiDvivsFQdzz5LJvWCEJJ_3uDfVXdUc
Message-ID: <CAAhSdy2FcT_gVM7EdTvgNsEQArOzdL0kffcJB0i48tpmrRDePQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_212339_213732_D7C90026 
X-CRM114-Status: GOOD (  31.77  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgMTA6NTHigK9BTSBBbnVwIFBhdGVsIDxhbnVwQGJyYWlu
ZmF1bHQub3JnPiB3cm90ZToKPgo+IE9uIFRodSwgT2N0IDI5LCAyMDI2IGF0IDQ6MTPigK9BTSBQ
YXVsIFdoaXRlIDxwYXVsLndoaXRlLmtlcm5lbEBnbWFpbC5jb20+IHdyb3RlOgo+ID4KPiA+IFRo
ZSBjaGFuZ2UgdG8gYm90aCBwYXRjaGVzIGluIHRoaXMgc2VyaWVzIGlzIGEKPiA+IHN0cnVjdHVy
YWwvYXJjaGl0ZWN0dXJhbCBvbmUuIEJvdGggZnVuY3Rpb25zIHNldF9yZWcgYW5kIGdldF9yZWcg
dXNlCj4gPiBpZGVudGljYWwgY29kZSB0byBsb2NhdGUgdGhlIHJlZ2lzdGVyIHRoZSBhcHBsaWNh
dGlvbiBzcGVjaWZpZWQgaW4gdGhlCj4gPiB0b2tlbiBldmVuIHRob3VnaCB0aGV5IGRvIGRpZmZl
cmVudCB0aGluZ3Mgd2l0aCB0aGF0IGxvY2F0aW9uCj4gPiBpbmZvcm1hdGlvbjogdGhlIHNldF9y
ZWcgZnVuY3Rpb24gYWRkcyBkYXRhIHRoZSBhcHBsaWNhdGlvbiByZXF1ZXN0ZWQKPiA+IHRvIHNl
bmQgdG8gdGhhdCBpZGVudGlmaWVkIGxvY2F0aW9uICAoaW4gdGhlIGNvcHlfZnJvbV91c2VyIGZ1
bmN0aW9uKQo+ID4gd2hpbGUgdGhlIGdldF9yZWcgZnVuY3Rpb24gcmV0cmlldmVzIHdoYXQgZGF0
YSBpcyBhdCB0aGF0IGlkZW50aWZpZWQKPiA+IGxvY2F0aW9uIGFuZCBzZW5kcyBpdCB0byB0aGUg
YXBwbGljYXRpb24gKHVzaW5nIHRoZSBjb3B5X3RvX3VzZXIKPiA+IGZ1bmN0aW9uKS4gRXZlcnl0
aGluZyBlbHNlIGlzIHRoZSBzYW1lLiBUaGF0IGlzIHRoZSBvbmx5IGRpZmZlcmVuY2UKPiA+IGJl
dHdlZW4gdGhlIGNvZGUuCj4gPgo+ID4gVGhlcmVmb3JlIEkgd2FzIGFibGUgdG8gYXBwbHkgdGhl
IHNhbWUgc29sdXRpb24gdG8gYm90aCBvZiB0aGUKPiA+IGZ1bmN0aW9uJ3MgZmluZGluZy10aGUt
cmVxdWVzdGVkLXJlZ2lzdGVyIHBhcnRzICh3aGljaCBpcyBldmVyeXRoaW5nCj4gPiB1cCB1bnRp
bCB0aGUgZmluYWwgaWYgc3RhdGVtZW50KSB3aGljaCB3ZXJlIGZpbGxlZCB3aXRoIHJlZHVuZGFu
Y3kuCj4gPiBUaGUgc29sdXRpb24gSSBjYW1lIHVwIHdpdGggaXMgdG8gY3JlYXRlIGxvY2FsIHZh
cmlhYmxlcyBmb3IgdGhlCj4gPiBlbnRpcmUgZnVuY3Rpb24gZm9yIGFsbCB0aGUgdmFyaWFibGVz
IG9mIHRoZSBvcmlnaW5hbCBjb2RlIHRoYXQgd291bGQKPiA+IGJlIGRpZmZlcmVudCwgZGVwZW5k
aW5nIG9uIHRoZSBmbG9hdGluZyBwb2ludCB0eXBlLiBUaGVuIG9uY2UgSSBhc2sKPiA+IHdoZXRo
ZXIgaXQgaXMgYSBkb3VibGUgZmxvYXRpbmcgcG9pbnQgb3Igc2luZ2xlIGZsb2F0aW5nIHBvaW50
IG1vZGUsIEkKPiA+IGFzc2lnbiB0aGUgYWZvcmVtZW50aW9uZWQgdmFyaWFibGVzIHRvIHRoZSB2
YWx1ZXMgdGhleSBzaG91bGQgaGF2ZSBmb3IKPiA+IHRoYXQgbW9kZSBzbyB0aGF0IHdoZW4gSSBn
byB0aHJvdWdoIHRoZSBpZiBzdGF0ZW1lbnRzIHRoYXQgYXNrIHdoZXRoZXIKPiA+IHRoZSByZXF1
ZXN0ZWQgcmVnaXN0ZXIgbnVtYmVyIGlzIGEgc3RhdHVzIGNvbnRyb2wgcmVnaXN0ZXIgb3IgZGF0
YQo+ID4gcmVnaXN0ZXIsIEkgb25seSBoYXZlIHRvIGdvIHRocm91Z2ggaXQgb25jZSBiZWNhdXNl
IHRoZSByZXNwZWN0aXZlCj4gPiBmbG9hdGluZyBwb2ludCB2YWx1ZXMvYWRkcmVzc2VzIHdvdWxk
IGhhdmUgYmVlbiBhc3NpZ25lZCB0byB0aGUKPiA+IGFmb3JlbWVudGlvbmVkIGxvY2FsIHZhcmlh
Ymxlcywgc28gdGhlIHdob2xlIGNvZGUga2luZCBvZiBjaGFuZ2VzIG9yCj4gPiBpcyB0YWlsb3Jl
ZCB0byB0aGUgZmxvYXRpbmcgcG9pbnQgdHlwZS4KPiA+Cj4gPiBUaGlzIGFyY2hpdGVjdHVyYWwg
Y2hhbmdlL3NvbHV0aW9uIHdpbGwgbWFrZSB0aGUgY3B1IGV4ZWN1dGUgdGhlIGNvZGUKPiA+IGZh
c3RlciAoYXMgdGhlIGNwdSB3aWxsIGhhdmUgbGVzcyBkZWNpc2lvbnMgdG8gbWFrZSBhbmQgdGhl
IGJhcmUtbWV0YWwKPiA+IG1hdGggdXNlZCB0byBmaWd1cmUgb3V0IHRoZSBhZGRyZXNzIG9mIHRo
ZSByZWdpc3RlciBpcyBleGVjdXRlZCBmYXN0ZXIKPiA+IGJ5IHRoZSBjcHUgdGhhbiBsb29raW5n
IHVwIG9iamVjdCBwcm9wZXJ0aWVzIGFuZCBhcnJheSBpbmRleGVzKSwgaXMKPiA+IG1vcmUgbWFp
bnRhaW5hYmxlLCBhbmQgaXMgbW9yZSByZWFkYWJsZS4KPiA+Cj4gPiAtLS0KPiA+IHYyOgo+ID4g
ICAtIEJvdGggcGF0Y2hlcyBoYWQgdGhlIHNhbWUgZmxhd2VkIGxpbmUgb2YgY29kZS4gVGhlIGNo
ZWNraW5nIGlmIHRoZQo+ID4gICAgIHRva2VuJ3Mgc2l6ZSB3YXMgMzIgb3IgNjQgYml0cyBsaW5l
IGFsbG93ZWQgdG9rZW4ncyB3aXRoIG1pc21hdGNoZWQKPiA+ICAgICBzaXplcyAmIHR5cGVzIHRv
IHBhc3MuIEkgZml4ZWQgdGhpcyBieSBjaGVja2luZyBpdCBoYWQgdGhlIHJpZ2h0Cj4gPiAgICAg
c2l6ZSBmb3IgaXRzIHR5cGUgYnkgcmVwbGFjaW5nIHRoZSB1MzIvdTY0IHBhcnRzIHdpdGggYQo+
ID4gICAgIG1vZGUtZGVwZW5kZW50IGxvY2FsIHZhcmlhYmxlLCBieXRlX29mZnNldC4KPiA+Cj4g
PiBQYXVsIFdoaXRlICgyKToKPiA+ICAgS1ZNOiByaXNjdjogRWxpbWluYXRlIHJlZHVuZGFuY3kg
aW4gZ2V0X3JlZyBmdW5jdGlvbiB2aWEgcG9pbnRlcnMKPiA+ICAgS1ZNOiByaXNjdjogRWxpbWlu
YXRlIHJlZHVuZGFuY3kgaW4gc2V0X3JlZyBmdW5jdGlvbiB2aWEgcG9pbnRlcnMKPgo+IE5vIG5l
ZWQgdG8gaGF2ZSBzZXBhcmF0ZSBwYXRjaCBmb3IgZ2V0X3JlZyBhbmQgc2V0X3JlZyBmdW5jdGlv
bgo+IGJlY2F1c2UgdGhlIG92ZXJhbGwgaWRlYSBhbmQgYXBwcm9hY2ggaXMgc2FtZSB3aGljaCBp
cyBhbHNvIHJlZmxlY3RlZAo+IGluIHRoZSBjb21taXQgZGVzY3JpcHRpb24uCj4KPiBDcmVhdGUg
YSBzaW5nbGUgcGF0Y2ggd2l0aCB0aGUgZm9sbG93aW5nIHN1YmplY3Q6Cj4gIktWTTogcmlzY3Y6
IEVsaW1pbmF0ZSByZWR1bmRhbmN5IGluIGdldC9zZXRfcmVnX2ZwIGZ1bmN0aW9ucyIKPgo+IFBs
ZWFzZSBhbHNvIGFkZHJlc3MgaXNzdWUgcG9pbnRlZCBieSBzYXNoaWtvLWJvdCBpbiBQQVRDSDIK
ClRoZXJlIGlzIG5vIGlzc3VlIGluIHlvdXIgdjIgb2YgUEFUQ0gyIHNvIGlnbm9yZSB0aGlzIGxh
c3QgY29tbWVudC4KClJlZ2FyZHMsCkFudXAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcmlzY3YK
