Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E86606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 06:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qz+Fql9N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f6U0K8e6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=okhOqeuJGAyn99Y/2vCv/bd8SeKUy0fTRKLNe3/otOM=; b=qz+Fql9NW5n4XYsAKc9LhYHQit
	lPR+qJ9zvskZRgxuL5m0NufUBvuc1UxNqvwZ3PJomaTxAv5VaI8howv5T731NBjqx3sxAooBPouEV
	aQUUpy6fh3WzyuHQkDyscRRtyHFas4jgJZlHQiXEb96rcsZq18uIeB4MP+uvs5ThGD9MEpYUFSB+Q
	ZXJ83rCQpowjwxsUNOa1STjPssXuLFCLzGUMJq/bM/MBk2E3kGnrukg3E4FN2MY0yKQdMFsuiu/Bz
	YeoY/vHhV/+mLcArbE2LOVEzKdswwauvBrT4lFP9TcDfVKcHzSuu4dseYyh7VmUV8x7kEo+0/eZHO
	g6jPIC9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYO1-00000001cQk-1Gv6;
	Sun, 29 Nov 2026 06:27:45 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYNx-00000001cQP-2vV1
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 06:27:43 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b4e246acc2so66683517b3.3
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 22:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795933660; cv=none;
        d=google.com; s=arc-20260327;
        b=SBGwYFduWWEuXOomSgvdK8rKUFepiSoV/kbEUwXZEkXpaKnGrgogzWGbX3uOCF7ClX
         SVslnnI40HhekqVqRMVjcK1ckZMxNO2+/TbeTFeK4B59a8xHU/vf6ep+GX7Y3hzUOqw9
         Xdarh3pJ5OMahW9TCP0JxJrX9WgWuhUdWYEMHBTuJJZjTL7jGI02rwP7S0UtpqkpFS+T
         jSlCgB6Z6S7T2/k9af/jggAWVnuerZGn266Kbt7dJhh/YZAQkdzkiKDrEpnBe+D/o98Y
         sCI2X/Q4QH/V/uXdPs8gYDnDA5Uwg3gklBZ0AQuGPPcMn10exUvsM8ATNUDrUzQA1y68
         O4dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        fh=S8ji80CpVEVgijedNkg+ZhE8zsT8lqmSqq+HSYfylKM=;
        b=Kke/lYFKq9IJUExqP3SmbUmkwsJt2MRm8V67dfdLRp9pIEylJv/qMGF1O+M/uOp98P
         sfo+JjED4IbHFzIXebhOI653tR7/gNmk/wkObnqQuAursb4/1rOKe6SEwA50ys9FgenS
         7Ym5PAgDzs71gGy4wUTd8+9OSBMKPuEDNN9W3+iPCRDtfdU+HT3XJxG9TDBXWL2dGpoK
         BA8Lw7u5NgIWk3iDWy+2JXu3Yl1F0//Jk80BpMVsH0+uoG5enD5VKQDMHt1ZpMRN4A5F
         8knX72cAcU7MWc3UC8JXq8UiTSy+nWdOC2C6g3I+IK8h6W+d6JtksJqUNEfxpUUcliK2
         4lbw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795933660; x=1796538460; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        b=f6U0K8e68jI7Ufbp3T++fbwho/7TM3C8nuK8K1fJps4U3NTKEWZeGGGsYHIlvEnWjM
         m+rlcIf/eT7qbLwAu0h7UyykmmteyUOhREIL1zupnHC/ZguChJ01oR0iQPO7oCh1XPVy
         UGJ0DMEZpoa3xonQwNbvpICQ2ODVHsMIEU/d57Hj7TyS8SyGUyqSitEYhYf+3w3Lr83M
         c90ABHiZL4mAv64DmCHx43+0o3tm6nyB7ychRzqMt3yOFyTpbf+Phb6yhR0MgQpME95S
         aQBt8i9BSoKtEfop3sRTIpuPAuTsZAcnA/6+BKJE83Kdfu/6q7L9qZWDXAVwD/2GAUGM
         5Wqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795933660; x=1796538460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        b=AEz26Z9hDhpOPlsrq2Y0nWlDOCIYLfjPVOv/L0kXXC9vYDZ5vgujXZvB+v2oQCTg3w
         Og3SYvr6qrwjY9Kpd6IIFqrCkSGpqr0ieN1XjhQXSR570B5lCan9JNDKXiAkVg0UH5At
         qitbg4ZBS3A2XQOIv18bW6B8/gB0jwby1iNO+X90YWNDNgEohVzhQcbWYbk1W75cRSCB
         ii6gavgP2trgVrSvIKi3XFr3AbIC+7/D2WHLpFsijRfeo1cVf29Xz17jIwthqCyTOF2F
         q5iwopzVJyjDjgmwGEA4ekhUe4gFQaa8yOzhbQmhILJl1FhIy+PFjnr3V5/2MMMHJFdp
         8aLQ==
X-Forwarded-Encrypted: i=1; AL+hErHbJfQ1rl6uLHm2xP/hHungFPZNs5gqglL2xdvYSeIUMKgNR5dNynsQDDQG1yiSzGQrV3fGWKT6ragaEg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8BA7BIR9vhL+SVgn5NAc0fgZqepzOmET/EFX50yNqTo2v+rM9k
	BwLyjMKACAwv2OtB4YfjtwLtbbZ0JfObEgu53qvPIiBeDHi1oVPJDcAEqWj22QI7SR1IaNTuFg0
	gTx8mWjGdTPKOcFpdkCrrM0W/Q3lar+Y=
X-Gm-Gg: AZFdTZfJfrjE6C5jQc8wlJV/o9vcdyd8nwgy/1O4DIfjFTAksgPtbwg4UBGDPaYJ4W5
	kfGpkxmlwCalRXCDazLN9MZ+pD/guQ+dURfzJSbGbLCIgRYWQtkZLlf1g8OAn6GPLPLHMV8mR0O
	bSNqCvOZC2GfS+sKb2EEz5KPcxJ40MwqGP4IDsTRplHooXHRqaukCvVvHJI3DbJDzS7o05aWy0c
	EhyY+bSPWfnyk3tdnqrPo1rz66h/y2/GKllzhwtsh/atub8C/tKdEHKKuVUXVGadhwl8R1e43OQ
	arDBx9cGUmKlo7O8l5c7YfRowDqZkmYMpUrKclA8Ae4zR4EYgvEmER4oZ0ZnPIckqTPvREwqIy0
	25326pqOqGJH/xcFqK4jWcLuXrfO6eNW5NiLW1kA=
X-Received: by 2002:a05:690c:4a05:b0:8b4:f721:fd62 with SMTP id
 00721157ae682-8b5204e1c88mr115387017b3.48.1795933660072; Sat, 28 Nov 2026
 22:27:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
In-Reply-To: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 29 Nov 2026 15:27:28 +0900
X-Gm-Features: Aa3M54qeOX5tuclyubOk4Uakof7n-2ChFNHqE7JpAi5PWMMuEi9B0U-s06-96NY
Message-ID: <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Yixun Lan <dlan@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_222741_748023_103E3A00 
X-CRM114-Status: GOOD (  16.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmFpaHVpLAoKT24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMTI6NDHigK9QTSBCYWlodWkgTGlh
bmcKPGxpYW5nYmFpaHVpQGxpbnV4LnNwYWNlbWl0LmNvbT4gd3JvdGU6Cj4KPiBwdnJfcG93ZXJf
ZGV2aWNlX2lkbGUoKSByZWplY3RzIHJ1bnRpbWUgc3VzcGVuZCB3aGlsZSB0aGUgZmlybXdhcmUK
PiBoYXNuJ3QgcmVhY2hlZCBST0dVRV9GV0lGX1BPV19JRExFLiBUaGUgUE0gY29yZSBkb2Vzbid0
IHJlc2NoZWR1bGUKPiBpZGxlIG5vdGlmaWNhdGlvbiBhZnRlciByZWplY3Rpb24sIHNvIG5vIGZ1
cnRoZXIgcG1fcnVudGltZV9wdXQoKQo+IGFycml2ZXMgb24gYW4gaWRsZSBHUFUgYW5kIHRoZSBk
ZXZpY2Ugc3RheXMgcG93ZXJlZCBpbmRlZmluaXRlbHkuCj4KPiBNb3ZlIHRoZSBpZGxlIGNoZWNr
IGludG8gcHZyX3Bvd2VyX2RldmljZV9zdXNwZW5kKCkgYW5kIHJldHVybiAtRUJVU1kKPiBhZnRl
ciBwbV9ydW50aW1lX21hcmtfbGFzdF9idXN5KCkgc28gdGhlIFBNIGNvcmUgcmVzY2hlZHVsZXMg
dGhlCj4gYXV0b3N1c3BlbmQgdGltZXIgYW5kIHJldHJpZXMgdW50aWwgdGhlIGZpcm13YXJlIGlz
IGlkbGUuCj4KPiBGYWN0b3IgdGhlIHBvd2VyLW9mZiBzZXF1ZW5jZSBpbnRvIGEgaGVscGVyIGFu
ZCBjYWxsIGl0IGZyb20gdGhlCj4gcmVtb3ZhbCBwYXRoIHdpdGggcnVudGltZSBQTSBkaXNhYmxl
ZCwgYnlwYXNzaW5nIHRoZSBpZGxlIGNoZWNrLgo+IFBvd2VyIG9mZiBiZWZvcmUgZGVzdHJveWlu
ZyB0aGUgam9iIGFuZCBmcmVlLWxpc3QgSUQgYXJyYXlzLCBzaW5jZQo+IHRoZSBJUlEgaGFuZGxl
ciBjYW4gc3RpbGwgcHJvY2VzcyBmaXJtd2FyZSBjb21tYW5kcyBkdXJpbmcgc2h1dGRvd24KPiBh
bmQgbG9vayB1cCBmcmVlLWxpc3QgSURzLgo+CgpUaGlzIGxvb2tzIGxpa2UgdGhlIHJpZ2h0IGZp
eCB0byBtZS4gSG93ZXZlciwgdGVzdGluZyBpdCBvbiBKNzIyUwpleHBvc2VkIGEgc2VwYXJhdGUs
IHByZS1leGlzdGluZyBpc3N1ZToKLSBUaGUgZmlybXdhcmUgZG9lc24ndCBzZWVtIHRvIHJlcG9y
dCBST0dVRV9GV0lGX1BPV19JRExFIGFmdGVyIGJvb3QKICB1bnRpbCBpdCBoYXMgcHJvY2Vzc2Vk
IGEgY29tbWFuZC4KLSBXaXRob3V0IHRoaXMgcGF0Y2ggdGhlIEdQVSBqdXN0IHN0YXlzIGFjdGl2
ZSBhZnRlciBwcm9iZTsgd2l0aCBpdCwKICBydW50aW1lIHN1c3BlbmQgaXMgcmV0cmllZCBpbmRl
ZmluaXRlbHkuCgpJJ3ZlIHNlbnQgYSBmaXggZm9yIHRoYXQgc2VwYXJhdGVseSBbMV0uIEkgdGhp
bmsgdGhhdCBvbmUgc2hvdWxkIGJlCmFwcGxpZWQgYmVmb3JlIHRoaXMgcGF0Y2guIFdpdGggYm90
aCwgaXQgd29ya3MgZmluZSBvbiBKNzIyUy4KClR3byBtaW5vciB0aGluZ3M6Ci0gVGhlIEZpeGVz
IHRhZyBzZWVtcyB0byBiZSBtaXNzaW5nIChhcyBzYXNoaWtvIHN1Z2dlc3RlZCkKLSBUaGUgcmVw
cm9kdWN0aW9uIHN0ZXBzIGZyb20gdjEgKHJlcGVhdGVkIHZ1bGthbmluZm8gb24gSzMpIGFyZSBu
bwogIGxvbmdlciBpbiB0aGUgY29tbWl0IG1lc3NhZ2UuIEl0IHdvdWxkIGJlIGdvb2QgdG8gYWRk
IHRoZW0gYmFjaywgc28KICBpdCdzIGNsZWFyIHdoZW4gdGhlIGlzc3VlIG9jY3Vycy4KCldpdGgg
dGhlc2UgYWRkcmVzc2VkOgoKVGVzdGVkLWJ5OiBHeWV5b3VuZyBCYWVrIDxneWU5NzZAZ21haWwu
Y29tPiAjIEo3MjJTClJldmlld2VkLWJ5OiBHeWV5b3VuZyBCYWVrIDxneWU5NzZAZ21haWwuY29t
PgoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2RyaS1kZXZlbC8yMDI2MTEyOS1wdnItZnct
aWRsZS1hZnRlci1ib290LXYxLTEtZjU2NTcyY2M4ZjRjQGdtYWlsLmNvbS8KCi0tIApUaGFua3Ms
Ckd5ZXlvdW5nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2
Cg==
