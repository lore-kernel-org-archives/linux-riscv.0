Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C001606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 15:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b3Mmcn3l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FxTPE9LC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lm4qsbaTQ/hsVehOkURGXVZ8Vw3MOOte7Li1fsWmRXU=; b=b3Mmcn3loZ3Ssw23tUxFqfcqc+
	d6COPznl4icVxuh7gCm5E61ENxQNl1jkDaN6uvCycCttTRy4BRLpUwW75xq0BoKABzXy87C2roYkK
	2h4yNXYI29mAAFiegTiWni5QpApIm1AVYz2NxU8c5TanTpQNDKkIwv44oV2qObs+BVes8l57ejKV/
	g9KZyk3DPqmB6h/ZWUDGwyb846xifmaUeXz2o1avlEXQfP8s/5TVpJvOVgwKkwbuT8lqg/J1aBIIl
	V38ym5HEzAgEx6KnVK9PpCVARbA/cd7iL0PAiDuiG5OMOp867ijxmpH9sCvKDjAXC1x0e5lEXttyA
	OGPfg02Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2XW-000000019bk-12I7;
	Fri, 11 Dec 2026 15:28:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2XR-000000019aM-3p7a
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 15:28:05 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvggr2837533
	for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 15:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=; b=aKLO8gb3w7bvZ2VU
	kM+5PI+PieeG5mIFXweTxB8zKbo5UDQWcyaA6XCnf/WZWkL82/GasJ/2Uf4cFmMJ
	D64Q/W8xTAOeakpOHCIZyj32NVIbP+aPdFcs4lYahtmgaLaNWc2aq64i+bb/eQDh
	QDnygunavWQSn0VYL2c9oLyKtG5jFg5MCtouP0QxAUAsGglBAEsbMwoWr3PlwrdM
	xGooqIlcJUxBYhr0lFmyeNQ5a5GdpaC52YBSzyjjr7PhOOc2eBHUOgj5+P3TRNrW
	BhSy3nCWpSoycdYAWVU267XdhIiVpyXPrluQa+4VE5D9sbEIz/YYtb12bsC39MDh
	oLY26Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uuxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 15:28:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so853940241.2
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 07:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002880; cv=none;
        d=google.com; s=arc-20260327;
        b=jjeOT2cgF8w2d1IoxKTTS579qRmKFhMQopoTgJnXzlv8wJc6Gl+GVkqWVvbVFIbwdl
         CrNB0Az5Id2YjpSiDubcsEgEJ3c3QbNrq7jKzXKPXLzmSAP6SrNXYfsfxZzTbclLFxz7
         RjP3Ha2Hge7eF7gUOes2fHh1sL1NxnK9TciJoPCyv6/bcLFhymv4fTZdCSPnKMlgYIN/
         Wd+AAnysjhD9o6ibgBcCabVqzQ7DXv1OXa2PavyTW3cc2vF3gjUDVC3GMu/VQHz0O9Aa
         9PfTNNa9QZbvZQsYRJ/erJuazIw6DDu1+hIFGM46Erzp6D6RikRpIs+1JpTtA6kAEWnG
         BlXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        fh=MUK1lBSdBDFbrocRwgrF3U8d6TNzAXz/bfK/MJnrFF8=;
        b=qL0GLSBKi6Nwkj+lA6VQfd+aTH+g/XeR4OM5KI/ucnUWLo/Yc7uBXyWO7rfhK4tW+o
         1HRDaipo5pHcyLYtoqTkYGY8o8sI6YMj4jXcmdyUEl376WesjmEVdGogrWoIeUq6L2pB
         tCGBTFRo/ANuRF8oKDeHvDlPNUYoWafsJcqtfDJz5jmFvG77E9eDfC1JKNJI0B2FQQ74
         8+We0mXN6MZ6HXJqO0LrGLrLiM/hi/I+7tLdPdeP1BJRLVaLsxY8Kz9Nc4Us2V/S+Mcv
         SpZ+Ybesfp0kfWXNkxsuqrxPJ6SDnb7t0cRIdXAQNuCYA0Sql/1o+ME4DCAYWbp8RIwc
         LBuQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002880; x=1797607680; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=FxTPE9LCSHvjb3hv0Fmx/AHyBgDw+C9kK+6XFpv00zoYP8NjMZaoE5EcDuQ8FWbLPX
         EDJa/g0ZpHxf0goGfU5U2OiSAzvD5+n7hNdqyy2bGjWGJow2u6io4JNO/f0H9D/+zmrY
         FZtyH6sChxsWQbcNX4Fvr6LjNkV/2BCWhGGRhb3WLka7w1K0uqBJx6XjNsA7dxnTeH5C
         EDvQPNrpfXrtaLFm1wSrEZnSYw+zdhu8WcXFpXIOJWEKIgyklGLKKSy+AGikiaFy1v7g
         aFBkIyeq26t/pLlyNx3Cvm8oZmY706AhmDc0GsEmTbjxuMehgv/Gx/EbL2NrLgyv4EVK
         TdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002880; x=1797607680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=M8zOj2eodRKqcykepL6asfdZIJbuyXN7f/gQaWOmCb4tviszWh0rvmCVF1SF//eLcw
         UxgZLUGiXHWXIG4R9Tkl++U4uYzTV2iXXJUECCj1eBcpO5bD78qBawEwoRY81VmquJDB
         1MWqLDk2f7EvhTTcPQqvBEAke7tF7Tp/qEYvQwm+nbAN26WqeFM1XZW43HcyKDzExROX
         7EMV3pyuI3kkuQfwsuGZCITQJMRnC0llVsPxfP3ewRIXt7dGGAgEJ/bOwddVZq8gN5mJ
         tp7Z34yQmXak1XcRahoH01aV7OJq1M2X8boT0QgH2Ndbx52K6HlXDg+Pdvkky2U54eVB
         HtyQ==
X-Forwarded-Encrypted: i=1; AL+hErFs1i9mLuoTJpGcOghRGimTEg/eNQFqoqd8KuS3drAB96xZqo/utoNT78faxXAZzdTPwGv/s3z+rJxi8w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHTCkwmwdooTOyTqqPpHwGvI1ZBzkofznDuld0IdrcrcC2PceE1
	0+82UdXSBnGNMMNa8Ha6hgjzfw7biDJHi+4I+XF6fzRAJPJjy/ctXYVRPWasg2K3Op55RYXNCdw
	6qbnqFf7mMB8RBILfsta/Fxhqf6qV1D2U+yRvScKmSbTLCnTfoI1nR/arSoq+V0U/db7HX8u2fH
	asHHPHUISL5g9osHVN7f+1Q5slfNJsuUZ1WV2RLXk+udwflA==
X-Gm-Gg: AZFdTZfvLEfEQiZyPy1+yEAPKY2+APPhN/9PrZo00CB2PdosvOiCdXw7uzMv7YBLoJK
	CMAOIY5uYWqSJ1YNnLQSltd2p/v5CeM5C1fEtiU955V9jkQXXFnD68FPojI6W1Z9giXQD2QEn43
	9jBG6mnmev91R6Dp55Xw5x0qwOeSsioGF5ENNKEXtFMOpqlPUZNQU30HINR1tHtI+hHTyD
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id ada2fe7eead31-7db732f4650mr2369804137.30.1797002880312;
        Fri, 11 Dec 2026 07:28:00 -0800 (PST)
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id
 ada2fe7eead31-7db732f4650mr2369776137.30.1797002879850; Fri, 11 Dec 2026
 07:27:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
In-Reply-To: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:45 +0100
X-Gm-Features: Aa3M54po9aABrh4-OFEOcf2jgB1SAqqrrORnqnfJMz_dlb--KWMkYPCuyvwNfEo
Message-ID: <CAPx+jO8rW_9nTO=Xf6+UdUhsyQic3TtQesPiMw6N9QbjuQmE1A@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: spacemit: Suppress driver bind interface
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXy/TWwG/wY8Kd
 fnT/tMC3Emit74fxqSCH+IpHVgAGF8o3LfK63+GWcd29ylFm8XjJud9k0VcYPjti7PvaLVLPx+u
 qG7Zrk8iDBztwmL/1DOg58Oo367U35skWAFdYiAXI5DjASpnwZPBrmks76O1g2D9ZN1qmiEyggd
 zH99k13yhSaI5lzz47HohPbCHp1ari74gW3oXdhgE1JSwdodlnHcptBXdrwfdPT571ysL/Fm8Cw
 gxiGmfL0QpsZlVhbLSd9TMNKiYP9U0neKTewFAoWgmklrLAFEOJefDF1np0ToCHnYJx6VeMZ5fv
 aStatOFHvtqIwYmrEkX/L0dr9TIltDFVQVY3Y/kPiCTPazUPllhhuCHOxxwi8jYN8Qgr2rQO72s
 EzoKfnZdTRIaTVhtK7m/7V+L/zynlTuK6ZkHzS6I8A3zuA/BuM0NbEYbVmhDVdrCY19BPHMQA7W
 FtIQV92MsWwAy/nCKkg==
X-Proofpoint-GUID: EmMiHZNFws6zrTlIuoaweFfB8iQCVlev
X-Proofpoint-ORIG-GUID: EmMiHZNFws6zrTlIuoaweFfB8iQCVlev
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX6JGHLLMb76D0
 oY1QqP/s2CRJZqSfS6a4CL1wLZlh8vrL5/0EN+O7IX8C5T5BjWNxMhOQCToccnb0WAnLQHt9w09
 xlbt6oWsESXkOO2sAf6IfCJdIpHHGBs=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1681 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=6GS0Gx379cQHF4yyJ1wA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072801_952410_AA62509E 
X-CRM114-Status: GOOD (  16.92  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMDoyNeKAr0FNIFlpeHVuIExhbiA8ZGxhbkBrZXJuZWwu
b3JnPiB3cm90ZToKPgo+IERpc2FibGUgdGhlIHVuYmluZC9iaW5kIGludGVyZmFjZSBmb3IgU3Bh
Y2VtaVQgcG1kb21haW4gZHJpdmVyLCBzbwo+IHRoZSBzeXNmcyBpbnRlcmZhY2Ugb2YKPiAgL3N5
cy9idXMvYXV4aWxpYXJ5L2RyaXZlcnMvc3BhY2VtaXRfcG1fZG9tYWlucy97YmluZCx1bmJpbmR9
Cj4gd2lsbCBub3QgYmUgZXhwb3NlZCB0byB1c2VyIHNwYWNlLiBJdCB3aWxsIGF2b2lkIGEga2Vy
bmVsIG9vcHMgd2hlbgo+IGFjY2VzcyBwbV9nZW5wZF9zdW1tYXJ5IGxhdGVyIGlmIGRldmljZSBk
ZXRhY2hlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IFlpeHVuIExhbiA8ZGxhbkBrZXJuZWwub3JnPgoK
QXBwbGllZCBmb3IgbmV4dCwgdGhhbmtzIQoKS2luZCByZWdhcmRzClVmZmUKCgo+IC0tLQo+IFBl
ciBkaXNjdXNzaW9uIGluIHRoaXMgdGhyZWFkWzFdLCBTdWdnZXN0ZWQgYnkgbWFpbnRhaW5lciB0
bwo+IGRpc2FibGUgdGhlIGJpbmQgaW50ZXJmYWNlLgo+Cj4gTGluazogaHR0cHM6Ly9wYXRjaC5t
c2dpZC5saW5rLzIwMjYxMTEyLTAxLXBtLWRldmljZS1saW5rLXYxLTEtODkzMmUwODYyMzc4QGtl
cm5lbC5vcmcgWzFdCj4gLS0tCj4gIGRyaXZlcnMvcG1kb21haW4vc3BhY2VtaXQvc3BhY2VtaXQt
cG0tZG9tYWlucy5jIHwgMyArKysKPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQo+
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcG1kb21haW4vc3BhY2VtaXQvc3BhY2VtaXQtcG0tZG9t
YWlucy5jIGIvZHJpdmVycy9wbWRvbWFpbi9zcGFjZW1pdC9zcGFjZW1pdC1wbS1kb21haW5zLmMK
PiBpbmRleCA5ZDc3ZDNmNGMxODIuLjhmM2Y5MDI3YjBkZiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJz
L3BtZG9tYWluL3NwYWNlbWl0L3NwYWNlbWl0LXBtLWRvbWFpbnMuYwo+ICsrKyBiL2RyaXZlcnMv
cG1kb21haW4vc3BhY2VtaXQvc3BhY2VtaXQtcG0tZG9tYWlucy5jCj4gQEAgLTQxNSw2ICs0MTUs
OSBAQCBzdGF0aWMgc3RydWN0IGF1eGlsaWFyeV9kcml2ZXIgc3BhY2VtaXRfcG1fZG9tYWluX2Ry
aXZlciA9IHsKPiAgICAgICAgIC5wcm9iZSAgICAgICAgICA9IHNwYWNlbWl0X3BtX2RvbWFpbl9w
cm9iZSwKPiAgICAgICAgIC5yZW1vdmUgICAgICAgICA9IHNwYWNlbWl0X3BtX2RvbWFpbl9yZW1v
dmUsCj4gICAgICAgICAuaWRfdGFibGUgICAgICAgPSBzcGFjZW1pdF9wbV9kb21haW5faWRzLAo+
ICsgICAgICAgLmRyaXZlciAgICAgICAgID0gewo+ICsgICAgICAgICAgICAgICAuc3VwcHJlc3Nf
YmluZF9hdHRycyA9IHRydWUsCj4gKyAgICAgICB9Cj4gIH07Cj4gIG1vZHVsZV9hdXhpbGlhcnlf
ZHJpdmVyKHNwYWNlbWl0X3BtX2RvbWFpbl9kcml2ZXIpOwo+Cj4KPiAtLS0KPiBiYXNlLWNvbW1p
dDogNmQxOGU0YzUwY2IwM2I0NWNkMzZlN2RkODM3YTUwMzA4OGExMDJkNAo+IGNoYW5nZS1pZDog
MjAyNjExMzAtMDQtazMtcG0tdW5saW5rLTQ0Mzk5ZWQyMTAwNAo+Cj4gQmVzdCByZWdhcmRzLAo+
IC0tCj4gWWl4dW4gTGFuIDxkbGFuQGtlcm5lbC5vcmc+Cj4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51
eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
