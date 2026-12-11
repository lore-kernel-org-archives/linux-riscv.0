Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583D7606A338
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KCyCr/vs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=kb6at79g;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=PWshVHsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:MIME-Version:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T+SDWXPQWM5RhRZDq1D4/8MPS5BuUcXjWpQMBxXESJg=; b=KCyCr/vsbHddT6tcYZiguzHbGZ
	1UaHelJTbE+H+ocsJJTKvlEUo+YGv5bF0hoDXDjAm9T0kikNCv9J7owUZNTuQcPe+26SqxuDg1W3T
	u91OFWOfOohMFkASGkW+A2181LbPttMjdzudmhswse/9NK/LcojxeLtitBpd6JWH55q0Vx4W5w81f
	10BLS48SFt7WR3pVc/dyPO7lMSJq98m+9ihAoawBGuk7kAwgl85Da2kLUifeM99128p2UNyCz75aL
	lNp3Jznm485u1Xy2uJdlY/xQmXEms9jXYX/QeUA+e8rwHMBc4sCv4J0m/evxVtf/MrMYzWN5cOaPu
	MlF4D4vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzI-00000000aSu-1wAB;
	Fri, 11 Dec 2026 11:40:32 +0000
Received: from c177-14.smtp-out.ap-northeast-2.amazonses.com ([76.223.177.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzC-00000000aOF-1Qef
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796989223;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=r/lUDOrP1nqqlcdb4sOCucSG37r+Zt5XQqu77csa6/Y=;
	b=kb6at79gIqv2AH9YSiB28W5qq/tjkIH1q0GounRphd7SXCIxhos2lBgnIE4Bb50e
	3UmXtq0QuXiVJll5GLaPbaG62ZpXZCxeaBxHKnof7vlvoSSp/TTtFMs5JSViMgy4qa7
	/zk+Vm3SEGMD903GcGSwNuamaGrdug6wBJHqljq+92CfX8+q9T2jT7wuMHx+kMwlcN/
	AnU6jMkWRiTGHv9K+hiIFh+t3TbEY1xXtBRHfy7uW8nPZPJaoE/0YslYTHEZQbar+QG
	YkGrjGm+hXqOXS+Yk+Jfx0Zlq+t6e2Vj96qURu1cKdGPfGXlJAGoGIXSoHRQzTdceYi
	FvmzKoUC4w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796989223;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=r/lUDOrP1nqqlcdb4sOCucSG37r+Zt5XQqu77csa6/Y=;
	b=PWshVHsFlxqurlowySIlhUaLS/FR8aUxPxOvXrbxiIjZAKKzaaumXOzp+BliAhy1
	OhGnYuw10HbUS51PYPl1bAsJ31YDNu6hQpqiO+LDD8g4DyrbZQM9RXnUszGsDrT5D4M
	L7CGwLRXgQB0PBqVtd3g15nau+utu3egzPX/7rZo=
From: Accounts Team <accounts@chinamailserve.com>
To: linux-riscv@lists.infradead.org
Subject: =?UTF-8?Q?Your_AWS_account_is_pending_suspension=E2=80=8C=E2=80=8D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <010c01a264e780f0-23036e6e-36d5-4e40-8a7a-b20b9f2592da-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 11:40:23 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.14
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034026_534547_0090204E 
X-CRM114-Status: UNSURE (   1.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpPdXIgcmVjb3JkcyBzaG93IGFuIG91dHN0YW5kaW5nIGJhbGFuY2Ugb24geW91ciBB
V1MgYWNjb3VudC4gSWYgdGhlIGJhbGFuY2UgcmVtYWlucyB1bnBhaWQsIHRoZSBhY2NvdW50IHdp
bGwgYmUgcGxhY2VkIHVuZGVyIHN1c3BlbnNpb24gb24gMTcgRGVjZW1iZXIgMjAyNiBhbmQgYWxs
IHJ1bm5pbmcgc2VydmljZXMgd2lsbCBzdG9wLgoKVG8gYXZvaWQgaW50ZXJydXB0aW9uLCBzaWdu
IGluIHRvIHlvdXIgQVdTIGNvbnNvbGUgYW5kIHNldHRsZSB0aGUgb3V0c3RhbmRpbmcgYW1vdW50
LgoKS2luZCByZWdhcmRzLApBY2NvdW50cyBUZWFtCgpodHRwczovL3VzLWVhc3QtMi1iaWxsaW5n
LW5vdGljZS01ZjdkLnMzLnVzLWVhc3QtMi5hbWF6b25hd3MuY29tL2FjY291bnQvc3VzcGVuc2lv
bi5odG1sCuKAjeKAiwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
aXNjdgo=
