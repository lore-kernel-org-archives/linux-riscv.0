Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AE5606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FBGRw1yg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=BmV3rmAa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MMnI3Fh4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m/P3+QlQFL0TRNcD1PyALKLbBDgMHz5Od1DmjgZVnJA=; b=FBGRw1ygf8OAGFMnehfP+yr007
	7k0oBOajO2uIfEiz+mZNBJc0SvkJF0bmdmY4ziNB8aDkyrROFtU473y71agpMTumgbuICfOfrPrdX
	9oGeN2wwm14Y8EIzlHkNI1KIEx7Cl506zvpG2U9lx4/3HIKHhbeKsjhoyp6lJHy7/LbgsvJpMT4yD
	dqtQWCDmdfwQLsygtwppi29BOddYmVF2dvrE8k+LqBDoUOyXiW3STpix92SUj6Ri9hfGZvDYVASw1
	2VKoAOkcRy2cffdsfsgdp2RLPQGlGqYqG6H3Hng/l0mvik/n5iAobQ+VxyZr6p5PJb0Uqo1PLTh1+
	gFyNU55A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKl-0000000CGbY-1EEB;
	Wed, 23 Dec 2026 03:48:11 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDG7-0000000CEmn-2QS7
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:43:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=kjXzqLaJT72FFmj0LRQb1DriP1Atbdq2Y5KxeioS/0g=; b=BmV3rmAaZznxf4lrQ9jK6Grlgf
	U7P7uHrhuZVDN7lzY7t9GFyUT8Q5RcV4943ql1xbR7awxgDdhypijVdMGWPnZV0VNzVcezuNjTIbA
	qrZT2vglciEw0zkq47RM1xhz0LVTJWaw9CNskmqxDX3+S1/5pG2+DDcaab7U+/6x4pWr9gqVsNJdO
	VWvIL0Px1vXUrAz487vMhm3zpgwYhxt5rsZYPFfDD05KXLQ95HbyqZ/rWMszD2uCb+vNbxmxn4p+G
	SWPVvd7dxbQvGwYxzCKgdISkKrJnAWrP/lo9uJBxRk5xc2U7OQ/T/idXHBeWLqp52OVTOqQUrfPNb
	KdRIe94A==;
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDG2-000000075gz-33dg
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:43:21 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1076542b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997396; x=1798602196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjXzqLaJT72FFmj0LRQb1DriP1Atbdq2Y5KxeioS/0g=;
        b=MMnI3Fh4DDRWG2GFKd3q6xLniQ6KgWuPfgFLYd+hU/t/Ztj4bt4/nQ56cB6Rz4HksS
         XTT7dkM5atFBUYKKj67qxco5JdorBfeK/evaNW/9YnbT1BNSxHUDZznpaZoZwbiHdtwA
         IEMBRRJN5f5MsYWiJEu24BwI7GmTegqLYIUeUUmxmCVeqwvvSET50exmjHhFVU/MDZQ7
         kKScREEvfCKky0514cV+F8vPmezOisMz+k489qWzb31L2mLEgz5OF8aXSXI+fFvfa0+e
         egstxFtV9yTeE7D0WkuS5VcnQvursm9a3gLuDmY9l0kmfBwlmjVIDqFlZFFpTZS9AKkw
         GupQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997396; x=1798602196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjXzqLaJT72FFmj0LRQb1DriP1Atbdq2Y5KxeioS/0g=;
        b=c3myV4O57LMklxn/sX8HqKw1SLT/1fZiTWnGA99szhQIzbgZKeT6Muu6myjxuZQBfQ
         wZ0hHV4ZvqZjZ5yak0K8gcX6abh5Emkqv6uSnVPIJx8Q9/WsERz/al0Yy+i9mH/A05db
         cYZRgyoqeEAlWHGPu8QLbCNamd0DuF++hLl12w4E4larFoSdXuGB677uS25q91uNyJvP
         Rbh/dxPtg5mU7QE6rH6HpkmY0rCy3fhcaYlWX3e8j/XmuexjWA8FfJro0Vh9myogipC9
         YmtqvVCTwOzNUWg75kORTRtCKk2pEeR+RT0NHLF1e1CsJDRAAmmU/99gk/zhx4bR6ZLO
         XXQQ==
X-Forwarded-Encrypted: i=1; AL+hErEjaypeIC1uwMWfSELvuxdXCCmBpqH9o1xvyt2PD4xxn0fGrodIf7Kf5RbbhCQ1Sclox0IHNeXZZPEX4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOvi8rNouJ/D/YPIX2mwVd5o83VpKpaWonbvaJ9SGEBMdIjdJ8
	HDSQ6HKAFJd7SUxk4JkzGcIjx5r8Yv/0fy0y2skNpvx1Bbd4pID59kuJWfnmJig99oA=
X-Gm-Gg: AZFdTZd4tJ3XaKCOr+Qp0Oo7jNHHNpNHmdbnpKndKE4e5ovU6lhwhPaFq7fJoguM4eO
	Ar+Yu6ArAN/CdmSPG3LyB4cYNHdbC1H+esXpqxWldazDDIhUwdYcK6asvxz60InQS7UW4JIS4UD
	jOMxYVtZOCuFsHGhYmchi+hHS6mt1GMqoCu2blAVZnCtRB9+qCCZhG6fXrO039L/QcTMoJ/FyzW
	iLTpOXnKX/70t+ytucQ5ySyteguKo8txVQd0NJENsFMKvI45CvtXy8w+yAGSYVYTVnZZ/AcCJGf
	4ZhtN4RXv2z88EVJU2W+RoqEY8PBTu5469/vzt8lg7bYWz+ZMisnnKEYwWiL/9FEXVVPsxBXXlw
	oloqrwxKBzRQ1kigk652tO+YyjQYgenxFDZLR/2HVMemWtp+Q0a7blpTKoIwRUV8/oPjQkQS3ly
	q9GsYE9AJ0jeI7LVRfYnOecnK/oAbmY3IdBclLzeVxruKu/Lopg8SBzS4JPkA/FUuod0yQ/hTBZ
	KpGOtLRDWMB6Zqy79q7QYH5cdD4KhEde7oB/eYg/xuLXkmbNfJNqV4DX4vDww5ebvrPQkMmg5Uc
	YrfqWK/V3MtYkv84b1CruslnWOUbRJ7SCzqaSS1Rv+VxRsXXCAMUTauS/Fn+B1V/PIFNbyVI0rJ
	VlAPzXKb5oABrsEBOhuxf+25WgawlDKzuRw==
X-Received: by 2002:a05:6a00:94c1:b0:8f2:39f0:5d86 with SMTP id d2e1a72fcca58-8f274dfbaf2mr2512097b3a.18.1797997396132;
        Tue, 22 Dec 2026 19:43:16 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.43.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:43:15 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 23/25] selftests: resctrl: Add a test for combining named policies
Date: Wed, 23 Dec 2026 11:39:18 +0800
Message-Id: <20261223033920.69380-24-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034318_847325_75E48BD8 
X-CRM114-Status: GOOD (  20.65  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise policy composition through the resctrl filesystem. Verify that
edits reach all groups selecting a shared policy and that overlapping
controls are rejected.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 tools/testing/selftests/resctrl/policy_test.c | 301 ++++++++++++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   6 +-
 .../testing/selftests/resctrl/resctrl_tests.c |  16 +-
 tools/testing/selftests/resctrl/resctrlfs.c   |  49 +--
 4 files changed, 345 insertions(+), 27 deletions(-)
 create mode 100644 tools/testing/selftests/resctrl/policy_test.c

diff --git a/tools/testing/selftests/resctrl/policy_test.c b/tools/testing/selftests/resctrl/policy_test.c
new file mode 100644
index 000000000..b9fa48521
--- /dev/null
+++ b/tools/testing/selftests/resctrl/policy_test.c
@@ -0,0 +1,301 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <limits.h>
+
+#include "resctrl.h"
+
+#define POLICY_CACHE	RESCTRL_PATH "/policies/cache"
+#define POLICY_SECOND	RESCTRL_PATH "/policies/secondary"
+#define POLICY_OVERLAP	RESCTRL_PATH "/policies/overlap"
+#define POLICY_TEMP	RESCTRL_PATH "/policies/temp"
+#define GROUP_A		RESCTRL_PATH "/policy_groups/a"
+#define GROUP_B		RESCTRL_PATH "/policy_groups/b"
+#define LEGACY_GROUP	RESCTRL_PATH "/legacy"
+
+struct policy_setting {
+	char resource[3];
+	unsigned int domain;
+	unsigned long value;
+};
+
+static int read_settings(const char *group, struct policy_setting **settings,
+			 size_t *count)
+{
+	char path[PATH_MAX], *line = NULL;
+	size_t len = 0;
+	FILE *fp;
+	int ret = 0;
+
+	snprintf(path, sizeof(path), "%s/schemata", group);
+	fp = fopen(path, "r");
+	if (!fp)
+		return -errno;
+
+	while (getline(&line, &len, fp) > 0) {
+		char *fields = line, *resource, *field;
+		bool bandwidth;
+
+		resource = strsep(&fields, ":");
+		while (isspace((unsigned char)*resource))
+			resource++;
+		bandwidth = !strcmp(resource, "MB");
+		if (!bandwidth && strcmp(resource, "L2") && strcmp(resource, "L3"))
+			continue;
+
+		while ((field = strsep(&fields, ";\n"))) {
+			struct policy_setting setting;
+			struct policy_setting *next;
+			const char *fmt = bandwidth ? "%u=%lu" : "%u=%lx";
+
+			if (sscanf(field, fmt, &setting.domain, &setting.value) != 2)
+				continue;
+			snprintf(setting.resource, sizeof(setting.resource), "%s", resource);
+			next = realloc(*settings, (*count + 1) * sizeof(*next));
+			if (!next) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			*settings = next;
+			(*settings)[(*count)++] = setting;
+		}
+	}
+	if (ferror(fp))
+		ret = -EIO;
+out:
+	free(line);
+	fclose(fp);
+	return ret;
+}
+
+static int write_setting(const char *group, const struct policy_setting *setting,
+			 unsigned long value)
+{
+	char path[PATH_MAX], buf[64];
+	const char *fmt = !strcmp(setting->resource, "MB") ?
+			  "%s:%u=%lu\n" : "%s:%u=%lx\n";
+
+	snprintf(path, sizeof(path), "%s/schemata", group);
+	snprintf(buf, sizeof(buf), fmt, setting->resource, setting->domain, value);
+	return resctrl_write_file(path, buf);
+}
+
+static bool same_setting(const struct policy_setting *a, const struct policy_setting *b)
+{
+	return a->domain == b->domain && !strcmp(a->resource, b->resource);
+}
+
+static bool expect_setting(const char *group, const struct policy_setting *setting,
+			   unsigned long expected)
+{
+	struct policy_setting *actual = NULL;
+	size_t count = 0, i;
+	bool match = false;
+
+	if (!read_settings(group, &actual, &count)) {
+		for (i = 0; i < count; i++) {
+			if (!same_setting(setting, &actual[i]))
+				continue;
+			match = actual[i].value == expected;
+			break;
+		}
+	}
+	free(actual);
+	if (!match)
+		ksft_print_msg("%s: unexpected value for %s:%u\n",
+			       group, setting->resource, setting->domain);
+	return match;
+}
+
+static int pick_setting(const char *policy, const struct policy_setting *settings,
+			size_t count, const struct policy_setting *exclude,
+			bool bandwidth, struct policy_setting *selected,
+			unsigned long *value)
+{
+	size_t i;
+
+	for (i = 0; i < count; i++) {
+		const struct policy_setting *s = &settings[i];
+		unsigned long candidate;
+		unsigned int step;
+		int ret;
+
+		if (bandwidth != !strcmp(s->resource, "MB") ||
+		    (exclude && same_setting(exclude, s)))
+			continue;
+
+		if (bandwidth) {
+			unsigned int min_bw;
+
+			if (resource_info_unsigned_get("MB", "bandwidth_gran", &step))
+				return -EIO;
+			if (!step || s->value < step)
+				continue;
+			candidate = s->value - step;
+			if (resource_info_unsigned_get("MB", "min_bandwidth", &min_bw))
+				return -EIO;
+			if (candidate < min_bw)
+				continue;
+		} else {
+			if (resource_info_unsigned_get(s->resource, "min_cbm_bits", &step))
+				return -EIO;
+			/* Keep the test allocation nonempty when zero bits are allowed. */
+			if (!step)
+				step = 1;
+			if (step >= sizeof(candidate) * CHAR_BIT || !s->value)
+				continue;
+			candidate = create_bit_mask(__builtin_ctzl(s->value), step);
+			if (candidate == s->value || (candidate & s->value) != candidate)
+				continue;
+		}
+		ret = write_setting(policy, s, candidate);
+		if (ret == -EOPNOTSUPP || ret == -EINVAL)
+			continue;
+		if (ret)
+			return ret;
+		*selected = *s;
+		*value = candidate;
+		return 0;
+	}
+	return -EOPNOTSUPP;
+}
+
+static bool expect_text(const char *path, const char *expected)
+{
+	char line[128];
+	FILE *fp = fopen(path, "r");
+	bool match;
+
+	if (!fp)
+		return false;
+	match = fgets(line, sizeof(line), fp) && !strcmp(line, expected);
+	fclose(fp);
+	if (!match)
+		ksft_print_msg("%s: expected %s", path, expected);
+	return match;
+}
+
+static bool root_has_test_task(void)
+{
+	FILE *fp = fopen(RESCTRL_PATH "/tasks", "r");
+	int pid;
+	bool found = false;
+
+	if (!fp)
+		return false;
+	while (fscanf(fp, "%d", &pid) == 1) {
+		if (pid == getpid()) {
+			found = true;
+			break;
+		}
+	}
+	fclose(fp);
+	return found;
+}
+
+static bool policy_feature_check(const struct resctrl_test *test)
+{
+	return !access(RESCTRL_PATH "/policies", F_OK);
+}
+
+static int run_policy_test(const struct resctrl_test *test,
+			   const struct user_params *uparams)
+{
+	struct policy_setting *settings = NULL, cache, second;
+	unsigned long cache_val, second_val, wanted;
+	size_t count = 0;
+	int ret;
+
+	if (mkdir(POLICY_CACHE, 0755) || mkdir(POLICY_SECOND, 0755) ||
+	    mkdir(POLICY_OVERLAP, 0755))
+		return -errno;
+
+	ret = read_settings(RESCTRL_PATH, &settings, &count);
+	if (!ret)
+		ret = pick_setting(POLICY_CACHE, settings, count, NULL, false,
+				   &cache, &cache_val);
+	if (!ret) {
+		ret = pick_setting(POLICY_SECOND, settings, count, &cache, true,
+				   &second, &second_val);
+		if (ret == -EOPNOTSUPP)
+			ret = pick_setting(POLICY_SECOND, settings, count, &cache, false,
+					   &second, &second_val);
+	}
+	free(settings);
+	if (ret == -EOPNOTSUPP)
+		return KSFT_SKIP;
+	if (ret)
+		return ret;
+
+	if (resctrl_write_file(POLICY_CACHE "/schemata", "bad\n") != -EINVAL ||
+	    mkdir(POLICY_TEMP, 0755) || !expect_text(INFO_PATH "/last_cmd_status", "ok\n") ||
+	    resctrl_write_file(POLICY_CACHE "/schemata", "bad\n") != -EINVAL ||
+	    rmdir(POLICY_TEMP) || !expect_text(INFO_PATH "/last_cmd_status", "ok\n"))
+		return -EIO;
+
+	if (mkdir(GROUP_A, 0755) || mkdir(GROUP_B, 0755))
+		return errno == ENOSPC ? KSFT_SKIP : -errno;
+	if (!expect_text(GROUP_A "/policy", "default\n") ||
+	    !expect_text(GROUP_B "/policy", "default\n"))
+		return -EIO;
+
+	ret = resctrl_write_file(GROUP_A "/policy", "cache secondary\n");
+	if (!ret)
+		ret = resctrl_write_file(GROUP_B "/policy", "cache\n");
+	if (ret)
+		return ret == -ENOSPC ? KSFT_SKIP : ret;
+
+	if (!expect_setting(GROUP_A, &cache, cache_val) ||
+	    !expect_setting(GROUP_B, &cache, cache_val) ||
+	    !expect_setting(GROUP_A, &second, second_val) ||
+	    !expect_setting(GROUP_B, &second, second.value))
+		return -EIO;
+
+	if (write_setting(POLICY_OVERLAP, &cache, cache.value) ||
+	    resctrl_write_file(GROUP_A "/policy", "cache overlap\n") != -EINVAL ||
+	    !expect_text(GROUP_A "/policy", "cache secondary\n"))
+		return -EIO;
+	if (rmdir(POLICY_CACHE) != -1 || errno != EBUSY)
+		return -EIO;
+
+	wanted = cache.value;
+	ret = write_setting(POLICY_CACHE, &cache, cache.value);
+	if (ret == -ENOSPC) {
+		if (!expect_text(INFO_PATH "/last_cmd_status",
+				 "No free hardware policy entries\n"))
+			return -EIO;
+		wanted = cache_val;
+	} else if (ret) {
+		return ret;
+	}
+	if (!expect_setting(GROUP_A, &cache, wanted) ||
+	    !expect_setting(GROUP_B, &cache, wanted))
+		return -EIO;
+
+	if (resctrl_write_file(GROUP_A "/policy", "default\n") ||
+	    !expect_text(GROUP_A "/policy", "default\n") ||
+	    !expect_setting(GROUP_A, &cache, cache.value) ||
+	    !expect_setting(GROUP_A, &second, second.value))
+		return -EIO;
+
+	if (!mkdir(LEGACY_GROUP, 0755)) {
+		if (write_setting(LEGACY_GROUP, &cache, cache_val) ||
+		    !expect_setting(LEGACY_GROUP, &cache, cache_val) ||
+		    !expect_setting(GROUP_A, &cache, cache.value) ||
+		    rmdir(LEGACY_GROUP))
+			return -EIO;
+	} else if (errno != ENOSPC) {
+		return -errno;
+	}
+
+	if (resctrl_write_file(GROUP_A "/tasks", "0\n") ||
+	    rmdir(GROUP_A) || !root_has_test_task() || rmdir(GROUP_B) ||
+	    rmdir(POLICY_CACHE) || rmdir(POLICY_SECOND) || rmdir(POLICY_OVERLAP))
+		return -EIO;
+	return 0;
+}
+
+struct resctrl_test policy_test = {
+	.name = "policy",
+	.mount_options = "policy",
+	.feature_check = policy_feature_check,
+	.run_test = run_policy_test,
+};
diff --git a/tools/testing/selftests/resctrl/resctrl.h b/tools/testing/selftests/resctrl/resctrl.h
index 03b4500c1..6661fd71a 100644
--- a/tools/testing/selftests/resctrl/resctrl.h
+++ b/tools/testing/selftests/resctrl/resctrl.h
@@ -97,6 +97,7 @@ struct user_params {
  * @group:		Test group - a common name for tests that share some characteristic
  *			(e.g., L3 CAT test belongs to the CAT group). Can be NULL
  * @resource:		Resource to test (e.g., MB, L3, L2, etc.)
+ * @mount_options:	Options to pass when mounting resctrl
  * @vendor_specific:	Bitmask for vendor-specific tests (can be 0 for universal tests)
  * @disabled:		Test is disabled
  * @feature_check:	Callback to check required resctrl features
@@ -107,6 +108,7 @@ struct resctrl_test {
 	const char	*name;
 	const char	*group;
 	const char	*resource;
+	const char	*mount_options;
 	unsigned int	vendor_specific;
 	bool		disabled;
 	bool		(*feature_check)(const struct resctrl_test *test);
@@ -166,8 +168,9 @@ unsigned int get_vendor(void);
 bool check_resctrlfs_support(void);
 int filter_dmesg(void);
 int get_domain_id(const char *resource, int cpu_no, int *domain_id);
-int mount_resctrlfs(void);
+int mount_resctrlfs(const char *options);
 int umount_resctrlfs(void);
+int resctrl_write_file(const char *path, const char *text);
 bool resctrl_resource_exists(const char *resource);
 bool resctrl_mon_feature_exists(const char *resource, const char *feature);
 bool resource_info_file_exists(const char *resource, const char *file);
@@ -245,5 +248,6 @@ extern struct resctrl_test cmt_test;
 extern struct resctrl_test l3_cat_test;
 extern struct resctrl_test l3_noncont_cat_test;
 extern struct resctrl_test l2_noncont_cat_test;
+extern struct resctrl_test policy_test;
 
 #endif /* RESCTRL_H */
diff --git a/tools/testing/selftests/resctrl/resctrl_tests.c b/tools/testing/selftests/resctrl/resctrl_tests.c
index 02894ea79..6e887b84b 100644
--- a/tools/testing/selftests/resctrl/resctrl_tests.c
+++ b/tools/testing/selftests/resctrl/resctrl_tests.c
@@ -21,6 +21,7 @@ static struct resctrl_test *resctrl_tests[] = {
 	&l3_cat_test,
 	&l3_noncont_cat_test,
 	&l2_noncont_cat_test,
+	&policy_test,
 };
 
 static bool detect_aarch64(void)
@@ -124,7 +125,7 @@ static int test_prepare(const struct resctrl_test *test)
 		return res;
 	}
 
-	res = mount_resctrlfs();
+	res = mount_resctrlfs(test->mount_options);
 	if (res) {
 		signal_handler_unregister();
 		ksft_print_msg("Failed to mount resctrl FS\n");
@@ -170,7 +171,13 @@ static void run_single_test(const struct resctrl_test *test, const struct user_p
 		return;
 	}
 
-	if (test_prepare(test)) {
+	ret = test_prepare(test);
+	if (test->mount_options && (ret == -EOPNOTSUPP || ret == -ENODEV ||
+				    ret == -EINVAL)) {
+		ksft_test_result_skip("Mount options unavailable for %s\n", test->name);
+		return;
+	}
+	if (ret) {
 		ksft_exit_fail_msg("Abnormal failure when preparing for the test\n");
 		return;
 	}
@@ -182,7 +189,10 @@ static void run_single_test(const struct resctrl_test *test, const struct user_p
 	}
 
 	ret = test->run_test(test, uparams);
-	ksft_test_result(!ret, "%s: test\n", test->name);
+	if (ret == KSFT_SKIP)
+		ksft_test_result_skip("%s: required controls unavailable\n", test->name);
+	else
+		ksft_test_result(!ret, "%s: test\n", test->name);
 
 cleanup:
 	test_cleanup(test);
diff --git a/tools/testing/selftests/resctrl/resctrlfs.c b/tools/testing/selftests/resctrl/resctrlfs.c
index b9c1bfb6c..810e60dee 100644
--- a/tools/testing/selftests/resctrl/resctrlfs.c
+++ b/tools/testing/selftests/resctrl/resctrlfs.c
@@ -54,24 +54,27 @@ static int find_resctrl_mount(char *buffer)
 
 /*
  * mount_resctrlfs - Mount resctrl FS at /sys/fs/resctrl
+ * @options: mount options, or NULL for a default mount
  *
  * Mounts resctrl FS. Fails if resctrl FS is already mounted to avoid
  * pre-existing settings interfering with the test results.
  *
  * Return: 0 on success, < 0 on error.
  */
-int mount_resctrlfs(void)
+int mount_resctrlfs(const char *options)
 {
 	int ret;
 
 	ret = find_resctrl_mount(NULL);
 	if (ret != -ENOENT)
-		return -1;
+		return ret ?: -EBUSY;
 
 	ksft_print_msg("Mounting resctrl to \"%s\"\n", RESCTRL_PATH);
-	ret = mount("resctrl", RESCTRL_PATH, "resctrl", 0, NULL);
-	if (ret)
+	ret = mount("resctrl", RESCTRL_PATH, "resctrl", 0, options);
+	if (ret) {
+		ret = -errno;
 		ksft_perror("mount");
+	}
 
 	return ret;
 }
@@ -689,6 +692,21 @@ int write_bm_pid_to_resctrl(pid_t bm_pid, const char *ctrlgrp, const char *mongr
 	return ret;
 }
 
+int resctrl_write_file(const char *path, const char *text)
+{
+	size_t len = strlen(text);
+	int fd, ret;
+	ssize_t written;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+	written = write(fd, text, len);
+	ret = written < 0 ? -errno : written == len ? 0 : -EIO;
+	close(fd);
+	return ret;
+}
+
 /*
  * write_schemata - Update schemata of a con_mon grp
  * @ctrlgrp:		Name of the con_mon grp
@@ -705,7 +723,7 @@ int write_schemata(const char *ctrlgrp, char *schemata, int cpu_no,
 		   const char *resource)
 {
 	char controlgroup[1024], reason[128], schema[1024] = {};
-	int domain_id, fd, schema_len, ret = 0;
+	int domain_id, schema_len, ret = 0;
 
 	if (!schemata) {
 		ksft_print_msg("Skipping empty schemata update\n");
@@ -734,25 +752,10 @@ int write_schemata(const char *ctrlgrp, char *schemata, int cpu_no,
 		goto out;
 	}
 
-	fd = open(controlgroup, O_WRONLY);
-	if (fd < 0) {
-		snprintf(reason, sizeof(reason),
-			 "open() failed : %s", strerror(errno));
-		ret = -1;
-
-		goto err_schema_not_empty;
-	}
-	if (write(fd, schema, schema_len) < 0) {
+	ret = resctrl_write_file(controlgroup, schema);
+	if (ret)
 		snprintf(reason, sizeof(reason),
-			 "write() failed : %s", strerror(errno));
-		close(fd);
-		ret = -1;
-
-		goto err_schema_not_empty;
-	}
-	close(fd);
-
-err_schema_not_empty:
+			 "write failed: %s", strerror(-ret));
 	schema[schema_len - 1] = 0;
 out:
 	ksft_print_msg("Write schema \"%s\" to resctrl FS%s%s\n",
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
