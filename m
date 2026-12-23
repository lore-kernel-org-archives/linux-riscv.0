Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FDB606A334
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 03:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l6qWKrNw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=eeDAn+KD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=G+6vUof9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/pK6muiIcQGFbbrP//48Qlvl+QnT3hkq2tLCM496YVQ=; b=l6qWKrNwU17LQiURvwnIjhg1TL
	rdEhpp8FNY4nx49U7LIqwbJ4br+2eSU5k2C1BZ4BPob9ppTrWQJkcwlo9EL/c/DpJjYHJ36k927Ze
	rW+4s5z0EI0aUzOvD0wZEtYK8dUzHf/uncjgbHSvByEz6s6gSAKg+ZS3y3MI6RL3nQQxh+50khMNH
	2AqHjxe+rw67RzOaRkAr96husJB2SxH6OgG+60Tmj/BMbzR77tHsjTFuBwiIVfzH5rXWCQWolwT6T
	9K4VAkF5nGb+9EZNmIcbRRBz/HfXkV374GHCWw7kdwuXNFJ1ZH4iPOgw7CVh/MbNI7p8ktQL8sYeD
	ti0rhJ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFk-0000000CEbq-3bWE;
	Wed, 23 Dec 2026 03:43:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE2-0000000CCT5-0m04
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=; b=eeDAn+KDwt8OCf9GVlMYKBKkN4
	GM0OcrkQZCTtW2o6aGRS0sAn9dxR0A1j9o5E9RCvy/345ynjfMq24dlpvB4oFws0Rq4v4BySGdKJC
	iHIY/FlAaO99ik6prH/6/rIHgrXLUlNw9taKNGprGJI5o4vexHVQbUC++MSuYKIDpptlo3DiIfs2e
	LAdiBaTsGUSx6gpqhAVxNDiRrFkZeSrPA/tzc+qMashH6FfZhOYK7YVQWMNdKpZD2NHLiI3GjqNIt
	eDfoHgHBw/j9dJN2k3hlsfDrmOLgQ4BtnwWYsKyL369bnIdNGlSmv7MXlyCR7nXBnIKguGbJqo8W/
	sQ/e3APQ==;
Received: from mail-pj1-f45.google.com ([209.85.216.45])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDj-0000000750R-218o
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:10 +0000
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so903252a91.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 19:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997253; x=1798602053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=G+6vUof9WOdEGIx8psuFeIRn6wGhhnyPtxd4xikj1+5w6y3Pb9w4QoKSFO8yGAfvFQ
         iOLSgQVPyZXDFVOjs4w7tGTu/dsF3cjcWUdZ3dOAWx6e76ESDI5yir+ItrzSTp4ExJ1P
         mMYKziCMsSk6OxJdZAnVnvcJkH3PHgFzBM44wo0OOe0RAKvsJhlGRAmhT0IgHQuOiWsx
         QpMmW97xUEOxIKrZcvlPWHu8Ey77E4GY+WFJutWzOKR7Wxjtf41CH0/TWFGMfgpms3ta
         K3E11VC6jP/RT9rhiNv/AsM0vCIl8pYfoB+PwKvrMv/0xXkOnTNY15/fAdy+EQ9cqq+E
         ArqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997253; x=1798602053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=uvbiPBsIDHEQsEtjLf+/zhO/Jw/JA6LfV0MpTZ4h2WlcMaD8javvSMO4IKmPitTQ2m
         ky4ZwTo9DuoYQkPeH8X1OH4nGWjqVaO+qWDhPXLLtaeH1XuunFhkyGz+2Te0LZ0n1e7Z
         sac3hOqjDfM3kYpyu2oCHotyljL18ITK1/H///bcGAVhmjzstsAcWhHT7zjSwaHvgr/K
         oho5MB5XrywoTuUgwIORRdAD+SaTDSbXg807wm1/IKFWZLqCrmLg3xCMJLcBQhiv0Wb0
         FmAdza0Mq37L8DIiFqnl1QZSlnQOyJ168DvOL02LNzis8+eAyWeo7NR6j2JEUGJT+PAl
         Tv0Q==
X-Forwarded-Encrypted: i=1; AL+hErGUJCkxJS0s5K4QKa3PEFGXinxTNQhPJ0PAIQuqpggDa7DVNKQvj1w4/VyNxXXBR+z9Uqk9h4kyHzaLXg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG1pc1VLgMzDg5ov9eRoLLWctHl10oEJJSOHoFIHI9h8O0mO+Wx
	PICPcxkHm0OlKHTUgO3bym4ptoL1r7H56Av45JPHo4+1M8VGOukHd89XNVndnCT5LsY=
X-Gm-Gg: AZFdTZdCaj5klp8rnn7dcORn6QULbMaCtNhJfOlmrudCZKt+WaNRPiLRKUNviuYE80Z
	SusQfruK8TvL4sUQ4O56OkHwE334KK0dYHfAdzZFbPNzBUkjSW8YhTnY4PsfWovWN7uTTZ11GSq
	sSqcI6jix9wKcQkZWXxyGjeifkqERc92m9KEC2VT8+7wVGqCYR8L7iUY40HTkeMPSEtO5ZQZ+gW
	pcf5wqF3CcFnCTCsvOr4y2XHQoHr2sQlYDmYIjxN15L6xS8zVsO0CNcPvdhe7INzTOc31ypHm4s
	An2tGeu7RMPmhun40G+dk7JuBy/c9TYrp3MTiSu1+1OZzptYiCCfxE7sdCeGJAM35AWeioyT/ej
	agfG2K/UrTGL/uebajqIxWOZV8oODiHGvXfkoPpEsX0zMIk8ygPsz4kHmoBOa7+4JhnAPxtWIHF
	QaV+YprWirH93CASTMrBC+bMPnqgFY8IrbZpS52e+jXsMJjW6joX/IUmfCdyzH6IJuaxtUg0vLL
	WGGYi0rYlykq++CVO5K4BMG19G0xYaaPTaol5z0FvglSG2d9SJ1UYWUQSCQeKIz+x7SAF5J2xGp
	DVQu3eQ5aClYI1OanymY3rO558bxgrg1NHl6VWXPOxV/zs4MX363ZvFZw53u/b/AUBHH4iInsBg
	h53ztdKxFxI0X
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr3775238a91.67.1797997252236;
        Tue, 22 Dec 2026 19:40:52 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:51 -0800 (PST)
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
Subject: [RFC PATCH v2 08/25] arm_mpam: Record MSC request PARTID limits and RIS entry counts
Date: Wed, 23 Dec 2026 11:39:03 +0800
Message-Id: <20261223033920.69380-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034055_609965_8FDDDCD8 
X-CRM114-Status: GOOD (  12.29  )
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

An MSC can accept more request PARTIDs than a narrowing RIS has entries.
Record the limits separately so policy groups can use the larger request
range and identity mappings fit the internal range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 23 ++++++++++++++---------
 drivers/resctrl/mpam_internal.h |  5 +++++
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be..6daf19914 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1140,24 +1140,20 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	}
 
 	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
+	 * Record internal PARTID (physical) capacity for usable narrowing
+	 * RIS. The MSC retains its separate request PARTID (logical) limit.
 	 */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
 		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
 		if (err)
 			return err;
 
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		ris->nr_intpartids =
+			FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr) + 1;
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
 	}
 
 	return 0;
@@ -1165,6 +1161,7 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 
 static int mpam_msc_hw_probe(struct mpam_msc *msc)
 {
+	u16 intpartid_max = U16_MAX;
 	int ret;
 	u64 idr;
 	u16 partid_max;
@@ -1231,6 +1228,10 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 			if (ret)
 				return ret;
 		}
+
+		if (ris->nr_intpartids)
+			intpartid_max = min_t(u16, intpartid_max,
+					      ris->nr_intpartids - 1);
 	}
 
 	/* Clear any stale errors */
@@ -1239,7 +1240,11 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 		return ret;
 
 	spin_lock(&partid_max_lock);
-	mpam_partid_max = min(mpam_partid_max, msc->partid_max);
+	/*
+	 * Legacy controls use the same number for the request PARTID
+	 * (logical) and the internal PARTID (physical).
+	 */
+	mpam_partid_max = min3(mpam_partid_max, msc->partid_max, intpartid_max);
 	mpam_pmg_max = min(mpam_pmg_max, msc->pmg_max);
 	spin_unlock(&partid_max_lock);
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 774df774a..c0f5f849a 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -93,6 +93,9 @@ struct mpam_msc {
 	 */
 	struct mutex		probe_lock;
 	bool			probed;
+	/*
+	 * Maximum request PARTID (logical) accepted by the MSC and its RIS.
+	 */
 	u16			partid_max;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
@@ -412,6 +415,8 @@ struct mpam_vmsc {
 struct mpam_msc_ris {
 	u8			ris_idx;
 	u64			idr;
+	/* Number of internal PARTIDs (physical) provided by narrowing. */
+	u32			nr_intpartids;
 	struct mpam_props	props;
 	bool			in_reset_state;
 
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
