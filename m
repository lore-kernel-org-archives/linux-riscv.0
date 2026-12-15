Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E7A606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 11:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRWHZVTC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=YZZe4qgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6tM48/JPNNR9qOcSALbGqye5whUn4Ma2EkmVsLjfelM=; b=zRWHZVTCpa+5VSuTfBU/KmMTNy
	U3eiTePfZgmcoYM1KyxnyFiZnf2+LkQHlzt1nahtz9RtQgSkuVW7d2RZpy0iXMUULIeeHw0giWD4G
	ovz8mYRXYtDl+N0wmXNkK00gIptyTkfww4HvdYw4FUp+mQzO0DZMgLngQCCMQO7FPekZjVHMKyGyk
	qMlrO9b0L1OSBK5Jm2+zMqFRLvGhLdFazBG4eo350ELmQWxTtyx/ui4L6loPEbTHWQi9sk/Q9z4WN
	qCe8muD9N8YyAazlZJ/AAs0Xk7UczPQJHj9GyzCnNnnspOVXrNpCg2kmQWN+l4694GKaH/pfVnPnq
	jiPlVCJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQZN-0000000AJEJ-3ukw;
	Tue, 15 Dec 2026 11:19:45 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQZL-0000000AJE1-3hob
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 11:19:45 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f4f5bf835dso4887875ad.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 03:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797333583; x=1797938383; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6dmcnXW5uq3sIOBlI1DnmQ6m99fN3bBtIhZYDtGioI=;
        b=YZZe4qgFF1SfW69beJ9vx3wbUzFMk2AuwcmANUfsynqJPd2aXule8thQ8x7penAe4V
         ZWwFqmmYZaRAx/x1i1FCkZ93sffzXeyxQzYv0Nym4MyFAwWcTj8zPyc9lnbftMCnuH4/
         jX1vbvZQPo9Y1LdUZ1bXMoWjcFLScWtqMvYEdANOFB28f9RcKesalQSm24qAw2i4SCUC
         oLXeven+jdAeFCBFzk5sfI1NYcE3jSjjAab5h0jNBYcfMBbG5i0ixdH4MD2+8y1RiZI6
         76/61kC/JQXwlwJFesxevkAXmL1sb4B66ntoL9MPWlMOmtxJ2c4udmB/LxcnXnYiERAB
         H+Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333583; x=1797938383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6dmcnXW5uq3sIOBlI1DnmQ6m99fN3bBtIhZYDtGioI=;
        b=ANXCdFCT0lH+u5GdTTVPaHqo1bD8fcqW6z3UcWI5NMExOqGKtG53tkvf/Wp79uwTib
         U3It8iXQsZ4+0NeNloBUIhEMq/6zuEYysrjKaDoWsNfHTAbEFCEzVHw/2sFXcgE1ToOi
         HgGMy13TTMlPYTbDFYmqRkSEuJ3Pk3RnB5Sffq4QSFC7CWyZVjYYeNtMwt37iZnliNyR
         JQYbvs0+0hAXATppASlzZdAk6kDieHx5lbYiym02SDKmf2L9hzDXOv8YjyB1BEWwxkcr
         /jhmLFXjYzmVq85ZzcWAVbM3O1gB4Fz/tb1ng8jL7GcePqrQxm0QK1k7fhCazRo4VteN
         0VlA==
X-Forwarded-Encrypted: i=1; AL+hErF1DzFWsgXmMZnk7jPYVdp7hGd+pf83L9ZsIPYmpknhS0jIOHO89Wk8tyfkgV9GzbBlNjqyKTirK9Yv/A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFdL/NGmARERvjvtXWAIPSGBJq9PXx/A+zZobTNeGmGRmNecMfD
	GkmQyCn1BnRAw0goT7Svc3R6uAAy75S/ujw6/F/f7d4UCzDW5FL7HgTxNXN/kf4rmLg=
X-Gm-Gg: AZFdTZd8nzVMr8KTjFPGuvZrcphlp2QBqKpGxH/0fgoLjrxrlxHB5X8uQHtT6MWQhO4
	AYOCswEhDfMD1p3cJYL/rKkhIxfZHsGB1TNdmF8IFRY0zglsTRoHGca3d5fZbxe4hVWyIDgxH2u
	Rm89D9K/OuuRY+IQ1xLhy3KJrIG2T16i7KeVh3P14hbKV9rrbL7pLPLBYoelK3Ux91SbMy9DCN1
	WCD1Nla3/eMd5IDvw3Q6YhhM7J6ZNrIBKXNk3HyHa1CHHexSb5jldsjEg+6CriLKT1o+lkiPnLW
	fERzWizgo0PNzgloleGPsdzwsPaWxYssdrCbJP/44FzUNis4VTIaTooEdiuBTjov3IxpaYnNIs/
	5UP3epGNikAjuQxQMo4yqxsEQFAXtrBhS/sYtjYpxeT5vzd5Blxx8sYOFdZdkvh2/gHojhm0Wpe
	VvRlEBr4BxdRGfXw+14EheSWzI/GiRg20MyISxy2XEQBHM4uarjiKTX4xtqVkytFS8HFdRaHJWh
	PKz64ZLXo5O5CSRd5fuYeZLVxb3wOomAL66a4Gvtm8e1MV4P9krzMhBH958wBah0qfsENf/DgzV
	Pl77NM/OAlOa8+xZcCj6yW8yvC503WH5dbTD9UKgV7Ctl/Iw
X-Received: by 2002:a17:902:ce8b:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f5045b3593mr17121305ad.35.1797333582735;
        Tue, 15 Dec 2026 03:19:42 -0800 (PST)
Received: from localhost ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm16780565ad.13.2026.12.15.03.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:19:42 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org
Cc: mhiramat@kernel.org,
	edumucelli@gmail.com,
	ndokutovich@gmail.com,
	evanfengff@gmail.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [PATCH] riscv: mm: gate ptdump debugfs files on CONFIG_PTDUMP_DEBUGFS
Date: Tue, 15 Dec 2026 19:19:32 +0800
Message-Id: <20261215111932.2050344-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_031943_956777_4A65E044 
X-CRM114-Status: UNSURE (   8.50  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arch/riscv/mm/ptdump.c is compiled whenever CONFIG_PTDUMP is enabled,
which is selected not only by CONFIG_PTDUMP_DEBUGFS but also by
CONFIG_CHECK_WX (previously CONFIG_DEBUG_WX, now enabled by default with
STRICT_KERNEL_RWX).

However, ptdump_init() unconditionally creates the "kernel_page_tables"
(and "efi_page_tables") debugfs files even when CONFIG_PTDUMP_DEBUGFS is
disabled, exposing the kernel page table layout to userspace despite
CONFIG_PTDUMP_DEBUGFS=n.

Return early from ptdump_init() after initializing pg_level (still
required by ptdump_check_wx()) when !IS_ENABLED(CONFIG_PTDUMP_DEBUGFS).

Fixes: b422d28b2177 ("riscv: support DEBUG_WX")
Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 arch/riscv/mm/ptdump.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/riscv/mm/ptdump.c b/arch/riscv/mm/ptdump.c
index f765a63e2ca7..9d142db94161 100644
--- a/arch/riscv/mm/ptdump.c
+++ b/arch/riscv/mm/ptdump.c
@@ -453,6 +453,9 @@ static int __init ptdump_init(void)
 		for (j = 0; j < ARRAY_SIZE(pte_bits); j++)
 			pg_level[i].mask |= pte_bits[j].mask;
 
+	if (!IS_ENABLED(CONFIG_PTDUMP_DEBUGFS))
+		return 0;
+
 	debugfs_create_file("kernel_page_tables", 0400, NULL, &kernel_ptd_info,
 			    &ptdump_fops);
 #ifdef CONFIG_EFI
-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
