Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EED7606A337
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GpF09bXA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONlNIoHT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/3zBojJchKDYuu9zrYQVTX+MsaGKpdv6e3QuuKTMgx8=; b=GpF09bXAVeeeIXqiJ9fAMFH/gi
	xhVAY6Yh6gzErS9C7yQvKR/FBqNt1ZDCcaVl/sQxNIV6IfLGKdplw8UmeM2sdghHrO4iseXCvG/AX
	x+oGIFnt/806YZA/gjxdX2WbUveSmGnlyfaO1eQFIdDGZn5IsUs5Tn/2EyWLdw3FXOrIOB62si/w6
	aiIx+n/4OJO373DwHK9BKgUscWbJAY2T0MzZthQgAjBVJFd0jT1PlflhvjIM05pO7Olvi8T2WOzSQ
	5YGiw3y1r9pc43dE6U8VKvjwL7lnvIR43oQJT4cytJj6MHP8SJHkV9qCHcpzG+9gZGQarflD/GXVv
	bY7egYAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEe3-0000000CQ7F-0Su2;
	Wed, 23 Dec 2026 05:12:11 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEdz-0000000CQ5F-3A82
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:12:08 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-49d05d51553so10667885e9.2
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 21:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002726; x=1798607526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
        b=ONlNIoHTKKozQBox9QWqkHjsARmXqgxPYudS9F2s4NSZZzdsKL7+FJ2cVwx8fU/s7z
         GMNgRL7X0s+cDF+DQkwQ6nkSPF8V7RJG9W80ti/gRyRjeXFwGuFTUBRtkJn6oLPcGCop
         e0GDxaxHVD5d/hQi0d56c1ZnQbKkwwl7oALwJgsR2kugxt5AFpJxEf55dpmaizm3bvdM
         CmUYTaP8lEgTs1sXUQ+KuqOwPnP4J50YfXYBzWfW0XZxmbq90CSjqEU8ov0MStGd+36L
         IXyDN8X7AnRAec60t/PBryLujNa73XrF87laLPsqEbqTeyZv9TDFJOTxKfuI0jYqfb8r
         EXXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002726; x=1798607526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
        b=c8bjIGI7z5UKAub1RkrcJVRAAtDx8AvI3TzaxTetsF0BRdw/Dtmcgbil4DOs73iGaF
         oDtygUbclBjNp631hoWk1uOXHSx1x5qJYx3gIRgeR8VmcABKxEYL45eDdNrQ/r9PT+ym
         yCZJYpd9M93vLSJBIBNwQLvN0fogG9qQ7b3CSbWqPrHMQs72ZjGcQcgR0qEo4KRhJZ/y
         RyI55Qa7ym+lV9LL7DeZ0d8zzcX3XXWu/pca2vMRCk4QniPvVYVvZ+pIV58alqEDf4dn
         PRTLUsvzv6baviGkS5NqWgywQid9de+Xa6geaN64SUfLXLH12jXzNjB7KxgYqM34klSX
         SCtA==
X-Gm-Message-State: AB4q+uFpTYN54b18qVvOJvPgp0CCYcHy6dOrJysycyIr8Y+FYTRcCNXP
	ouaI14Ebo8aLCIRrQ7fxephqsVnbZvRutBUnJfToMzIhxgP9XDr9DHiege95RwLH9Rk=
X-Gm-Gg: AZFdTZdXrJXPoGKKZU+0NE57N1eZGjFBubRhQR1r6RvJG0mdl6C1M8DM8Jzxt0am0ZM
	TUkt9cIHhpCEu4Dtz6fHuJJcGeG4BhIvpIBS+FiG4MAX7asp9uh8eO+HUCj2IwkXdaq692ZylcJ
	OHurYw7Ez9tCrtQyqEwCPH/xgu4l1XCvEd8hFHzAfGXQo+Nr6ArhSZzqU1TgHf70tl6Cuujw9YO
	LpqDmNfAqgkt77pC356nb2kAOnTWT7psMiKMnLlKn9KUU07PBLqGbqdTPaKlh8Z94qTEKcbct7l
	FiqASVqVuND8LDq7Yq5Qe77rGPezG29BMLs0ZhtMTyEeN6XvsjnCQ/UXaVmNLRvG38RW16GJeNl
	IVeV4z8i+N2UdRWK/pBiy1ZO2a+vkGvlFeCNyclHqQ1q58gGc5StLvjK6nFxLc85bwCpkNuiq1j
	XX4+O1AXX6QGa0u23bx/CjyiyXdz+fEzqDgXiKUrtmovhAWZZxKE2COB+yTHC5DvZnBSUI/Or+c
	G5sTEAwGUffnvMEM1iB3KDmr+ETWNALNPTxQsFKTJ/OP2HZYkf5crMm+F/mbbSufc4lMTS42/uJ
	M/Z2Ue/JP19K5yabHxgqg4R2G1hYXOG2qfYZuB7uMxlihWJ6hUdyk/IdH5zJBRCU1+k6uFP0xv2
	C4Trm+3ISXRZ3VJOEsJmqWNLWFSxl8SKfS/sJ0dldNc6zFpiVTw0C/p6TvrnrGUB5a5NWMAQEAj
	h+WykbNnvazLBf9wUNbHnbmSOmQBORtj3X/vOTYGwRQIHDRY/rP3c5XgoBohXx5DDgReyfDM93L
	XiyE1Rx45sCTgbrmwmI5BvAliTcsrXnZpONTg+5aqLgoTNuOiAqiDcig5hS3BxizFDZDbZGlXbM
	Sr0kR08WxQ==
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr8045114f8f.6.1798002726075;
        Tue, 22 Dec 2026 21:12:06 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:12:05 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 6/6] selftests/bpf: Exercise rewrites at instruction page boundaries
Date: Wed, 23 Dec 2026 07:10:31 +0200
Message-ID: <5b4948b5b8dfb4e941539b21f9ff228c890fe9fb.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_211207_847737_31D9AA59 
X-CRM114-Status: GOOD (  15.50  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Place a map value load before, across and after a page boundary. Follow
it with a subprogram call and check the result after two different map
updates. Include a run of consecutive relocations across the same
boundary.

Derive the boundary from the system page size so the test works with
larger pages.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 .../selftests/bpf/prog_tests/insn_pages.c     | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/insn_pages.c

diff --git a/tools/testing/selftests/bpf/prog_tests/insn_pages.c b/tools/testing/selftests/bpf/prog_tests/insn_pages.c
new file mode 100644
index 0000000000000000000000000000000000000000..bccf6648c5884e501bc7950fea8fa157511ecb38
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/insn_pages.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check map relocations and subprogram rewrites at instruction page boundaries. */
+#include <test_progs.h>
+
+static void check_map_load(int map_fd, __u32 first, __u32 loads)
+{
+	struct bpf_insn load[] = {
+		BPF_LD_MAP_VALUE(BPF_REG_1, map_fd, sizeof(__u32)),
+		BPF_LDX_MEM(BPF_W, BPF_REG_2, BPF_REG_1, 0),
+		BPF_ALU64_REG(BPF_ADD, BPF_REG_6, BPF_REG_2),
+	};
+	struct bpf_insn end[] = {
+		BPF_CALL_REL(2),
+		BPF_ALU64_REG(BPF_ADD, BPF_REG_0, BPF_REG_6),
+		BPF_EXIT_INSN(),
+		BPF_MOV64_IMM(BPF_REG_0, 7),
+		BPF_EXIT_INSN(),
+	};
+	__u32 i, key = 0, value[2] = { 91, 13 };
+	struct bpf_insn *insns, *p;
+	char packet[64] = {};
+	int fd, err;
+
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		    .data_in = packet,
+		    .data_size_in = sizeof(packet),
+		    .repeat = 1,
+	);
+
+	insns = calloc(first + loads * ARRAY_SIZE(load) + ARRAY_SIZE(end), sizeof(*insns));
+	if (!ASSERT_OK_PTR(insns, "insns"))
+		return;
+	p = insns;
+	*p++ = BPF_MOV64_IMM(BPF_REG_6, 0);
+	for (i = 1; i < first; i++)
+		*p++ = BPF_ALU64_IMM(BPF_ADD, BPF_REG_6, 1);
+	for (i = 0; i < loads; i++) {
+		memcpy(p, load, sizeof(load));
+		p += ARRAY_SIZE(load);
+	}
+	memcpy(p, end, sizeof(end));
+
+	fd = bpf_prog_load(BPF_PROG_TYPE_SCHED_CLS, NULL, "GPL", insns,
+			   p - insns + ARRAY_SIZE(end), NULL);
+	free(insns);
+	if (!ASSERT_OK_FD(fd, "prog_load"))
+		return;
+
+	/* Both runs must observe the live map at the requested value offset. */
+	for (i = 0; i < 2; i++) {
+		err = bpf_map_update_elem(map_fd, &key, value, BPF_ANY);
+		if (!ASSERT_OK(err, "map_update"))
+			break;
+		err = bpf_prog_test_run_opts(fd, &opts);
+		if (!ASSERT_OK(err, "prog_run"))
+			break;
+		ASSERT_EQ(opts.retval, first - 1 + loads * value[1] + 7, "result");
+		value[1] += 11;
+	}
+	close(fd);
+}
+
+void test_insn_pages(void)
+{
+	__u32 n = getpagesize() / sizeof(struct bpf_insn);
+	int fd;
+
+	fd = bpf_map_create(BPF_MAP_TYPE_ARRAY, NULL, sizeof(__u32), 2 * sizeof(__u32), 1, NULL);
+	if (!ASSERT_OK_FD(fd, "map_create"))
+		return;
+
+	/* The two halves of an LD_IMM64 can occupy different pages. */
+	if (test__start_subtest("before_boundary"))
+		check_map_load(fd, n - 2, 1);
+	if (test__start_subtest("split_pair"))
+		check_map_load(fd, n - 1, 1);
+	if (test__start_subtest("after_boundary"))
+		check_map_load(fd, n, 1);
+	if (test__start_subtest("consecutive_pairs"))
+		check_map_load(fd, n - 1, 33);
+	close(fd);
+}

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
