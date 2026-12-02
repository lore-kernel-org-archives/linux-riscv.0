Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCB6606A32C
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 18:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pt7RB8lr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcqD7IlQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E316WtYEvF7WxD9ObAoVgRV5Gof1b0zuyZT1wUOhrAE=; b=Pt7RB8lrAY6Hu2ILqHjYxSEmHF
	g1clGXQaxP6RNDekgvT/JLySNyZnr2bPBZvEhYxQkISPoqxagzwqc6Q4K+ZtdMTWOCoLCNMAppH+o
	IM8pq3Ly8btSuNgpVduP9upW9Q7Q7D6sQiXCuj9/vCOSYeJaXFCnXT0hfv7+WCt+WFFRTJUQWky5c
	5ZBMo4+Q70OvuyTJGXJEFyR3GNwX9QhhP988ClaIevyD6XAOXsoSms0FAOEtZ0y/JiUtNp4zPmviu
	98svL2lt0nZjGVXOeAf/XSOI0FDB92NW0XUOa2Dpv2ALcFKNa0ha1p9mmN/zWarMAKMJx/bW8+4sX
	1oQj5S8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoum-0000000CWHZ-1MMf;
	Wed, 02 Dec 2026 18:18:48 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoui-0000000CWH3-1Eqr
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 18:18:45 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f04e3bf46dso100325575ad.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 10:18:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235523; cv=none;
        d=google.com; s=arc-20260327;
        b=D/H/lfrQ7R0L/lxB7/x+Pt4YCdkyaKzsNd0Aj5IErs+D9+LEvjUiOG1+dDlK7L+CLf
         tQC/UHSfj6NQf8iuk8KBxWlky19h/vEwovmEDzO0YggbL3Q7EEkyhs3b90EXdIA9np/s
         9FYjZKZnQN2HeyBJOMrH92qqRZ6cG9qb3r0dwpino94zVHoUcF1hDHT7tME7X7wji7Lv
         iD3IC2fFo6XrDnnt8z/IlKlrWD1gA9fqnvNGbsb4KuNmkfCmYfgOA76Dx3WIzpl3sq4R
         NTpS57kejLmr/fMjMss09U+pkAWS3bLKj1xm/jiZyiXEd5EQAh7zxblzDNbjE5VQVgI6
         CiRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        fh=+9jcQH14LCoaFeDPbOOCzpTNhnV0r70kYmeYQt0aw+o=;
        b=gXfZ1hAWCDKjf1iVKYFf4KzF9x+EcDYi/RnBu2UDS0HfjYBFXABo46V6KqwR0uG+Gn
         LDs7+2VkaHXg8H19liVqR10eEWt84i64Cu/mvAAOsveL11lzTpzkncMX40O9orcmE1qM
         mOcTcar4kysrzUhSHcOV/0pQVG5bwz9BIwuUK6vf0XDJ47QCuRVWUOoCy/lBpwwPsQIB
         A/2HLtfUFizu6GU1UkCU3sUKDedumV4gIy4WVMsNA9fT8EYbqlBtSFzOfRUxFLTk9zgb
         1Pp57KoU1HhJ9KkzlYYuWLnQy0CbYiTMTWwMS6Xua6dve79P1RN0SfeHfvUcwhQgbVvF
         W9Pw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235523; x=1796840323; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=wcqD7IlQosqZ6t1ZYg2GBVXPj76E7HKzBr7y+/r3dsmssyrUmAp505NDphD9mstIhK
         XrEiNYvTkyFGAgY5kTWBDuBQUjgfB5+Hz0avlhdIlgpP9ecvivk1KeTvnr9tQJPGLcTk
         SBH0qFMdppz2GNBsTCgwEil9BZ1Rk2yPtuX5ePUmGbvwprIdqQvB2a4tgA7oZ9grIXvz
         fgFSJ3usXWCvOWEhp/r70TOvtoNUyRDc0SVWOKQw49yxM/i7K+iH8Un1he6kKBbPkC+T
         iDoSULIECZ7u4gQjnw4g6MNLwVgIw/hYT7+maajkIoKE5sZDfT1QzVBCUGVHuvVqZHiG
         4cfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235523; x=1796840323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=cyfYWode6Y11cnu/EsaoCplsYuz/s7vRelWk6I0jEnlbEgMNSiGxoor52fbM40gRU5
         V9XL8SEHvBeatjnYqEdkC5pi+YnJ7ZdhlNbwQQc0H3keFRaSCP67p5S+3zmcY6IgW024
         L+S1VdGxgBnokIYyVWhz8Bl7DHJao1v9QcOnHPdikmHCW+XuGm2Y0EgDo3dC5TRRrSpK
         IpOxc3vToC8VFotxy2tF9R7jGwdzrDCTCyrXuEPHvs2wq0RzLNAdeBPP6HOr2tu3Jclu
         bx4FA44oUvTFi3bdAG/exJLyv8MLdzztPJnjtvsDtbfP+b5LVQL0KOY8YgjyJ74WDaF0
         4oVA==
X-Forwarded-Encrypted: i=1; AL+hErFSA0UNkAJ9J9M5XM1owIMg4K7ocdbvuEgRoZamv4iXO3iW1h7EQKFY56Jfjhu+q3uLks0/bE+ZCkSc+w==@lists.infradead.org
X-Gm-Message-State: APuU4Z94OfM/nCo4wiZbfxrNnxbTEfeQT0aQyoxkX1/MXXtC7/JVsPQc
	6Zz2fjQnFjfODqI4g6EjdZX8HNLm4FkQgCq4ElsUK8nK3S4hsnNPmTQUG/THFR3h+WKMQB+9ySY
	b0Zt74MNKIWg0ESJUBWeXjTYsC9PhHlM=
X-Gm-Gg: AZFdTZfJ1/sdQElXEsm0CMGiGlNxsAIQg5K/ofxB9rVm8YqjFY28mlqTY97yCyunP4o
	wk6m0tNe+yigTG2TnZHV8+h765k2mmNFhRFOT+eV5lQ3fJcy1nKwsTVp5bK+ZkP5djGDJgXfyug
	SrjAMEZqERG/qkAhuvqT2sVzsn3CG/c650IWPHuW/39dQ4jLhDzD82ZTsMDZPv6i2XZ4gihfsC7
	BFbTZfLflj387KrVo4WVzY62XhquVUkc12Vn9kB2WQXfWF9zEaMh5/gEojPK5MOYtGew/lSy7k8
	8qa8T4p7WmVher/H/YnRQlfJ4cFW38UnEkIrr9G9dp+agQPOhEDU75EUww1T8R+nl3ISmAbQo5U
	jkz+m2pO7qbeqzvgBoItvk07tRis0aP8mHTP7
X-Received: by 2002:a17:902:ec8a:b0:2f0:446d:30cb with SMTP id
 d9443c01a7336-2f0446d312emr467209525ad.15.1796235522902; Wed, 02 Dec 2026
 10:18:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260902-07-k3-sdhci-fix-v1-6-b15c5d0f64fd@kernel.org>
 <20260907155300.1411173-1-alan.tseng.cs@gmail.com> <CABdCQ=Mi3M8vGCYjURicNWy-Bh22qN199jOdHA5rEfTzui2b_A@mail.gmail.com>
 <CACwt7EYh9+MZHC7Qn910iOxvnjd42u_NoSX3+YpjQCxCxtY=6Q@mail.gmail.com> <20261201063004-GKE27669@kernel.org>
In-Reply-To: <20261201063004-GKE27669@kernel.org>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 19:18:00 +0100
X-Gm-Features: Aa3M54r4yLPLy-QIEHzBUGv5ej7KEmocitB8oHaHM9aXm5MMBZp26dziP8WqDtY
Message-ID: <CABdCQ=P6ZxREgBDfdFyuW7TMuuXJLB-PJ9Ry7z0J=7Rv+Vo2Kg@mail.gmail.com>
Subject: Re: [PATCH 6/7] mmc: sdhci-of-k1: Improve RX tuning window
To: Yixun Lan <dlan@kernel.org>
Cc: alan <alan.tseng.cs@gmail.com>, adrian.hunter@intel.com, ulfh@kernel.org, 
	long.wan@linux.spacemit.com, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101844_358088_876DCEC9 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RWwgbWFyLCAxIGRpYyAyMDI2IGEgbGFzIDc6MzAsIFlpeHVuIExhbiAoPGRsYW5Aa2VybmVsLm9y
Zz4pIGVzY3JpYmnDszoKPgo+IEhpCj4KPiBPbiAxOTo1OCBTYXQgMTkgU2VwICAgICAsIGFsYW4g
d3JvdGU6Cj4gPiBPbiBUdWUsIFNlcCAxNSwgMjAyNiwgSWtlciBQZWRyb3NhIHdyb3RlOgo+ID4g
PiBBIGp1bXAgZnJvbSBhIG1pbmltdW0gd2luZG93IHNpemUgb2YgMyB0byA1MCBkZWxheSBjb2Rl
cyBpcyBxdWl0ZSBkcmFtYXRpYy4KPiA+ID4gQ291bGQgeW91IGNsYXJpZnkgaG93IDUwIHdhcyBj
aG9zZW4/IElzIHRoZXJlIGEgc3BlY2lmaWMgaGFyZHdhcmUgc3BlY2lmaWNhdGlvbiwKPiA+ID4g
cGh5IGRhdGFzaGVldCByZWNvbW1lbmRhdGlvbiwgb3IgdGVzdCBkYXRhc2V0IGFjcm9zcyBtdWx0
aXBsZSBib2FyZHMgdGhhdAo+ID4gPiBqdXN0aWZpZXMgdGhpcyBleGFjdCBudW1iZXI/Cj4gPgo+
ID4gNTAgaXMgbm90IG15IG51bWJlcjsgWWl4dW4gd291bGQgbmVlZCB0byBhbnN3ZXIgd2hlcmUg
aXQgY29tZXMgZnJvbS4gV2hhdAo+ID4gSSBjYW4gYWRkIGlzIHdoYXQgdGhlIHZlbmRvciBkcml2
ZXIgZG9lcy4gSW4gU3BhY2VtaVQncyBzZGhjaS1vZi1rMXguYwo+ID4gKGJpYW5idSBsaW51eC02
LjYpLCB0aGUgZGVmYXVsdHMgd2hlbiBEVCBzYXlzIG5vdGhpbmcgYXJlOgo+ID4KPiBUaGUgNTAg
bnVtYmVyIGlzIGEgY29uZmlndXJhdGlvbiBzdWdnZXN0ZWQgZnJvbSB2ZW5kb3IsIHdoaWNoIHNo
b3VsZCB3b3JrCj4gZm9yIGFsbCBib2FyZHMsIGl0J3Mgc3RpbGwgYW4gdmFsdWUgZGVyaXZlZCBm
cm9tIHN0YXRpc3RpY3MsIG5vdCBjYWNsdWxhdGVkCj4gcHJlY2lzZWx5Li4KClRoYW5rcyBmb3Ig
dGhlIGNsYXJpZmljYXRpb24uIFRoZSB2ZW5kb3IncyBleHBsYW5hdGlvbiBvZiBob3cgNTAgd2Fz
CmNob3NlbiBhZGRyZXNzZXMgbXkgY29uY2Vybi4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcmlzY3YK
