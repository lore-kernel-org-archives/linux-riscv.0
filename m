Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705DB606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpk0Nt7Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=V8POP61a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VEIQpa2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S77oUZBIFCh2dxHL0w5Gd1oIEI5TEUJu9D15Z2sjDao=; b=vpk0Nt7Z3RMRGhDoaJ+xwugO61
	vqsSSeC0h6MZ3YbtLrk2OsoxsfblW9R01fprQJ6tgcLj1x+Y5YY004yui4noBGNNtwPQJLsSVwhfB
	y4vjmFEKyGT5G4UYKReyBo9k49nvxU2B/LEKteLcp466joKMj2tZe7DGIRXdMSzNm/irUGIvXs70y
	UmtD6oFkBB8MMG4whari3sKu4NYsDZ07yQ541oWuuCrVSn7zv8bT2/viqSYR7pfjSORu9PCx8OOXD
	5FXdHV+8mxE9y2/odsFravcZyNL7m5Hm1rBGdCKvK3ImLrgI6KBW5D38lJWu2/jxmosaZgYaWbk7m
	dsMZN2Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKb-0000000CGTN-07g5;
	Wed, 23 Dec 2026 03:48:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFw-0000000CEim-3n53
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:43:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Hlu/OXiYYjigb/dKp9WolZM8XtNy+G8H6O+8AF9vRuI=; b=V8POP61aVWWh0wsHH0fFOt/B+5
	Ar5iSF3LuXWPaGLuzTfAWFTSH8SGYiZOwti/e12Fc124x2WIpnbzMgLrzZWHVHC75jDueysfX/rRU
	/ULwj3Y1a8ayozSU1z9h7YkvujG2atAx97rAdkR+nPj01NnCTrlOcsn3qLGH2QNvTmpXMR11PivOB
	SLJbnl8YJkalm68zpfBk4tomCihGv9j5SbeuYPZsSBdN6fd0s2XfqHT5fkQxim/kCQSxNwegbc63i
	beIDVEtSS/8etDxvmBXsxGLHS2dic0anqTPBC0x9wK5x3gYc46u5FYw3C9XFSpLN/d8IlkBvS+l8l
	Z0BiNoTg==;
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFs-000000075ek-2Lt5
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:43:10 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so886947b3a.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997386; x=1798602186; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hlu/OXiYYjigb/dKp9WolZM8XtNy+G8H6O+8AF9vRuI=;
        b=VEIQpa2zn79bNnZApJ5ByAlKZU796E8Y4AvWCplh3B1qxct1koEYvhdXZaDUHvcek9
         ClW2qc6h2gkAgRQIONwO7Njw06zfWMiOtcJc4eq8xgnMaLqO8iF38wwApx3cgBMvB0NP
         ot8kTTM+DfVnHus7Z4BpPIkQOVpPOcmesz1baXZPaVzD9MBYSZ+WP0rpgkZEKkv+O4rP
         05vEdpDLPxbaIHPoL/bxPzZzstqrighDV37foUs1umb2zw34ofCkUYZ4N/VezRAgNwBe
         RGBmd0vT8Zdq8BWZCOD9PKBcGpppqugP1hDWnkzW3HK4pb5wmxrZPxH64SF7aiNENIzf
         nREA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997386; x=1798602186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hlu/OXiYYjigb/dKp9WolZM8XtNy+G8H6O+8AF9vRuI=;
        b=YBxf9SswZQcEHRHmKOy7WxOE4Ak2xyZAW7JGluSeaH7rGLqz7VqKRnbDlsrNtIUQeq
         80KmES9xPTrngJiOXy2Gt+q2jS6nnsCBPT3vPZ71OcJTljUkOQjehxUtJgH+4br38yND
         1Xd/KtlFKS+pYknIStQ5tLYHpQ79/6N4TL6hRwZk8kLLV6MeQ3Syl+pUs4pm0T2UR5cy
         lhBNOyzb0kVYf7H+nSUMcFYRg1e2w+36i9SHnBNL8yHMUnbyfvtvUVyRv951Zaw1Rsrf
         Ju72ShsBMxcwVpdmfN0tW9VJnlxes30EVXUv6NTbn20/3dM4U1/nIk929bmrt1Qsx1Py
         Rvsg==
X-Forwarded-Encrypted: i=1; AL+hErEgL2oFrR88Ewrb91eWGKBl7xPZWw3Tw0QKCCuSgcMz8qyT+wMyrxK+a6PSNfwOeNfC8PUuoOycb3IKkw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHl48G07PieledF32pN+tLVckeY1Kg8P5IbO38A6YaP8Hb+xEcO
	qzqRQ7ICKZaAhfiG5X6IAX2A+K/DqJ6SFTWQ8eN4BzDH7tkSRTnRt0e9hcgCYYfhEzg=
X-Gm-Gg: AZFdTZdckOvRyOyBuw9+mxAqrYxBrQN+RUJiCy41OLubueuqSSrPzNFs1EWxf2hZbA9
	33UQguKCk7S09TILNOrwB4tnSYq1VWKudXA/slf4152RVPRlqgLuiyEPyplzFNIUQMWGwZsrXwo
	poyGUslpKyEhQSu3S3iiEGIRO7SbY88ZS9qmMqAC9QCwazyXDM3Zauv3nw7pFpAvlXRR4f/HsVt
	KBnxjuVd9NbxSI2BSImARJIuM0rvnJHyPv99PJ29yxaijVStANSwX/i2jA4MWYgUugj2c8+Ih1R
	WXMr96Hor7Ie8RDcBIaGHRwvSOCt1Feil7u7Z0NoNPEJEcwliZLVSiUHv3OqOMPwMabIe5BgZsU
	qiACOUscjVqO53hep7Yu/a4gbyyf/5TD/jbaMTjw32fPZAvCmgMoAQqllDqJ3CKbLlvX4eGhjmn
	LxkFcl+jGje5ZuCLU7/9aU3KPNWSkGAUi0zDxWNyHIqj8aVV3B3/dotvrgrW8lIFKEEpP6u5tGX
	uHMOLchZqPZqf6maXiTwbCQC9ppKhGTnzADjjXNl/+l0/OQyoC+WePddBpTvO5u0WzggI4Kvha0
	ALQ3qs7KIBvmFyc7EXfL8O38kzH/XMLlmvUsGCViycu9lUPPHngTmICfcVuNQOEXcuc2EO0DKyM
	OQU423tboe6dv
X-Received: by 2002:a05:6a00:94d6:b0:8f2:3809:58c2 with SMTP id d2e1a72fcca58-8f274e26658mr4176859b3a.37.1797997386368;
        Tue, 22 Dec 2026 19:43:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:43:06 -0800 (PST)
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
Subject: [RFC PATCH v2 22/25] Documentation: resctrl: Document named allocation policies
Date: Wed, 23 Dec 2026 11:39:17 +0800
Message-Id: <20261223033920.69380-23-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034308_841054_61F0AA31 
X-CRM114-Status: GOOD (  13.54  )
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

Document how users select and combine named policies, which groups a
policy edit updates, and when hardware capacity can reject a change.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/filesystems/resctrl.rst | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eab..42bc76a4d 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -38,6 +38,7 @@ about the feature from resctrl's info directory.
 To use the feature mount the file system::
 
  # mount -t resctrl resctrl [-o cdp[,cdpl2][,mba_MBps][,debug]] /sys/fs/resctrl
+ # mount -t resctrl -o policy resctrl /sys/fs/resctrl
 
 mount options are:
 
@@ -51,6 +52,9 @@ mount options are:
 "debug":
 	Make debug files accessible. Available debug files are annotated with
 	"Available only with debug option".
+"policy":
+	Enable named allocation policies and policy-managed groups. See
+	:ref:`resctrl_mapped_policies`.
 
 L2 and L3 CDP are controlled separately.
 
@@ -66,6 +70,60 @@ only those files and directories supported by the system will be created.
 For more details on the behavior of the interface during monitoring
 and allocation, see the "Resource alloc and monitor groups" section.
 
+.. _resctrl_mapped_policies:
+
+Named allocation policies
+=========================
+
+A policy defines allocation values for resctrl resources and control domains.
+A policy-managed group has its own request ID and can select one or more
+named policies. On hardware with direct-indexed controls, each group's
+effective settings are programmed at its own CLOSID. With request ID
+mapping, the number of available request IDs can exceed the number of
+hardware entries. Groups can share an entry when the hardware supports it
+and their effective settings for that entry match.
+
+The ``policy`` mount option adds the following files and directories:
+
+* ``info/num_request_ids`` reports the number of request IDs including the
+  default group. The resource-specific ``num_closids`` files describe the
+  allocation ID limit for ordinary control groups.
+* ``policies/<name>/schemata`` uses the resource and domain notation of
+  other resctrl schemata files. Each write updates the listed controls and
+  preserves any omitted controls. A write may specify each resource and
+  domain pair once. When a
+  policy is in use, a write applies to all groups that select it. A
+  policy in use cannot be removed.
+* ``policy_groups/<name>/policy`` accepts a space-separated list of policy
+  names. Each write replaces the selection. The selected policies must
+  specify disjoint resource/domain controls. Write ``default`` to clear
+  the selection. Newly created policy groups use the default configuration.
+* A policy-managed group's ``schemata`` reports its effective controls.
+  Configure its allocations through the selected policies.
+
+On applying a policy selection, controls omitted by its policies use the
+default values. An entry shared by multiple resources includes their
+defaults at the time the entry is prepared. Changing a selection or
+editing a policy in use can require free hardware entries and can return
+``ENOSPC``. The kernel validates the combined controls and reserves resources
+for the whole operation before publishing the new selection or policy.
+
+Ordinary control groups under a policy mount reserve private allocation
+entries at creation. Their numeric ``schemata`` configures those entries.
+Policy mounts support shareable group mode and are incompatible with CDP
+and the MBA software controller.
+
+For example, on a system supporting allocation for L3 domain 0 and
+MB domain 0::
+
+ # mount -t resctrl -o policy resctrl /sys/fs/resctrl
+ # cd /sys/fs/resctrl
+ # mkdir policies/cache policies/bandwidth
+ # echo 'L3:0=f' > policies/cache/schemata
+ # echo 'MB:0=60' > policies/bandwidth/schemata
+ # mkdir policy_groups/a
+ # echo 'cache bandwidth' > policy_groups/a/policy
+
 Info directory
 ==============
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
