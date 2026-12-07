Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B09606A322
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 06:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMeOb3jp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GgYESpVg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCo3TmfM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:
	From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BzSl83b4tpJ4BnezIwzZon/MoaLfiFxv0TMHsayI+T4=; b=EMeOb3jpZgEHzDfCeZZW2l75JU
	ixAoLHI606I70nwoZcB5C5q4ERZQHzLijBnnW3wluzH7PJP+393GSpxrbxpzTvWQ+DVuHqXkYK/tU
	ygMz0QU8QAAa9kqU4ZXooKH0ukbAnKLTy0t6SPgucQ2NiXMQuykJn8LqqZa5qDOCLMmDl6ZWWYsMY
	TpTZ7LKsNeWQUOtilT1sVrTKzWp28nsuEsJvmFCoSLR4cPbaZPax1EX43YWFQpjNdN9xf2QlzV2aC
	Ykr/uP17PRPaURmtkOd1NPrp4j5YUxf5k0lhKwwSQ/SRB7/p1XWeSfjbP+V3v25lU98sWtlTpiV0K
	EMfDAdjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRub-00000004gzK-2WhD;
	Mon, 07 Dec 2026 06:09:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRuT-00000004gyw-3oCZ
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 06:09:19 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Va34167197
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 06:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=; b=Gg
	YESpVgxnmgPXW0wzvsPb1YF5FbWrSSn5/9qx/xaJm3wLsdrDxx5uGA8MnnrB/tUh
	8Xy2iTXvWjgkXLPhG5FybBZuBb+6UHBIy2b6wrZdgVdedIbwmvkwWsQKrxKRCQsU
	1xOKFGzon0Ou5q19tIvwxgdnyynR5/IfBn8QDgFsM6QqFJrMyPw79o1R/EHZKUJf
	D/zoZhaQEtUz78ADF6vdXSQAtte1TdvG5M5I9Tahhjtgv3g+bqj2wwtjfuUP/VcJ
	mzRoBs/TjGrUts6t1+NeT+qn7w8xypCffoPfM9MEmRpwshs7B1blHYt4weKpa/Gn
	8+ANqKCDbMpKBu+sqF1g==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5rkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 06:09:12 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0f1c06332so44881907b3.3
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 22:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623752; cv=none;
        d=google.com; s=arc-20260327;
        b=gci16zFM16bERQutANLLFfnlUfj3r5akR4I5PxvNul+4ZTC3gRNHVQ6cGYxSDn9tlf
         3bKLr1wC5YBLCBP4abIBeyH7BSUCbppu4rYzeiPTFk6hUwr34c9vADWrH4Kv71pD3n/3
         5e8znjmHmHEJ8XvL3XxsC9XwtbgUvBexHxVnfwhsSS2wkNhJICcIHRRy3f9Gcj4QCTUl
         YohZc6yvxzU7GGOLJTL94AZa5c79Rr05a972OkI0gViVDOdrhlzLa6NG1GeYke5qSn9l
         kScaTx80V0mLneyRwQX+X9ce0w36PH8NJFW9amIeBlhXWemQtpNHGLThUrXaF7onZ0wP
         /hXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        fh=csrwt+hn0T8pU8H5Yc/l3dMiLGwR1hGrIZwbYfVqG5c=;
        b=TQrPVDqn2J0dWSNHSdb0ISoVBnrFVUNdeyB8kFwa6IUHTC4DgXInSB1Tf4YLS22P3O
         j5I3LLvFZMM0EudyapOGtXyNjtcyPtRpciV01z5dl3uYtDwSyFZ4VQ5lQaLs4oo6wSTw
         OHzCfrrf/ZLC6XXCxeFeWt6/6VimciDX1zRO4JN+N35hLOZnm75DwYDXOXad065EFuJt
         9flct1snx6MP/y4CyNuGG+82EuyiX35MNqTGPDuI6zi5IsAlSTSlmwLQ6CbW+OfWlvPR
         rOt7Hnwj+6pX2QB6TEJ18bnmyhAC4EpuUeL9p+x1ImpacMjhfOZJGH6Qqol0PBwW4krS
         Ydpg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623752; x=1797228552; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        b=VCo3TmfMV1dikRP9udgfrvcVd6dPPIofqQuU853TUeuP5y9dE2lvX1w4/KYmWwh7gm
         2ePlnaC4/8Rh0yR7FGpIbLOK+punxm+JhWr7AfHZrnm+GozTWXmOOAjijVEyDOXnwCA6
         gEPIqIz338TFM7tuZCYknABFAU+LjqhUcG0uWz6Zme0l8jBZAsspnzOEPxrKOFqinVsM
         /3SBFQ6YRo83Na068lgmfeRg1K8eKRYsH73h5CeVjneI1iFSrPVBmDYwNgG+x6R6VztD
         zy8L4bSqJuAkujivY/5y4mMaNyY1y+TAS0TVERhWfWdo8KltfsjHgF6uvxFuMV7sb6Zy
         GYvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623752; x=1797228552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        b=bnBI0NPgj7Bifn1tTwmnpVOQTTfS07nOjS2vHS8W978AiWSPw7xZnUm79Lxt8vc2vY
         adIcMsd13JMGY30n+Bpxxb/ETVJf6dKtxevgWnAn0+ugutl+O4yx9XnvWHlqXe5Vscvp
         cd8/b96kC09qmgnlTEtsrLEJX5syZ3fAy/V7ZZZP566jdtB9fAqY9VO1VJKbCBHTj4yT
         x69jj5V4dIq5UmQiAaLEVr1cCydADBA5Fd+KNbkXIQFXClUFPhJ8D3v29zxEqP+A50W9
         JqfVXJFT371eFuP3kCXlqFzBUlQKPIzGhTmzvSK0Tktk1VBML0Jy2xrDQ3ICw/8dIZms
         wKBw==
X-Forwarded-Encrypted: i=1; AL+hErGeHRDPjzZjY6SRtgpZ5+9LKK5yZsRA5RbvpXDXlociZnWnI4Mod+KsytyQS0i0P5tmPeWLZkIGGx9ltg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHF8B/rBlpZtsppLZ2Bd1o2J0CqUwfat9iJTWgS2uc+U5iJHQ5n
	Qv3ZzVoayLfgVuNmczvJI13izauta+dCdPHEf0wQJ/eB6zGoYiRBAomTjExySw6Xz8i2u+g2xCh
	kY/Pw5HEJ+AsNJy/ERDSmkq8ANqU8YBlefx2d7fo8bqYUFbHb/jzAenJuQtyfCqpABGMN60NbaG
	99Yib1Oc8QMJDjYZxdR58RPudq5B0YMgP93v6xBT5PDAh8zQ==
X-Gm-Gg: AZFdTZe67A8f/lvS9qkcZNU3Tns2dTjViQvJh8xJd/q/Rn/GJKE2VaHdQL97BBQp5n7
	XzlKNkYq86LlvXu5MaiVr8K9krVDV8qRmYHWTHU3x2evoQKmREuG3wP2abaZ72/NiLIRdRDE9mc
	BDFmW47bNmRXPW74bTU+1kWAJbvAzOoAyqGCdFfKGQRwmcxSJ4VklqTDHIfHE=
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id 956f58d0204a3-67f6ec64506mr5226435d50.44.1796623752062;
        Sun, 06 Dec 2026 22:09:12 -0800 (PST)
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id
 956f58d0204a3-67f6ec64506mr5226423d50.44.1796623751640; Sun, 06 Dec 2026
 22:09:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154303.53923-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154303.53923-1-pengpeng@iscas.ac.cn>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:39:00 +0530
X-Gm-Features: Aa3M54qUaan6iZh163IrxvEGNJFpxfvkooSaZTfjTLgy8eie8fczWyyt5pWNxaA
Message-ID: <CAB19ukENj6HBPN5hueheS0CJt6X_ADBwzrgxXrWkdUvF+Q2B7A@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ACPI: RIMT: validate node payload and array extents
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Proofpoint-ORIG-GUID: TPiTAAIj-hDbtDvfEaX9B5wKZL6-ElG3
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b164d88 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=mgKlAT3nnOpl4Pz3Gq8A:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX7ko6TBLSz6iZ
 mLDuwlzdUXwwhrylPGnbVmaiTWODSfkU6auzH1wPzlQDA2zIfPMYZWSphY73ZIuCo50z3n0SVHn
 IvG8d7tjEI9TeMhKAeiN+7MdY4J8cyHeq95Q325/jA/ScYKLyh0YrQKfw7N44XQLi0s3zKXiszW
 ll9sgIdzSVZpExf+WMPOQ2Yd+By9eZXO6BpYtU8Sx09mLcqPVONQYuSyyIo1AnSTrxRIBQ6JmJt
 zwnLEmzaltOwFarhmrfGdgOwOqbKLftZB1fh5dfUrVLF574N4Z6Ut4ZcJv2t1XkD+0/pJt7p9yl
 E0W282oa/rz/dr6qYq/nxwSt4j1uanNLzLQOr7AGbg9b+DKiVde14Rtm4ui3mZJkADYDJQ38sxy
 A9bcK8803Lixzpc4Mg8ct4JXjdlfDv76UqE0wf0ogo6eWPMUPCEvnDaT2r+K9oJ5KqIwAVH9flB
 A1crtsh3ou7jOyhL0Jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX+0Fx1Rra5TbT
 y9k7UrU3lDez8ijOseYRy78ifSClr8YP6E6VtL7pvApUzMhBdGU77xkjZ17fSbdniohn6Nm1Y8n
 S2oxhWFY0ewKZai7dhaVMY56tF7q0sI=
X-Proofpoint-GUID: TPiTAAIj-hDbtDvfEaX9B5wKZL6-ElG3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_220914_070167_6C8C9758 
X-CRM114-Status: GOOD (  23.54  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBBdWcgMTMsIDIwMjYgYXQgOToyMuKAr1BNIFBlbmdwZW5nIEhvdSA8cGVuZ3BlbmdA
aXNjYXMuYWMuY24+IHdyb3RlOgo+Cj4gUklNVCBub2RlIGxlbmd0aHMgYm91bmQgdHlwZS1zcGVj
aWZpYyBwYXlsb2FkcywgYnV0IHRoZSBwYXJzZXIgY2FzdHMKPiBub2RlX2RhdGEgYW5kIGZvbGxv
d3MgaW50ZXJydXB0LXdpcmUgYW5kIElELW1hcHBpbmcgb2Zmc2V0cyB3aXRob3V0IHByb3ZpbmcK
PiB0aGVpciBleHRlbnRzLiAgUGxhdGZvcm0tZGV2aWNlIG1hdGNoaW5nIGFsc28gdHJlYXRzIHRo
ZSBmaXJtd2FyZSBuYW1lIGFzCj4gYW4gdW5ib3VuZGVkIEMgc3RyaW5nLgo+Cj4gUmVxdWlyZSBl
YWNoIHN1cHBvcnRlZCBmaXhlZCBwYXlsb2FkIGFuZCBub24tZW1wdHkgYXJyYXkgdG8gZml0IGlu
IGl0cwo+IG5vZGUsIGFuZCByZXF1aXJlIGEgcGxhdGZvcm0gZGV2aWNlIG5hbWUgdG8gdGVybWlu
YXRlIGJlZm9yZSB0aGUgbWFwcGluZwo+IGFycmF5IG9yIG5vZGUgZW5kLgo+Cj4gRml4ZXM6IDhm
NzcyOTU1MjU4MiAoIkFDUEk6IFJJU0MtVjogQWRkIHN1cHBvcnQgZm9yIFJJTVQiKQo+IEFzc2lz
dGVkLWJ5OiBDb2RleDpncHQtNQo+IFNpZ25lZC1vZmYtYnk6IFBlbmdwZW5nIEhvdSA8cGVuZ3Bl
bmdAaXNjYXMuYWMuY24+Cj4gLS0tCj4gIGRyaXZlcnMvYWNwaS9yaXNjdi9yaW10LmMgfCAxMDcg
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQs
IDEwNyBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9hY3BpL3Jpc2N2L3Jp
bXQuYyBiL2RyaXZlcnMvYWNwaS9yaXNjdi9yaW10LmMKPiBpbmRleCA1MzNlOWFiYTZlOTcuLmU4
MDc1Zjc5YjU1MiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2FjcGkvcmlzY3YvcmltdC5jCj4gKysr
IGIvZHJpdmVycy9hY3BpL3Jpc2N2L3JpbXQuYwo+IEBAIC0xMiw4ICsxMiwxMCBAQAo+ICAjaW5j
bHVkZSA8bGludXgvZGV2aWNlL2RyaXZlci5oPgo+ICAjaW5jbHVkZSA8bGludXgvaW9tbXUuaD4K
PiAgI2luY2x1ZGUgPGxpbnV4L2xpc3QuaD4KPiArI2luY2x1ZGUgPGxpbnV4L292ZXJmbG93Lmg+
Cj4gICNpbmNsdWRlIDxsaW51eC9wY2kuaD4KPiAgI2luY2x1ZGUgPGxpbnV4L3BsYXRmb3JtX2Rl
dmljZS5oPgo+ICsjaW5jbHVkZSA8bGludXgvc3RyaW5nLmg+Cj4gICNpbmNsdWRlICJpbml0Lmgi
Cj4KPiAgc3RydWN0IHJpbXRfZndub2RlIHsKPiBAQCAtNzAsNiArNzIsOTkgQEAgc3RhdGljIGJv
b2wgcmltdF9ub2RlX3ZhbGlkKHN0cnVjdCBhY3BpX3JpbXRfbm9kZSAqbm9kZSwKPiAgICAgICAg
IHJldHVybiB0cnVlOwo+ICB9Cj4KPiArc3RhdGljIGJvb2wgcmltdF9ub2RlX2hhc19kYXRhKHN0
cnVjdCBhY3BpX3JpbXRfbm9kZSAqbm9kZSwgc2l6ZV90IGRhdGFfc2l6ZSkKPiArewo+ICsgICAg
ICAgaWYgKG5vZGUtPmxlbmd0aCA8IHNpemVvZigqbm9kZSkgfHwKPiArICAgICAgICAgICBkYXRh
X3NpemUgPiBub2RlLT5sZW5ndGggLSBzaXplb2YoKm5vZGUpKSB7Cj4gKyAgICAgICAgICAgICAg
IHByX2VycihGV19CVUcgIlRydW5jYXRlZCBSSU1UIG5vZGUgdHlwZSAldVxuIiwgbm9kZS0+dHlw
ZSk7Cj4gKyAgICAgICAgICAgICAgIHJldHVybiBmYWxzZTsKPiArICAgICAgIH0KPiArCj4gKyAg
ICAgICByZXR1cm4gdHJ1ZTsKPiArfQo+ICsKPiArc3RhdGljIGJvb2wgcmltdF9ub2RlX2FycmF5
X3ZhbGlkKHN0cnVjdCBhY3BpX3JpbXRfbm9kZSAqbm9kZSwgdTMyIG9mZnNldCwKPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgdTMyIGNvdW50LCBzaXplX3QgZWxlbV9zaXplLAo+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplX3QgbWluX29mZnNldCwgY29u
c3QgY2hhciAqbmFtZSkKPiArewo+ICsgICAgICAgc2l6ZV90IGJ5dGVzOwo+ICsKPiArICAgICAg
IGlmICghY291bnQpCj4gKyAgICAgICAgICAgICAgIHJldHVybiB0cnVlOwo+ICsKPiArICAgICAg
IGlmIChvZmZzZXQgPCBtaW5fb2Zmc2V0IHx8IG9mZnNldCA+IG5vZGUtPmxlbmd0aCB8fAo+ICsg
ICAgICAgICAgIGNoZWNrX211bF9vdmVyZmxvdyhjb3VudCwgZWxlbV9zaXplLCAmYnl0ZXMpIHx8
Cj4gKyAgICAgICAgICAgYnl0ZXMgPiBub2RlLT5sZW5ndGggLSBvZmZzZXQpIHsKPiArICAgICAg
ICAgICAgICAgcHJfZXJyKEZXX0JVRyAiSW52YWxpZCAlcyBpbiBSSU1UIG5vZGUgdHlwZSAldVxu
IiwgbmFtZSwKPiArICAgICAgICAgICAgICAgICAgICAgIG5vZGUtPnR5cGUpOwo+ICsgICAgICAg
ICAgICAgICByZXR1cm4gZmFsc2U7Cj4gKyAgICAgICB9Cj4gKwo+ICsgICAgICAgcmV0dXJuIHRy
dWU7Cj4gK30KPiArCj4gK3N0YXRpYyBib29sIHJpbXRfbm9kZV9kYXRhX3ZhbGlkKHN0cnVjdCBh
Y3BpX3JpbXRfbm9kZSAqbm9kZSkKPiArewo+ICsgICAgICAgc2l6ZV90IGRhdGFfb2Zmc2V0ID0g
c2l6ZW9mKCpub2RlKTsKPiArCj4gKyAgICAgICBzd2l0Y2ggKG5vZGUtPnR5cGUpIHsKPiArICAg
ICAgIGNhc2UgQUNQSV9SSU1UX05PREVfVFlQRV9JT01NVTogewo+ICsgICAgICAgICAgICAgICBz
dHJ1Y3QgYWNwaV9yaW10X2lvbW11ICppb21tdTsKPiArCj4gKyAgICAgICAgICAgICAgIGlmICgh
cmltdF9ub2RlX2hhc19kYXRhKG5vZGUsIHNpemVvZigqaW9tbXUpKSkKPiArICAgICAgICAgICAg
ICAgICAgICAgICByZXR1cm4gZmFsc2U7Cj4gKwo+ICsgICAgICAgICAgICAgICBpb21tdSA9IChz
dHJ1Y3QgYWNwaV9yaW10X2lvbW11ICopbm9kZS0+bm9kZV9kYXRhOwo+ICsgICAgICAgICAgICAg
ICByZXR1cm4gcmltdF9ub2RlX2FycmF5X3ZhbGlkKG5vZGUsIGlvbW11LT5pbnRlcnJ1cHRfd2ly
ZV9vZmZzZXQsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
aW9tbXUtPm51bV9pbnRlcnJ1cHRfd2lyZXMsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgc2l6ZW9mKHN0cnVjdCBhY3BpX3JpbXRfaW9tbXVfd2lyZV9nc2kp
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRhdGFfb2Zm
c2V0ICsgc2l6ZW9mKCppb21tdSksCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgImludGVycnVwdCB3aXJlIGFycmF5Iik7Cj4gKyAgICAgICB9Cj4gKyAgICAg
ICBjYXNlIEFDUElfUklNVF9OT0RFX1RZUEVfUENJRV9ST09UX0NPTVBMRVg6IHsKPiArICAgICAg
ICAgICAgICAgc3RydWN0IGFjcGlfcmltdF9wY2llX3JjICpwY2lfcmM7Cj4gKwo+ICsgICAgICAg
ICAgICAgICBpZiAoIXJpbXRfbm9kZV9oYXNfZGF0YShub2RlLCBzaXplb2YoKnBjaV9yYykpKQo+
ICsgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBmYWxzZTsKPiArCj4gKyAgICAgICAgICAg
ICAgIHBjaV9yYyA9IChzdHJ1Y3QgYWNwaV9yaW10X3BjaWVfcmMgKilub2RlLT5ub2RlX2RhdGE7
Cj4gKyAgICAgICAgICAgICAgIHJldHVybiByaW10X25vZGVfYXJyYXlfdmFsaWQobm9kZSwgcGNp
X3JjLT5pZF9tYXBwaW5nX29mZnNldCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBwY2lfcmMtPm51bV9pZF9tYXBwaW5ncywKPiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2Yoc3RydWN0IGFjcGlfcmltdF9pZF9t
YXBwaW5nKSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBk
YXRhX29mZnNldCArIHNpemVvZigqcGNpX3JjKSwKPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAiSUQgbWFwcGluZyBhcnJheSIpOwo+ICsgICAgICAgfQo+ICsg
ICAgICAgY2FzZSBBQ1BJX1JJTVRfTk9ERV9UWVBFX1BMQVRfREVWSUNFOiB7Cj4gKyAgICAgICAg
ICAgICAgIHN0cnVjdCBhY3BpX3JpbXRfcGxhdGZvcm1fZGV2aWNlICpwbGF0Owo+ICsgICAgICAg
ICAgICAgICBzaXplX3QgbmFtZV9lbmQ7Cj4gKwo+ICsgICAgICAgICAgICAgICBpZiAoIXJpbXRf
bm9kZV9oYXNfZGF0YShub2RlLCBzaXplb2YoKnBsYXQpKSkKPiArICAgICAgICAgICAgICAgICAg
ICAgICByZXR1cm4gZmFsc2U7Cj4gKwo+ICsgICAgICAgICAgICAgICBwbGF0ID0gKHN0cnVjdCBh
Y3BpX3JpbXRfcGxhdGZvcm1fZGV2aWNlICopbm9kZS0+bm9kZV9kYXRhOwo+ICsgICAgICAgICAg
ICAgICBpZiAoIXJpbXRfbm9kZV9hcnJheV92YWxpZChub2RlLCBwbGF0LT5pZF9tYXBwaW5nX29m
ZnNldCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcGxhdC0+
bnVtX2lkX21hcHBpbmdzLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBzaXplb2Yoc3RydWN0IGFjcGlfcmltdF9pZF9tYXBwaW5nKSwKPiArICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZGF0YV9vZmZzZXQgKyBzaXplb2YoKnBsYXQp
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAiSUQgbWFwcGlu
ZyBhcnJheSIpKQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBmYWxzZTsKPiArCj4g
KyAgICAgICAgICAgICAgIG5hbWVfZW5kID0gcGxhdC0+bnVtX2lkX21hcHBpbmdzID8gcGxhdC0+
aWRfbWFwcGluZ19vZmZzZXQgOgo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgbm9kZS0+bGVuZ3RoOwo+ICsgICAgICAgICAgICAgICBpZiAobmFt
ZV9lbmQgPD0gZGF0YV9vZmZzZXQgKyBzaXplb2YoKnBsYXQpIHx8Cj4gKyAgICAgICAgICAgICAg
ICAgICAhbWVtY2hyKHBsYXQtPmRldmljZV9uYW1lLCAnXDAnLAo+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICBuYW1lX2VuZCAtIGRhdGFfb2Zmc2V0IC0gc2l6ZW9mKCpwbGF0KSkpIHsKPiAr
ICAgICAgICAgICAgICAgICAgICAgICBwcl9lcnIoRldfQlVHICJJbnZhbGlkIGRldmljZSBuYW1l
IGluIFJJTVQgbm9kZVxuIik7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNl
Owo+ICsgICAgICAgICAgICAgICB9Cj4gKwo+ICsgICAgICAgICAgICAgICByZXR1cm4gdHJ1ZTsK
PiArICAgICAgIH0KPiArICAgICAgIGRlZmF1bHQ6Cj4gKyAgICAgICAgICAgICAgIHJldHVybiBm
YWxzZTsKPiArICAgICAgIH0KPiArfQo+ICsKPiAgLyoqCj4gICAqIHJpbXRfc2V0X2Z3bm9kZSgp
IC0gQ3JlYXRlIHJpbXRfZndub2RlIGFuZCB1c2UgaXQgdG8gcmVnaXN0ZXIKPiAgICogICAgICAg
ICAgICAgICAgICAgIGlvbW11IGRhdGEgaW4gdGhlIHJpbXRfZndub2RlX2xpc3QKPiBAQCAtMTA3
LDYgKzIwMiw5IEBAIHN0YXRpYyBhY3BpX3N0YXR1cyByaW10X21hdGNoX25vZGVfY2FsbGJhY2so
c3RydWN0IGFjcGlfcmltdF9ub2RlICpub2RlLAo+ICAgICAgICAgYWNwaV9zdGF0dXMgc3RhdHVz
ID0gQUVfTk9UX0ZPVU5EOwo+ICAgICAgICAgc3RydWN0IGRldmljZSAqZGV2ID0gY29udGV4dDsK
Pgo+ICsgICAgICAgaWYgKCFyaW10X25vZGVfZGF0YV92YWxpZChub2RlKSkKPiArICAgICAgICAg
ICAgICAgcmV0dXJuIHN0YXR1czsKPiArCj4gICAgICAgICBpZiAobm9kZS0+dHlwZSA9PSBBQ1BJ
X1JJTVRfTk9ERV9UWVBFX0lPTU1VKSB7Cj4gICAgICAgICAgICAgICAgIHN0cnVjdCBhY3BpX3Jp
bXRfaW9tbXUgKmlvbW11X25vZGUgPSAoc3RydWN0IGFjcGlfcmltdF9pb21tdSAqKSZub2RlLT5u
b2RlX2RhdGE7Cj4KPiBAQCAtMjg1LDYgKzM4Myw5IEBAIHN0YXRpYyBib29sIHJpbXRfcGNpZV9y
Y19zdXBwb3J0c19hdHMoc3RydWN0IGFjcGlfcmltdF9ub2RlICpub2RlKQo+ICB7Cj4gICAgICAg
ICBzdHJ1Y3QgYWNwaV9yaW10X3BjaWVfcmMgKnBjaV9yYzsKPgo+ICsgICAgICAgaWYgKCFyaW10
X25vZGVfZGF0YV92YWxpZChub2RlKSkKPiArICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNlOwo+
ICsKPiAgICAgICAgIHBjaV9yYyA9IChzdHJ1Y3QgYWNwaV9yaW10X3BjaWVfcmMgKilub2RlLT5u
b2RlX2RhdGE7Cj4gICAgICAgICByZXR1cm4gcGNpX3JjLT5mbGFncyAmIEFDUElfUklNVF9QQ0lF
X0FUU19TVVBQT1JURUQ7Cj4gIH0KPiBAQCAtMzQwLDYgKzQ0MSw5IEBAIHN0YXRpYyBzdHJ1Y3Qg
YWNwaV9yaW10X25vZGUgKnJpbXRfbm9kZV9nZXRfaWQoc3RydWN0IGFjcGlfcmltdF9ub2RlICpu
b2RlLAo+ICAgICAgICAgc3RydWN0IGFjcGlfcmltdF9pZF9tYXBwaW5nICptYXA7Cj4gICAgICAg
ICBzdHJ1Y3QgYWNwaV9yaW10X25vZGUgKnBhcmVudDsKPgo+ICsgICAgICAgaWYgKGluZGV4IDwg
MCB8fCAhcmltdF9ub2RlX2RhdGFfdmFsaWQobm9kZSkpCj4gKyAgICAgICAgICAgICAgIHJldHVy
biBOVUxMOwo+ICsKPiAgICAgICAgIGlmIChub2RlLT50eXBlID09IEFDUElfUklNVF9OT0RFX1RZ
UEVfUENJRV9ST09UX0NPTVBMRVgpIHsKPiAgICAgICAgICAgICAgICAgcGNpX25vZGUgPSAoc3Ry
dWN0IGFjcGlfcmltdF9wY2llX3JjICopJm5vZGUtPm5vZGVfZGF0YTsKPiAgICAgICAgICAgICAg
ICAgaWRfbWFwcGluZ19vZmZzZXQgPSBwY2lfbm9kZS0+aWRfbWFwcGluZ19vZmZzZXQ7Cj4gQEAg
LTM5MSw2ICs0OTUsOSBAQCBzdGF0aWMgc3RydWN0IGFjcGlfcmltdF9ub2RlICpyaW10X25vZGVf
bWFwX2lkKHN0cnVjdCBhY3BpX3JpbXRfbm9kZSAqbm9kZSwKPiAgICAgICAgICAgICAgICAgaW50
IGksIHJjID0gMDsKPiAgICAgICAgICAgICAgICAgdTMyIG1hcF9pZCA9IGlkOwo+Cj4gKyAgICAg
ICAgICAgICAgIGlmICghcmltdF9ub2RlX2RhdGFfdmFsaWQobm9kZSkpCj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgZ290byBmYWlsX21hcDsKPiArCj4gICAgICAgICAgICAgICAgIGlmIChSSU1U
X1RZUEVfTUFTSyhub2RlLT50eXBlKSAmIHR5cGVfbWFzaykgewo+ICAgICAgICAgICAgICAgICAg
ICAgICAgIGlmIChpZF9vdXQpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAqaWRf
b3V0ID0gaWQ7Cj4gLS0KPgoKTFRHTSwKClRoYW5rcyEKUmV2aWV3ZWQtYnk6IFN1bmlsIFYgTCA8
c3VuaWx2bEBvc3MucXVhbGNvbW0uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yaXNjdgo=
