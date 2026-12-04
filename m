Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843B6606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3joJwUVf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GV+7FbZ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2RmPlJzg74vhbKygZgYhGuIOLowvGJnoaWH5bPc2ORg=; b=3joJwUVf7ieBSoyssMk4F4oZCo
	b/CCTh++Sy4NkKJJA9KGUKnot7rIPe0VzyMnKkDIz96SuFGGDQhIi3T3m61hhUP9E1a+aJmuYZi1z
	TllmwpP/xIjEJxOztP4V+3CvWhHaBsHKZ+9IEZIfyHtrZQ3+sUSEF2iuIaGEzOPc7inld/0SxW2Ly
	XCgl+mK3gcF3ZAZgGH8kRUq1r3vjLqq/fGcecXVq7B4QoHipWvdCwNJPZ/ZA4A4xe1jpxocaut5J7
	l6BMp+4Zf29bSWYNWE9p/gu8MWEGyyXvuiPNEP2GMh10uAtNuGlnmL+Co6aj9kHgsB92s4Q7Y2Neu
	atLVSmjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZScz-00000000Jsw-2E8o;
	Fri, 04 Dec 2026 12:43:08 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSct-00000000JrG-3nSm
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 12:43:01 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so7459615e9.2
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 04:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388165; x=1796992965; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GsxF41E3DyGvSLkgYN9bwF9cdF4epFugC9ooHFz4uDc=;
        b=GV+7FbZ1sWzG+EjoAX7aQfFVICd/iCGfuYNwNHW0xzrVVe/vFJ0nl+MzfSssjiHljV
         XfD1+1P0qnOUVnB8WXTWiQtpgVVlJ3Tbr2BSWfa4hT/B476uTQT0pLypiTXsFUheCSu6
         z+uWF3uk9zLvJIXsLrpCbw+Zm+yGwxj0sWcL5EpnwUi2cniW4Pmkj/pe4f1cQQ85uvac
         v0cz34l1XFJKI6iK21+ic/VgnRSgY4Fv9C2wTV980SFneKJxvrpQSX9MAoRdcscZy44+
         1Yx7Xs0fG879jtiZoTlsMD8i71MfS2fgc64oP4vKENoI3jqHVfwlnmZC27NUMQKM/wun
         Vaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388165; x=1796992965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GsxF41E3DyGvSLkgYN9bwF9cdF4epFugC9ooHFz4uDc=;
        b=K7ROX4cBOlypZ8ZdRDWiZynxqvSo/PGp0CUQSGv2YQVQmMhFPZgSzGs4pT6XevSo0v
         r6nA/i7gRhC5tZUcbNn+Wi4IcUFgIfWATtZKmHsnRZC81ao3h0mcTrJ+kirWjwhenCSl
         QpecBulEzTbSehnudikAFqJZLpzU7IWmeadhsqJW1/Jyiy0hogfKdD5Uow1M9NPhmGZA
         K9TlA1CIzGKKL12VekOHR+77cYMzG1LIrcwJSkVJe2dueqmnqqTJ8Nl2gIuZWPIOpWTu
         xQhdakFDp2QqbXoAIT2D04btKQxm39TvSJqVABGIQnHL0GKLRXzb10Q69Kk4DsG88/Uj
         yzfA==
X-Forwarded-Encrypted: i=1; AL+hErFLD5/CPQvjsB28ZvsGc7uclD8R4nx9mq5+ZCCLC8tWkxGD2eVS8BwnNmWIrP9Mk5bG27p8oHhd7wfXOw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Mg2Z29jfyb1d2Z/lgWnMLkn/ufcBGjrbpT1Jcx4ZKwaNF4D8E
	2TUKXhxPz4JL4yOMc9pinSbKdR4CdQEmYRrBe9JynUZqNSzYwDJ1+VOFblFgdRVR
X-Gm-Gg: AZFdTZeHZgMY081IPpjdEyI7HT7sZm0r/3safNG4QZwRVGSisyyhg+gmKCRZb1WNzA9
	gFmZ8YZHJ+IJK76UzADOPpGKVEZJHiMkn3aegJUKwY/2TgU/LQwg501Qu7u/mvQeRevTpEZFhoB
	mgUQ3z2ukTIpz3JKvbPCBT1PDzskz/eC7gptm6qXTzxIMm/x+iFoq2WQW8ufXxG26xzD3YS1vsq
	oMMMgZ/3XYrFCu1dYsNlP+vtK/YLtNbCCNuOIdkI9OWqnpIYJ6b8biDRGYT1pMDNu8UyRadsZpR
	qSjUNIVpuIuw2+qcBMIn+eU3+S2SnLLKpFRdpvvzFd4dbU+ufL+zp09M5ZMpKZ/WlONqTCibXs4
	lBoRyYjVTCQys0J50qUMctvb5Y6uwOUq3JTumqVb6SoJ99S6DlR4hvOOrW/JoyqAQO1aJ3XKPDy
	bqWf6woruYaDZgm055m/lzxisZK8v6k9L+sO/TJzoLYjzhsbmYmnb5Cu9t8QVmdvcqYP2g3WZca
	NEyJayofnfZ0+x9ZhqtebONKe8ly5A/gX6MztZMjhdEynaXe1ICmywsK3j3j1JnHrDycHN5ZdM8
	hyYxYInWfU5C8IDk3FW3TeBl84pz8Yh+eu1WsFMsw6ksum8Wne3nfKrXYQ2s2THbRKgHNgc=
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr35832535e9.2.1796388164912;
        Fri, 04 Dec 2026 04:42:44 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm164590775e9.9.2026.12.04.04.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:42:44 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Andrew Jones <andrew.jones@oss.qualcomm.com>
Subject: [PATCH] selftests: riscv: Handle a missing IMA_EXT_1 in which-cpus
Date: Fri,  4 Dec 2026 12:41:30 +0000
Message-ID: <20261204124130.1830295-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_044259_971724_B08C35A1 
X-CRM114-Status: GOOD (  11.53  )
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

Kernels that support RISCV_HWPROBE_WHICH_CPUS can predate IMA_EXT_1.
They return -1 in the key field when asked for the extension bitmap.
The which-cpus selftest asserts that the key is recognized and aborts
before running any of its seven checks.

Omit the last key from the three CPU filter queries when the probe
reports it as unknown. Keep using IMA_EXT_1 when recognized, including
when its bitmap is zero.

On a two-CPU riscv64 QEMU guest running Linux 6.12.117, the original
test aborts and the updated test passes all seven checks. On Linux
7.0.13 both versions pass all seven checks with IMA_EXT_1 available.

Codex identified the compatibility issue, drafted the change and commit
message, and ran the before-and-after tests.

Fixes: 462a94fb8ae8 ("riscv: hwprobe: add support for RISCV_HWPROBE_KEY_IMA_EXT_1")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 .../selftests/riscv/hwprobe/which-cpus.c       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/riscv/hwprobe/which-cpus.c b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
index 587feb198..4a8222a33 100644
--- a/tools/testing/selftests/riscv/hwprobe/which-cpus.c
+++ b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
@@ -84,6 +84,7 @@ static void do_which_cpus(int argc, char **argv, cpu_set_t *cpus)
 int main(int argc, char **argv)
 {
 	struct riscv_hwprobe pairs[3];
+	size_t nr_filter_pairs = ARRAY_SIZE(pairs);
 	cpu_set_t cpus_aff, cpus;
 	__u64 ext0_all, ext1_all;
 	long rc;
@@ -114,7 +115,13 @@ int main(int argc, char **argv)
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, };
 	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
-	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
+	assert(rc == 0);
+	if (pairs[0].key == -1) {
+		ksft_print_msg("IMA_EXT_1 unavailable, omitting it from CPU filters\n");
+		nr_filter_pairs--;
+	} else {
+		assert(pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
+	}
 	ext1_all = pairs[0].value;
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
@@ -141,21 +148,24 @@ int main(int argc, char **argv)
 	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
 	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
 	CPU_ZERO(&cpus);
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == sysconf(_SC_NPROCESSORS_ONLN), "set all cpus\n");
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
 	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
 	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
 	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_EQUAL(&cpus, &cpus_aff), "set all affinity cpus\n");
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
 	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ~ext0_all, };
 	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ~ext1_all, };
 	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == 0, "clear all cpus\n");
 
 	ksft_finished();

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
