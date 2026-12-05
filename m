Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289FC606A322
	for <linux-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 11:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QkEY5Mpf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6JKJIYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qf2FyheA59nDSNV55I+Vcmhf/tzywn1Rs2zpvhevPl0=; b=QkEY5MpfngmoXHV05bTOKJ89sT
	mMnF++9Dri+BlRalpxKxwvznBJZ7nmYL5QuqAf5J49m+OTaqLjHd7x/zO07oiq7IWp76/zrx8/Xpi
	btu4qrC1aQoIDpzrJbvdiX+ryOnJBq9W/4ZUVh50TfQd/Vmx3JGuXz1P+DCMUUwqGzNKwqRbfQ4n5
	hVJKls5mf4Ym/i1QlCn4Jma6Pzz9uwR2Ocx7kV4hweGhLJqfuAkexMMVk3rQVwzmCQGUDQAL/iNPB
	dzI3Vv4HSN8X3yOP+ygU7FfAesOwm1qT2u8QBr9aicfAsdLFn6BRMmkDJdlQLS4RCgB3U2Ym/zkzh
	I+8n1f/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZneu-00000002LR2-18u1;
	Sat, 05 Dec 2026 11:10:28 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZner-00000002LQL-2BDg
	for linux-riscv@lists.infradead.org;
	Sat, 05 Dec 2026 11:10:27 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso20055035e9.1
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 03:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469023; x=1797073823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JrQ4VE2i8X+ACgrZRqmJKyTO9ebg68jZV5qQkA59cJE=;
        b=q6JKJIYYdVQ8p/fTVLU8djpUnPnAiWObK7suW8goohWfTh0kpsuMDjRnY74pj5GW2y
         lZ2h0oJUO1jXa2Pcv8tZta1pDyS3vUzYmdDM9IiLBysXptJz7DvFH57nozEhZ81+Eiw8
         wvgOMlHg0TkgyfgCwPzjsPVNryLCyT95DS+AjKq8NTf7m2h32r1cEF6F8ehVMa16mMTN
         0rTM35iiL9lRSPEXHTkGSfG2uuI9QbUnAlHGxqSZpBgq54hs6DhgOilCQh8FneMoX+7I
         HsZ/HY12rcMWKkqGk1gnvPQD/PxRDpfjEdd//ljyEYj7pr4JroZPL9icePAtcQxhPKrs
         AIWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469023; x=1797073823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrQ4VE2i8X+ACgrZRqmJKyTO9ebg68jZV5qQkA59cJE=;
        b=uebSaq/vwNdN47S2MEmbsE1ibI0/MRCzEbsGNDWaeGU0V7S7pPUiznUUvwjZCqwZA+
         VAzGwHuNRskXBkYRYU51zhPs8JSkYKxND5QeUdzoub0gS3FNfQ1R7h1wYTXQbESRViF8
         NfcHfsyS428UvHt1qOG9V/1X1+ApdYMcUYIm+RvgTdnIYGM40o4dGF4WepUaly5UPU4k
         m8in7ywAJVzDzKi/WuT2qc/8ZQ3hSLOzP9k0Z1R219uL6IFaMN1jx1b/X0H8JCZcDCzR
         HZ1g9ywwS4g4MxzaHCVEWNYpH6n9K7GQHlPa28yX4DyN8P/rFxc+9H7mzmSQPJ/IfpNJ
         Xlrw==
X-Forwarded-Encrypted: i=1; AL+hErGjJOOv/eP7xA9Mjxvo8mNUx/9v8JzuVy6Va86oCb++3RcQif8vyK13qMPdjthvGmriat+LL/QzP3Ym+w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8FLappmRUeDM8ltzyF565AnzHNQ8tZxTRyVmzEXYjFr4gS/SZz
	ApqbreC/12r7J0W7rJD+qow2cVWWHqhbkutPWs0K52454lMtZfuFKwyZwIt+kx9r
X-Gm-Gg: AZFdTZcZC9c+EgVZaaPnVx29bwroMFhLsVDEBtdpZdgRo/OjnYrxmC0aGMYJbWkoX14
	dJGWU/CjnE7B/1pLUvtDYpCzpXo4A1wRSLe4KjYyY7VQKA7zH7NlrhudskVk+0O/SNQ22XzExtE
	ANX6S29+q5p25eiRpbteU43e/SxXCH4wbnGBTgCkF4zJ37cKp9oFgbIsshGFDY8D9IXJov+rYuh
	x2MtO3f/W2tRVQYMJFWlpn3YU6g21HafbC25QrKbbC9A6lTHihfgMBpmcDxi33Qy0rVNVtTIZ9T
	YSl1CH5DIYyUz0o2iNnfCmebYuaxFi44k7lNS5ME8D2haGg1wJobJwdP1onhVs+uJCtJ1gX5McK
	2JRYlUlX3+w0gdO2eBBFcI9xDvQ0OhryN55H+RbmkIISOA8dL7uvxA0b0WLf3wgn6CbRiRFwf/b
	H2miktyDVgl+qajHKcgO6sf3atevqXZxDnIvh1L+w7J7L0KEQUUBI3AIivYw+gA7H8aFHs8ojGX
	tBpKYg8lIikHx9IG8stYu6+kbUlUtGphRjU8ZQml7+Un5eYs3ub6uT1fl10f7jKFJpgwYjMLtzc
	hjqwCeXfRLvNB2lblUzCMCJfpCg5sNgKe8F50+gf9fBJVlqH1h98OP8Untqk60CP99RIoMM=
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr86130655e9.30.1796469023176;
        Sat, 05 Dec 2026 03:10:23 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm132678725e9.14.2026.12.05.03.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:10:22 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Charlie Jenkins <thecharlesjenkins@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] selftests/riscv: Rebuild mmap tests when mmap_test.h changes
Date: Sat,  5 Dec 2026 11:10:04 +0000
Message-ID: <20261205111004.1939379-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_031026_073564_1C98F447 
X-CRM114-Status: UNSURE (   7.44  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both mmap_default and mmap_bottomup get their layout check from
mmap_test.h. Reversing the comparison in memory_layout() and rebuilding
still gives two passing tests because make leaves both binaries in
place. Forcing a rebuild makes both tests fail as expected.

List mmap_test.h in LOCAL_HDRS so the common kselftest build rule
tracks it for both binaries. Drop the unused rule for $(OUTPUT)/mm,
which names a nonexistent mmap_tests.h.

Codex helped find the missing dependency, write the fix and changelog,
and compare incremental and forced riscv64 builds.

Fixes: 4d0c04eac0c2 ("RISC-V: mm: Add tests for RISC-V mm")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 tools/testing/selftests/riscv/mm/Makefile | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/riscv/mm/Makefile b/tools/testing/selftests/riscv/mm/Makefile
index 24122453e..84dab2755 100644
--- a/tools/testing/selftests/riscv/mm/Makefile
+++ b/tools/testing/selftests/riscv/mm/Makefile
@@ -9,7 +9,6 @@ TEST_GEN_FILES := mmap_default mmap_bottomup
 
 TEST_PROGS := run_mmap.sh
 
-include ../../lib.mk
+LOCAL_HDRS += mmap_test.h
 
-$(OUTPUT)/mm: mmap_default.c mmap_bottomup.c mmap_tests.h
-	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+include ../../lib.mk
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
