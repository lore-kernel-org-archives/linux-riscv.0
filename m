Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C33606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IYnpTo6I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IByLZ+Cr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+atA5wlaeiYsCHGsau8sNj3ZdrYnxDmgb5uCtkBcI/I=; b=IYnpTo6IXQx3/iu9d/xex0JTa+
	uX8lZKaBqMK2tQT4o1SBxky12ap5/QqXorIAIN2SqgQmM7WxC/0qYqapFZFoeCUbNDiS/Ikp5EZ7R
	1uTa3yWVhpvju59DcOUzDDjndp0ybKT4c9Yo0Sl0tyHV2+b1JzUMkkbzFEW4IqX/nGTXe23nsvdU0
	qJLivW8cnRZdwhixzt3ib25HNyxf8AJnKqbx04yZtxznXhv7nDoXIpIdNSYI7qzRFt8mMUzjZ3MB/
	dai1SRC4xk7XaCddjFZ5Q6r77pKeBhqGrWqblL71mMLTysda9rSE5wN2h3Ixq5nEq4FoBfAIZkXej
	KjbOuP1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBe-0000000HGzF-488b;
	Fri, 04 Dec 2026 09:02:38 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBZ-0000000HGta-0EiW
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:02:37 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1298286c88.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796374952; x=1796979752; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu6gz41pRouiwvtRErlUk3fP9B9/TpaXhnvcimi5Yz8=;
        b=IByLZ+Cr8MDSNLH8aKdgOjtJMOAeBjEqdg1wpWdkVPNH+1RFforfh9RRfilbPyCHD2
         +A/+0X6e4Wy0Dk7dBAWSsdcvSWND2rYL3R30UnkxrASuckiMQ618hZ5/12pvONqTx63Y
         +kXb0LCenU2ZaUYQYMm0cphIrNUT3MNUiG3Y8DQOhXXXtOlK5ju18wwbW6+4qyjIVTaX
         ihSbuqoVbTE6gR1kO2k7mgjopZFMYW5gPk0FZ2Kl8mjLHYyDyqcy8jAtfB8c+SugNLfA
         yOLngQ1oReooFVrXiG6vWNxK6NDfmfotCK6qlBeLrz8tKVAx0NjlDEMZPIaZnL6VRxA+
         Uq6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374952; x=1796979752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu6gz41pRouiwvtRErlUk3fP9B9/TpaXhnvcimi5Yz8=;
        b=gz8ril8qVObYz1CY+zl/HS9rBZNNy3LIBxOD918qOa7nzrhFf5PP9y1TN+2cpvRtBi
         1q8rvLrn1FrohoGuP3UGdXEFauu1xl/ngFT8d4eeLn8tGRzzusD9+Zp81wzln72ve68t
         Fzu+tQ0b+hfhtoaiq2JyaGPyBeD62Sx1w7ZOwUVRI2jymurh3wYAt1VTQ9yC0AuVR8uI
         c6VrL597TJS+xBq2F0t3ytGym0Ly2OlEBMDQZqGIGkGi3sBN4i62ygBWigoAbm9B9/Rm
         aCgSf+1Y26nSrTC5DefV+doa0eoIfNeK8pDjJqhqa3JkFJzz2x0w6LPFgetwIURVWWSZ
         TcLQ==
X-Forwarded-Encrypted: i=1; AL+hErHK0+Ry3ron9NvU0erNHs1lk0kPr5vlYL7L7T8Y1qCc+FHJLE74/oK0ZEynydzwnUTQ0XoIeDrxIhqvUQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/DT/jwkoudaXSz3TiylIz0inXZ4PaAWnJrxrByP5gUfAa+GxwP
	EfcS/rJzPXgG50AungXifSc5gELcAi5zK77T9q+rm6azPzXjZcVT7RckdtTJ1tSbydk=
X-Gm-Gg: AZFdTZeTtPqBOsoE8fhmpFsTpvbCQUDo8CxZycPX7BIMnGpnQYgn6G+ysYXLrpt6oQ0
	juCB3hBKjzASSmYY8bMzurfKaUjzUre49mwA+LHcCHtvV8vsCnok+uQ6reGdOlCkKlpBJdy9fja
	zbFQQm8qZAi6mWm4OPWAZqETGwIO7LeGbRAruz6LSpd7BIPIpzk29EJvwDm7zMgOU3vgWpzCgbg
	qq83eYw594nWfjVExEDMR1QuwFvxEx+6vMFE9qj2hRdky6tT3UEq35VUujYFZ9HgSp/cG/KWjmk
	6+0cY6b1AqgOFcbahi6S2wnZDrw/J87io2d+PogW4+SRfTxaWspZh4LWhTUXEpJlFA2Di1lGUB+
	LuaonheC6FRwq5wJOc/xBNuBvy7a5wQRVMksrxr7RaJ9AayKvjNkgPUA+RiCRUYih80kSL+xnlx
	3a1Z1x9VnqQLvZoqXMZ86eWNXha5oTb0LTZcU9UATN1510WRMAwJGFvO7S/ehxvRwnBX8oE0++N
	/7XRMLNgwvXjHfqklW3ohjUHaBXER+9JE/XWNoPcQdSyvA2WwbE5N4TUrJ977PrsV/eASGIfv0G
	4NOIis//bVlB0yNQY6DfiKhY3nGRIyYWgJrETXg/nQ==
X-Received: by 2002:a05:7022:1504:b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5d70e90ddmr1955533c88.23.1796374951449;
        Fri, 04 Dec 2026 01:02:31 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm6104734c88.8.2026.12.04.01.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: shuah@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH] selftests/riscv: cfi: fix $(OUTPUT)/cfitests build rule ordering
Date: Fri,  4 Dec 2026 01:02:28 -0800
Message-ID: <20261204090228.3304832-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010233_121762_73B5F588 
X-CRM114-Status: UNSURE (   9.08  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cfitests build rule referenced $(OUTPUT) before lib.mk (which
defines it) was included, so $(OUTPUT) expanded to empty and the
target literally became "/cfitests". Linking then failed with
"ld: cannot open output file /cfitests: Permission denied" since a
non-root user can't write to the filesystem root.

Move the build rule to after "include ../../lib.mk", matching the
convention used by other kselftest Makefiles, and capture the
toolchain CFI-support check into CFI_SUPPORTED so it only needs to
run once across both sides of the include.

Signed-off-by: Zong Li <zong.li@sifive.com>
---
 tools/testing/selftests/riscv/cfi/Makefile | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/riscv/cfi/Makefile b/tools/testing/selftests/riscv/cfi/Makefile
index 418b4b5325a5..9d84ed24a73b 100644
--- a/tools/testing/selftests/riscv/cfi/Makefile
+++ b/tools/testing/selftests/riscv/cfi/Makefile
@@ -12,14 +12,19 @@ CC := $(CROSS_COMPILE)gcc
 endif
 
 
-ifeq ($(shell $(CC) $(CFLAGS) -nostdlib -xc /dev/null -o /dev/null > /dev/null 2>&1; echo $$?),0)
-TEST_GEN_PROGS := cfitests
+CFI_SUPPORTED := $(shell $(CC) $(CFLAGS) -nostdlib -xc /dev/null -o /dev/null > /dev/null 2>&1; echo $$?)
 
-$(OUTPUT)/cfitests: cfitests.c shadowstack.c
-	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+ifeq ($(CFI_SUPPORTED),0)
+TEST_GEN_PROGS := cfitests
 else
-
 $(shell echo "Toolchain doesn't support CFI, skipping CFI kselftest." >&2)
 endif
 
+# $(OUTPUT) is only defined once lib.mk is included, so the build rule
+# below must come after the include, not before.
 include ../../lib.mk
+
+ifeq ($(CFI_SUPPORTED),0)
+$(OUTPUT)/cfitests: cfitests.c shadowstack.c
+	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+endif
-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
