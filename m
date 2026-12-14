Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6C060A2607
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w807/ZZp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ij+36skk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=yYs4Ol6jgecglw+D9cZEyM/cMHgIsq1yaX+WTyvuhQ4=; b=w807/ZZp+VIJeAIgtmfE6HmGU5
	aH7JFZcHaJMNergzTIwiH3IxywNfSxDaBzIWfN4QrKSXDQhet0BVvz4TerFQfMGWO2Esr2g+/EISq
	2IyR2Pw46cBCkQ0/HA6trWHhGDOf2Gc323kUPa+AZgGUfiye/UfrRx5XiMP7Syahqe0SjY1NOBTta
	rys5VLHPvkIPIqSCjpfd17Jl93M+4fvMgZ+U+/WB28nXYwLg40V7cqC7VF6UccQw4dMHZbJty5nlg
	Mz7tGNe8gxzGMmsQXc7qCDOpNwBjrrAEKLg2aUYtX1n7d2SGda7oub7g7fcBM3BiB8DOvk5eeYfZj
	BMTkWZHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAok-00000008XYi-3odu;
	Mon, 14 Dec 2026 18:30:34 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAof-00000008XOl-1yBs
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:31 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4e937c5bd4fso2752674b6e.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273027; x=1797877827; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=Ij+36skkzTkR52+39iAnXCWdDwQb72EonX6Ymvbi5L4dKb7LMLUqBvg8f+j3qtJAgM
         fXj55+VqLinLRPlFrTYgj5eIoA9L3s7tOce2R06H+RQjr+q+v1DsVmGcGwELQg8foM3W
         PXwRcsXWahUR3/DWIINX63n8RKkqkiddNc2M3Z7OvrgsR0Nfdhr+CbOH3kUFq0053u20
         HQvbxvYylqb9NUZmV2rUaUYhXpcdurMbTKfmbbK33/xvUZWtLPLSe9M0KelrA23zqfxa
         SyHsvlkmJJfZoqIj5jjHuhWkc0uJctgBCmgG5vJjFLM6U9AQtpBNf6qPukYxsDL0eF/B
         sDfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273027; x=1797877827;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=Z283w+Ys6gX5EfHPzQBmRbBs4iH2Dq7g+YGbn1Iv3zkwVzSX9mxcpysv2OGzrM8zg4
         PHV0EHy4KMnfiQ0S1eMCil/i5FDuSQSYu2RuaILuif4jZbMDi5xMG3o/eyhpiz/AW+xJ
         bkKgjU0qaLji9937Zzmqf5bbRwXM/jUOlBSY4Ov+GhA49X8HQxLaWAQVf7UtI62AIiCH
         y2g7paKFfbSf0ogNESVx+6S337kNx2+RLI/rtynDGmdDhVaXXOaQoPno6GRSQJQNhI8J
         ZJg0WbDpai+q805JRVF1qi3wivt72YbIj9cxY1xCbItv6tdjnuQdQqsloVv3HxHQ+U4w
         AV9w==
X-Forwarded-Encrypted: i=1; AL+hErE7UjNT6c4/q2XENtl3t9vYYmKSFDMOo8kT/emUd/e//R10V1VV/YC9d36WLWj8C0Cmap7LNlGNk86yXQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/AEOAFhUDW6WjV8cy+ekdQwL6aYHRw81Kx6m05d99I5qqw8q/g
	wA9Na6pE4hT652LRLipCDENvRS1T5tSOOXARr2gEQosUNxfQ7AHlhgsqS12d8iEFRg66NelMGxD
	204u/s3klC2h7Eg==
X-Received: from oigu19-n1.prod.google.com ([2002:a05:6809:5d3:10b0:4bf:8346:d667])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1527:b0:57e:c958:59a0 with SMTP id 5614622812f47-57fedc7bc4amr7508854b6e.46.1797273027260;
 Mon, 14 Dec 2026 10:30:27 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:28 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-10-dmatlack@google.com>
Subject: [PATCH v2 09/18] selftests/liveupdate: Run tests in subdirectories
 from run-vmtests.sh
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
X-CRM114-CacheID: sfid-20261214_103029_531711_C744647D 
X-CRM114-Status: UNSURE (   8.96  )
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

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..20e2bfb8f875 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
