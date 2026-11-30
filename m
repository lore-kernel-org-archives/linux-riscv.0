Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CFE606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5rbu5jx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=q0iU8ICg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DrT3Wy67
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xT26OPqpmKzCSOjz5QDG1DedmCipp6GHQQJNDV0XQjc=; b=b5rbu5jx7PbXxiD4v6zHiRuZbk
	hBCPBYVK4lz5fzXdYapsG7ZVcHedGxBOS2bmqiWcbXXbdzfxwyS1kfpYuYzlTHJNXPnS4Yu1tgqC+
	qkjw84Yn0XwCzJ58Vai6t7ptyM0u1GXhc3A0Tpqp8H/C4iuUkgHcNqaAZ8xE3T7Ckx50h4aDaVXgf
	6aHj72XdScI55tpY8XiWeIsZdbkJ4ot+r+JV358p0r4aOtTFpHoVLqIY36LixoHO8kTggI3j8U+ez
	AMDEfydd2GXq98bdn+6BBJ0yv56f+0OQqXPpBAAV0OpvUATksSsB5EHY1O2rOa9FBNxhTBYieehOL
	dBDQ7+0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrC0-00000002zTp-3eY7;
	Mon, 30 Nov 2026 02:32:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrBO-00000002yq5-3CX6
	for linux-riscv@bombadil.infradead.org;
	Mon, 30 Nov 2026 02:31:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CNEORCbdiZYzOgv5E13vjY99sbesTaEieI2ReHRtP6s=; b=q0iU8ICg68aW/I49y4/d9P0QFw
	U7ejfrYNrIp5x82f2GSe80zryfyRdRavzGuH6gkZNfnM6bOLsive4p01j/wWBr1X4DQbeVlgkhXZ/
	8qoCJZOPvl6xqvBvOICYKVdYktxrlwwknvVrc9X+SuCY+blDTW7yhcL8dEurv43Lx/fA99HHOL7It
	oSTYah6isXGS70WGcXMdN0qSvNd23Tu3V+4dlaqMUrhUUXYuNpah5tKv0c9tWlZvXHMGWuM5u30tg
	6WceRWsp+UMyvSX48whXArDQzcaEct1RdcUE5ceBuk8aUcmDFWPEL8PohB4xyf1B8cqjqCQ3wj1VI
	06Ahns7g==;
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrBK-00000009Pi5-3XAW
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:56 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so2210808a12.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005912; x=1796610712; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNEORCbdiZYzOgv5E13vjY99sbesTaEieI2ReHRtP6s=;
        b=DrT3Wy67+HcPSIkC7eDAzAh+ncaXY9L0njtSshGuWAhWE4hByBlMLvaL/ZeINAvE8Q
         yGctXwDSSxjXQRuOlMW0lZFw8RAgOvX34lmkoZzqmocSApNsLcgaLwdJIocVJvWOhE/c
         NZVr0YccDlpYAW7Pj+qSyZ0d/9zNkQ/BKnhmiaT4XNySr4n63D7fNjKmcWqSwZ02EUGg
         uwMw6qLhKlP/Dk2BIm9BOts+t1nqJryJpO7ghad4xzKDxFL0/nH2RsiQUC3VQja5GLkY
         D1jbuxihcOUbaQM4DAdLVvRg1kDyZxsHubkSuokZovPDX850xVOtrov/DVNIvkuuQpX9
         aiWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005912; x=1796610712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNEORCbdiZYzOgv5E13vjY99sbesTaEieI2ReHRtP6s=;
        b=s/aDjepO2fly4jjss8IIQZi+yqgI/QGLnSP+8uDPBUnRHwrS/fGHe0INhpKqRAuu9Z
         Hp/4ErADwJdav4jw1IRzNMz/IG2Vpl/F70jMLU8Is1vtWWXlwIHWTfFRF9vHP9XYXRxG
         8nAUIcJ3Yui97SOVtcGiGVwVh8Q0O4ZIqY0vrCDJtWsPPI4FjOj2gBTJMj+bWNApdrW6
         hvd95uYGYCSp4JNBCownDSypTtXLbvX4U9eN+ePph9jyy3RdruBOpwLVxRq3AnXFkh1q
         1I20SXZVcFq7mkH/Y5nfR5S793afBxqjf3jj3EIL9LysjCGiuViN8NsRSR4H6+Qec0fh
         Ztjw==
X-Forwarded-Encrypted: i=1; AL+hErEvG3daGDCWdVZmL3aeTs95NBdd6g+9UtxxBYEwvcy4MSKCUXVY28wNEgKt8586I8x36AKlZycU5BWSNw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+o3Q+morh5a5dfiHRIgHROC/Qi057qNgXocVtYYOtVn/EpAE3V
	Bir6Z+tuCEn1tzO9QdbMq3zFR+nDY81dAuB7B48bURNqpaVhlHeh0xBMprKq9tPEp4A=
X-Gm-Gg: AZFdTZdiJH0m7uiOWZwCx7FZ6RbuaO6TPVxd9DDb1LXRwspdQ5HhPKmcOVdWld3XyUh
	UYpGuOHDaBduy6FpQpgh7q8s8WnlremNx7ysyhySnixsXuESLriyqdigpygRQUxOht8Q0a9froi
	Z8TqkktKFwvymVruR4Gu4PX64GRL+oFGJ8dIr5it9K0RWCkIqpf69ACFwIGcxhaQzbxYI52epWL
	5fRn9CyEWnrL0IhMN5g0Yom+bPAEmrvAX9Arm2ttSiRU+XQMFg9fyEM8nGtcH0w+DEVdYkvmlpB
	TCIuQxGzLJz5ScGgc0CWY/J1Tkj50Pe0708wuRpk3tCvcb5XGCzmS/OjdhJrGCdxCavNAystGp/
	MD5uD4l28490RofI9irsO1U9UyeT/CqMaso9NQaagI7l+9zpUsmifSWDHerpLBZaoOfsx6w5aNg
	Ijo6ngSKLK+0iXpHS0UzopAlCrhcKyqrVevYnapQaXW5ZnFsnOgGm62rBi6lDzmdAGjmrAb/Jyt
	f9GaSE6pn5vBq2emNTMmUZLGtfkJTVc+M5deCS5SiGIsCqzZcImbFCiGAivo87R/P6wwihMeztQ
	WKM5VPdWXZc/2jPWgHy3ERxuiCTPxmWulsf05XnCmRIt1kO66Of4xZdZO2kkLSdxN5lb
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr23110615a91.3.1796005911990;
        Sun, 29 Nov 2026 18:31:51 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:51 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 12/13] selftests/resctrl: Add a test for control ID allocation and reuse
Date: Mon, 30 Nov 2026 10:29:28 +0800
Message-Id: <20261130022929.71748-13-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023155_307723_412E7FC3 
X-CRM114-Status: GOOD (  24.28  )
X-Spam-Score: -0.2 (/)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A control group that reads the root policy may either share the root
entry or own a private entry with the same value. Add a CTRL_ID test that
distinguishes controller-local and identity modes with a root policy
update, checks that same-value writes allocate private entries, releases
and reuses an entry after exhaustion, and verifies that a reused direct
ID does not retain the previous policy.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++++++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   1 +
 .../testing/selftests/resctrl/resctrl_tests.c |   1 +
 3 files changed, 382 insertions(+)
 create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c

diff --git a/tools/testing/selftests/resctrl/ctrl_id_test.c b/tools/testing/selftests/resctrl/ctrl_id_test.c
new file mode 100644
index 0000000000000..e9b26ff2d6b5e
--- /dev/null
+++ b/tools/testing/selftests/resctrl/ctrl_id_test.c
@@ -0,0 +1,380 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test the relationship between resctrl control groups and hardware entries.
+ */
+#include "resctrl.h"
+
+#include <fcntl.h>
+
+#define CTRL_ID_MAX_GROUPS	64
+#define CTRL_ID_NAME_LEN	64
+#define CTRL_ID_VALUE_LEN	64
+
+struct ctrl_id_group {
+	char name[CTRL_ID_NAME_LEN];
+	bool created;
+};
+
+struct ctrl_id_ctx {
+	struct ctrl_id_group groups[CTRL_ID_MAX_GROUPS];
+	char root_value[CTRL_ID_VALUE_LEN];
+	const char *resource;
+	int domain_id;
+	bool root_changed;
+};
+
+static struct ctrl_id_ctx ctrl_id_ctx;
+
+static int ctrl_id_schemata_path(char *path, size_t size, const char *group)
+{
+	int len;
+
+	if (group)
+		len = snprintf(path, size, "%s/%s/schemata", RESCTRL_PATH,
+			       group);
+	else
+		len = snprintf(path, size, "%s/schemata", RESCTRL_PATH);
+
+	if (len < 0 || (size_t)len >= size)
+		return -ENAMETOOLONG;
+
+	return 0;
+}
+
+static int ctrl_id_read_policy(const char *group, char *value, size_t size)
+{
+	char path[PATH_MAX];
+	char *line = NULL;
+	size_t line_size = 0;
+	FILE *fp;
+	int ret;
+
+	ret = ctrl_id_schemata_path(path, sizeof(path), group);
+	if (ret)
+		return ret;
+
+	fp = fopen(path, "r");
+	if (!fp)
+		return -errno;
+
+	ret = -ENOENT;
+	while (getline(&line, &line_size, fp) >= 0) {
+		char *entry;
+		char *resource_line = line;
+		char *saveptr;
+		size_t resource_len;
+
+		while (isspace(*resource_line))
+			resource_line++;
+		resource_len = strlen(ctrl_id_ctx.resource);
+		if (strncmp(resource_line, ctrl_id_ctx.resource, resource_len) ||
+		    resource_line[resource_len] != ':')
+			continue;
+
+		entry = strtok_r(resource_line + resource_len + 1, ";\n",
+				 &saveptr);
+		while (entry) {
+			char current[CTRL_ID_VALUE_LEN];
+			unsigned int domain;
+			int len;
+
+			if (sscanf(entry, "%u=%63s", &domain, current) == 2 &&
+			    domain == ctrl_id_ctx.domain_id) {
+				len = snprintf(value, size, "%s", current);
+				if (len < 0 || (size_t)len >= size)
+					ret = -ENOSPC;
+				else
+					ret = 0;
+				goto out;
+			}
+			entry = strtok_r(NULL, ";\n", &saveptr);
+		}
+	}
+
+out:
+	free(line);
+	fclose(fp);
+	return ret;
+}
+
+static int ctrl_id_write_policy(const char *group, const char *value)
+{
+	char path[PATH_MAX];
+	char schemata[256];
+	ssize_t written;
+	int fd;
+	int len;
+	int ret;
+
+	ret = ctrl_id_schemata_path(path, sizeof(path), group);
+	if (ret)
+		return ret;
+
+	len = snprintf(schemata, sizeof(schemata), "%s:%d=%s\n",
+		       ctrl_id_ctx.resource, ctrl_id_ctx.domain_id, value);
+	if (len < 0 || len >= sizeof(schemata))
+		return -ENAMETOOLONG;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+
+	written = write(fd, schemata, len);
+	ret = written < 0 ? -errno : 0;
+	close(fd);
+	if (!ret && written != len)
+		ret = -EIO;
+
+	return ret;
+}
+
+static int ctrl_id_create_group(unsigned int index)
+{
+	struct ctrl_id_group *group = &ctrl_id_ctx.groups[index];
+	char path[PATH_MAX];
+	int len;
+
+	len = snprintf(group->name, sizeof(group->name), "ctrl-id-%d-%u",
+		       getpid(), index);
+	if (len < 0 || len >= sizeof(group->name))
+		return -ENAMETOOLONG;
+
+	len = snprintf(path, sizeof(path), "%s/%s", RESCTRL_PATH,
+		       group->name);
+	if (len < 0 || len >= sizeof(path))
+		return -ENAMETOOLONG;
+
+	if (mkdir(path, 0755))
+		return -errno;
+
+	group->created = true;
+	return 0;
+}
+
+static int ctrl_id_remove_group(unsigned int index)
+{
+	struct ctrl_id_group *group = &ctrl_id_ctx.groups[index];
+	char path[PATH_MAX];
+	int len;
+
+	if (!group->created)
+		return 0;
+
+	len = snprintf(path, sizeof(path), "%s/%s", RESCTRL_PATH,
+		       group->name);
+	if (len < 0 || len >= sizeof(path))
+		return -ENAMETOOLONG;
+
+	if (rmdir(path))
+		return -errno;
+
+	group->created = false;
+	return 0;
+}
+
+static void ctrl_id_cleanup(void)
+{
+	int i;
+
+	if (ctrl_id_ctx.root_changed) {
+		ctrl_id_write_policy(NULL, ctrl_id_ctx.root_value);
+		ctrl_id_ctx.root_changed = false;
+	}
+
+	for (i = CTRL_ID_MAX_GROUPS - 1; i >= 0; i--)
+		ctrl_id_remove_group(i);
+
+	memset(&ctrl_id_ctx, 0, sizeof(ctrl_id_ctx));
+}
+
+static int ctrl_id_changed_policy(const char *original, char *changed,
+				  size_t size)
+{
+	unsigned int min_bits;
+	unsigned long candidate;
+	unsigned long mask;
+	unsigned int first;
+	char *end;
+	int len;
+
+	if (resource_info_unsigned_get(ctrl_id_ctx.resource, "min_cbm_bits",
+				       &min_bits))
+		return -ENOENT;
+
+	errno = 0;
+	mask = strtoul(original, &end, 16);
+	if (errno || *end || !mask)
+		return -EINVAL;
+
+	first = __builtin_ctzl(mask);
+	if (min_bits >= sizeof(mask) * 8 - first)
+		return -ERANGE;
+
+	candidate = ((1UL << min_bits) - 1) << first;
+	if (candidate == mask || (candidate & mask) != candidate)
+		return -ERANGE;
+
+	len = snprintf(changed, size, "%lx", candidate);
+	if (len < 0 || (size_t)len >= size)
+		return -ENAMETOOLONG;
+
+	return 0;
+}
+
+static bool ctrl_id_feature_check(const struct resctrl_test *test)
+{
+	unsigned int num_closids;
+
+	if (!resctrl_resource_exists(test->resource))
+		return false;
+
+	if (resource_info_unsigned_get(test->resource, "num_closids",
+				       &num_closids))
+		return false;
+
+	return num_closids >= 3;
+}
+
+static int ctrl_id_run_test(const struct resctrl_test *test,
+			    const struct user_params *uparams)
+{
+	char changed[CTRL_ID_VALUE_LEN];
+	char current[CTRL_ID_VALUE_LEN];
+	unsigned int num_closids;
+	unsigned int group_count;
+	unsigned int pending = 0;
+	bool local_mapping;
+	int ret;
+	unsigned int i;
+
+	memset(&ctrl_id_ctx, 0, sizeof(ctrl_id_ctx));
+	ctrl_id_ctx.resource = test->resource;
+
+	ret = get_domain_id(test->resource, uparams->cpu,
+			    &ctrl_id_ctx.domain_id);
+	if (ret)
+		return ret;
+
+	ret = resource_info_unsigned_get(test->resource, "num_closids",
+					 &num_closids);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_read_policy(NULL, ctrl_id_ctx.root_value,
+				  sizeof(ctrl_id_ctx.root_value));
+	if (ret)
+		return ret;
+
+	group_count = num_closids - 1;
+	if (group_count > CTRL_ID_MAX_GROUPS)
+		group_count = CTRL_ID_MAX_GROUPS;
+
+	for (i = 0; i < group_count; i++) {
+		ret = ctrl_id_create_group(i);
+		if (ret == -ENOSPC && i >= 2) {
+			group_count = i;
+			break;
+		}
+		if (ret)
+			return ret;
+		ret = ctrl_id_read_policy(ctrl_id_ctx.groups[i].name, current,
+					  sizeof(current));
+		if (ret || strcmp(current, ctrl_id_ctx.root_value))
+			return ret ?: -EINVAL;
+	}
+
+	ret = ctrl_id_write_policy(ctrl_id_ctx.groups[0].name,
+				   ctrl_id_ctx.root_value);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_changed_policy(ctrl_id_ctx.root_value, changed,
+				     sizeof(changed));
+	if (ret)
+		return ret;
+
+	ctrl_id_ctx.root_changed = true;
+	ret = ctrl_id_write_policy(NULL, changed);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_read_policy(ctrl_id_ctx.groups[0].name, current,
+				  sizeof(current));
+	if (ret || strcmp(current, ctrl_id_ctx.root_value))
+		return ret ?: -EINVAL;
+
+	ret = ctrl_id_read_policy(ctrl_id_ctx.groups[1].name, current,
+				  sizeof(current));
+	if (ret)
+		return ret;
+	if (!strcmp(current, changed))
+		local_mapping = true;
+	else if (!strcmp(current, ctrl_id_ctx.root_value))
+		local_mapping = false;
+	else
+		return -EINVAL;
+	ksft_print_msg("Detected %s control ID mode\n",
+		       local_mapping ? "controller-local" : "identity");
+
+	ret = ctrl_id_write_policy(NULL, ctrl_id_ctx.root_value);
+	if (ret)
+		return ret;
+	ctrl_id_ctx.root_changed = false;
+
+	if (!local_mapping) {
+		ret = ctrl_id_write_policy(ctrl_id_ctx.groups[0].name,
+					   changed);
+		if (ret)
+			return ret;
+		ret = ctrl_id_remove_group(0);
+		if (ret)
+			return ret;
+		ret = ctrl_id_create_group(0);
+		if (ret)
+			return ret;
+		ret = ctrl_id_read_policy(ctrl_id_ctx.groups[0].name,
+					  current, sizeof(current));
+		if (ret)
+			return ret;
+		return strcmp(current, ctrl_id_ctx.root_value) ? -EINVAL : 0;
+	}
+
+	for (i = 1; i < group_count; i++) {
+		ret = ctrl_id_write_policy(ctrl_id_ctx.groups[i].name,
+					   ctrl_id_ctx.root_value);
+		if (ret == -ENOSPC) {
+			pending = i;
+			break;
+		}
+		if (ret)
+			return ret;
+	}
+
+	if (!pending) {
+		ksft_print_msg("Physical control entry exhaustion was not reached\n");
+		return 0;
+	}
+	ksft_print_msg("Physical entry exhaustion reached at test group %u\n",
+		       pending);
+
+	ret = ctrl_id_remove_group(0);
+	if (ret)
+		return ret;
+
+	ret = ctrl_id_write_policy(ctrl_id_ctx.groups[pending].name,
+				   ctrl_id_ctx.root_value);
+	if (ret)
+		return ret;
+	ksft_print_msg("Released entry reused by test group %u\n", pending);
+
+	return 0;
+}
+
+struct resctrl_test ctrl_id_test = {
+	.name = "CTRL_ID",
+	.group = "CTRL_ID",
+	.resource = "L3",
+	.feature_check = ctrl_id_feature_check,
+	.run_test = ctrl_id_run_test,
+	.cleanup = ctrl_id_cleanup,
+};
diff --git a/tools/testing/selftests/resctrl/resctrl.h b/tools/testing/selftests/resctrl/resctrl.h
index a7556cdae0de3..6b727b080e0b8 100644
--- a/tools/testing/selftests/resctrl/resctrl.h
+++ b/tools/testing/selftests/resctrl/resctrl.h
@@ -244,5 +244,6 @@ extern struct resctrl_test cmt_test;
 extern struct resctrl_test l3_cat_test;
 extern struct resctrl_test l3_noncont_cat_test;
 extern struct resctrl_test l2_noncont_cat_test;
+extern struct resctrl_test ctrl_id_test;
 
 #endif /* RESCTRL_H */
diff --git a/tools/testing/selftests/resctrl/resctrl_tests.c b/tools/testing/selftests/resctrl/resctrl_tests.c
index dbcd5eea9fbc9..c706912b5ae3d 100644
--- a/tools/testing/selftests/resctrl/resctrl_tests.c
+++ b/tools/testing/selftests/resctrl/resctrl_tests.c
@@ -21,6 +21,7 @@ static struct resctrl_test *resctrl_tests[] = {
 	&l3_cat_test,
 	&l3_noncont_cat_test,
 	&l2_noncont_cat_test,
+	&ctrl_id_test,
 };
 
 static unsigned int detect_vendor(void)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
