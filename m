Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F4C606A33C
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 10:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H3PMxE4l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=e24TM+tD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HSBclvFDAfAi+m/Zmb7Z6pzzdMYfTaAV07vQLYKb6mk=; b=H3PMxE4l4k8lqp9512J/XZq0ZW
	ONnkvGJJgMatFRwoC4N/SOj1QrBvP+smfNiPmy81vdWJ5E4VlCj5sT2fcM7aHa0ks0/kMOQmIISXe
	qm/b30j4kAv8nbuxrRILbZhMGoW81EVVikUhUOXP/ENSo6msMjpE5b5FHek4GGcsoUwK9MQ6MTzi3
	OwQZS9ka1pfpNHEZj1LrROX/YYT3uhnHc5OjjkPNZuPIwPu9emcNkvgwt6zkUTT8SJzINmOX9zHJH
	iEFVK+lzgyzr7obDu9KR8VA5mbJmF5gpv7bqJLLfpgtdUZQJzIoKpaG7bvPOmsgn3y0EzLgf75aIM
	Jbq32hLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhiS-0000000BBZa-14UJ;
	Wed, 02 Dec 2026 10:37:36 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhiP-0000000BBYx-1Tno
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 10:37:34 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-491971ac844so11207840f8f.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 02:37:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796207851; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3oqgc37+swo2vCkuWY11FGZSp4uVd+VzAXYZ4agaIwsHKJLOmqewy9XGUhNGhKaWX
         1l74/N2mKNRpBcB3j3v0FIiT5snDEEpQVUSD3VXIIcoJRP9yJHxI/h+nSRpPk34pnf0I
         ym8viyH8LEmK3bGBbD09lYohQys+rzWGRoRK9856uywQ9md9XSQIS50I2zsx8bPZ9BvD
         8rcqucg2R/fBN7xA31a+4IYbN0dlG5XthXcZGwAtBzxk7uRMCfpQ11nB/2AjAcsTpTdK
         QPVUoxdNC241CAaF6NKLSCvsPfDEWK8oAcAA878QPczW7Z2TLI62m9sVomMb08/3CC9l
         3+ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
        fh=4BQ9MXj36+MaSVKAOvbamO+waj+NLcoZHLiZ/WY0G54=;
        b=EEJbuaXE9G7eLmG6j/pujvEfpDVDFeNKFHQ+9oYBDCqDHa6JMxi5TKyJy6njv8pRg1
         VeNdKxv9TIUCFjC23VkpAs/F6wx/o7coTXYBjLiFQG17labG0A57TvwQonbs4b4L9OIu
         e3MvJ//f8U/BsHtOJlZCIZeKjLHHJiUml1qIEdZ8vAU3AQepnuX7kPWidFMEGS3zZzjP
         tSSLGnNR/NcGjlU895Cxe3/WiuJMM7ishjZgu0RccRboPK+c4yP7zmaZq/g1jkvaDP0k
         zmm7jBUtYRGLEWjDaN1pgZM3EVbfH/8waYpgFVnU5D6eucRto/L7pStExdMb5ffjERHw
         p+pQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796207851; x=1796812651; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
        b=e24TM+tDFuo2p8oWiU2j18Q78Pa67110DciQ6d8Db+C9wHdJxPXbimh/LEq/af+Epk
         Bd1vVTjohjczymuPj5SM9w0s0TRXkTqnMX+jTOL0kciph9Mbi5AWuFbX1tW8cNbVc61E
         QqvdgDw66SaCIvKpCFhXwNfKEQGQdPzEcBg0J31z4tziNf8gHD695Ncw/0O8nVZWyRx+
         VDRSUID5B7yRC6F6fNd4cCF0O6Ew6p6i4seUfZANVpEFBkBy7i4a6DHi6EjW+XtBOp+L
         OdaLovspGnO8hYNP1twhpoW0S+nvWZm7LoMFC5CGaYXgeHvXYHe2qhHjUFmw+qNsO3LK
         JRcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207851; x=1796812651;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
        b=svLlLFGDsi9hdp5GSTUGJ5dBHdQInt+qI49RXjskuE/HOD+dpCLcTM38o3xmhlwaTa
         1gvZv6wjBqpyXFhwncMK9bNZ14QeCldRvW+u5/IfEydPxRqsLeP+RzcCa4jZ0ie4PIiz
         ddP/2pA/KRStesZKa7yTu2wA//GIS/OQN5pDJkQ7H2WsLO33nvljzO/Pr5/K2RpSMfvs
         SuG5wzxFrpPmwAmdvISyEkR5bzKvuH0IFxe4FzDSioRC0P6Q3IAsioQpFCp55IQJ6PaN
         8o1s7xmUxXI0rQRCdQGwh6Zp6cceQ3eqQWP9HZxS7dmrw2n4VB5gmrWi89x/GAHn7AD2
         UHFA==
X-Forwarded-Encrypted: i=1; AL+hErGIuCc+7Y1d1VGtOzHdsj8dpEKHDFnSPRuwRx9oUMiRg/ebuDKskPP/Q77qYyzbVx+aN/okxZayY5AFJA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9N9ok1DmYewzgKRi4kE8jTMriZcY0iLrZH7hT4w8aHvbW7A3sC
	YyM9S8Y7aoCStphn4mmKJoZPMmN4+jmfxNzDcA4FxQ8fNVl0T5IWAnMZmXCOhszlkfGs2/qC92v
	IctRR8+/DfQMkFnNklGY4sEK/cSYniEKpWAqRPRDjNw==
X-Gm-Gg: AZFdTZfQX79+zu5sAhuQv9n1WBqELCuSa5Zb+HVz09X8xUwDShia86KTmF2F4Wl5CPy
	Emhz38N+e+mBEezSZuFXpFfgiF2Qp7JFugEUx7qlHgB+IEII73FHa1Z235kLjSyJ+7GXZ8yspD+
	dQuTSptw4dkL8lwSloev5nxBo+SpkcmEP/Fl8FStLtETlkWD4ID8y4Vfdm6afvA6yRFCDSheW0v
	wCUaQNBNuHI3WoFOaDbvS6VvWECtgsnLtuzhGHTrMZ/MonsQmeYiyeG5a6xXQncfAV8QUtUAQvN
	z7ZiQ8n8zrLMwQ+6jHUKdmu6Nnf9ZdkZdIBEl/xL9cAvX/lk5txicjIgwczb+qajXAsUViWTcC8
	RK9u+D9rykFCPzSts1KhJx4G4a9Vp3qbrsLmLQps4gMNI8LQLq/n7xsZE53Fbz4Wnb9H4nucICH
	QnvHXx3lDGCndYHySswykRRbD1AYz+CwNL+tJarN1oJWzBLVXRrRoI
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id
 5b1f17b1804b1-4bb88813157mr787375265e9.26.1796207851307; Wed, 02 Dec 2026
 02:37:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
In-Reply-To: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 16:07:19 +0530
X-Gm-Features: Aa3M54pH2aVrANcADaFgyvL2CmwSRn6Us2DSU4lCnqbc26cpMKbcXttodZDxqDQ
Message-ID: <CAAhSdy0WQpAYHAhQN7NcaqOtx8Juvfs+x+GHZAL7wuqRiA-QZg@mail.gmail.com>
Subject: Re: [PATCH v2] irqchip/riscv-imsic: Use the global config for ACPI
 fwnode lookup
To: Shankar C <shankar.c@oss.qualcomm.com>
Cc: tglx@kernel.org, radu@rendec.net, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, sunilvl@oss.qualcomm.com, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	shankar@fw64.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023733_443088_4F3BA833 
X-CRM114-Status: GOOD (  17.48  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMzoxMuKAr1BNIFNoYW5rYXIgQyA8c2hhbmthci5jQG9z
cy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhlIElNU0lDIGZpcm13YXJlIG5vZGUgaXMgYWxy
ZWFkeSBhdmFpbGFibGUgdGhyb3VnaCB0aGUgZ2xvYmFsCj4gY29uZmlndXJhdGlvbiwgc28gdGhl
IHNlcGFyYXRlIEFDUEkgZndub2RlIHBvaW50ZXIgZHVwbGljYXRlcyB0aGF0Cj4gc3RhdGUuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBTaGFua2FyIEMgPHNoYW5rYXIuY0Bvc3MucXVhbGNvbW0uY29tPgoK
TEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKUmVn
YXJkcywKQW51cAoKPiAtLS0KPiBDaGFuZ2VzIGluIHYyOgo+IC0gU3RvcmUgdGhlIGdsb2JhbCBj
b25maWd1cmF0aW9uIHBvaW50ZXIgbG9jYWxseSB0byBhdm9pZCBjYWxsaW5nCj4gICBpbXNpY19n
ZXRfZ2xvYmFsX2NvbmZpZygpIHR3aWNlIGluIGltc2ljX2FjcGlfZ2V0X2Z3bm9kZSgpLgo+Cj4g
IGRyaXZlcnMvaXJxY2hpcC9pcnEtcmlzY3YtaW1zaWMtZWFybHkuYyB8IDkgKy0tLS0tLS0tCj4g
IGluY2x1ZGUvbGludXgvaXJxY2hpcC9yaXNjdi1pbXNpYy5oICAgICB8IDggKysrKysrKy0KPiAg
MiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCj4KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1pbXNpYy1lYXJseS5jIGIvZHJpdmVy
cy9pcnFjaGlwL2lycS1yaXNjdi1pbXNpYy1lYXJseS5jCj4gaW5kZXggMDY3MjZhMDYyYjc1Li4w
ZmI1NDg0ZDBjZDcgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1pbXNp
Yy1lYXJseS5jCj4gKysrIGIvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1pbXNpYy1lYXJseS5j
Cj4gQEAgLTI0OCwxNyArMjQ4LDEwIEBAIElSUUNISVBfREVDTEFSRShyaXNjdl9pbXNpYywgInJp
c2N2LGltc2ljcyIsIGltc2ljX2Vhcmx5X2R0X2luaXQpOwo+Cj4gICNpZmRlZiBDT05GSUdfQUNQ
SQo+Cj4gLXN0YXRpYyBzdHJ1Y3QgZndub2RlX2hhbmRsZSAqaW1zaWNfYWNwaV9md25vZGU7Cj4g
LQo+IC1zdHJ1Y3QgZndub2RlX2hhbmRsZSAqaW1zaWNfYWNwaV9nZXRfZndub2RlKHN0cnVjdCBk
ZXZpY2UgKmRldikKPiAtewo+IC0gICAgICAgcmV0dXJuIGltc2ljX2FjcGlfZndub2RlOwo+IC19
Cj4gLUVYUE9SVF9TWU1CT0xfR1BMKGltc2ljX2FjcGlfZ2V0X2Z3bm9kZSk7Cj4gLQo+ICBzdGF0
aWMgaW50IF9faW5pdCBpbXNpY19lYXJseV9hY3BpX2luaXQodW5pb24gYWNwaV9zdWJ0YWJsZV9o
ZWFkZXJzICpoZWFkZXIsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IGNvbnN0IHVuc2lnbmVkIGxvbmcgZW5kKQo+ICB7Cj4gKyAgICAgICBzdHJ1Y3QgZndub2RlX2hh
bmRsZSAqaW1zaWNfYWNwaV9md25vZGU7Cj4gICAgICAgICBzdHJ1Y3QgYWNwaV9tYWR0X2ltc2lj
ICppbXNpYyA9IChzdHJ1Y3QgYWNwaV9tYWR0X2ltc2ljICopaGVhZGVyOwo+ICAgICAgICAgaW50
IHJjOwo+Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvbGludXgvaXJxY2hpcC9yaXNjdi1pbXNpYy5o
IGIvaW5jbHVkZS9saW51eC9pcnFjaGlwL3Jpc2N2LWltc2ljLmgKPiBpbmRleCBiN2JlMWFhZDc3
NzQuLjg4NmY4MmU1MjU0NiAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2xpbnV4L2lycWNoaXAvcmlz
Y3YtaW1zaWMuaAo+ICsrKyBiL2luY2x1ZGUvbGludXgvaXJxY2hpcC9yaXNjdi1pbXNpYy5oCj4g
QEAgLTk2LDcgKzk2LDEzIEBAIHN0YXRpYyBpbmxpbmUgY29uc3Qgc3RydWN0IGltc2ljX2dsb2Jh
bF9jb25maWcgKmltc2ljX2dldF9nbG9iYWxfY29uZmlnKHZvaWQpCj4KPiAgI2lmIElTX0VOQUJM
RUQoQ09ORklHX0FDUEkpICYmIElTX0VOQUJMRUQoQ09ORklHX1JJU0NWX0lNU0lDKQo+ICBpbnQg
aW1zaWNfcGxhdGZvcm1fYWNwaV9wcm9iZShzdHJ1Y3QgZndub2RlX2hhbmRsZSAqZndub2RlKTsK
PiAtc3RydWN0IGZ3bm9kZV9oYW5kbGUgKmltc2ljX2FjcGlfZ2V0X2Z3bm9kZShzdHJ1Y3QgZGV2
aWNlICpkZXYpOwo+ICsKPiArc3RhdGljIGlubGluZSBzdHJ1Y3QgZndub2RlX2hhbmRsZSAqaW1z
aWNfYWNwaV9nZXRfZndub2RlKHN0cnVjdCBkZXZpY2UgKmRldikKPiArewo+ICsgICAgICAgY29u
c3Qgc3RydWN0IGltc2ljX2dsb2JhbF9jb25maWcgKmdsb2JhbCA9IGltc2ljX2dldF9nbG9iYWxf
Y29uZmlnKCk7Cj4gKwo+ICsgICAgICAgcmV0dXJuIGdsb2JhbCA/IGdsb2JhbC0+Zndub2RlIDog
TlVMTDsKPiArfQo+ICAjZWxzZQo+ICBzdGF0aWMgaW5saW5lIHN0cnVjdCBmd25vZGVfaGFuZGxl
ICppbXNpY19hY3BpX2dldF9md25vZGUoc3RydWN0IGRldmljZSAqZGV2KSB7IHJldHVybiBOVUxM
OyB9Cj4gICNlbmRpZgo+IC0tCj4gMi40Ny4zCj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcmlzY3YK
