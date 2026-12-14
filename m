Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06564606A336
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P8uWyaEB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOIopuEN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4x/nzx40/E3dJY6iYYG/skIW5drZd4BQvpXwErLNN00=; b=P8uWyaEBslCKDAJjPIuuIsYw7X
	zDH9CN90/gsZZnkYfCgpBBB0LuSYr4LZqSVtwZCVla0A+nmqSke9zfhdcmV1AyaU7BGvBY4f8MChf
	fMm8M8b5QjnTnQtCv48DJkut3wRGThr8njS13Q0MRs6RVgBEQ503YFyK/zYWqNw0HiDS6lC/kUOih
	O6uaNFespMpQv4HA5RQiYEUBz/dabiElv9IJIDo5se5pvcwYtYLjWpDnWIhKIlmjWkHJWNFkYlaO+
	rvYj6EGuZfRafxaXn3zFerCCZAdsPs5UTclQ2x849VxpdLcoL5mZp9biiuyZq0516tnnfxCHh2njd
	cxG4pWyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9S3-00000008JpJ-07PC;
	Mon, 14 Dec 2026 17:03:03 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Rz-00000008JoF-1zyW
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:00 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a3a7cb097so182857eec.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 09:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267778; x=1797872578; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X9K7v0LrzfqnemSxVyS75omcXSUkmofzcholhdZuME4=;
        b=nOIopuENiUhpX3gre6MJsHbl4zZbJN6V3M439m886EaTN4oWm3D7fyn2Q+6+aTFytP
         rngTVxTKwZO9fPrPnFvHgGyLX8HT+3dNSGnhyJgdJx0SzC4QE9MpKhCv0WzJOh6YMJrD
         Byt4kJAdhsMi2uP5PwRrVjH4HoIU+fLpttEINlzgoMaGcDgWVC+bL7ki9TzvXTXMQkbk
         tga9pJqO+DtWoZuo1uwuIf6AqAXzPfyptox9wNRzxwcZ4gdefxeXQ9bBhxeRevROZA4r
         h2r5mJ5uD8NMyWNFBW9Z9pxIGsaVk0sIdPTSHyLy+KtZ+KlCqyB2bnqW6OdkueO8EV6k
         QZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267778; x=1797872578;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9K7v0LrzfqnemSxVyS75omcXSUkmofzcholhdZuME4=;
        b=xsAWigA/TtjpgC89wSdZomJ1dlNNRrOvYIQeXgitqIc7i3NJ3j1n0mOVgiDesvhecl
         cUTZGPhw9tLOhYI2tgZsky79ptMuPONykWVlA0Fev/TTi7p2MZkEBIP1vxc4fF2rlTxS
         RoUzHus7UNaDD8AzAqE3YBK293mlbELhMhL27/7jLl1PSqhaXFUKZhQuA3mQ9YJ8oQSd
         FlUUWIxQW2ZsEDhuBh9lwEIN9mXP2fjID/qervJ+SIB+4JeOWQIxkR6fCI+3KcAXFtJC
         Wlf35KRWDsSfzyKWmnkYeIVHnO77hBIDd1LJbGiLH6TrlDymqWOBTQllCL89xDx27xiT
         VUzg==
X-Gm-Message-State: AB4q+uEkxX091fjQ98N0wBmczgVD283vUM6Og2lGmggxsar2mwAW5eF2
	vHBfu8Ymzw2N3ZRE7uZEOMRU+araRuaewwKS32UzICcuoawAxod3rm5zNcqDGMhm
X-Gm-Gg: AZFdTZe41TR7IvMSTt1lwZqfQ9Kl/wqP2NtUADJ78fdDrUPNk0YnmiioMPy5rtqhpf3
	aBDVeKfGs0USWO72H0cTN1DBtb1lWYRv3I/EFg/mgelHC4kj7WZV4czfAhrz7jnXtLnXrDR12Az
	kCAYm43Q7hJwcRrZxLJnlw9NlvhYZ9Z+bfZMdCWUMYFkW4WRLUXIPjLdDXZsa3ilT+sssxdcoBb
	p68aJsEAjh3HqFJk/l90W+1LbbdHcS71HGaPWuaj9yauG657KlygfM5TCuXjBt54ha5l9zmcHlj
	LABIkm3QQ+jJvDkaH2yojlIPJ7jOxupq3gS9rN6Ovar0YnPcIuZ8WxtxxArI8YsVzM2jy7bqRmx
	43G1PGn9DoWlDJr9bIqPNuIhNGCHc4bgodtqKtBDT5wDmGFds1ADTKR0hZkSubFbgkglzwYW/Nk
	HZeVHW1vVlxSbFzR9vtqlxPCQ1edp7Od6fke5RTp05t8HZzHwmyiwSm3rPs9inSMtIEUKouX1VR
	QNvdORDgmUYUaETM1XjCR6JxkEOMJGof7gDON9CsjES8nWOteUTyUkCwVJf7YdBoPk4qh0N0kHd
	aVddX40T
X-Received: by 2002:a05:7300:6417:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-389f636f821mr8594601eec.19.1797267778097;
        Mon, 14 Dec 2026 09:02:58 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:02:57 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] riscv/shstk: release shadow stack on failed fork
Date: Mon, 14 Dec 2026 14:02:49 -0300
Message-ID: <20261214170250.341275-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170250.341275-1-ivanrwcm25@gmail.com>
References: <20261214170250.341275-1-ivanrwcm25@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090259_514612_BFA2F002 
X-CRM114-Status: GOOD (  10.76  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2FtZSBob2xlIGFzIGFybTY0OiBjb3B5X3RocmVhZCgpIG1hcHMgYSBDTE9ORV9WTSBzaGFkb3cg
c3RhY2ssCmNvcHlfcHJvY2VzcygpIGZhaWxzIGxhdGVyLCBleGl0X3RocmVhZCgpIHJhbiBidXQg
d2FzIG5ldmVyCmltcGxlbWVudGVkLiBTZWxlY3QgSEFWRV9FWElUX1RIUkVBRCBhbmQgY2FsbCBz
aHN0a19yZWxlYXNlKCkuCgpzaHN0a19yZWxlYXNlKCkgYWxyZWFkeSBkb2N1bWVudGVkIHRoaXMg
cGF0aDsgY29ubmVjdCBpdC4gQ2xlYXIKaW5oZXJpdGVkIHRyYWNraW5nIG9uIHRoZSBhcmdzLT5m
biBwYXRoIGZvciB0aGUgc2FtZSBDTE9ORV9WTQpyZWFzb24gYXMgYXJtNjQuCgpGaXhlczogZmQ0
NGE0YTg1NTE2ICgicmlzY3Yvc2hzdGs6IElmIG5lZWRlZCBhbGxvY2F0ZSBhIG5ldyBzaGFkb3cg
c3RhY2sgb24gY2xvbmUiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpDYzogRGVlcGFrIEd1
cHRhIDxkZWJ1Z0ByaXZvc2luYy5jb20+ClNpZ25lZC1vZmYtYnk6IEl2w6FuIEV6ZXF1aWVsIFJv
ZHJpZ3VleiA8aXZhbnJ3Y20yNUBnbWFpbC5jb20+Ci0tLQpDaGFuZ2VzIGluIHY0OgotIFJlc2Vu
ZCBmb3IgdGhlIHJpc2N2IHRyZWUuIFRoZSBhcm02NCBoYWxmIGlzIDA3OGUxMjJmM2JmMC4KLSBO
byBjb2RlIGNoYW5nZSBmcm9tIHYzLgoKdjM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4
LXJpc2N2LzIwMjYxMDI4MTU0MzE1LjEyNzI3MDUtMy1pdmFucndjbTI1QGdtYWlsLmNvbS8KCiBh
cmNoL3Jpc2N2L0tjb25maWcgICAgICAgICAgfCAxICsKIGFyY2gvcmlzY3Yva2VybmVsL3Byb2Nl
c3MuYyB8IDkgKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9hcmNoL3Jpc2N2L0tjb25maWcgYi9hcmNoL3Jpc2N2L0tjb25maWcKaW5kZXgg
ZDJkYjhmNDBjNjE2Li43MmI4Nzk5ZDQ1ZDEgMTAwNjQ0Ci0tLSBhL2FyY2gvcmlzY3YvS2NvbmZp
ZworKysgYi9hcmNoL3Jpc2N2L0tjb25maWcKQEAgLTE2OCw2ICsxNjgsNyBAQCBjb25maWcgUklT
Q1YKIAlzZWxlY3QgSEFWRV9GVU5DVElPTl9HUkFQSF9GUkVHUwogCXNlbGVjdCBIQVZFX0ZVTkNU
SU9OX1RSQUNFUiBpZiBIQVZFX0RZTkFNSUNfRlRSQUNFCiAJc2VsZWN0IEhBVkVfRUJQRl9KSVQg
aWYgTU1VCisJc2VsZWN0IEhBVkVfRVhJVF9USFJFQUQKIAlzZWxlY3QgSEFWRV9HRU5FUklDX1RJ
Rl9CSVRTCiAJc2VsZWN0IEhBVkVfR1VQX0ZBU1QgaWYgTU1VCiAJc2VsZWN0IEhBVkVfRlVOQ1RJ
T05fQVJHX0FDQ0VTU19BUEkKZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva2VybmVsL3Byb2Nlc3Mu
YyBiL2FyY2gvcmlzY3Yva2VybmVsL3Byb2Nlc3MuYwppbmRleCAzNGMxZDQ5OGQxY2EuLjA1YjY2
NTFmYTBmYiAxMDA2NDQKLS0tIGEvYXJjaC9yaXNjdi9rZXJuZWwvcHJvY2Vzcy5jCisrKyBiL2Fy
Y2gvcmlzY3Yva2VybmVsL3Byb2Nlc3MuYwpAQCAtMTIsNiArMTIsNyBAQAogI2luY2x1ZGUgPGxp
bnV4L2tlcm5lbC5oPgogI2luY2x1ZGUgPGxpbnV4L3NjaGVkLmg+CiAjaW5jbHVkZSA8bGludXgv
c2NoZWQvZGVidWcuaD4KKyNpbmNsdWRlIDxsaW51eC9zY2hlZC90YXNrLmg+CiAjaW5jbHVkZSA8
bGludXgvc2NoZWQvdGFza19zdGFjay5oPgogI2luY2x1ZGUgPGxpbnV4L3RpY2suaD4KICNpbmNs
dWRlIDxsaW51eC9wdHJhY2UuaD4KQEAgLTIxMyw2ICsyMTQsMTIgQEAgdm9pZCBhcmNoX3JlbGVh
c2VfdGFza19zdHJ1Y3Qoc3RydWN0IHRhc2tfc3RydWN0ICp0c2spCiAJCXJpc2N2X3ZfdGhyZWFk
X2ZyZWUodHNrKTsKIH0KIAordm9pZCBleGl0X3RocmVhZChzdHJ1Y3QgdGFza19zdHJ1Y3QgKnRz
aykKK3sKKwkvKiBGYWlsZWQgZm9yayBhZnRlciBjb3B5X3RocmVhZCgpOyBkZWFjdGl2YXRlX21t
KCkgZG9lcyBub3QgcnVuLiAqLworCXNoc3RrX3JlbGVhc2UodHNrKTsKK30KKwogaW50IGFyY2hf
ZHVwX3Rhc2tfc3RydWN0KHN0cnVjdCB0YXNrX3N0cnVjdCAqZHN0LCBzdHJ1Y3QgdGFza19zdHJ1
Y3QgKnNyYykKIHsKIAlmc3RhdGVfc2F2ZShzcmMsIHRhc2tfcHRfcmVncyhzcmMpKTsKQEAgLTI2
MSw2ICsyNjgsOCBAQCBpbnQgY29weV90aHJlYWQoc3RydWN0IHRhc2tfc3RydWN0ICpwLCBjb25z
dCBzdHJ1Y3Qga2VybmVsX2Nsb25lX2FyZ3MgKmFyZ3MpCiAJCXAtPnRocmVhZC5zWzBdID0gKHVu
c2lnbmVkIGxvbmcpYXJncy0+Zm47CiAJCXAtPnRocmVhZC5zWzFdID0gKHVuc2lnbmVkIGxvbmcp
YXJncy0+Zm5fYXJnOwogCQlwLT50aHJlYWQucmEgPSAodW5zaWduZWQgbG9uZylyZXRfZnJvbV9m
b3JrX2tlcm5lbF9hc207CisJCS8qIE5vIHVzZXIgc2hzdGsgYWxsb2MgaGVyZTsgZHJvcCBpbmhl
cml0ZWQgdHJhY2tpbmcgZm9yIENMT05FX1ZNLiAqLworCQlzZXRfc2hzdGtfYmFzZShwLCAwLCAw
KTsKIAl9IGVsc2UgewogCQkvKiBhbGxvY2F0ZSBuZXcgc2hhZG93IHN0YWNrIGlmIG5lZWRlZC4g
SW4gY2FzZSBvZiBDTE9ORV9WTSB3ZSBoYXZlIHRvICovCiAJCXNzcCA9IHNoc3RrX2FsbG9jX3Ro
cmVhZF9zdGFjayhwLCBhcmdzKTsKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcmlzY3YK
