Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04551606A327
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 23:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vhmeTNVe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=G/YNdhhT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RpUyO/ae
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Mime-Version:References:In-Reply-To:
	From:Subject:Cc:To:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5YrTn+eztPnmOTj9ZcuEEFYe5QW1Z7bLj1fU6RDHy/g=; b=vhmeTNVe1ltB4eGtN9qf1wofCD
	gDyQXbJKLmMIDI4lgxSYqAEBikwcPugbU+E6Qg3cfcza0i6rBUEONnEVRR6LNkgQ7NNAq3ACegyv0
	/k8ciLRc2fl9OBPLdaxcm5e4Y3BYxAfn9IP6KpKEN2/UiYI+SCSy5UPn08hoPa5ZFeb6Xde3j7ekB
	OVNnbwQbThpZ325soV1KOm/rL7Je3TYtzqU6ARgBjavo6lGeIfEVfxJ7AEwOenW0f02xW/tYQTTdw
	IOifiUs+k8V0hSygwEgbyoVN5kR/7CmMShXMDaegfw2TSsNhGCQg6SYzz3GyV6c+Ru3f8dRbbGuT9
	UDaUyvDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAku-0000000638F-0izp;
	Mon, 30 Nov 2026 23:25:56 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAkr-0000000637T-2rDI
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 23:25:55 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BD2B47A0583
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 18:25:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 18:25:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796081146;
	 x=1796167546; bh=7F17q5a5nxKHwWDKAfmCZ4lAdaK0iTqR23S2FK3VDc8=; b=
	G/YNdhhTreaDv6TVVmx/qsCCxpxKHyXeMi7qZRFqJ9AQ7s1W19Yn9pE7PZ6OITZW
	l/JuRqon+yJaapiUUd4ufLdOQsgJ+Ec7I4Ynrv19HIP8M2Z/ttNhKxgFFYsQ7Lj9
	0NWJbRmvTjyighXzHBT3WiO+L5+77tVWoKQ7f2GKRBw3iTdmjhLr92iJFRwN9utU
	jpdKc5PkG2VAhVXFPkaM3LbFip13Rde1nWQ6IkfXBnITTp3uKUc7zYnGD9YECUNA
	GCUPkkMbusa92ApU/DhxFOkOF62KYBY4hdnxl4JCoDrb0uETTLNlwT3Xy/fko7Ka
	zmmYxvK8MolEdPEj2hDdeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796081146; x=
	1796167546; bh=7F17q5a5nxKHwWDKAfmCZ4lAdaK0iTqR23S2FK3VDc8=; b=R
	pUyO/aefNCJUY61Z4CCYKkMAEcRIdTM2i/Y03SiJfcBlFxhbEqFsyKqjEkXYcz8e
	r8jFLDY0/fxxgPO2ug2o7al2oJq5t27fmqJEyG6nfCRl6iUgqIKPBR60t0drwBIU
	7AvdVXm6qlVRNgrq5Cd8xIB9kSLIoWFV5N7u8Zoa00fv7MO3ILuIUSONdkqrMvdt
	XSZyvAetqh5LmvuCSRX6Au3srWtIvRL09Y9zHiZtusxKe3giidAlk2OJnvV0TD15
	04SbJu/rEGgwRKIbFh/bEzgvZ40oZl3yQdjRs450HocXdVB+ToltGaxgV1iO/bKT
	aNm+oMupQaU87CLdPfBMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796081146; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:iLUys6Rv1F0wXiDmQTfb/mJdV5O9niu4ExYndtvcYJ+dRui
	vf067aQ3fZQirnmWmUi3hybByOFBDaJP0U5HR1D8T4RAGUgREg6m5Tea/9QaU05/
	5YWuR4opANrLnLh/i5deecFEOqWQKOoJoU4NelJ/ETTqowvZO1ErWzi4qGHsWd5/
	clgNVdM4d+JBVhaQw7+MmLHu4nDI3s3+fTVhnL3yIPSSCNP6sgRe+suffgBzN1t3
	a+blGcHEpIoNN5Y0kFTvTlkf6oGGGSUu4v+gXTEl/ZMWON5aj1Q32Ao6a4J3iO/s
	oaHSRWFDen8R747UWJOJkCXkJI8ttP19imLC6YQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nqUekLI/mPvX4qB+RgOlQS9ZNV0jBHtorum2/2wuSu8=:9sXaky5QstifaO9TTuNc1+uRFrRf7N2QQi5Je19YZiw=;
X-ME-Sender: <xms:-QUOa5kAPS3PrnRLzN8mDizC0_xILkBKkK6AN5Tf0c0sAzX0HQS3cw>
    <xme:-QUOawTJ10t78-TJVhzqW66ZH73vpyFNOLCuqJMgnfDd5erWrSK3b4J2nXIwqn2Ke
    EMV-wDMUSlwx5xy0DSxVO0UKZ6XeYLyvhNn8SI8XkmxCr0prvluptgW>
X-ME-Received: <xmr:-QUOa-VUG0GqOikTAcIYcwYlyDf-pD34OBulPHvcn8pfdZurg3OeqtIvS7-c2ZaCVbTHdLmOnirFiAdCVlYDdRM9>
X-ME-Proxy-Cause: dmFkZTEJgQs3tjqX+xvg0fYdSY2LIuT03BIAk4qa+RpKTTcTm81WcYStmkSXnyBqeKiihD
    5lppP1Xa8ywQ39GmF3owKZ9P8qnxYHvSLwPD88V/roatB39Vnr1asKPdQBiMQjyVui8op6
    CYgQW4h0tepHhyoXD3B6GR/eRlAvOMFiD9uKORlQLgzzoDp+GjalNilVg+7YDm/mOYLm+V
    LHoCOPhfQyEimtXg8vwWi2oBJrTTzuobgOBpZPp0cnydy69UHgoW7E4jqavx/gpxPIbGLL
    3BQdX2aWMDyJqvzaZDKFecMHha1ACmlvQ75ieFRqMeaPiVSGWNozFxF15ReNRI5GEXGnLb
    Z3yaoLbUc+99jQdHGMEbYeR6vx87EXNGumryQjN61zfcSuRlzP3GhOW6KFj1zCa/igqbbX
    Lv0+CtnEE+S6I07QtN6gvrvnsHfuf6xlRdEPgSElURZbFO6n9t9PkbRTkVAHpJDF894KJm
    pDSka6GeQItkoZsYloN0mFQ2wtJoAfeAVfbmXx+P1hq5//jyBaKEYcouY0PmO8iXNnAqZ0
    uTb7+FQx6L5+7O+va7fZFnH1Ir1yAqUAUCyXu9oHoKATEc9HcTizBAtJem9O8+1jgf8FO/
    dNcTatnoKKuRzlOmjztiHch/VEbuL3dgfLzA0fKLF/smpnjSxchiI+HSDSkw
X-ME-Proxy: <xmx:-QUOa2sSp3jMZYHIsv1T0ZoycPqU-eDXoMxgaAHRMeAV7-ZWLI5HTw>
    <xmx:-QUOa-NFnWapA-nBB2Wo2GNihE15wIeqg1MjDEMPUc8DVnxX_I16BQ>
    <xmx:-QUOa-pOYdikLiKDZY7-S08Z-3cps6RW0LzmjhiyqQrBx6t0vFIDWA>
    <xmx:-QUOa4uGCzfs3J5ltOkOU-9wygrae9_aSpxJBOiIccg7yKb6PAY3aw>
    <xmx:-gUOa0wEFMCNeJU0DUT7FAT7JvxGkyC8Y2VBxCXmTegtGxwCVEuLChdt>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:25:40 -0500 (EST)
Date: Tue, 01 Dec 2026 08:25:37 +0900 (JST)
Message-Id: <20261201.082537.1734709958249065100.tomo@flapping.org>
To: miguel.ojeda.sandonis@gmail.com
Cc: tomo@flapping.org, fustini@kernel.org, guoren@kernel.org,
 ojeda@kernel.org, ukleinek@kernel.org, wefu@redhat.com,
 a.hindborg@kernel.org, acourbot@nvidia.com, aliceryhl@google.com,
 bjorn3_gh@protonmail.com, boqun@kernel.org, chenhan0017.work@gmail.com,
 dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net,
 linux-riscv@lists.infradead.org, lossin@kernel.org,
 m.wilczynski@samsung.com, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, linux-pwm@vger.kernel.org,
 rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and
 div64_u64_round_up()
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
References: <20261118224826.2491684-1-tomo@flapping.org>
	<20261118224826.2491684-2-tomo@flapping.org>
	<CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_152553_907150_D83657DA 
X-CRM114-Status: GOOD (  11.00  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 18:20:57 +0100
Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:

> On Wed, Nov 18, 2026 at 11:51 PM FUJITA Tomonori <tomo@flapping.org> wrote:
>>
>> - div64_u64_round_up(), the same as DIV64_U64_ROUND_UP() in C.
> 
> I guess this isn't meant to mean "exactly the same", given the
> wrapping difference between the two, right? Since anyway the actual
> docs don't say it and we have a doctest for that (`1 << 63`), I will
> assume it is expected.

Right, it is intended. Feel free to reword the commit message when
applying.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
