Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5E8606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZlsEx4oy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=rz3KlIm9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OtCr9W6BUdiTx43TWHo6xfBdonqxrNwklxGMfoRxkBQ=; b=ZlsEx4oyiwPswbl4TUMKptWjPA
	Y46fBR/PBjqjYdTvEfAJi2Jk/NarXc3WzH+QCvWVcPhn5axMTwaFgznWXdcYq75OXKDdFZUrt/WVD
	CWm7iyLMfJ2ItZ2QcGkxuaOLH2DHF0iznBln7/qNnmnus4jMi+617xnbXWbS2761Zm4MhzWgNzwCY
	oyPoPobGgng+3xigYTFIEfha3J6d72VQlA7lIAU/zbK3IENqfq6SMjdP9qblxTKOTpDxQyNTmKqLP
	hhIkNU6HNNkab5Zng4VLXwfTmLUQpJB0jO2vD0mbcJe86EVhovu4Pi33Iz9Z5NoL6qyBAEm86+WiH
	VAxxBGPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUkR-00000009PqJ-1gTX;
	Tue, 01 Dec 2026 20:46:47 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xUc8w-0000000Gjnq-2oCn
	for linux-riscv@lists.infradead.org;
	Sat, 21 Nov 2026 03:52:06 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jWdYl03hhz8Xrnt;
	Sat, 21 Nov 2026 11:51:55 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1795233115;
	bh=DOnW6S/xLmyi4nJeJaEa/jHKDCKCeHl8OiqL9xF/jkE=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=rz3KlIm9g3b31wF3buDln+rUCaQoTS1asc7JnsD0NCpmTIs79NJhZc1b/teufme9O
	 BnZSO+jerEWLFipm6vBwv9Q9Ru1BTpLlu7j2o0bNkxF8baTZdymaM7Ty48fVXXiRRA
	 eb5blDKpIcZkZX5MelorYlT/MWniyV7TRsO0kAIO3uMRvgntJ8BpvvSbgelwlmK1kp
	 FSoVXtuNfXfDYv/zMHyn1NG/sxW4N9Oa37WUJQi1b7ME2UEmgvz3sC7r8v87dpVZsj
	 Re6ykCElYQJ+ifKCvk1Y6va8P5dGSuVbC+R2N4hae6jQ4kKxmxSokbGtePRyGtl1l0
	 jGvT2HgF94+IQ==
Received: from szxl2zmapp06.zte.com.cn ([10.1.32.108])
	by mse-fl2.zte.com.cn with SMTP id 6AL3pmsF049972;
	Sat, 21 Nov 2026 11:51:48 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Received: from mapi (szxl2zmapp06[null])
	by mapi (Zmail) with MAPI id mid16;
	Sat, 21 Nov 2026 11:51:49 +0800 (CST)
X-Zmail-TransId: 2b086b0115550c2-02606
X-Mailer: Zmail v1.0
Message-ID: <20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn>
In-Reply-To: <20261120-various-achiness-6c942b0c4803@spud>
References: 20261120145117988UPrFJYA461pgTds3xOCwH@zte.com.cn,20261120150437672HnkUOWm6mhr5u-3Ha2pJQ@zte.com.cn,20261120-various-achiness-6c942b0c4803@spud
Date: Sat, 21 Nov 2026 11:51:49 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <lv.yating@zte.com.cn>
To: <conor@kernel.org>
Cc: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>,
        <alex@ghiti.fr>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
        <rdunlap@infradead.org>, <linux-riscv@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <liu.qingtao2@zte.com.cn>,
        <he.yilin@zte.com.cn>, <ye.zhihao1@zte.com.cn>,
        <zhang.cheng35@zte.com.cn>, <hu.shengming@zte.com.cn>,
        <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAyLzJdIHJpc2N2OiBod3Byb2JlOiBBZGQgTGVhcFJpc2UgdmVuZG9yIGV4dGVuc2lvbj8gZnJhbWV3b3JrIHN1cHBvcnQ=?=
X-MAIL: mse-fl2.zte.com.cn 6AL3pmsF049972
X-TLS: YES
X-ENVELOPE-SENDER: lv.yating@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 21 Nov 2026 11:51:55 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B01155A.000/4jWdYl03hhz8Xrnt
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261120_195204_707777_8121C717 
X-CRM114-Status: UNSURE (   2.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Tue, 01 Dec 2026 12:45:58 -0800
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the clear explanation.  I'll drop patch 2 due to lack of
real use case for the extension framework.

May I ask whether patch 1 (LEAPRISE_VENDOR_ID) can still be
considered on its own? 

Best regards,
Lv Yating

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
