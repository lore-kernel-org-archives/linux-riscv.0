Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C97B606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 02:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSX1DkfI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JazE7DE7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:In-Reply-To:Mime-Version:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=FQDRZ8NE3dIaikv9Jeylap0oHWF4ZzpB0thXr/13crs=; b=kSX1DkfIaSB7oV3tdGVqo73H0u
	up0QVmwde5lCvgPWsphXZKo1tNkD7FJVR3sskUZQtQy+GxbGECA2sqP1AX5LsZmhZWGE9C1VGU0I9
	h6OujhKVr4u8Cc0P0ll7NYkttKP8cuBlXgC6vv6Kq8sIECDLVyq4kjIR6fQLVLNchDxdmaBqSy7PK
	xd4b3T7fDUovFe7XtmvXaIZStbdZJd7ukiiBfXogyIt740VfbGAfiGONSprfUnQ4mIPja2oq1zObg
	W5ndSjUdN0iukYtAtIZd9ET/8s+5cbSV0ZqaWljSUbdDh+C2q5sOBNINgq5srr9tpyoo5Jh0jYxk2
	wGu8/feQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNCG-00000003K00-23ZG;
	Tue, 29 Dec 2026 02:44:20 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNCD-00000003Jzd-2JBJ
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 02:44:19 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b8fc7740fcso52454527b3.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 18:44:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512255; cv=none;
        d=google.com; s=arc-20260327;
        b=bhHonyVMTgukTAO8KHTSNlQad66oQVA9n7tPlTH616w+vQn5MgFGGx1gquGUDKj+Ey
         gyhg/vQujs7AzQDc7hb7/Ht38BT0WOLlkmU5I78WeE/MFiQbMz/rRV3G9Lh6tkZcTluO
         c7g4Hd8M5PmhZH1h9To3+q/HFGujieoGly4Uxq+71Y6owNbcCOWGFuDLm/vitYeLvhCO
         645KogsYFc7EX0bRpQiNz7UCNUKQIezoTocYbzhbOMjpNrzdDr+DUzkxEUJ281q/cTWq
         dDSD5ExVoeh6NkPjdc8rRDsABDLixp8rPjiDEubnGvatCwggcDn7K6LChmgB2SQwX+WU
         bX1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:mime-version:from:dkim-signature;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        fh=yUyXExzMgn69nDhaX8oROfkAvLmblToVEqgszY4XYpE=;
        b=sTUaZkrZP7T6nGIkfrLIEShBowc15PM6RpG6/jCj5NbAa6l0Ng00FA1xqdV/5Upyt9
         caFBBGH77qKV/iC0t2oAcaoAWAdlxnGur2gtC0zhZ6eGSPrHLh/VGi9AoKM0Y0gj+q3J
         BvyZfhadH8ho3D3S99lyoUktX/gZJH/MrWDEnrsHCgNwriKVTTmHLEG+SCeG/pL8rMBO
         UPt/4Nwow9Ie8nxaHqp0lBWgAJ82yVvIan/NbRVc0puhpSM8X12Ci3Y48YKfcu2UFl0i
         KcztD8jiYTOOSY/GY+hte5ioNauKV5lu+IVwzkd+w3LWNZ5kQRLW3OGIiaO/yt1iHGg4
         OSDg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798512255; x=1799117055; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        b=JazE7DE7dLJwkBn5t9370Vim1JSjmml4apc7yKQPbfzVtkd3A29yLZ1B4e8h0Wwors
         NsD4FlQuluKHJvc6+eygQjk/4GeJdaUYuzg6GYQh1LE0VcZp+FSsbHBUkBtf/e37+BQR
         NSTFT0Lt/dQLWpI/x3FhXKV8GuA09FDDOrR7NvRV1eNBZILty18kNH9TrSWzbQf/LdT7
         u5RSCV5M8u+c6q0aZhElPRQtRrLksyixBvhwdAH5dYKSs8Ob2QSy8b7CsSHNJkLzGRnq
         MxI6GzI7xRORmHrQEBnJDWbFs8drF+xQXoOGzSJMRLamB42zGflvqsafTRGYNBwLhazn
         Sq4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512255; x=1799117055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        b=GWoCdCnXe2PgsUFA5oFTQiHS8XGcWI6Bz6pmkczAA0cw+W7MYipMC0uDRshggQswNY
         8AWT8B/+DPFDFU0bVqHsR0e/2I45fv1LC1DrXrhjpX9sy1/uskAa96paz9UqUsJXXH+u
         M7ZkwvJu8I+39oj2CSsweCC+QTedRZK0E9TQF5f+btrvP9b6o+G0EqQZelHfxauecxXh
         GOvBZjARFaUsbt7p5h9sg7Fa5vPRcnVMGIpDgiV4fewKrVIgrx6GO70VGWvy1ONQoo5R
         Qi2xMexrvKrjAdYwkIGzvKSOxFP+X2XLzb9vy+HoKFF86xc0t2BDm97vxa24f3xhLqA+
         P8hg==
X-Forwarded-Encrypted: i=1; AL+hErFuku4hfdmjKtRlXkL6rofld2qocO+wGRXpguFo//1aDmayGcTeyf0huvMeGy8o/RLId5HvkXrq0VCDWw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHCcShPGRkN52MtFpM+ht43YkA9UEutYrq1gyjTU+5czSrblx4D
	Ctsd1vlSoguH/hKygHzw8xyAR1tfBPdhoiEt0Bq1aj8tLoSzGMhwgoNgJcxv8Knpn70dhM6dgMC
	P/hiymRVnJwQp7a8TItLJ8DN/Fu103aLG1v6rwSy3HVQAnxsHkbly
X-Gm-Gg: AZFdTZdN+s0HIgUnliTpQdGU92LofYH33klEkxoiHOxhLOirtSpcIzPCHW79//qZISC
	WaNvjnpPrWGj0kHBs0uAvUOAiRMfOK+EQJ8it82MZfHNY9UCLvFgbBaYG2Xp5qIxMLx3yEwe/9J
	dbBvw4KDlnihT1LWg5bHDM6Kbs/SWXg/EOdmM1D77Nz3pcMiTo610xsZK05NjXc+RoruI0a7e99
	76Kou76zG+WdF9bRByxXswcGqtYRc/PH0VL0gf419vCCtFeJvx39d3SU8O1lxz2RyzMezNmMMbY
	+2p5OFAz3VW6KQjJYiDSZPgtD/i3OKmXIRkHqOIyTQUA124a2U/pcvYXRDhH17doXZ1pkZLJqB0
	cdPntquLpM2fDRVSVUZRbXZd3MeLPz2nN4UlfIhUdpYms82bh0lj/szxuiDg=
X-Received: by 2002:a05:690c:c512:b0:8b9:45d8:e098 with SMTP id
 00721157ae682-8b945d8e90fmr35450097b3.19.1798512255082; Mon, 28 Dec 2026
 18:44:15 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:44:14 +0000
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <20261228183443.GF2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com> <20261228183443.GF2550@sol>
Date: Tue, 29 Dec 2026 02:44:14 +0000
X-Gm-Features: Aa3M54oocKfV9-z_zsmCW58FTam_HQYrKznfqhsT3_hgLVDhBILAG2gqBrJSDDs
Message-ID: <CACnXVncWoEQexdG=JRrN1Vh2-w8ZtiPNctS+jzL0wfFqU4SCMQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar
 crypto paths
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto <linux-crypto@vger.kernel.org>, Jason@zx2c4.com, ardb <ardb@kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, pjw <pjw@kernel.org>, 
	palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, alex <alex@ghiti.fr>, 
	tytso <tytso@mit.edu>, herbert <herbert@gondor.apana.org.au>, yuanzhu@bytedance.com, 
	cuiyunhui@bytedance.com, davem <davem@davemloft.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_184417_870923_00DC11E1 
X-CRM114-Status: UNSURE (   7.13  )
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRXJpYywKCj4gPiBSVjY0IENQVXMgY2FuIHN1cHBvcnQgdGhlIHZlY3RvciBleHRlbnNpb24g
d2l0aG91dCBwcm92aWRpbmcgdGhlCj4gPiB2ZWN0b3IgY3J5cHRvIGluc3RydWN0aW9ucyBmb3Ig
R0hBU0ggb3IgU0hBLTI1Ni4gUlZBMjMsIGZvciBleGFtcGxlLAo+ID4gcmVxdWlyZXMgViBidXQg
bGVhdmVzIHRob3NlIGluc3RydWN0aW9ucyBvcHRpb25hbC4KPgo+IFllcywgYW5kIHRoYXQncyBh
IGJ1ZyBpbiBSVkEyMy4gwqBWZWN0b3IgY3J5cHRvIG5lZWRzIHRvIGJlIHJlcXVpcmVkLgo+IFRo
ZSBSSVNDLVYgcGVvcGxlIG5lZWQgdG8gZ2V0IHRoZWlyIGFjdCB0b2dldGhlciBhbmQgc3RvcCB0
aGUgcG9pbnRsZXNzCj4gZnJhZ21lbnRhdGlvbiBpbnRvIHR3byBjb21wbGV0ZWx5IGRpZmZlcmVu
dCBjcnlwdG9ncmFwaHkgZXh0ZW5zaW9ucy4KPgoKWWVzLCBJIHVuZGVyc3RhbmQgeW91ciBjb25j
ZXJuIGFib3V0IGZyYWdtZW50YXRpb24uIEknbGwgc2VlIGlmCnRoZXJlJ3MgYW55dGhpbmcgSSBj
YW4gZG8gdG8gaGVscCBhZGRyZXNzIHRoaXMgYXQgdGhlIFJJU0MtVgpwcm9maWxlIGxldmVsLgoK
VW5mb3J0dW5hdGVseSwgdGhlcmUgYXJlIGFscmVhZHkgQ1BVcyBvdXQgdGhlcmUgd2l0aCBzY2Fs
YXIKY3J5cHRvIGV4dGVuc2lvbnMgYnV0IHdpdGhvdXQgdmVjdG9yIGNyeXB0by4gRm9yIG5vdywg
SSdtIGZvY3VzaW5nCm9uIG1ha2luZyBiZXR0ZXIgdXNlIG9mIHdoYXQncyBhdmFpbGFibGUgb24g
ZXhpc3RpbmcgaGFyZHdhcmUuCgpUaGFua3MsClpoYW5wZW5nCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
