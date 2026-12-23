Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F97606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oRDcljFU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nanlJ8cQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VLMWbcW8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZA0Hzpn4pQMxA80zokg9fAV/rTmgWdjT4rB+Bz1buJk=; b=oRDcljFUumP+Qgq/SuQVmzn06j
	NP/uE97Ufprn+M74K9s37vSKwhBAC96lU39HSs3sGPqvwIs9LZarQa8p1IS5cwjukLNPlO0HIfu11
	FrNtpUk/t9LN0UeHmNY03uPz/bHI9BWAKBvHYiVqjXVda50Z5y5yIo0BsEB4ltXadS1uYjuW/0h4X
	w+593L1SYt+it+Cmgdqd+0AwOB/aU5bJxRuVimaAzz4eJFIpWUTI7RyNI15Oy+QknaVmKuypbdCnM
	u63aSVKkifvyes5vA26KoN87cwGs3t8c/9c6BGA5gxLs47ajoMMXKFESXPgdkFaL73ZKgBB3yxl4d
	bdH50glg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE5-0000000CCex-3YkI;
	Wed, 23 Dec 2026 03:41:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCk-0000000CASJ-0HOk
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:39:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=; b=nanlJ8cQ2XSiz8e3J3muMTW9fl
	sPY6RV1ONGNtXQaVTOC9NmGEjcLu8UHVpQqvNzpAudqwFlmYZ35IiaJ/obgvqTfKiOUx/DXSR3HS8
	tdfZvy6pjsmZSFOKCnIRyjMOwoYbyFyvsHJlJfPSThtjB+SNnt/x3stcKTp++NTEEYYOprzj5WM3I
	xQJsZT/8AH8UnUC9LJMiQcIkL/LYmyidOs7BLjwdQ4FpJ1s0pq5qptEbYUafv9Lb/bSZeFg66Icia
	j8FTKgXAP5RKC8vYthmzdxVKsCV/lXIXvvOdS0CGFkXMrBSKBJb8OrLTT+FlMntXbhpGOWvtanDbu
	e8XEWghQ==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCd-0000000BsIT-1aud
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:39:50 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f23caebb97so929831b3a.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997178; x=1798601978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=VLMWbcW82KY7WDhNkPsqif/2y8A8/ED8IFtLqPeQ9ndsqRdNU/JUTYpeHXGas4vG9u
         Zy6ZP0tUE8If9VJ5Fzl5wMBCOa5r1hW6BWPQwT88t6Qb2xic4elv1xBfyB4NHSwWWP0q
         W3cnSOyxxvrlRIe6inRHshZbbjAS46xR9Znuq7LsAr+szu12+btM66sXxJ1Jl7sI9W17
         ww7kHBHG7cg6zn3hK7BhK/DyesnUgpLUWaSOKZiL6RKE5oCsdY8L6M4rBww8cDVPT0UZ
         xDLuxA/AKdEpIY8llO5dPzzCWpiE94cd5d3pTzqeX9XSvb3OSP53jmpqT7cFDkwyHLfc
         tU5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997178; x=1798601978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=G6Y6lCbNv2S+S8wWRTXHA5kXLXOzqKs99MOY7nEhG9IIHbRlOAq/lv/QdjghSPMTdl
         oI6VFF9V0SZ3YdTCxMtr82twTjvLpVNQrXWP5e7u/54hrFDlKh25gWy9DHLnMOylvBCy
         bM+W9WuFjER/OHAaQZ8tCjeOWVAG1EmlTQjS0dAR9BQjU1us7H9+vaK0P8NCaP2lKxxW
         3ZJDWPxmb6pn+qgA95z2MLOnCO2nUsYLXR+KVDy8RFK8qMzZh3/eXDjKEsOfXENkRO29
         nY6Jv1GQ9u5i5ibkFZPp/Zk4sd9jpn4prbFbrjPYqIHaGshBpORT/oh7CZr0ihV4ezcl
         fWaA==
X-Forwarded-Encrypted: i=1; AL+hErE+LeyfXicu5b9P8vB8MWulvtDsyantTvBBRTSHNzEgjTYLPvRKOuaCcSr2WcUSZ1IEA1gWhYCDXpD/Tw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEE6JzpGsLsKOaI1YJcEdBNLz8obcTDEV3Ou0Kmz1yRlgZRbyM/
	7PCqiOswg99xfpeIfFFICOSze7J45JDTz8shr8mDxoWx+gTy+UhTBmVdY4oku1Mdva8=
X-Gm-Gg: AZFdTZcYWgu6SEoYHtO8/9tACYs++G6mZcv7s6XJBA9zmdakff7L3PPJq1s+Z6FFtOl
	fojUjL10zdVp7kQRaR+BwOurOCJ/UQkhYgZPy7/m3HazjUf1LsF39eN74NR9m33PkqqkgpuqPZx
	tuktfmhzpIrFyR/DIJv7nGJPcor0M5NvpI42k94lr/NAzKr98XEkeKD7CCRHH2n1fxeJ+uvJfGY
	Jn7096z8hMlzCVMSSwumNTuP1I7DRgEXeh2KsyVhaeAUu7JURpeYh1wynHgLUSlHrvrvU66K6nI
	F/D73dTuve1pbpKZcjEnaJT/LW4JjJdKzq8iNTjuLsVJTBc4ENwjOGkYX4Xw68Mwbx/DxUxOWxn
	e+tOjXzdRp7QbF0dRxBICP/NnmsD0XADI3KGaqixxNV4NCRKZhM+yuzpDIFPVUt+HzWY09Gzl2P
	ir3ElChI3osWdLXkovgKlDt0y947zWNQYv6W5iWso94xwx+JK3uwokzwuEUmLSFFKbWWSkTB5Dv
	TBjC1r8GBMXP6d8X+4Au0zTRGLSzmlH3pybftvx+KVoT2vyyzYd+jERWNkZglGqfwzhoO6Dy414
	Jl3byXmf0qm6QldDQzgf9zvfxBIVmz3WQghic5PqqQXmmu+zrBmzgga6GjFuvZsogv3nkgQMG/C
	MPMe3L5hEPpiuCi5TXP/zZ9GfO4AWrPDhPA==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f274e02541mr3651300b3a.28.1797997177668;
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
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
Subject: [RFC PATCH v2 00/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:55 +0800
Message-Id: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_033947_938416_7F55180B 
X-CRM114-Status: GOOD (  16.35  )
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets resctrl control groups select named allocation policies.
Multiple groups can use the same resource settings while retaining
independent task and CPU assignments and monitoring.

Motivation
----------

Resctrl normally uses the same ID to identify a control group and index
its hardware allocation settings. Consider an MPAM controller that
accepts 256 request PARTIDs and has 32 internal entries. Giving each
group its own entry limits the number of groups to 32, even when several
groups need identical settings. PARTID narrowing lets those groups
retain distinct request IDs and share an internal entry.

From RFC v1 to v2
-----------------

RFC v1 separated group IDs from hardware entries. A group could use a
private entry on a controller it configured and the default entry on
another controller. Each explicit allocation still used a private
entry on the affected controller. [1]

Ben Horgan pointed out that allocating an entry on a write to the
existing schemata file could make that write fail when entries ran out.
He proposed exposing the settings separately and letting users choose
which groups share them. V2 introduces an opt-in interface for that
choice. [2]

[1] https://lore.kernel.org/all/20261130022929.71748-1-cuiyunhui@bytedance.com/
[2] https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/

Named allocation policies
-------------------------

The -o policy mount option exposes named policies under policies/ and
groups that select them under policy_groups/. A policy uses the
existing schemata format. A group can select several policies, with each
resource and domain pair specified by at most one selected policy.

    /sys/fs/resctrl (-o policy)
    |
    +-- policies/
    |   +-- cache/schemata           L3:1=f;2=f
    |   `-- bandwidth/schemata       MB:0=60
    |
    +-- policy_groups/
    |   +-- g1/policy                cache bandwidth
    |   `-- g2/policy                cache
    |
    `-- ordinary/schemata            per-group settings

Editing cache updates both groups. Editing bandwidth updates only g1.
Omitted settings use the defaults. A group can clear its selection by
writing "default" to its policy file.

Ordinary groups continue to configure their own allocations through
schemata. Selecting policies or editing a policy in use can return
ENOSPC if the operation requires a free hardware entry.

Architecture support
--------------------

On hardware with direct indexing, each group gets its effective
settings at its own CLOSID.

On Arm MPAM, an MSC shares its request-to-internal PARTID mapping table
across its narrowing RISs. A resource component can span multiple
MSCs, which must use the same internal index for that component. The
driver groups the linked components and MSCs into a policy scope.
Each scope selects its internal index independently.

The diagram follows g1's request PARTID across the two L3 domains in
the example. MSC A and MSC B use entry 7 in scope A. MSC C uses entry 5
in scope B.

                       g1 (request PARTID 32)
                                    |
                   +----------------+----------------+
                   v                                 v
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +
    : Scope A (L3 domain 1)       :   : Scope B (L3 domain 2)       :
    : MSC A   32 -> 7             :   : MSC C   32 -> 5             :
    :   +-- RIS 0                 :   :   `-- RIS 0                 :
    :   `-- RIS 1                 :   :                             :
    : MSC B   32 -> 7             :   :                             :
    :   `-- RIS 0                 :   :                             :
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +

Where g1 and g2 have identical effective settings within a scope,
their request PARTIDs can select the same entry. Editing their shared
cache policy can update both groups' mappings. The driver prepares
the entries and saves the affected mappings before changing them.
It verifies the writes before publishing the new bindings and attempts
to restore the previous mappings if a write fails.

RISC-V CBQRI controllers with RCID mapping could use the same resctrl
interface in a follow-up.

Reviews and feedback are welcome.

Yunhui Cui (25):
  resctrl: Prepare CLOSID selection for policy groups
  resctrl: Introduce named allocation policies
  resctrl: Extend the CLOSID range for policy groups
  resctrl: Allow groups to select multiple named policies
  resctrl: Support named policies on direct-indexed hardware
  resctrl: Enable named policies with -o policy
  resctrl: Report errors when group allocation reads fail
  arm_mpam: Record MSC request PARTID limits and RIS entry counts
  arm_mpam: Build policy scopes for shared PARTID mapping tables
  arm_mpam: Use the smallest internal PARTID count in each scope
  arm_mpam: Set the request PARTID limit for policy groups
  arm_mpam: Add a per-scope allocator for policy entries
  arm_mpam: Bind a request PARTID to a policy entry
  arm_mpam: Write policy settings to internal PARTID entries
  arm_mpam: Unbind a request PARTID from a policy entry
  arm_mpam: Reset and restore policy state on MSC hotplug
  arm_mpam: Map one request PARTID across multiple policy scopes
  arm_mpam: Read and write allocation settings using the mapped PARTID
  arm_mpam: Reuse entries with matching policy settings
  arm_mpam: Map multiple request PARTIDs in one update
  arm_mpam: Wire up named resctrl allocation policies
  Documentation: resctrl: Document named allocation policies
  selftests: resctrl: Add a test for combining named policies
  resctrl: Add KUnit tests for named policies
  arm_mpam: Add KUnit tests for policy entries and PARTID mappings

 Documentation/filesystems/resctrl.rst         |   58 +
 drivers/resctrl/mpam_devices.c                | 1422 +++++++++++++++--
 drivers/resctrl/mpam_internal.h               |   65 +
 drivers/resctrl/mpam_resctrl.c                |  478 +++++-
 drivers/resctrl/test_mpam_devices.c           |  898 +++++++++++
 fs/resctrl/.kunitconfig                       |    7 +
 fs/resctrl/Kconfig                            |   12 +
 fs/resctrl/Makefile                           |    2 +-
 fs/resctrl/ctrlmondata.c                      |   45 +-
 fs/resctrl/internal.h                         |   32 +-
 fs/resctrl/monitor.c                          |   28 +-
 fs/resctrl/policy.c                           |  976 +++++++++++
 fs/resctrl/policy_test.c                      |  865 ++++++++++
 fs/resctrl/rdtgroup.c                         |  172 +-
 include/linux/resctrl.h                       |   42 +
 tools/testing/selftests/resctrl/policy_test.c |  301 ++++
 tools/testing/selftests/resctrl/resctrl.h     |    6 +-
 .../testing/selftests/resctrl/resctrl_tests.c |   16 +-
 tools/testing/selftests/resctrl/resctrlfs.c   |   49 +-
 19 files changed, 5171 insertions(+), 303 deletions(-)
 create mode 100644 fs/resctrl/.kunitconfig
 create mode 100644 fs/resctrl/policy.c
 create mode 100644 fs/resctrl/policy_test.c
 create mode 100644 tools/testing/selftests/resctrl/policy_test.c

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
