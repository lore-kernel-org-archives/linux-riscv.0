Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3059606C27F
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1fg3yr8g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iBLFGZaB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NncYhCVAiyEvx/VOs1W15I0tlahhH521Pf2eK1MdI4w=; b=1fg3yr8gLOriYbw4Q+AgbGzHNf
	Gx0kHDA4W9QI9s/WyvnB2R12Jqa8piobDXJ03wYgK8pDrRT6jbJKaNYiJ1unYhviMW6imnfaFGJ51
	LKd7FRDCjBxiHI0Cgz3wh6pW+aE0BxoQ174TUbs7TXrDEcjOp/FCPQoS2vABS5VpdqIjeoAU4PB33
	zTljbK/MjrrjMOWyrszKsekEO6obBteVIOTRxSgSFx5VbaNfbK/olhiFdeC3m1oD63sJ/l+SdG6aS
	hF+LzKt4OqVYwmVDnLrjsQAbWq021sjIYWQi4upnsbN/JD2a0lhK8x216we+U309mlMyBE9zE22x7
	SmJzzswg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazF-0000000ETnq-3kRs;
	Thu, 10 Dec 2026 10:02:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazD-0000000ETkZ-3U7L
	for linux-riscv@bombadil.infradead.org;
	Thu, 10 Dec 2026 10:02:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=4fMZt7Mxn+VSNzKI0yMUjGifdzwMQNqZd3KLI/3y5MI=; b=iBLFGZaBSG7U4YFLN9V5NAxGx+
	fjYJ9wxOiQ9CuQfTdtKo66UStZi4rLXQoJHTY528d510cc3jmPAqolfriwrdlO5lxDJ0UmZECgEga
	b5b83ypn9KI5kpd/MI8QYL8aUyYqEP7BPSkiK0N5rvriZkYsJboPOPxw7Z2sJpP/8ejqETP6zk6Qw
	J4S+/BiHuDcl5GB9K6XWMEGDqMaS7g0cEdjhf0RbZGNSYTt3iap5CDdqtJvE9e307WQJm9PskyGgA
	npWk/MFARh48Yq3JULBZyiqeAjz4cOwnypCQ6XoLI7ueRwI1/duRgK7rSyWWmzzpQHiiHFnJM0xSA
	N2fEhU8w==;
Received: from atcsqr.andestech.com ([220.128.198.184])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaz2-00000001VcW-2c7n
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 10:02:45 +0000
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fFM065797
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
 2026 18:00:41 +0800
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
Subject: [PATCH v3 16/16] riscv: errata: andes: limit the IOCP workaround to RZ/Five
Date: Thu, 10 Dec 2026 18:00:08 +0800
Message-ID: <20261210100008.3628967-17-randolph@andestech.com>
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
X-MAIL: Atcsqr.andestech.com 6BAA0fFM065797
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100241_147419_F2308E93 
X-CRM114-Status: GOOD (  13.60  )
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mina Hui-Min Chou <minachou@andestech.com>

The SBI-based IOCP check was added for RZ/Five, whose AX45MP has IOCP
disabled, but it matches the AX45MP marchid and mimpid, so it also runs
on other SoCs with the same core.

Check for RZ/Five instead, with the renesas,r9a07g043 root compatible,
which on RISC-V is only used by RZ/Five. Other SoCs then take the
generic Andes cache errata path.

Drop the now unused marchid and mimpid definitions, and rename
ax45mp_iocp_sw_workaround() to r9a07g043f_iocp_sw_workaround().

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
[randolph@andestech.com: drop the ARCH_R9A07G043 check]
Co-developed-by: Randolph Lin <randolph@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/errata/andes/errata.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index 777e8c111c6e..588d3ff1df84 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -9,6 +9,7 @@
 
 #include <linux/memory.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/soc/andes/cache.h>
 
 #include <asm/alternative.h>
@@ -20,13 +21,11 @@
 #include <asm/vendorid_list.h>
 #include <asm/vendor_extensions.h>
 
-#define ANDES_AX45MP_MARCHID		0x8000000000008a45UL
-#define ANDES_AX45MP_MIMPID		0x500UL
 #define ANDES_SBI_EXT_ANDES		0x0900031E
 
 #define ANDES_SBI_EXT_IOCP_SW_WORKAROUND	1
 
-static long ax45mp_iocp_sw_workaround(void)
+static long r9a07g043f_iocp_sw_workaround(void)
 {
 	struct sbiret ret;
 
@@ -40,6 +39,11 @@ static long ax45mp_iocp_sw_workaround(void)
 	return ret.error ? 0 : ret.value;
 }
 
+static bool soc_is_r9a07g043f(void)
+{
+	return of_machine_is_compatible("renesas,r9a07g043");
+}
+
 struct errata_info_t {
 	char name[32];
 	bool (*check_func)(unsigned long arch_id, unsigned long impid);
@@ -57,8 +61,8 @@ static bool errata_cache_check_func(unsigned long arch_id, unsigned long impid)
 
 	done = true;
 
-	if (arch_id == ANDES_AX45MP_MARCHID && impid == ANDES_AX45MP_MIMPID) {
-		if (!ax45mp_iocp_sw_workaround())
+	if (soc_is_r9a07g043f()) {
+		if (!r9a07g043f_iocp_sw_workaround())
 			return false;
 	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
 		return false;
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
