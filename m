Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA2B606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 23:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1nfyPUBp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMAI8VQx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CwG1pbNkT60M8iYUThcWK/PYISxJ/UZtG0MhNSmfT/A=; b=1nfyPUBp3Sr5I0HVL/Z2OSQizo
	LZoYj4CKnQOLU3QbKWweV7ZJHgj4GBIpDW7lFFLJoF2vmBRqmPdD1no99nX2yETILTB+2tp3V/mGJ
	PWx5PMrvLBQfMhEL9eICr9xihkumE8p04TvpTbQVbN8Hdnwe8aZfna0gQOrywkikoXee0fwa/URVD
	XDwCN8R9DNsDyZ055g9EWQsWe0PE3djrNhjZCje8GDvuJ+09SQly4EAmWs92VqtDOX6i03gyHHa7h
	2MrZvqSZT9xrYfYWmOObK6JUAEaFdjlBP40SwZn8bSSV33tzp5lTfz6IFrmau07jXSwfA2tl46Aya
	HpMMAAwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYANk-000000061x6-0qb5;
	Mon, 30 Nov 2026 23:02:00 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYANg-000000061vk-0eun
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 23:01:59 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so86305615e9.2
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 15:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079713; x=1796684513; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2aEnuEVvtpYQArUuId3hNaRGEskvA2kBnO3f6lMJLw=;
        b=YMAI8VQxuneT7curV2ExbcqsbcCYqyk1QZ2GkqgYxMFakpzSFE+cfrngr/vvTaP57e
         qReJJuodWDhnUaJYJg5eXFFKDwxCK+bE5J70N6GN6Py6mmPQ23Ty/+4X6DkOCoXGNkQC
         RBkWbN0QQ6t5ObqIuorjnYBxlD0Ktd7Q1UTr6NctB1ukmdFQbt0dixvLF/I0t5eIZ+pZ
         UI81+tPWScq/mqN1cnst2DGMhVdzaGfDLV++w/uDjlIhxrLkQWnUCTLWKn5aeYmiiNyl
         hH8jmFkg6HZ2zCQA0VQA8D9j7l6QLOELMNyPQ4QkMqmzLdQ3JboOB+u7VDykJ038AdX9
         HWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079713; x=1796684513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2aEnuEVvtpYQArUuId3hNaRGEskvA2kBnO3f6lMJLw=;
        b=euH23ZA1Wf4nSfW2HHLj0WntkYF+A6tVxsKkpV1FOoT7/bipKut/DLCUIBMFMwpW91
         N2+V8NWjp/5vmKtfxJWWYmlz3Q7Vj6edvCO4EkD4bTo4AaHtOO2wfRQ8tzjN6oa51Zh2
         RAFDC2B4LlX8FrSiXETnmi8PpqPQe/y1ISjxDOBh2Bm82tGhYBq9erqMnrxtJuZuloRx
         B19F5MoazlHV/brU1V911NQnOz9qsN+HokwBm2Ghbfci9WmsEcww7IS4bpaG2TUNzMWh
         o6I2Z1v6V5C7+aF04sdl1k3HL/QEbukkNPY7ocWqcTR8TdykVo4cHsEdxLEPA7BRZ+1T
         ipwQ==
X-Forwarded-Encrypted: i=1; AL+hErHSyAIi3lwiOzVY2tSuid4r/YMRI7dD3DU95N8DxPNRZ7rQRylGC5MTEpHkIYX+pcvFQU+exzsiO8E/bA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+HBRSzoWSNE/ZUacntIlTELxiZIDnDjoOBocNGuHiC29lbdDRL
	poxpvUXpjuUCs0LyghzhXSBPwRFD6evYnnxfiBZMt0CQm1dvjSfwHdM1
X-Gm-Gg: AZFdTZerONwFx3ty0OFZD5PtOgjlsM9Eb5cCQzts0+VFlaPWVfd8AQ7yj4mvAwfAX7s
	8Zt8yyOt9dFKbRAS5OkpreM7abUKWSsmqsyD9Re/2Cq9hMz03y/wTQauKNRNwp5GviBRSL69V0z
	ZpyOH54XB3a8f7shuzm7LUD+RyzZznHa1P/5SpxJaITIKO8dacRr1oolzQJpUQ4U0DlYz3XFu9w
	SEusU6LHFyMxnViCokwxDNRSrNLlu657Wq1kMzYtiJMK+1B1xOBHiOauEZVwSRS7m5zmtLrqFnB
	nGaycnWKxFWVg4DIcP8oLBXHoy7wiEE+39KcimmvCRoIX88E8z++S828eLpwBE9vYoUHzfdv88a
	Y2UyU8N61z5hsbw22afk45v0aDG0BwxOmTgJ0vCzD/Hl/JaACLbEKCfBs9JHWWpl5LIVT+gH12o
	6mCziI62VdvdkWIdwWUhZvf3D19WJ1xGe/zghNh1hgtj+9QQIRmeuoENIOgiSceVR1frKqeCpLy
	j4f9rgj/BWc83qwWvlCsx6MwmKbVy3/Ar65eBPFGD8D4lvOOow7yzRAetOclZ35ndQ5DWFlzX8y
	5aBoiEbLZ6DmZCCeXuMBX2Op8GZkI2MC3FZRWboMrj92tLzTn8YIqgiiuwKfzT1mtLMxP50=
X-Received: by 2002:a05:600c:4ecd:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bb8881e81cmr720620985e9.29.1796079712563;
        Mon, 30 Nov 2026 15:01:52 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm222654615e9.2.2026.11.30.15.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:01:51 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] selftests: riscv: Check that hwprobe clears the value of unknown keys
Date: Mon, 30 Nov 2026 22:51:51 +0000
Message-ID: <20261130225324.1375872-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_150156_217351_48218FE4 
X-CRM114-Status: GOOD (  13.03  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hwprobe ABI specifies that an unknown key returns a key of -1 and a
value of 0. The existing selftest checks the returned key and whether a
subsequent known key is processed. It would also pass if the kernel left
a nonzero value in the unknown entry.

Set the unknown entry's value to 1 before calling hwprobe and check that
the kernel returns (-1, 0). Report the result for the following key
separately so a failure identifies which behavior changed.

All seven checks passed on a riscv64 QEMU guest running Debian Linux
6.12.117. With a userspace wrapper that sets the returned value to 1,
the original test passed and the new assertion failed.

Codex identified the coverage gap, drafted the test and commit message,
and ran the QEMU checks.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 tools/testing/selftests/riscv/hwprobe/hwprobe.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/riscv/hwprobe/hwprobe.c b/tools/testing/selftests/riscv/hwprobe/hwprobe.c
index eca4441ee..fc5a3fe0b 100644
--- a/tools/testing/selftests/riscv/hwprobe/hwprobe.c
+++ b/tools/testing/selftests/riscv/hwprobe/hwprobe.c
@@ -9,7 +9,7 @@ int main(int argc, char **argv)
 	long out;
 
 	ksft_print_header();
-	ksft_set_plan(6);
+	ksft_set_plan(7);
 
 	/* Fake the CPU_SET ops. */
 	cpus = -1;
@@ -55,12 +55,14 @@ int main(int argc, char **argv)
 			 "Existing key is maintained\n");
 
 	pairs[0].key = 0x5555;
+	pairs[0].value = 1;
 	pairs[1].key = 1;
 	pairs[1].value = 0xAAAA;
 	out = riscv_hwprobe(pairs, 2, 0, 0, 0);
-	ksft_test_result(out == 0 && pairs[0].key == -1 &&
-			 pairs[1].key == 1 && pairs[1].value != 0xAAAA,
-			 "Unknown key overwritten with -1 and doesn't block other elements\n");
+	ksft_test_result(out == 0 && pairs[0].key == -1 && pairs[0].value == 0,
+			 "Unknown key returns (-1, 0)\n");
+	ksft_test_result(out == 0 && pairs[1].key == 1 && pairs[1].value != 0xAAAA,
+			 "Unknown key does not block the next key\n");
 
 	pairs[0].key = RISCV_HWPROBE_KEY_IMA_EXT_0;
 	out = riscv_hwprobe(pairs, 1, 0, 0, 0);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
