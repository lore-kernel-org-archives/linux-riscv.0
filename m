Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB237606A327
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xcvytGkV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PmzhGaIg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4krZ8wKK4DyRqHzf2XXpPe7BEQ+PPmUZDW038MpH3mE=; b=xcvytGkV3fxImwYyKsoS8eCO0R
	vZ71wdUBEou0IGhI0V3QC48UjpY2PX2b8LcpwiCpx1yk7Xp1PN9ezxoB4FxCCYDCiXZgzg5JE3Z4P
	WAlLsJHQAaN5TpYY+hmIhPlkTTriDCDS6tZxG65DTRQLuMW8h7SFloYtb9AGqmgHmzgptnuDLswXz
	VYi8+iYcIpra+mvyyahg8myRmAqugDBSo2sIoBfhujHQADQHJksnBUMt9Jr6602mCKs8YBaRR4XFV
	uEBa4sXurClkpGmoiSIcqset5Pj/jENJYfPfXrSpx5MA/zw3CKgUL1r9aBbS71gkQoz5xRNGl3QZb
	uVX8QPzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAQ-00000002xka-210b;
	Mon, 30 Nov 2026 02:30:58 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrA9-00000002xXL-2MDw
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:46 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4000189a91.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 18:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005840; x=1796610640; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=PmzhGaIgfjNRZjcNYShZA77s+yL8+DwN9QGZvee631q1JrSauDE7sZULfmJ0AZ4jpq
         Ob/W6E/BQu5FukLxuJt48fyi5M2vNvXOszc6yI6OMDe6Svx93qS4Sd9eByfdz+AgPEph
         kP4M1dXBvzjz0JRoAp3kx7bz21LpXn1Cu4z6oeO/SP3JMbdBF6NKHXYrpPdNzWtr5WIh
         5VTKDg7k81VbJ+AZ2glDLWJGg79uCSsO8PwedefSNwIdExq1ZVT9yvjgo/ngSX3ld9Nq
         yZnOIMHLMFBjiLpqrRjPzQjY87VOovn1xzvxDANgk/pj2Vc1gtAPsLIiBV8tMmvMgIAJ
         pvtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005840; x=1796610640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=tl6xT9TRTfBxKlhCyRyuiSCA93NHo2+W1H8ckKVTZDtyb6WFDa2K5xmV5ees6wxlJX
         iduQXBmp/b0CulLrm4ZiBklOa7xPbZJFWos7ruR21h13dggo5/iPf+6Y3LQmTVt5PBxa
         nBfgdMz9CXRiIt6A1eWiEwRWySUlGfluBVpsywaTvHVvHkXmfYyWfaun7UUpPc72hz0J
         FFdBwIwxey6GLlqH3jBHwNGFOAXJz11MFwNpCrR9GOmdGMBJSgxqLNQblEZz5zOld12O
         LV9PKaaQztiMyImhZ3dg8kw+qOFP7xnylHLhh/43Ntlgg2xtDvtbnizERQIQgKr1rhcD
         xUXg==
X-Forwarded-Encrypted: i=1; AL+hErFaRR825O2IwwB28mLvSwcvyrSC42kcksY7AThm0d8Hu0eYABAZcIt7APJjwM17Lqqu/rr9NC5NPP64ag==@lists.infradead.org
X-Gm-Message-State: APuU4Z9E2JWvZ9QtVLkFWKpumm6nqVYm6aBSaVxW/ZGuALJ16p+XDxWT
	AM7pkSyFjL3HXEebltmXU9/nVEJTY+3iNt8x16Q+vLuPA/ob8TGgu8LRQBKoNPpVx4g=
X-Gm-Gg: AZFdTZeidAZj9FvZNxJteYC1lhvxMaFZOIapBU1luK3gT4gW6UXDdxR5sCosBeY9Jst
	kHSyYY9GbfkYr8eoESV9wPB6OStFpqm1DiBQ28exYPp6U4JooT0eiJGkaedpmeniMlp/2Km6XrD
	fQgG5DbMP0I/2IRgu8gBm683Aq7QUB7cu8w/lWatqFewvGnlgXzDfADA7aVaB66fTHXdKQsF4uq
	lBtTnp5cRljl8lY4vKvA5IxkK4pylMcTmxwL6KOipPQI3oxS9TPvM44HJ3by71REaNNhUXwmn69
	Ab/3tFf8lPiuS4IeZJ4BqplJPj3ZyNm6ims4gVrOILXK+emoylugvtSCf+3x4m+XB+xPI/5AHR0
	OONpkwTFCQx3hxKxKQHjkJcw7X3LZ9KS4krcCKQ79p4HDDSbEtRfo2jH6zTc4X0ucf+M5wyKz8V
	LMcfF8R7ukloWASsuVqFblvw4CE707a9Od8l34dV1ZBASn0L3AsAMrTv+V1QUP+f3fCagSg+6AP
	sRc3PKEx9Yeo7Ta5xSvc+WD41R1dpvuzVZiGxncO1WacbO+Zh6UciTntBe747DSKgK4HmIPEW0y
	tYTNwecV3V8lfEXReCYy1pXjZFXpyyh8Fxg100vWydx6NULE4mvb+rEbiCVbTrunaHTd
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr28557514a91.4.1796005840346;
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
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
Subject: [RFC PATCH 04/13] arm_mpam: Record PARTID narrowing capacity per MSC
Date: Mon, 30 Nov 2026 10:29:20 +0800
Message-Id: <20261130022929.71748-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183043_467552_C007EF5C 
X-CRM114-Status: GOOD (  15.41  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PARTID_NRW_IDR reports the number of internal PARTIDs provided by an MSC
and is not selected by RIS, so every RIS in an MSC sees the same
capacity. Record the internal PARTID count when the first usable
narrowing RIS is probed and use it for the existing request PARTID limit
instead of reading the same register for each RIS. No functional change
is intended.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 25 +++++++++++--------------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d675..e2791d5368765 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1131,25 +1131,22 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 		}
 	}
 
-	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
-	 */
+	/* Cache the MSC-wide limit without probing unused resource classes. */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
-		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
-		if (err)
-			return err;
-
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		if (!msc->nr_intpartids) {
+			err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
+			if (err)
+				return err;
+			msc->nr_intpartids =
+				FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX,
+					  nrwidr) + 1;
+		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
+		msc->partid_max = min_t(u32, msc->partid_max,
+					msc->nr_intpartids - 1);
 	}
 
 	return 0;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100b..90430bd208ee8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -94,6 +94,7 @@ struct mpam_msc {
 	struct mutex		probe_lock;
 	bool			probed;
 	u16			partid_max;
+	u32			nr_intpartids;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
