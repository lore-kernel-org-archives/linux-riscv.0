Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F015B606A69A
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dWinqxmy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=guhbmGpP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=8Wmj6rlf/FyISrbmHTnR5OmrvbLIEzbh1SGRdf09cIg=; b=dWinqxmyKUBzbOrUkE7kdkUJK5
	hoW3TXdQJHzYpxgoLMM/kY/kjevHGcuJkkr0FY4P+2ONbSZ9Rr4IwI+r3g6amLC+pMnoCFRXM/HMV
	AyOX+w561k9kQEE0H1/bSWF6qbpvaIfIw4vhwrq2dkxd1qhIn6hUGxWD/et6iUG54ggNLJjAkV8a4
	jdVxxcQidiJthfj5JWxUctZCC/xM/BfsgtmjyT3u7N30TuzR5s8NeNipk8FIbCfnZPSb+EOEHkhrq
	gLXkFMwMKvDovxuVUEZim2pypYk8604H2tNGdonTFkp5akikz+yctVAqLRbGSil/gVLtY3C86piw7
	a8zHVofA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoZ-00000008XJV-2xWW;
	Mon, 14 Dec 2026 18:30:23 +0000
Received: from mail-oo1-xc46.google.com ([2607:f8b0:4864:20::c46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoX-00000008XHQ-16zh
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:22 +0000
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-71b793871dcso4486598eaf.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273019; x=1797877819; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=guhbmGpPileoghIRrgxuQS2C9q8gAwauScb7aMKOQwS3/KJPVHKlDZaEzmUtkAYZUU
         1M6RWUbjlEEQS4hUDDnWHEmhqHy6ZqZk2MBfrd93TF6O/yEBE9UyHiU9I+pqmFHXOo++
         VBK+1aIFZRz7bm2Z95GQRjHOYSioGbtuEEOJzlwGxAoOlaSQBnmlL7aTMOZMHgJxT6IA
         +wZ7Sml3sAgUwZzVjc18KZjcT8UK9e/gRPPQXCeuSBnOvHvveVvezTyMuVXi43vSvp1M
         DqlEz9srsDPnEW+QKZcOHVn2Wgp/L5r/W+su5z4eQa+ossfzZ/dM6Y8etzrXg4LjUlCt
         iEiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273019; x=1797877819;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=ZNOYYhbwPvJJjvpa/dBJbfFOA8pR5CvhrP6PyWLrn9IupkKX3fbuRMNd5cBMDW7lrn
         1kM9z1eIjLE4bQ5NQSwtNfITS7nN3AvNfk+3RU79+wBeW7M1vwShaqkYbhYflK81Njlg
         bUcFWxy86r2b8FqhJ5+wAWawXLrOD1FagkUsAepY0A1/dZ14uRSFgJQyzy+AQr86n4xS
         lscVY1goRQAkFjrlXfamvWpF8Ag5iLKR941trFEWWL1uwU5A6s6OPod5LMwCKKRUCc+/
         05hw3L+eIBo35E7lFzH30dJaKPyoWLYWCQlFLZtOE06HSe/rRwfeMCgKzuli/8XZAY+f
         XfYA==
X-Forwarded-Encrypted: i=1; AL+hErEJtxeSUhhDBGSFmeQ6+jaMUbunZEGY70TPlPShfXzYUlaBhLKveGRWLuKo30LzS0ZhUlEzBCn/pWUibw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/0yV5Gp3poRbScr7FbG/5JOoKUQ7hBy+FLxTxzQ0C0TpdBWD3P
	0jtWwdGbry5feEtIfhSOtYLtUpGvj8YW/zY3dyGrqnDSwTKfSR/vOCxfVj4hXqdc+NYDhNRpUJH
	6IQFa4K1URxqLlA==
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1693:b0:71a:e0bd:ad07 with SMTP id 006d021491bc7-71c623d2cbbmr7093668eaf.42.1797273019010;
 Mon, 14 Dec 2026 10:30:19 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:21 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-3-dmatlack@google.com>
Subject: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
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
X-CRM114-CacheID: sfid-20261214_103021_306271_654D3670 
X-CRM114-Status: UNSURE (   8.29  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..6cbee44cd27e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -50,12 +50,20 @@ EOF
 }
 
 function cleanup() {
+	local exit_code=$?
+
 	if [ "$KEEP_WORKSPACE" -eq 1 ]; then
 		echo "# Workspace preserved at: $workspace_dir"
 	else
 		rm -fr "$workspace_dir"
 	fi
 
+	# ktap_finished() exits with KSFT_PASS for skipped tests
+	if [ "$exit_code" -eq "$KSFT_SKIP" ]; then
+		ktap_print_totals
+		exit "$KSFT_SKIP"
+	fi
+
 	ktap_finished
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
