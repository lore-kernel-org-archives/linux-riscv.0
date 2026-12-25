Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5C606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 03:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WM9vkZwr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=rQoW98C7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tEdVrSp+AYM4JIu2qdZbg0kTWSPr70jOmoG1qWxZrng=; b=WM9vkZwrMhzfQsaoey26Zk0Rul
	a5gDwQl4tOhhDf2uWk7JsT8+BWYPVUrpBjwMxgnwG2rP7XF5QUqkVHxezpmksfcMWC123o+TJuGWE
	YvbUKMkiS832HaWEoSwzHAAe1ujBLprZuYgC4LqGuY660HRno6IKI7a1k3hIfCVFbdwE7HQ87ehEX
	j+0XqUrS3opSj7OwB30C1KKyL1OCMEppWV8c6JS83iFhge9ouA67ofDx2BcNR/y19aO61uHmenW5r
	bbGiFzgkJsKWkJ3Vuzc4GnrJxLKyrhb1EKmD7smq/zrVg1ibMkEXRHOLhzFBzY2rc6Yr+P5401kFP
	Cm2qa7mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvx6-0000000FwnC-0XUk;
	Fri, 25 Dec 2026 03:26:44 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvx1-0000000FwmR-32Gk
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 03:26:42 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jwWNh6b54z4yjjF;
	Fri, 25 Dec 2026 11:26:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798169188;
	bh=eu8OcNAIobQUZicjbRB3DJC06VZca5mrHtXTBDqInXw=;
	h=Date:From:To:Cc:Subject;
	b=rQoW98C72t62nS/tUBcjpIHhv7VNfu/HCSrdyjlVnG6j9MgFJZ74G0qdtU8D4AYPj
	 xLT8WmOOzS9T5dLCcxc0AV1cgNEe0o2LbTVXiyytTsGGbzMewx6eZAWsT3XQw8HpNt
	 uWVoHQ4kscgl1rfIDdE8pkzrVBAe2kyiyoBgMFzbDfrNsZ/SLKwV77E8sQ7/U2ccxv
	 iauZ9z0qiLh5rOiDDO73HOoHmhtJkOR4UOebJndlMJ+wvWomqAV53ze2D+UhwJyRb+
	 kZovVdk1EGn+f728VJt8hB0Nzae0f8Ecj3ErDNUWzLbwaB0z7AsPohDh0cdOjqYIVJ
	 hYHgh0EIOjptg==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
	by mse-fl2.zte.com.cn with SMTP id 6BP3QJQi069377;
	Fri, 25 Dec 2026 11:26:19 +0800 (+08)
	(envelope-from zhang.cheng35@zte.com.cn)
Received: from mapi (szxlzmapp02[null])
	by mapi (Zmail) with MAPI id mid17;
	Fri, 25 Dec 2026 11:26:20 +0800 (CST)
X-Zmail-TransId: 2b046b2de25cec7-668fd
X-Mailer: Zmail v1.0
Message-ID: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
Date: Fri, 25 Dec 2026 11:26:20 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <zhang.cheng35@zte.com.cn>
To: <zhangzhanpeng.jasper@bytedance.com>
Cc: <robin.murphy@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
        <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <guoren@kernel.org>,
        <david.laight.linux@gmail.com>, <wangruikang@iscas.ac.cn>,
        <zong.li@sifive.com>, <cuiyunhui@bytedance.com>,
        <yuanzhu@bytedance.com>, <iommu@lists.linux.dev>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <tomasz.jeznach@linux.dev>, <joro@8bytes.org>, <will@kernel.org>,
        <zhu.chaomin@sanechips.com.cn>, <li.hao305@sanechips.com.cn>,
        <wu.yong11@sanechips.com.cn>, <tan.hu@zte.com.cn>,
        <jia.yunxiang@zte.com.cn>, <dai.hualiang@zte.com.cn>,
        <liu.wenhong35@zte.com.cn>, <xue.lei1@zte.com.cn>, <jin.qi@zte.com.cn>,
        <liu.qingtao2@zte.com.cn>, <zhang.cheng35@zte.com.cn>,
        <ye.zhihao1@zte.com.cn>, <lv.yating@zte.com.cn>, <he.yilin@zte.com.cn>,
        <song.yuna@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2M10gaW9tbXUvcmlzY3Y6IFVzZSAzMi1iaXQgTU1JTyBhY2Nlc3NlcyBmb3IgNjQtYml0IHJlZ2lzdGVycw==?=
X-MAIL: mse-fl2.zte.com.cn 6BP3QJQi069377
X-TLS: YES
X-ENVELOPE-SENDER: zhang.cheng35@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Fri, 25 Dec 2026 11:26:29 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DE264.000/4jwWNh6b54z4yjjF
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_192640_243552_E5666DFC 
X-CRM114-Status: UNSURE (   4.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVhciBaaGFucGVuZyBaaGFuZwoKSGnvvIwKCldoeSBkb2VzIHRoZSBwYXRjaCByZW1vdmUgNjQt
Yml0IGFjY2VzcyA/IFdlIHN1Z2dlc3QgdGhhdCBhZGRpbmcgdHdvIDMyLWJpdAphY2Nlc3NlcyBz
dXBwb3J0IGFzIGFuIG9wdGlvbmFsIHdvcmthcm91bmQgd2hpbGUgcHJlc2VydmluZyB0aGUgZXhp
c3RpbmcgNjQtYml0CmFjY2VzcywgcmF0aGVyIHRoYW4gcmVtb3ZpbmcgdGhlbS4KCjEuIEluIGlz
c3VlIFsxXSAsVmVkIFNoYW5iaG9ndWUgcG9pbnRlZCBvdXQgdGhhdCAiU29mdHdhcmUgbWF5IGFj
Y2VzcyBhIDY0LWJpdApyZWdpc3RlciB1c2luZyBlaXRoZXIgYSA2NC1iaXQgYWNjZXNzIG9yIHR3
byAzMi1iaXQgYWNjZXNzZXMuIFRoaXMgY2hvaWNlIGlzIGF2YWlsYWJsZQp0byBzb2Z0d2FyZTsg
aXQgaXMgbm90IGFuIGltcGxlbWVudGF0aW9uIG9wdGlvbiBmb3IgaGFyZHdhcmUuIEhhcmR3YXJl
IG11c3Qgc3VwcG9ydAphIG5hdHVyYWxseSBhbGlnbmVkIDY0LWJpdCBhY2Nlc3MgdG8gYSA2NC1i
aXQgcmVnaXN0ZXIuIiBIb3dldmVyLCB0aGlzIHBhdGNoIHJlbW92ZXMKYWxsIDY0LWJpdCBhY2Nl
c3MgLCB3aGljaCBpcyBpbmFwcHJvcHJpYXRlLgoKMi4gVGhlIG9yaWdpbmFsIFJJU0MtViBJT01N
VSBkcml2ZXIgdXNlcyA2NC1iaXQgYWNjZXNzIGZ1bmN0aW9ucyBieSBkZWZhdWx0LlRoZQp0d28g
MzItYml0IGFjY2Vzc2VzIHNob3VsZCBiZSBhIEtDT05GSUcgb3B0aW9uIG9yIHZlbmRvciBzcGVj
aWZpYyBzd2l0Y2guIEFSTQphZGRlZCBhIHdvcmthcm91bmQgZm9yIHR3byAzMi1iaXQgYWNjZXNz
ZXMgcmF0aGVyIHRoYW4gcmVtb3ZpbmcgbmF0aXZlIDY0LWJpdAphY2Nlc3MgWzJdIC4KCkFib3Zl
IGFsbO+8jHdlIHN1Z2dlc3QgdGhhdCBhZGRpbmcgdHdvIDMyLWJpdCBhY2Nlc3NlcyBzdXBwb3J0
IGFzIGFuIG9wdGlvbmFsCndvcmthcm91bmQgd2hpbGUgcHJlc2VydmluZyB0aGUgZXhpc3Rpbmcg
NjQtYml0IGFjY2VzcywgcmF0aGVyIHRoYW4gcmVtb3ZpbmcKdGhlbS4KCgpbMV0gaHR0cHM6Ly9n
aXRodWIuY29tL3Jpc2N2LW5vbi1pc2EvcmlzY3YtaW9tbXUvaXNzdWVzLzc2NSNpc3N1ZWNvbW1l
bnQtNDc0Mjk0MTg5NApbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjAwNzE1MDcw
NjQ5LjE4NzMzLTMtdG5Ac2VtaWhhbGYuY29tLwoKQmVzdCByZWdhcmRzLApaaGFuZyBDaGVuZwoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
