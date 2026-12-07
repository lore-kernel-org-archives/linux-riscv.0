Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6EC606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y7Z1fYnn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bFFZkHde;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkbImBdu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:
	From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pHKLl0R4sEQqkWzerrc9OtscIGlDhD5gnEHrmij4kmI=; b=y7Z1fYnnDEljQlkU5os03g9l4J
	YHJa9daLcc9/wsTGiFzEZ5jSdBQCe+KBSM7fWQnKGyfrbj5tov6wfFa6Ftow/GqTjawZVWTUU3DXr
	QZdYWlHApEiWAJ+63V5mzGuCA4AXyyiHxIkBHHHCv1A3QmOedCTjq2SdiC0krRqQAvKP0rlBlKEEu
	0rkSaAt/FoEPYYhfMeNmPiVZJDUDqM60b1Rq2ub3+KLPZHU74Ili33L6AOe8kAb8ES1p0oMauEXLJ
	Rby1+CbC8HRZ5uTNpfVgdXRpF1UaNVK/hYvlW/rV3vOGT7R52wVa449bniWs3SNWEAJPvA4VJSVMB
	Y2nE9n+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQr6-00000004dZ7-3eyd;
	Mon, 07 Dec 2026 05:01:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQr4-00000004dY9-3WRw
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 05:01:39 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746EVn546184
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 05:01:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=; b=bF
	FZkHdeyWX5BqwusQ7ENdIkS+xil0ZY01aV1Hc4Elghif0gKShSx0kLURckjrS0xo
	uJuVCkK1MmOjbkk5hSumaGBrkF/4kIL+QsmZGOfSoqWCHdYbom32bX3FuE/vllDN
	9jlstk4lvY523zFO4utoAAvcsH8gzLQPTnzIa/yYjFW1zMxb3skXce8cKUqbpycn
	qwW/A4CG3OW+KLoDalwl9aZ5CcQUzwfTc0jSctRdXOALG1NhUwvDGT3mKnXijsky
	DbtaZrCyVllxLy56hvDsODZyuE4qAgmW3ZwWkhJD5RBlUyTCuvz0cyPZC8frrs0G
	5TJQXIpbVHswMFccqtGw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwkdc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 05:01:35 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67e653b3a70so2883159d50.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 21:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796619695; cv=none;
        d=google.com; s=arc-20260327;
        b=MggGSIkqmxhwRilGv23l+jGTo6eGZo/GZ0D6Aok7XM235FKTL8DwzEGL4VwGI1Z1HF
         TyxuNrUeXG0dqIUatGeTAN0IxNryDJunBApO+hvCkEf49hHlks1oELc/O95X4sW+lfVM
         nFdI3iX9OxBzpOZBOfEMQmjiYtpit6r+aQ5ZYxBj2Hkh1xkVIYSfyr+V5BTwfS8+Gvjy
         Z6z35+rhDuKvUH+EyDw0//O56KKRR7VNtC6wzCZyxtTQs1uNCtD5c51s+cSqUHqhzsoO
         c7mQXcf2wzE4//tUKhkM7V2NY/giin4hTQUX2sXR62e9Frq97Yx9ZXybuepJwPBzeqj5
         GZGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
        fh=Z3ijN7rnmOfcVKzuGfKHs1gsoS7uyfHsRiCEzHRH7wU=;
        b=BiDKMr3qUFCsDp1iSOV79dTVwXQNglT1BC0lH5w627A03WxCcly1DfCRtKiST05QnV
         dyU2A5s9bWblBGvY8pxV0BKdOEt62dqiKt/pc2h/dHewghyTdZfm6pIrlczAY67xOl2j
         DdnBSaKiDT7lguGw7vRmeoS1o3M2mLofRfchAEyji7eDDhoiULS1lU/kdVXC0YrpJ4IU
         Cxde78ohBDkHj5RabSEfo49ekZls24F4pwvCvAjDJCJXCRWbUkfD52zn/T6bweezIbOP
         LRpI1dNd2lDAAWxQgqK1uT4Wv/ZjqV84dwyoqjrNfNpEDv440i0/Xc+cDp2AhrZlkrob
         875A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619695; x=1797224495; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
        b=kkbImBdu8IubNr6QktcWxHSESujbpxGAP0Lrqh0vEVxyqwX7ABWW7s3xerb2OssrLK
         pDmOJUAYH/MdLOnBBzRvoqSWCvChw9KwZfU9LlD4YFszyEF4kwC5SfXBSnGzEXMFR2Zq
         6gV7mPVFkOTeaUCawlopIHiziKBtv0vU5N2IMQ9CCnZTm20DqChY7xmOK+mze1vf0XLC
         4eZjf0NB1QrvMtR90Gmu5sbu1D5wG9HLg0SkuRQaiGjiGJ9t/uY7Iw778p8vYRtUqzhp
         i9W8V01NiOg9NNGpsCUG4Bjg9e3qVAkLDuoOiTPv7SR/arRjfD4wF3LuDEDHF3v71aGF
         gEhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619695; x=1797224495;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ODGgwLalU8Cv6u8X1ss4Bu+mgdWkPR8BgqcuZhT2Q4=;
        b=i9ZG0jBxuUPt05fTkkQS8FmcWkOL7ktuqO1RtAm1WBrv0ZpfpnvjZEH4fi8AjVnQFZ
         OZxTK6YtafekhId/iPYxIifyrPJ5TjG8wo8xB+5noo6nT0hjedPexw+3XuR0lg+5mT80
         ZlqLD6wFkic001S2sh2NENu2WrXQrp+Nrg54nZPnljbgvwoQ66s5GDW6FCebAYPhWNea
         pDD/xjCmiGcxdZk3JuX37yQXu3ejmCmkP3XayIERL8M4I87i8v6R0VyFOzIB1XntmFAm
         BDsacJKdUGuyd92SO5IxYFlIEsvEkf4tUPQWfuAt8nlI4UdESNPmXn6PqfIn9IrgzDTQ
         2mog==
X-Forwarded-Encrypted: i=1; AL+hErE85iI7ROvXcnmXAwoZrCXvvmfPriGOK0h9hsuV6jLBI6HBMiKMfNsXzq54IkTIM9+Zi4U34hQcnlbYhA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG7WkypKzzSk2wFIWjqsZ9Z6LlTPCGWZlBBo1mwbIYPAJe39xgo
	ESGSaWMxlDXBuUFnnFsVzgVPxP61KTPuPA2iHKN7qE/95h1CMSjJ+1Eh3PDE5PbQ0yjl3uEuTQR
	wdt/ZeojuaTczi/BGBVRV2Y2fk9+zF2/j5ASsAUCjPirO9JO8QgNnWR63RI9EvVuU5VvYt4PC2q
	Ngs2Py5OQ3e8wuH1ok/OmPI/48dERpM7e/nhJ3fW9j1a6spO1dAosNAg==
X-Gm-Gg: AZFdTZfMWlKUEqrenqw1tlklZgl9dQO8ylQ/Qra85KBR8nL9tDtTUfCLSH2QS33PXtQ
	A34XPgUHS50746jtQtIkD54m0pZOiht7r/P4FxVbpNEt2tFw8mtDeyjzbSsNM74gGBgakMVRYaP
	+mpCHr3J5Fod4dCgmO/ZADTYDH3f9lTqQr4ZQeRhOZ6NrRuBrEgEljbDI7syk=
X-Received: by 2002:a05:690e:13cf:b0:67e:64ae:914d with SMTP id 956f58d0204a3-67f7242c94emr4444753d50.24.1796619695092;
        Sun, 06 Dec 2026 21:01:35 -0800 (PST)
X-Received: by 2002:a05:690e:13cf:b0:67e:64ae:914d with SMTP id
 956f58d0204a3-67f7242c94emr4444735d50.24.1796619694735; Sun, 06 Dec 2026
 21:01:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154123.51566-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154123.51566-1-pengpeng@iscas.ac.cn>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:31:23 +0530
X-Gm-Features: Aa3M54o-RchfZyllDGFSka6_rfw7B-ooyMVfKqxHUr0GrTd0vfz3LAY1OTC2qbA
Message-ID: <CAB19ukGJPGJ0drHOtV=oQggfAE8cKJL6nbs9Eh7m8e8PMkmdsA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ACPI: RIMT: validate table and node extents before traversal
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Proofpoint-GUID: -sW7HY-YdYPoaXJcDoFEG9GjaX5GSMDH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX9aQf0Q+aSWlI
 +CmViLrrNNk7Y0abO9Cuxeh8Bh391DBLLYO4zcHmylpOVgf/ExLByt/VUvV7/r3DsWf+ly9PJoH
 hsRwM+Uv3o8LHX0+lazMeq3NwR2Ws5DffXB+qVDc41O4ishYg3D36955lLdueUHyf87RVbDH4T9
 frZiaM62LlVJxFmM9GwX+cRy+REzfT+X4p4dMvPzNhcLPr4LcQPp7W4zhpJSw632SbDCXd1u5qH
 2QSL/qPnk2DgR/jV5H17ELcIEowPAoiAsRlrf0+sA4D/scbVTCziPWOUmgpCQNewMdg3Yhjkl0X
 /gwDjjIwQHI6o/zF+DKDsEyKOmKJHjCs/cBEp1DXGBBbLFrsHRD2l1SeubzAmYcRQ2xgy4CvS93
 DtVzmeTYsppndfetLC/qzIt7cGDH4ZCOkuiKZMUafWgNvpFq+mQicmGs1cWL3jFMda3PxBR6u6O
 bwPqulB3PA+jFbzAvEA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b163daf cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=c0QQTNGtTZgP3mIqTloA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: -sW7HY-YdYPoaXJcDoFEG9GjaX5GSMDH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX8m3x6qvF9jnh
 SXp18uZ34RZUdOI8zZn4oUCqRKmbyJTlSC7h1q/g9o/m7T7BGBxBw/ApKENvC4f0Aw4sfZNbmI7
 L25FvYwxSo/UlftPQhpAwvhskWvsGDg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210139_022871_FAB873DB 
X-CRM114-Status: GOOD (  11.82  )
X-Spam-Score: -1.5 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: sunilvl@oss.qualcomm.com
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBBdWcgMTMsIDIwMjYgYXQgOToxMuKAr1BNIFBlbmdwZW5nIEhvdSA8cGVuZ3BlbmdA
aXNjYXMuYWMuY24+IHdyb3RlOgo+Cj4gUklNVCB3YWxrZXJzIGNvbnN0cnVjdCB0aGUgZmlyc3Qg
bm9kZSBmcm9tIGEgZmlybXdhcmUtcHJvdmlkZWQgb2Zmc2V0IGFuZAo+IGFkdmFuY2UgYnkgZWFj
aCBub2RlIGxlbmd0aC4gIENoZWNraW5nIG9ubHkgd2hldGhlciB0aGUgY3VycmVudCBwb2ludGVy
Cj4gcmVhY2hlZCB0aGUgdGFibGUgZW5kIHN0aWxsIHBlcm1pdHMgYSBiYWQgcm9vdCBvZmZzZXQs
IGEgdHJ1bmNhdGVkIG5vZGUKPiBoZWFkZXIsIG9yIGEgemVybyBvciBvdmVyc2l6ZWQgbm9kZSBs
ZW5ndGggdG8gYmUgcmVhZC4KPgo+IFZhbGlkYXRlIHRoZSByb290IG5vZGUgYXJlYSBiZWZvcmUg
Y29uc3RydWN0aW5nIHRoZSBmaXJzdCBwb2ludGVyLiAgQm91bmQKPiB0cmF2ZXJzYWwgYnkgbnVt
X25vZGVzIGFuZCByZXF1aXJlIGV2ZXJ5IGNvbXBsZXRlIG5vZGUgdG8gZml0IGluIHRoZSB0YWJs
ZS4KPgo+IEZpeGVzOiA4Zjc3Mjk1NTI1ODIgKCJBQ1BJOiBSSVNDLVY6IEFkZCBzdXBwb3J0IGZv
ciBSSU1UIikKPiBBc3Npc3RlZC1ieTogQ29kZXg6Z3B0LTUKPgpUaGlzIGlzIG5vIGxvbmdlciBy
ZXF1aXJlZC4KCk90aGVyd2lzZSwgTEdUTS4KClRoYW5rcyEKU3VuaWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
