Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801D4606EE41
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0C2K3hNL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okqUcLsl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=E6njKwJOVKnrXZlyZqdNgkKxg3p8pGONEYqphw1rwME=; b=0C2K3hNLjGIgQsxdo7aQE78HuN
	gO42SH3SpGE32snPnkdhJGWRXGldOx3Xkjoc21CVXznxzCsDPl7hvJQe8lUpLU377hyEd7elrHi9G
	JpTS1isT1GVqG8kZBwlqAS0zM/A2gSKfeRJV0Lz5m2SqZXh3BkNpESMrMjn9pQxSVyyIjYCOIWqbD
	JSLLj3G2Q+bEwCc+IjxECOl2/eo1sgVZgW/Dhw6W7FVJ3+OjF0LBH2tja5lsYL/J5JWkhxzHCZQav
	WgRnGeymafyl3aoPZyHgxA4Ut3gahS2YJCVmc6fSsab7bmOikw1dWcjRFCmwpb+Xja/eNCe2gdLvH
	cKKnu9ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoc-00000008XMG-3d7S;
	Mon, 14 Dec 2026 18:30:26 +0000
Received: from mail-oo1-xc48.google.com ([2607:f8b0:4864:20::c48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoY-00000008XHp-1FmA
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:23 +0000
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-702889d6f22so1766681eaf.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273020; x=1797877820; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=okqUcLsl+uBIlpQ7kLiCcS48jfhM6LbTXc+7s6XylepWa5x50Hozk5kT21F7C5jG/9
         srfx2i/45pmjX0okyD3B1R33uUdo8Em6U2cZriPharQSADAaFekNtFSdUp9UZq1BNY/j
         W6aCBwI0RVxCr6nk02sUCMSKwZ80u0DJELjBFN5vSoXeqSm5RQk66BLY5DM5vayn/y8j
         yRteHIsODNvZMRnSb+wgKx4W83JJXmg2e4+A3A3Xa9DASw1NFDZOBkr3XBlYg6B7Itiq
         aiDqYUjSy0/mD2ViTvAgIC7f+7+bOqujgSXeyaZ/jhfeWi7yZj4YXIgJgvl/FiuOVLxe
         SC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273020; x=1797877820;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=K6HL1WuYYcZo5pb4qbI+l/qFl3ckap0aY2W5yciAl4uJkQ6n+r9AVaOHB0uiC0i2Vv
         BzRp9jYPXUNraRNFUDdsk5AxdTtx1j3jseh7kwxpG3jOskEBbBNlgRYlcrqbalXNhFip
         VV38Y2XU6m7l4m97/1/MlfMfssDvxu8tfGOV5RaIZP9hFm6ErtA9H/tqYrJ4OU7Lp9hB
         ltMrnnVhOfsp256jtG/9KDG+QwIHTbf8zTCuCoxbkyrsMa4+5h6+KpRpSEOFEi6yAex3
         UDoSthUZCWR5ZvopVvnz9dc3Lf0WEKce9ySawhJfopmyGk8YTZUBo0OHZ2u2fIFUwh1z
         Py3Q==
X-Forwarded-Encrypted: i=1; AL+hErE3Z5rsF+YUoS+sS+q1XoOWnip4L0S7LDYmVjdcR9K62M7aJRMMnJsJOzDFbUgeP2rT9UaMzflMUgkssA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+F2HleignZ8B6z7XsfBljAjRzdgwm94S07zrjCV6d7FIXUJ161
	G3kYX/qvz1X1JUCjrQdJis5ro0lnRE43lvNKP5wmWPI37e1UEc7Z6nNqg3quhbu9ko+nsX5TsIU
	jtHLem9A5eunWbw==
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:6ae1:b0:71b:7a3f:4afb with SMTP id 006d021491bc7-71c623f6943mr6488548eaf.71.1797273020234;
 Mon, 14 Dec 2026 10:30:20 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:22 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-4-dmatlack@google.com>
Subject: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_103022_368519_87DC8799 
X-CRM114-Status: GOOD (  10.26  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the objects of the test programs in $(OUTPUT), next to the
programs, rather than in the source directory.

The programs depend on %.o, which is relative to the source directory,
so make builds the objects there with its implicit rule even when
building with O= or OUTPUT=. Make the programs depend on
$(OUTPUT)/%.o instead, and add an explicit rule for it that also
creates the object's directory, so that programs can live in
subdirectories.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/Makefile | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..31517a07f531 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -23,7 +23,11 @@ TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O))
 TEST_DEP_FILES += $(patsubst %.o, %.d, $(TEST_O))
 -include $(TEST_DEP_FILES)
 
-$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: %.o $(LIBLIVEUPDATE_O)
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(Q)mkdir -p $(@D)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
