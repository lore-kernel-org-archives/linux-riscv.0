Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058F8606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 12:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKC92bz5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=sUuO5Wn0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UcRdMVzq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CU1w6xY1y/H6EDAJ5pL8BJvnplC4KRihtgHGzPk9S7U=; b=ZKC92bz5BCoCU0Gw/Zd03ONbNY
	CCEfC/g40i9au8RKHmo50gRUJWS+FDNO4ophGO2ZqCMRQuhGDRkjTmaPXbDzTcfWzWCyNWEznuZvq
	lec1eiVaqivZLkQPki0uCVbGjJ5LdygyxXXoSvrW4GRxq+UwkbKUAkD18bll7mP/9oqCMCry5mNEo
	hwAEgthgdVNOwT0QxwW8le2eDBT+B9b0rMJ3OQctkK3m/dIJw1X6EpTR/6vcdv8ydqjdx2SP3JwFE
	Io550TUv13Xsybo6e1ZovOt5l0qR+vFISQ+it5WkrsSblpM9uYeS8ofZAqWElNSU/eMTsNT+VJFJz
	d6xSfGPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfK-0000000Bys8-04mD;
	Wed, 09 Dec 2026 12:20:58 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfI-0000000Bypm-3d9f
	for linux-riscv@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:20:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=; b=sUuO5Wn0btXAAuAu6ip41eH2kf
	BgT2iwdNeVtcMRcCgbKgoKlICwbGKE7t7iSJ5uWntxX0jBVOBYjID04TjQjdDYrUYUIwyER8iv90N
	HUiOd+SIf8GjRRjKpRqN4gMz0s19b4GEGjXOzQ/4Hwva1qBR0jopxq3MDRNuKJ/7JIV/Hb81DL0xE
	RSP5iPfqe1PwReVmrdMsFquUPwHiNiQQrGzpvuFf81nWuczY5Up2LqJXQZPYivZkXxnAZdbxktnAp
	ajYbtiDIEAkxKf6i1Iy+uVJwiwhY8e6dpKl4N26aRpd7ifU0RFCs1K8Ht87Dznb9jcBxFFCi304tU
	kr2YXI2Q==;
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfC-00000006XJN-2ud4
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 12:20:55 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso288331fac.2
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 04:20:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818843; cv=none;
        d=google.com; s=arc-20260327;
        b=r8/KEegpnaqMtBE9OaPMjabZ0cvOCOQ5L13OmxodLB9/Ah3twFT2+7mkjs+iUyNTx6
         PudOa7NikTByXWshBTK+0amw/p10bIC1hJnT9fSdAq44TNRM6FwtV7/zMVxTPSml5yi5
         vQet9GIyKMpMNMKk3YPPjspgbUgGmkPAXir1iHDuaimmiYbUw1o+bRg0C33yEPRoEp8M
         HOepoYXHDcJykJ6oXmWM3lZzhjSSaXIb/CxWNw3wZvkiumNR/iwzSDWMqk7mOz0ocjcb
         KjEuZR3qF8PSTmRIktejg0gAkXb9yc6DtO5a1hmXV7yESj06oKQozu9S5h911eDvBqnQ
         WFpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        fh=yV+xwGEHqaBXh7h+eMfKeb0Iob4y1kq9OpeSkywjGsc=;
        b=aOYvYVn/CkL17a3iSSnOFRWu4Ld6Cw0HPpagw0dSptzxtdlekSByUge/Z+jBUpVJve
         nG+srzHq+RWMQWSPwantJj/uTM0zckUrO88yHydEB1JO8QiRrep/EgBaq26LHBN1AjFn
         aRXeye76zIbk/iqZ1eIv1LytX24mnCnHfTfFN0UJJsSSI6tWlqMId8VcrxWaeOrnrRMz
         FYoS1K9iYedvDdB1zDsIbi/g+O1Azp2T8ojzyqt+nInhorx6M7EUxax5BHe3kDuWGjHo
         lZYjTfwLgqkL8c1ByI7yQ3yNCvvqx0P3kghtpTzGPbhWgP9MYd9oc9wkVTThg58zFtWg
         1poQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796818843; x=1797423643; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=UcRdMVzq1jlc3lmcEibvCBMSb5O07BwS2bM0B/GFC9a9pbAY4HKer/0P7DIV8XmP8L
         FKtN2OI/kZj/3Sy1F/f3aMd6YuOpCwCtxbOvRZBAChxLrfP5NTabdPq/rX8Dr9qIGz61
         PvyMykKYDCl1NJKR9afkgxoJq6M1idPHvkVV6kbVoUvHZQhx05+bBsK/aB5GDkmlDe0S
         wXz8ctMU+JgpLqR9PcUXeaM0egGrd3jJyYCLrvCOuiblG29FHsrI5XdCMxYtPBbfPM+I
         rXsHFdEoEf+HnHcIZlDgCZOkLBzvSt1LLcpkTZ/NPD6w/bvQojkzyhUj1cxUVjd8zusl
         PKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818843; x=1797423643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=d5NalZuJ1T1IUxI5Z/o511Bw23mFTxL5I3jngwiz/eLhjT1yOzosd/4xrM93KAA+Xu
         rewde1z0/EH8wq+c9vbmtOpbHz8UUhWdC8sSmF0tTAqkwXysEZzJ+QadNbd8aA7WjQn+
         5opHl5uDRHhhZtl9VPZXqksIDLzKrBN+ZYNnZEdUhYASnOofSKzmoH2sQbeuQlC+yNAI
         6mM8gSIWosOuQOThMUg4eYo69/aAyyTtgpet23Zr+Cyu/cZ3+iOBMk5u0GQcZNw9BJh+
         lZDCjH0Ij3mVVh1ASeoKdumyhgMUcQasN70ZhNQ/RaOgu7otvE4gQ+3/n0F8g9/6e+cV
         ycCg==
X-Forwarded-Encrypted: i=1; AL+hErEizZQhAeA8EYpyKRomzcywP1T4AHQhZCpePYBkcNGaAwcP19XLWeR7lBOoYabMOh6rcKFCWS/ajCJcAQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/ql5Ae3//WrN/lF3HBha9CEC0LCkTrggDLdFh+O5VIzi4GcDlf
	Ptef03dlKPrlBvdJX02TZ0OE4Sd7+LxZHb3R9q3QTW8nNM6sBOEN0uaMMVtlGBmBxetSayKWqYe
	LR6oya//GHOMCAKwc4RcFjkpHv69eG46c5oCYFD06PQ==
X-Gm-Gg: AZFdTZenGRokNyyhnqu5LSJekhYvmtKzICU1p4MUim1KIQqXlsLxFW8MPgn72VSA9wU
	ZfrcNm1TiFovmylfYnGEmI1VKkGeVZarKuqScaZ8OIlkDbodJohkufMAvKvJawrch+sq9OgYFWt
	NURk+wB+LmVu8z1twpbvRR1G1Bvqn+IvngVSYAd/vCkoxXdWqycADfsi7Dq1vB11dLBT2eZJcLv
	rBnFp8ChMUUcYt+u9HkodKHoyhIGyiRtKF5hBDEClhxnO+9yztuzPd+OE2icgsxyAEVsHfgLYKe
	KR2qegfdNMgD7NCUxealCDPLdEJIDVhmFr7eJW3Lf5Yfc+8cii49fKa0hzdu6QBr7ZIkYYLhedc
	nsueG9VMgKotP7v8kOYMgB6r4PqqKzl6ebiBOC/o=
X-Received: by 2002:a05:6808:660f:b0:55c:8ee:a9c4 with SMTP id
 5614622812f47-57f93df7931mr2067554b6e.43.1796818842720; Wed, 09 Dec 2026
 04:20:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 20:20:31 +0800
X-Gm-Features: Aa3M54o8QWKYq_DyZaaizIpwxKTmoukjFMJvPfNI3nXoJfYYBC-CL0JHUxrT01E
Message-ID: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: patchwork-bot+linux-riscv@kernel.org
Cc: Atish Patra <atish.patra@linux.dev>, linux-riscv@lists.infradead.org, will@kernel.org, 
	acme@kernel.org, anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	pjw@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_122051_048856_15A8845C 
X-CRM114-Status: GOOD (  15.40  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGF1bCwKCk9uIFdlZCwgRGVjIDksIDIwMjYgYXQgNDozMOKAr1BNIDxwYXRjaHdvcmstYm90
K2xpbnV4LXJpc2N2QGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gSGVsbG86Cj4KPiBUaGlzIHNlcmll
cyB3YXMgYXBwbGllZCB0byByaXNjdi9saW51eC5naXQgKGZvci1uZXh0KQo+IGJ5IFBhdWwgV2Fs
bXNsZXkgPHBqd0BrZXJuZWwub3JnPjoKPgo+IE9uIEZyaSwgMDcgQXVnIDIwMjYgMDE6MDg6NTUg
LTA3MDAgeW91IHdyb3RlOgo+ID4gVGhpcyBzZXJpZXMgYWRkcyB0aGUgY291bnRlciBkZWxlZ2F0
aW9uIGV4dGVuc2lvbiBzdXBwb3J0LiBJdCBpcyBiYXNlZCBvbgo+ID4gdmVyeSBlYXJseSBQb0Mg
d29yayBkb25lIGJ5IEtldmluIFh1ZSBhbmQgbW9zdGx5IHJld3JpdHRlbiBhZnRlciB0aGF0Lgo+
ID4gVGhlIGNvdW50ZXIgZGVsZWdhdGlvbiBJU0EgZXh0ZW5zaW9uKFNtY2RlbGVnL1NzY2NmZykg
YWN0dWFsbHkgZGVwZW5kcwo+ID4gb24gbXVsdGlwbGUgSVNBIGV4dGVuc2lvbnMuCj4gPgo+ID4g
MS4gU1ttfHNdY3NyaW5kIDogVGhlIGluZGlyZWN0IENTUiBleHRlbnNpb25bMV0gd2hpY2ggZGVm
aW5lcyBhZGRpdGlvbmFsCj4gPiAgICA1IChbTXxTfFZTXUlSRUcyLVtNfFN8VlNdSVJFRzYpIHJl
Z2lzdGVyIHRvIGFkZHJlc3Mgc2l6ZSBsaW1pdGF0aW9uIG9mCj4gPiAgICBSSVNDLVYgQ1NSIGFk
ZHJlc3Mgc3BhY2UuCj4gPiAyLiBTbXN0YXRlZW46IFRoZSBzdGF0ZWVuIGJpdFs2MF0gY29udHJv
bHMgdGhlIGFjY2VzcyB0byB0aGUgcmVnaXN0ZXJzCj4gPiAgICBpbmRpcmVjdGx5IHZpYSB0aGUg
YWJvdmUgaW5kaXJlY3QgcmVnaXN0ZXJzLgo+ID4gMy4gU21jZGVsZWcvU3NjY2ZnOiBUaGUgY291
bnRlciBkZWxlZ2F0aW9uIGV4dGVuc2lvbnNbMl0KPiA+Cj4gPiBbLi4uXQo+Cj4gSGVyZSBpcyB0
aGUgc3VtbWFyeSB3aXRoIGxpbmtzOgo+ICAgLSBbdjksMDEvMjBdIFJJU0MtVjogcGVyZjogZml4
IHJlc291cmNlIGNsZWFudXAgb24gZHJpdmVyIHByb2JlIGZhaWx1cmUKPiAgICAgKG5vIG1hdGNo
aW5nIGNvbW1pdCkKPiAgIC0gW3Y5LDAyLzIwXSBSSVNDLVY6IEFkZCBTbWNzcmluZCBhbmQgU3Nj
c3JpbmQgSVNBIGV4dGVuc2lvbiBDU1IgZGVmaW5pdGlvbnMKPiAgICAgKG5vIG1hdGNoaW5nIGNv
bW1pdCkKPiAgIC0gW3Y5LDAzLzIwXSBSSVNDLVY6IEFkZCBTbWNzcmluZCBhbmQgU3Njc3JpbmQg
SVNBIGV4dGVuc2lvbiBkZWZpbml0aW9uIGFuZCBwYXJzaW5nCj4gICAgIChubyBtYXRjaGluZyBj
b21taXQpCj4gICAtIFt2OSwwNC8yMF0gZHQtYmluZGluZ3M6IHJpc2N2OiBhZGQgU21jc3JpbmQg
YW5kIFNzY3NyaW5kIElTQSBleHRlbnNpb24gZGVzY3JpcHRpb25zCj4gICAgIChubyBtYXRjaGlu
ZyBjb21taXQpCj4gICAtIFt2OSwwNS8yMF0gUklTQy1WOiBEZWZpbmUgaW5kaXJlY3QgQ1NSIGFj
Y2VzcyBoZWxwZXJzCj4gICAgIChubyBtYXRjaGluZyBjb21taXQpCj4gICAtIFt2OSwwNi8yMF0g
UklTQy1WOiBBZGQgU21jbnRycG1mIGV4dGVuc2lvbiBwYXJzaW5nCj4gICAgIChubyBtYXRjaGlu
ZyBjb21taXQpCj4gICAtIFt2OSwwNy8yMF0gZHQtYmluZGluZ3M6IHJpc2N2OiBhZGQgU21jbnRy
cG1mIElTQSBleHRlbnNpb24gZGVzY3JpcHRpb24KPiAgICAgKG5vIG1hdGNoaW5nIGNvbW1pdCkK
PiAgIC0gW3Y5LDA4LzIwXSBSSVNDLVY6IEFkZCBTc2NjZmcgZXh0ZW5zaW9uIENTUiBkZWZpbml0
aW9uCj4gICAgIChubyBtYXRjaGluZyBjb21taXQpCj4gICAtIFt2OSwwOS8yMF0gUklTQy1WOiBB
ZGQgU3NjY2ZnL1NtY2RlbGVnIElTQSBleHRlbnNpb24gZGVmaW5pdGlvbiBhbmQgcGFyc2luZwo+
ICAgICAobm8gbWF0Y2hpbmcgY29tbWl0KQo+ICAgLSBbdjksMTAvMjBdIGR0LWJpbmRpbmdzOiBy
aXNjdjogYWRkIENvdW50ZXIgZGVsZWdhdGlvbiBJU0EgZXh0ZW5zaW9ucyBkZXNjcmlwdGlvbgo+
ICAgICAobm8gbWF0Y2hpbmcgY29tbWl0KQo+ICAgLSBbdjksMTEvMjBdIFJJU0MtVjogcGVyZjog
UmVzdHJ1Y3R1cmUgdGhlIFNCSSBQTVUgY29kZQo+ICAgICBodHRwczovL2dpdC5rZXJuZWwub3Jn
L3Jpc2N2L2MvMmQ1NGJhYzllOTM1Cj4gICAtIFt2OSwxMi8yMF0gUklTQy1WOiBwZXJmOiBNb2Rp
ZnkgdGhlIGNvdW50ZXIgZGlzY292ZXJ5IG1lY2hhbmlzbQo+ICAgICBodHRwczovL2dpdC5rZXJu
ZWwub3JnL3Jpc2N2L2MvZDAzMDU5ZDI2ODFkCj4gICAtIFt2OSwxMy8yMF0gUklTQy1WOiBwZXJm
OiBBZGQgYSBtZWNoYW5pc20gdG8gZGVmaW5lZCBsZWdhY3kgZXZlbnQgZW5jb2RpbmcKPiAgICAg
aHR0cHM6Ly9naXQua2VybmVsLm9yZy9yaXNjdi9jL2UwY2JkNzg4NjhmZQo+ICAgLSBbdjksMTQv
MjBdIFJJU0MtVjogcGVyZjogSW1wbGVtZW50IHN1cGVydmlzb3IgY291bnRlciBkZWxlZ2F0aW9u
IHN1cHBvcnQKPiAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9yaXNjdi9jLzE0ZTdhNzZlOTYz
OAo+ICAgLSBbdjksMTUvMjBdIFJJU0MtVjogcGVyZjogU2tpcCBQTVUgU0JJIGV4dGVuc2lvbiB3
aGVuIG5vdCBpbXBsZW1lbnRlZAo+ICAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL3Jpc2N2L2Mv
MGE0NDU3MmNmZTFmCj4gICAtIFt2OSwxNi8yMF0gUklTQy1WOiBwZXJmOiBVc2UgY29uZmlnMi92
ZW5kb3IgdGFibGUgZm9yIGV2ZW50IHRvIGNvdW50ZXIgbWFwcGluZwo+ICAgICBodHRwczovL2dp
dC5rZXJuZWwub3JnL3Jpc2N2L2MvOWVmMDQ5NmM1ZGZlCj4gICAtIFt2OSwxNy8yMF0gUklTQy1W
OiBwZXJmOiBBZGQgbGVnYWN5IGV2ZW50IGVuY29kaW5ncyB2aWEgc3lzZnMKPiAgICAgaHR0cHM6
Ly9naXQua2VybmVsLm9yZy9yaXNjdi9jL2IyZmI4NmM5ZGE0Nwo+ICAgLSBbdjksMTgvMjBdIFJJ
U0MtVjogcGVyZjogQWRkIFFlbXUgdmlydCBtYWNoaW5lIGV2ZW50cwo+ICAgICBodHRwczovL2dp
dC5rZXJuZWwub3JnL3Jpc2N2L2MvOGFlZDJlOWZjNzZlCj4gICAtIFt2OSwxOS8yMF0gdG9vbHMv
cGVyZjogU3VwcG9ydCBldmVudCBjb2RlIGZvciBhcmNoIHN0YW5kYXJkIGV2ZW50cwo+ICAgICBo
dHRwczovL2dpdC5rZXJuZWwub3JnL3Jpc2N2L2MvMTNjMDdjZjM4NjQ1Cj4gICAtIFt2OSwyMC8y
MF0gdG9vbHMvcGVyZjogQWRkIFJJU0MtViBDb3VudGVySURNYXNrIGV2ZW50IGZpZWxkCj4gICAg
IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcmlzY3YvYy9iMDYxMTRmOGU3NDYKPgo+IFlvdSBhcmUg
YXdlc29tZSwgdGhhbmsgeW91IQo+IC0tCj4gRGVldC1kb290LWRvdCwgSSBhbSBhIGJvdC4KPiBo
dHRwczovL2tvcmcuZG9jcy5rZXJuZWwub3JnL3BhdGNod29yay9wd2JvdC5odG1sCgpPbmUgaXNz
dWUgaW4gdGhlIGFwcGxpZWQgMTQvMjAgKDE0ZTdhNzZlOTYzOCk6IHRoZSBmaXJtd2FyZS1jb3Vu
dGVyCmJyYW5jaCBmcm9tIHRoZSB2OSBwYXRjaCBpcyBtaXNzaW5nLgoKICAgIH0gZWxzZSBpZiAo
cG11X3NiaV9pc19md19ldmVudChldmVudCkpIHsKICAgICAgICAgICAgY3RyX21hc2sgPSBmaXJt
d2FyZV9jbWFzazsKICAgIH0KCldpdGhvdXQgaXQsIHJ2cG11X3NiaV9jdHJfZ2V0X2lkeCgpIG9u
bHkgc2VhcmNoZXMgKnJ2cG11LT5jbWFzaywgc28gYQpmaXJtd2FyZSBldmVudCBjYW4gbmV2ZXIg
bWF0Y2ggYSBjb3VudGVyLiBUb2dldGhlciB3aXRoIHRoZQp1bmluaXRpYWxpemVkIGNpbmZvIGlu
IDEyLzIwIChkMDMwNTlkMjY4KSwgZmlybXdhcmUgcGVyZiBldmVudHMgYXJlCnVudXNhYmxlLgoK
U2luY2UgdGhlIGFwcGxpZWQgcGF0Y2hlcyBkaWZmZXIgZnJvbSB0aGUgdjkgcG9zdGluZywgU2Fz
aGlrbyBvbmx5IHNhdwp0aGUgdjkgY29kZS4gSWYgdGhlIGFwcGxpZWQgdmVyc2lvbnMgd2VyZSBw
b3N0ZWQsIFNhc2hpa28gY291bGQgcmV2aWV3CndoYXQgYWN0dWFsbHkgZ29lcyBpbnRvIHY3LjUu
CgpTYXNoaWtvIHN0aWxsIGxpc3RzIGEgbnVtYmVyIG9mIGZpbmRpbmdzIG9uIHRoZSB2OSBwb3N0
aW5nOgpodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjA4MDctY291bnRlcl9kZWxl
Z2F0aW9uLXY5LTAtNTg2NTgxMDRlNDg3JTQwbWV0YS5jb20KClRoYW5rcywKWXVuaHVpCgo+Cj4K
PgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
