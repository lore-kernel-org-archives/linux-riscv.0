Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5861C60A6F78
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AVbbewAk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJR5cG+7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=PatBDFbBBcr3o2csIYWnUFsI2k161ZlzqWz9OU7jeRQ=; b=AVbbewAk9uWJzoxbp1vUXXejKF
	fxwfy3K/sCEG3xm4IZsvDFz7Y74eDVrXKKepUvIv2xt8dAmJIvLWlSfKq3DqJK0JA6Y0OcixPEZ5L
	ATtNcDFSvgqxR7EyNhJmuMqx00xfgfmIpZb0nuiq51r6lOzGqmw1C2TYfjVFZ6niyeIAb2d4Qucef
	s3+RSzn4RrbHJtN1GzCn44uFj4eyRe8mRmVZSVxtwgKZEZzuWado9XWUSEAldclfn66Qv+rwnU7hD
	EqinQaxrhHLKPiilkE1G7zsBSWGny+xZp00kQUCAe1XHTIl7lk4UYSqbOwEJplafVm69/70ABND4B
	kTqN31gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOD-00000009luL-30fa;
	Wed, 02 Dec 2026 00:40:05 +0000
Received: from mail-ot1-x348.google.com ([2607:f8b0:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYO9-00000009lqK-2eUP
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:03 +0000
Received: by mail-ot1-x348.google.com with SMTP id 46e09a7af769-86287b38a31so12240106a34.3
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 16:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172000; x=1796776800; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=PJR5cG+7cLAOJvYG/F6+7fYHe9BW/CcxW6GXpR+rh+OLODkv2oUo40/C2F1e4bc9PG
         3uqRgogKRSWbCnaauzM/WzTH1n9YpiCIQBbdecNLX7q3JWyvgwZTcIoDlM+cSa2DO4rF
         w9hHDAjDK/g+52FuHjuyHvcWSRQrFqP/walJY8fmpOFXp9YAgbXkgjs9PNUAwgMfiRW3
         QmT8sHDz22MhvWFSNdGbej1KSHH/tNP6xYOzZ+atKJOqF6w7LES5zB/3HHvbpd2m9vLv
         qO/oe5hyWKSWfFye5JckQfEqmbiMpFv5Fq+3mSHVS6Ri5L9Iz9RgJK3OOWkPL9/9367d
         8X0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172000; x=1796776800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=pv3pHRIjzE5ybfqf4Ud73ILcX+NLcwCAMuXu0ZR+WP6m0BjuAgA6uipkY7aTHinx2A
         xLE0CHqKon7vpo1ggUqIiaATIDxc0HC0Kkxf7tUOtSNfHE+yDmG49XhHvFEPNOoVVhdB
         EwVUKEigz/2oil8CHUhr4IyNNm9tyI2NC50iX/OWYoStty7nGJqgvpwM+GupAS+zu3p/
         fZqglip0b0ofS+pKg8gNN6eCzXtnj7m8K2We6OEGFPDUVWpwSS/SXiyJrFuIKKCJXb8a
         5jWQyt0xKYDVmAvudUZZdbMYjTfIEHAKgQFNrM9EKfMB5FSKT9R1m/X1PTlNAk7XeQgw
         dgAA==
X-Forwarded-Encrypted: i=1; AL+hErHN5adjbc63j6uw81dChzGxgjGKDu8rq3hCxjA7rZZrs0QDioF2TQU7pZJpUTaT4E+DOP+qUeQ0zxjSkw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZPxr3eJdJI45gQVlBy7JKB5Z67/f26yTO+P44ZmCdDljdBBKQ
	B5xzNx9WOsTzy61mCn/79afDUm/k3L+6K44mnb0r0/NR2LR1ZgkROS7mcSsaTo1OPQzEBlQ6wFl
	k9K3f2XIZV/pEZA==
X-Received: from ioy27.prod.google.com ([2002:a05:6602:a11b:b0:9c8:85bd:e3c2])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1387:b0:4f4:b62c:a3d8 with SMTP id 5614622812f47-57a0a937f43mr44240197b6e.33.1796171999554;
 Tue, 01 Dec 2026 16:39:59 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:38 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-2-dmatlack@google.com>
Subject: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_164001_682275_47D63EEC 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
---
 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.911.g883d8bcb20-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
