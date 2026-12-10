Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB47606A696
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 10:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZWinPZbb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=PLacKLy9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ctJryLv3gGM2MdqqS0s/OmU5FiNeRO0YkcmmmaiUO0I=; b=ZWinPZbbVATIjqa7OQYIeQUiWP
	FqCLxvWHTZXzkVhiyone3ishxsnvtQuV8I6TI9N/RbLGR63ESL0av8wM903ujbKHc2H8v7dU/Cg96
	FcXRQNI8sTvEOS2jZTnuxE+NXh4kO00Qfvo0/YMv9x6t2qTkhcZJxHiN1qk+FkYJXnMJKSjoQYvs4
	qiFZmhICTNtZ13EsRiWYsJa/E2tAnWsvDgTWVzxrc0akO7wF6tc30ryJpPsgoyRI7gaWFy2xGcnbc
	4To/9Fls2hLn+89m2KVx9GCitGg48sEqBCJT86hselQXC9VQ9Z+lYHmUPvO4hiMcuvELjodWFg3U/
	CkzHK7CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayz-0000000ETUV-2LBu;
	Thu, 10 Dec 2026 10:02:37 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayx-0000000ETQ2-14ZL
	for linux-riscv@bombadil.infradead.org;
	Thu, 10 Dec 2026 10:02:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=9HIYR/um/E1S6qqIMU96CI1xCHDwsvZX/qUV8v9U+Vs=; b=PLacKLy9zrmorCqRlo5B6UBUpw
	ujNo8hh7rmJ5AXx7UUnXdP1g3sFQtDrLBYKbnASmKbrAlKg9XALWDMyuNzJpLvF57CKu+9j1tMJiD
	D4MhxanawI3Y91+vfXw5RcPO+fZIj/WYHPbUSIZvEMz5LYSPy0VWquDiEvP+eheoLcqs9ZfiwFAOM
	f879Ds+HZmKj6fKudpqfzSK7IgZfonYY5jgYVtHwcqa3bV+a1eU+JjF8nJvUKAtxOAWAYzxlbowmX
	eSomUePj5drUtHa4UHC+0e/e+h59Cr+9xFVN5F4GU6CZD3IZIqXIBvmmSLCZcPdsPQtaEIJKd1bRg
	Nv91T/cA==;
Received: from atcsqr.andestech.com ([220.128.198.184])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayr-00000003tyo-114T
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 10:02:34 +0000
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fZC065770
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:41 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:40 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Mina Hui-Min Chou <minachou@andestech.com>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 12/16] MAINTAINERS: Add maintainer for Andes cache driver
Date: Thu, 10 Dec 2026 18:00:04 +0800
Message-ID: <20261210100008.3628967-13-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100008.3628967-1-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BAA0fZC065770
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100229_765737_9C9F39BB 
X-CRM114-Status: UNSURE (   8.07  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWluYSBIdWktTWluIENob3UgPG1pbmFjaG91QGFuZGVzdGVjaC5jb20+CgpBZGQgYW4g
ZW50cnkgZm9yIHRoZSBBbmRlcyBjYWNoZSBkcml2ZXIgYW5kIGl0cyBiaW5kaW5nLgoKU2lnbmVk
LW9mZi1ieTogTWluYSBIdWktTWluIENob3UgPG1pbmFjaG91QGFuZGVzdGVjaC5jb20+CltyYW5k
b2xwaEBhbmRlc3RlY2guY29tOiBhZGQgdGhlIGxpbnV4LXJpc2N2IGxpc3QgYW5kIGNhY2hlLmhd
CkNvLWRldmVsb3BlZC1ieTogUmFuZG9scGggTGluIDxyYW5kb2xwaEBhbmRlc3RlY2guY29tPgpT
aWduZWQtb2ZmLWJ5OiBSYW5kb2xwaCBMaW4gPHJhbmRvbHBoQGFuZGVzdGVjaC5jb20+Ci0tLQog
TUFJTlRBSU5FUlMgfCA5ICsrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMKaW5kZXggMmY0OWRmYjgy
ZmEyLi4zYTE4OWQ4ODNhMDEgMTAwNjQ0Ci0tLSBhL01BSU5UQUlORVJTCisrKyBiL01BSU5UQUlO
RVJTCkBAIC0yMDUzLDYgKzIwNTMsMTUgQEAgUzoJU3VwcG9ydGVkCiBGOglEb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3Mvd2F0Y2hkb2cvYW5kZXN0ZWNoLGFlMzUwLXdkdC55YW1sCiBG
Oglkcml2ZXJzL3dhdGNoZG9nL2F0Y3dkdDIwMF93ZHQuYwogCitBTkRFUyBDQUNIRSBEUklWRVIK
K006CU1pbmEgSHVpLU1pbiBDaG91IDxtaW5hY2hvdUBhbmRlc3RlY2guY29tPgorTDoJbGludXgt
cmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZworUzoJU3VwcG9ydGVkCitGOglEb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvY2FjaGUvYW5kZXN0ZWNoLGF4NDVtcC1jYWNoZS55YW1sCitG
Oglkcml2ZXJzL2NhY2hlL2FuZGVzX2xsY2FjaGUuYworRjoJaW5jbHVkZS9saW51eC9zb2MvYW5k
ZXMvY2FjaGUuaAorRjoJaW5jbHVkZS9saW51eC9zb2MvYW5kZXMvY3NyLmgKKwogQU5EUk9JRCBE
UklWRVJTCiBNOglHcmVnIEtyb2FoLUhhcnRtYW4gPGdyZWdraEBsaW51eGZvdW5kYXRpb24ub3Jn
PgogTToJQXJ2ZSBIasO4bm5ldsOlZyA8YXJ2ZUBhbmRyb2lkLmNvbT4KLS0gCjIuMzQuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2
IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
