Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD17B606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 03:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g2tbCNpP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtw+rkEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9zCyhBImBF8uEl/Lu3Gm8js+QvSxSgedutLTwhRdhb8=; b=g2tbCNpP6aL3uXuNeSIz32OoEC
	MhvM0CiFDYOTWquZfK1c2xlJ2xnjauJKooEe6A8Dc+7PPGI1d2HfZEjKysLE5decZ5TQTztNZRwtq
	7nxRD6BfIKUXe8eLyEJeT4gQ5UsXoI27+kOi0X3Ay77Ywx/uQd5pIkPn6H9bSLZjk7QGUifJ/HlHF
	MKJ9APHJWVolAl6tnBRghL1Ir421qkUc1xFUz0iSbC+AMmA/00JVcfOGKr7LWQRqnmAuAbyLsOgA6
	p4e6TPng+YtOxsQX8LihGTHQuyGPbCqT6P/YOq++jm/FO0cYjf4zw6a7TuoDoamZfuW3QculuZ1V9
	DdC10Ohg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEzB-00000006UeS-0Hon;
	Tue, 01 Dec 2026 03:56:57 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEz8-00000006Ue5-0jvK
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 03:56:55 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ccca948203aso7633579a12.3
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 19:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097413; x=1796702213; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wWu2M6fZPNuVhY4ixCygPV0kdsXUlehVTo+pmbxDmsM=;
        b=Wtw+rkEaUWNG89QLObZ4419RuqNdPhGG9trOWgk/ETM8PPo8ydCwlSMehGFPlGjiBW
         13SYowtzIC0l+WYDx9vwVHvbZxSju4Hc6B6jKTV2lGz6TVUaPyLo47kXjh7sVa4js5oZ
         CETqgPO91tPwZKOhm7OB5qMUM2fc2y45NjUgnmu2EOj2d94RA5tQljuneLWrYKwhvPYK
         HoyZ4z7CLSOZPpf1bPGcVGTvXr6bXJZan26hEW5p8MEc39wnGiIByL6IqK+y4GEG9VH3
         4uJo/6JLHEeHdZZAnCtuBydSpAPkU1OMrfPnV+I9f3VyfAmWd0ztpPr41cV6whwlxZtO
         gHgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097413; x=1796702213;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wWu2M6fZPNuVhY4ixCygPV0kdsXUlehVTo+pmbxDmsM=;
        b=QUqEIE9n6dkiozSQbYqPRIeT55n8dwDFWvzsqMnZfP2x30r8VeVEZauDw5OxVTS0ED
         yGQOBX3LU9/SUu6TMWUy0bsUSnW7MmY/+Y9KQBym01z8xuv2yOfYtw7uYgWaR9EVK3Pe
         82LKDJily/Rq6DtzZWKLd27SqKmlqUOzndxn7pitl1Yn2mZ16EnkD3MW6CzPUPR4aXiO
         7h0y+ABKmK5VMgLvMb80r9iM2mv1TjMyE/NZh9IK7XYmnmkRaQz59JXT2dVPUry/RHJu
         Viad+blMrfBkqz0h0iOSb8F66Pq4OEdKD8S5MF5iCxlBbDMVpQOI5kl+DD9Hoab6Migv
         Pr8Q==
X-Gm-Message-State: APuU4Z+qE8LnD2of+Uo10L6l5VdNQ0BnbN9dykSz5Uczkt+APis/xA33
	EztkY5aF/k9JwNotNdlFb4Bm9XDdpjfEF6U5zixhe8emXTvRznGaDa6K0BkTXg==
X-Gm-Gg: AZFdTZdkbac2t+IKfV+HJzzWJEWEa8cyVU2KIgBkQZOxu1uf8sGTOK0vrm2wq4Si6OM
	JIqzOvl9tTEZcXTWOmUKGL9oZPK1GnK4xF41zhBwtsvtkGj2hqsqQ/D67KrhSH6Bdjq/o5nXkzh
	58HRfxljItBXlFf9l3RzPh+Yi0RQ73rr4OzHpZrO+CmL/kbx1JcPhylm3zKWlhnUaUxKNDiQo+o
	abnkIIYeveN9XW1zb3sGH+LnWNdpVUDlc0A3K6vt1QsIG3DGyGXbvehZsvRlwoYjmAfXoxUrjWG
	J4VOc41+JZphCOrwR7aUq2fQf4vEPAXOXzPdavxL+y4MlUm1XNe2R8s4AI/wCqFelRTZAmcd3ms
	BS7BD6ML8jRJMD0Qh+PS4latoevispW8T/IPNk6yfY3I2Dy1c4zHPxelRUB3qKNR68TKk6ch7bA
	ezeFQ9Lv1nlYz6DRBPO+Hrbm5E5uV12E77pSPM6jZBoMmDezUU8JT4TESDO86mttgi35+pMaaRN
	N+rjIxnqx4ejB1NI+S5uJ589kVUngINdZRd/lckweo1gz+zqIzRssY12wOuRgCkVGcHfSB5c7N9
	K7QxvEBW5hgBXLxa4QoLP4FTUx7ugynE0QhbrSofIWBXn0iCRj6FNrER2Kf0Y7FWEK7DmbpWNnq
	xck1zlzOTYvSCAeEl+Pjyw23lRvtpq/Rm/Q==
X-Received: by 2002:a05:6a21:6f11:b0:3f8:d7eb:1ac1 with SMTP id adf61e73a8af0-4014d456c18mr37532421637.53.1796097412457;
        Mon, 30 Nov 2026 19:56:52 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c86d821637sm19299876b3a.0.2026.11.30.19.56.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:56:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 03:56:51 +0000
Message-Id: <DN93E8440I53.33AUGEGVYCH1A@gmail.com>
Cc: <linux-riscv@lists.infradead.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v1] riscv, bpf: Remove invoke_bpf_mod_ret in
 code comment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Pu Lehui" <pulehui@huawei.com>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, "Puranjay Mohan"
 <puranjay@kernel.org>
X-Mailer: aerc 0.20.1-355-gf870624f6c37
References: <20261130090000.2848-1-yangtiezhu@loongson.cn>
 <676a79e8-2c68-4d04-85c1-ab94ea7656cf@huawei.com>
 <0e7d9ed9-bfa2-a66d-c6b5-76427dddcf7d@loongson.cn>
In-Reply-To: <0e7d9ed9-bfa2-a66d-c6b5-76427dddcf7d@loongson.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_195654_223407_AF5BBCB2 
X-CRM114-Status: GOOD (  21.09  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uIE5vdiAzMCwgMjAyNiBhdCAxMjoyMSBQTSBVVEMsIFRpZXpodSBZYW5nIHdyb3RlOgo+
IE9uIDExLzMwLzI2IDc6NTYgUE0sIFB1IExlaHVpIHdyb3RlOgo+PiAKPj4gCj4+IE9uIDIwMjYv
MTEvMzAgMTc6MDAsIFRpZXpodSBZYW5nIHdyb3RlOgo+Pj4gVGhlcmUgaXMgbm8gZnVuY3Rpb24g
aW52b2tlX2JwZl9tb2RfcmV0KCksIHJlbW92ZSBpdCBpbiB0aGUgY29kZSBjb21tZW50Cj4+PiB0
byByZWZsZWN0IHRoZSByZWFsaXR5Lgo+Pj4KPj4+IFNpZ25lZC1vZmYtYnk6IFRpZXpodSBZYW5n
IDx5YW5ndGllemh1QGxvb25nc29uLmNuPgo+Pj4gLS0tCj4+PiBJIGd1ZXNzIHRoaXMgaXMgYSBj
b3B5LXBhc3RlIGlzc3VlIGZyb20gb3RoZXIgYXJjaGl0ZWN0dXJlcywKPj4+IGJlY2F1c2UgdGhl
cmUgd2FzIGFscmVhZHkgbm8gaW52b2tlX2JwZl9tb2RfcmV0KCkgaW4gdGhlIGluaXRpYWwKPj4+
IGNvbW1pdCA0OWI1ZTc3YWUzZTIgKCJyaXNjdiwgYnBmOiBBZGQgYnBmIHRyYW1wb2xpbmUgc3Vw
cG9ydCBmb3IgUlY2NCIpOgo+Pj4KPj4+ICQgZ3JlcCAtcm4gImJyYW5jaGVzIHNhdmVkIGluIGlu
dm9rZV9icGZfbW9kX3JldCB3aXRoIiAuCj4+PiAuL2FyY2gveDg2L25ldC9icGZfaml0X2NvbXAu
Yzo0NTUyOsKgwqDCoMKgwqDCoMKgIC8qIFVwZGF0ZSB0aGUgYnJhbmNoZXMgCj4+PiBzYXZlZCBp
biBpbnZva2VfYnBmX21vZF9yZXQgd2l0aCB0aGUKPj4+IC4vYXJjaC9hcm02NC9uZXQvYnBmX2pp
dF9jb21wLmM6MzUyNDrCoMKgwqAgLyogdXBkYXRlIHRoZSBicmFuY2hlcyBzYXZlZCAKPj4+IGlu
IGludm9rZV9icGZfbW9kX3JldCB3aXRoIGNibnogKi8KPj4+IC4vYXJjaC9wb3dlcnBjL25ldC9i
cGZfaml0X2NvbXAuYzoxMTUwOsKgwqDCoCAvKiBVcGRhdGUgYnJhbmNoZXMgc2F2ZWQgaW4gCj4+
PiBpbnZva2VfYnBmX21vZF9yZXQgd2l0aCBhZGRyZXNzIG9mIGRvX2ZleGl0ICovCj4+PiAuL2Fy
Y2gvcmlzY3YvbmV0L2JwZl9qaXRfY29tcDY0LmM6MTMwMDrCoMKgwqAgLyogdXBkYXRlIGJyYW5j
aGVzIHNhdmVkIGluIAo+Pj4gaW52b2tlX2JwZl9tb2RfcmV0IHdpdGggYm5leiAqLwo+Pj4KPj4+
IMKgIGFyY2gvcmlzY3YvbmV0L2JwZl9qaXRfY29tcDY0LmMgfCAyICstCj4+PiDCoCAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPj4+Cj4+PiBkaWZmIC0tZ2l0
IGEvYXJjaC9yaXNjdi9uZXQvYnBmX2ppdF9jb21wNjQuYyAKPj4+IGIvYXJjaC9yaXNjdi9uZXQv
YnBmX2ppdF9jb21wNjQuYwo+Pj4gaW5kZXggYTdhN2QyZjlkYTg1Li5mYjU4NTI0Y2QwOTUgMTAw
NjQ0Cj4+PiAtLS0gYS9hcmNoL3Jpc2N2L25ldC9icGZfaml0X2NvbXA2NC5jCj4+PiArKysgYi9h
cmNoL3Jpc2N2L25ldC9icGZfaml0X2NvbXA2NC5jCj4+PiBAQCAtMTI5Nyw3ICsxMjk3LDcgQEAg
c3RhdGljIGludCBfX2FyY2hfcHJlcGFyZV9icGZfdHJhbXBvbGluZShzdHJ1Y3QgCj4+PiBicGZf
dHJhbXBfaW1hZ2UgKmltLAo+Pj4gwqDCoMKgwqDCoMKgwqDCoMKgIGVtaXRfc2QoUlZfUkVHX0ZQ
LCAtKHJldHZhbF9vZmYgLSA4KSwgcmVnbWFwW0JQRl9SRUdfMF0sIGN0eCk7Cj4+PiDCoMKgwqDC
oMKgIH0KPj4+IC3CoMKgwqAgLyogdXBkYXRlIGJyYW5jaGVzIHNhdmVkIGluIGludm9rZV9icGZf
bW9kX3JldCB3aXRoIGJuZXogKi8KPj4gCj4+IEkgdGhpbmsgdGhpcyBpcyBhIGJpdCB2YWd1ZS4g
SG93IGFib3V0Ogo+PiAvKiBwYXRjaCBmbW9kX3JldCBub3BzIHdpdGggYm5leiB0byBza2lwIG9y
aWdfY2FsbCAqLwo+PiAKPj4+ICvCoMKgwqAgLyogdXBkYXRlIGJyYW5jaGVzIHdpdGggYm5leiAq
Lwo+Pj4gwqDCoMKgwqDCoCBmb3IgKGkgPSAwOyBjdHgtPmluc25zICYmIGkgPCBmbW9kX3JldC0+
bnJfbm9kZXM7IGkrKykgewo+Pj4gwqDCoMKgwqDCoMKgwqDCoMKgIG9mZnNldCA9IG5pbnNuc19y
dm9mZihjdHgtPm5pbnNucyAtIGJyYW5jaGVzX29mZltpXSk7Cj4+PiDCoMKgwqDCoMKgwqDCoMKg
wqAgaW5zbiA9IHJ2X2JuZShSVl9SRUdfVDEsIFJWX1JFR19aRVJPLCBvZmZzZXQgPj4gMSk7Cj4K
PiBUaGUgcmVhc29uIEkgd3JvdGUKPiAvKiB1cGRhdGUgYnJhbmNoZXMgd2l0aCBibmV6ICovCj4g
aXMgdG8ga2VlcCBpdCBzeW1tZXRyaWMgd2l0aCB0aGUgZWFybGllciBjb21tZW50Cj4gLyogdXBk
YXRlIGJyYW5jaCB3aXRoIGJlcXogKi8KPiBpbiBpbnZva2VfYnBmX3Byb2coKSwgYW5kIGFsc28g
Y29uc2lzdGVudCB3aXRoIHRoZSBMb29uZ0FyY2gKPiBCUEYgSklUIGltcGxlbWVudGF0aW9uIChh
cmNoL2xvb25nYXJjaC9uZXQvYnBmX2ppdC5jKSwgd2hpY2gKPiB1c2VzIHRoZSBleGFjdCBzYW1l
IHBocmFzaW5nIGluIGJvdGggcGxhY2VzLgo+Cj4gQWxzbywgYnJhbmNoZXNfb2ZmW10gaXMgcG9w
dWxhdGVkIHJpZ2h0IGFib3ZlIHRoaXMgbG9vcCB3aXRoCj4gdGhlIGNvbW1lbnQgLyogbm9wIHJl
c2VydmVkIGZvciBjb25kaXRpb25hbCBqdW1wICovLCBzbyB0aGUKPiBjb250ZXh0IGlzIHF1aXRl
IGNsb3NlIGFuZCBjbGVhciBoZXJlLgo+Cj4gSSBhbSBmaW5lIHdpdGggZWl0aGVyIHdheSwgbGV0
J3Mgc2VlIHdoYXQgQmrDtnJuIGFuZCBQdXJhbmpheQo+IHRoaW5rLCBhbmQgSSBjYW4gc2VuZCBh
IHYyIGlmIHRoZSBtb3JlIGRlc2NyaXB0aXZlIGNvbW1lbnQgaXMKPiBwcmVmZXJyZWQuCgpOYWNr
IHRoaXMgcGF0Y2ggYW5kIGRvbid0IHNlbmQgcGF0Y2hlcyBsaWtlIHRoaXMgYW55bW9yZSB0aGF0
IHR3ZWFrIGNvbW1lbnRzCmluIHRoZSBub24gb2J2aW91cyB3YXkuClN0ZWVyIHlvdXIgdG9rZW5z
IHRvIHVzZWZ1bCB3b3JrLgpUaGlzIHBhdGNoIGlzIG5vdCBoZWxwZnVsLiBQdXJlIHdhc3RlIG9m
IHRva2VucyBhbmQgaHVtYW4ncyB0aW1lLgoKcHctYm90OiBjcgoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdAps
aW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
