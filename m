Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B45606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 04:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFEnImD1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=syvqSctY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BWsbWtIgTMjLtxU4xWLUXdt6Z4ljwUW+sGy5fZrOLOM=; b=LFEnImD1AcNgT5Io2fBw7HjBDd
	+GpGE+LJI5fo143tOZOe3is2oB5h+DDbXBPRZMHa3p1zzwBc9aMJOv9O+sIEf1/fnRlwTH0hJF9j3
	bPNnxQPlo0mTIxaNxysUqdhGC2dE/5Ti2GjzQ7GPk0VJT58/dbK2h/5fEidlgcsuanTiInM4B58KI
	6hi7ml1v0c2ht5bOOpKOYuJyaVSqHavMzUr3cX6I+Yk54E/1fn5siiXgDETnJMZ3cMfk/aHoCkXi+
	mu21r0FS25SqM2wQhm5IJFC6wNWWTk7PEvTwT+5SN8PuYu3EMYAxvZOOg/Dt9BeJdls80uIlVSGmK
	uCNOIOLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePPk-00000001A11-3XTP;
	Fri, 18 Dec 2026 04:17:52 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePPh-00000001A0E-1JN5
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 04:17:51 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so129754f8f.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 20:17:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567467; cv=none;
        d=google.com; s=arc-20260327;
        b=qHJYhEzCLTQP2pkSx1ImzbLhwSY6QU+Ni7VTeXVs/0cYdH/Zxq7C9SrCJ8KM+sYrPo
         ptYo2z3Eyk5yx/qTelvd3+3bpsPh/ftKKECnlGhez4a0uNi5b5O9BVdZkZp1GsqrvhaH
         ZWvmNgQdvBZdyzwD/Y38s8TppEFC76Rpk6z+5FkhqlkkcqIMvg4im3azNQAf63vC8m6u
         x9Z9lJup5B6Ci/bMMHmyXb3FEeXfWM4+VebFcVB98a/N4x68kXqaUVK5zAdPnTfFV7D0
         vMvfs03O6XVUbF3AmcyNtCPtDN7h+DOrHV96iO7KWzzsDOmS8VfMghkbutp2VcQerOvf
         MJvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
        fh=RojzWlD/wZ3ff+3RgJQCKdx8jdh4PVe1GDX+yrS+0e4=;
        b=EwpN6rJWIvSSQDlfdp77dxsanZcFq2c9+LuFKTdbjyW5rgmwJDIg+ur2dmGl2Lw49F
         368fS1UsY/pbDzs80ql35SgWO+mrW9nSKuXlC6qWfO9QCFu9jl73ZADVIOx0Jv9VnG+w
         lURUusDVby716Eg2QlpUn5r8IC+AtQ58m0qxmcXl3qZAt+w7/EhNSx0a/jjoWHJWfnxn
         lxw7cgTov5b0K2y5Q5cGUieWxZfnQ4RrzPBq1hwogeK1j3w3Jjq5MnsGURratP8zArR3
         OUMwjFfkFAb0rpJRlLG3/qyLQDrhTAUX1hTXAjsO2ymD+UgR/tinSAHQyzmlnq3WhNkh
         CF5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797567467; x=1798172267; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
        b=syvqSctYyLiZsXIHIMJFNsKXroGwfBNRzNnK/6UW4Df1gyErrl8tTQ0lZXBt0citi+
         2m2sUsi/HA46v3DYdDV+Xrh7vyNanrfblh7sf1yYP5cXJn5LWeE5roRyM7FFXo1xgCD+
         P/sGV7rStb7OiSQJJtg/v3+s52pGj13Rh0eIdbIT6d9wN0G84jkU9q1Ey4S6Q4o4xM1K
         Fm/NSZmC2LGhscOurbhmU9rv/UiDATERNzgRgA1nWkf1TgKl1wTdRBN96M80l/Wmlpnh
         QVEHQeEGqaXfg3yFx6A82yeSFFJKhZqO/0LrhYJkyUbeHPVJqsUTiaRR8GoPMYFQpHhO
         Q+uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567467; x=1798172267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
        b=L4hr2wKq2Vfpa+twT5YhT0DSo6DhwTkqpDodW4HFZWXcZ5IRVD1Qa5WyW8dKXn+XSL
         rPP2kk24PG7HABzuJ+yYRiSqFvE38luczWXwaFQJeqYHIVduUueSmPrEZEpuukjhqWCA
         J5471HKkD5FRGnNuC76IxquRg7Y89O3zKSbNbfSIv5rlUoevxlRD6Dc6rA/GVZFl3YkL
         H+iM4qVzlX9GUYkBRtOL1aBBQG4ybAHtM6xpdllC/VV9FSXAcknU/TXakFXNsn6MariE
         6wBrouqqY8JNnqTuhlabyUEFz05ywyoGi8UrpOleneGw09d1KyUfS/Bt9h3EuaPwtC0A
         y3VA==
X-Forwarded-Encrypted: i=1; AL+hErGk9ZOMcDrtcST2zxp/hlfoy85Ec6VNXVUmKD2RDMVV+rK0nX6CXIWQb/Zgm9csUSqOqNcN/zMPIxI2gA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGnxOkkhlhX3esI9hFr3J5yVPQpRwibiJGoLuDXEunhS+QMmTE2
	HwqSMnmgNrXAvps/O961AzPSf+uEA2N7/RuTzehM+c3+IEngWROxr8ePAdHi+gt7XXMitGf/Aqz
	HtAVZ2eVvpyYE8COZfg5qxVsypkGRYNzmpSaNudfPIQ==
X-Gm-Gg: AZFdTZetcSspRoLqm8zHwIqbWR7zujA6Sb/29KBwoqJjwgmLC8SQ34lkC0bQE9kK4+l
	2ySEgl69khgUUA4FsB3AlG4ZZEzUsb0cFgsU5rgAhtf7e1kgp5u0vLfksTIq44gxFP5qeq4MI6q
	DYPJgArWaAayXHFL8r5Dux3o0ztt0ANLP5CWKVjpmieiA3UaqnFkcg8s5WTZrd2Zz9iCTok6Gg+
	UTYDEVPRCl1rBsctfS62NzYqizWwAx0BMULv3uDBADcRQoOpDmg44eQSiS76InsQWjLAdfinDjU
	V2nfd8Ff2At+B3D+Sf2lA5WfdfkSkUko5q1b5GRn68yOwrfC2Jcvn4yBxKNzOEoMPHi7uUAkZkY
	5YfbfCusOtZ8n4YzQHdCq/yX6PLuWQ2rrnaNiRXGdVqTkmZwQWhWoKDuG/aeVCcA8LOEkOSSEUI
	EVCdZQrJCHRttfAiOzrsKKBnqFts4tERbSmujsa0T7593m+M6dX++vQz3610LyHO+apZEP093I/
	KDQ
X-Received: by 2002:a5d:658b:0:b0:49b:f7e8:6f3d with SMTP id
 ffacd0b85a97d-4eb8483b2cfmr7826720f8f.18.1797567467132; Thu, 17 Dec 2026
 20:17:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0eMyQ@mail.gmail.com>
In-Reply-To: <CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0eMyQ@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 09:47:36 +0530
X-Gm-Features: Aa3M54rOeLJc0I_MXO1aRNAuLdXrI86LSGfwUrxxqDtI7Iiw37fh2YmKSwl7_wk
Message-ID: <CAAhSdy3YBmenf7tOkibo_JgUu2vaiZHz7Aaxx7h1AOj9ppYyrA@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/riscv changes for 7.5
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, 
	"KVM RISC-V (KVM/riscv)" <kvm-riscv@lists.infradead.org>, KVM General <kvm@vger.kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_201749_388512_C3C2D3DE 
X-CRM114-Status: GOOD (  17.48  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGFvbG8sCgpPbiBUaHUsIERlYyAxNywgMjAyNiBhdCA2OjM04oCvUE0gQW51cCBQYXRlbCA8
YW51cEBicmFpbmZhdWx0Lm9yZz4gd3JvdGU6Cj4KPiBIaSBQYW9sbywKPgo+IFRoaXMgdGltZSB3
ZSBoYXZlIHF1aXRlIGEgZmV3IEctc3RhZ2UgYW5kIFRMQiByZWxhdGVkCj4gZml4ZXMgYW5kIGlt
cHJvdmVtZW50cy4KPgo+IEZvbGxvd2luZyBpcyB0aGUgZnVsbCBsaXN0IG9mIEtWTSBSSVNDLVYg
Y2hhbmdlcyBmb3IgNy41Ogo+IDEpIEFnZSBHLXN0YWdlIFBURXMgbG9ja2xlc3NseQo+IDIpIFhB
cnJheSBiYXNlZCBoYXJ0LXRvLXZDUFUgbWFwcGluZyBmb3IgZmFzdGVyIE1TSSBpbmplY3Rpb24K
PiAzKSBSZWRpcmVjdCBtaXNhbGlnbmVkIE1NSU8gZmF1bHQgdG8gZ3Vlc3QKPiA0KSBDb252ZXJ0
IElNU0lDIHZzZmlsZV9sb2NrIHRvIGEgcmF3IHNwaW5sb2NrIGZvciBSVAo+IDUpIExlc3NlbiBz
dGVhbCB0aW1lIHVwZGF0ZSBvdmVyaGVhZAo+IDYpIE9ubHkgZmFzdC1wYXRoIGRpcnR5LWxvZyB3
cml0ZSBmYXVsdHMgb24gaG9zdC13cml0YWJsZSBsZWFmIFBURXMKPiA3KSBSdW4gdkNQVSB0aW1l
ciBjYWxsYmFja3MgaW4gaGFyZGlycSBjb250ZXh0IG9uIFJUCj4gOCkgQWNjb3VudCBHLXN0YWdl
IHBhZ2UgdGFibGUgbWVtb3J5Cj4gOSkgU2FuaXRpemUgVExCIG9uIGJvdGggcHJldmlvdXMgYW5k
IG5leHQgaG9zdCBDUFUKPiAxMCkgSW50cm9kdWNlIGdzdGFnZSBUTEIgZmx1c2ggYW5kIHlpZWxk
IGNhbGxiYWNrcwo+Cj4gUGxlYXNlIHB1bGwuCj4KPiBSZWdhcmRzLAo+IEFudXAKPgo+IFRoZSBm
b2xsb3dpbmcgY2hhbmdlcyBzaW5jZSBjb21taXQgMjkyYWM5YjY5M2ZhMGNjYjU0MWFiYjU0YzYw
YTg1MDc1MDdjZTM2NDoKPgo+ICAgTGludXggNy40LXJjNiAoMjAyNi0xMi0wNiAxNDozMzo1NiAt
MDgwMCkKPgo+IGFyZSBhdmFpbGFibGUgaW4gdGhlIEdpdCByZXBvc2l0b3J5IGF0Ogo+Cj4gICBo
dHRwczovL2dpdGh1Yi5jb20va3ZtLXJpc2N2L2xpbnV4LmdpdCB0YWdzL2t2bS1yaXNjdi03LjUt
MQo+Cj4gZm9yIHlvdSB0byBmZXRjaCBjaGFuZ2VzIHVwIHRvIDExM2JlNThkY2Y5ODFjMWY1MDIz
MmViODA4YjI0MmQyYmQ5NmJjNTA6Cj4KPiAgIFJJU0MtVjogS1ZNOiBVc2UgY29uZF9yZXNjaGVk
X3J3bG9ja193cml0ZSgpIGluCj4ga3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9hbGwoKSAoMjAyNi0x
Mi0xNyAxNTozOTozMyArMDUzMCkKPgo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiBLVk0vcmlzY3YgY2hhbmdlcyBmb3Ig
Ny41Cj4KPiAtIEFnZSBHLXN0YWdlIFBURXMgbG9ja2xlc3NseQo+IC0gWEFycmF5IGJhc2VkIGhh
cnQtdG8tdkNQVSBtYXBwaW5nIGZvciBmYXN0ZXIgTVNJIGluamVjdGlvbgo+IC0gUmVkaXJlY3Qg
bWlzYWxpZ25lZCBNTUlPIGZhdWx0IHRvIGd1ZXN0Cj4gLSBDb252ZXJ0IElNU0lDIHZzZmlsZV9s
b2NrIHRvIGEgcmF3IHNwaW5sb2NrIGZvciBSVAo+IC0gTGVzc2VuIHN0ZWFsIHRpbWUgdXBkYXRl
IG92ZXJoZWFkCj4gLSBPbmx5IGZhc3QtcGF0aCBkaXJ0eS1sb2cgd3JpdGUgZmF1bHRzIG9uIGhv
c3Qtd3JpdGFibGUgbGVhZiBQVEVzCj4gLSBSdW4gdkNQVSB0aW1lciBjYWxsYmFja3MgaW4gaGFy
ZGlycSBjb250ZXh0IG9uIFJUCj4gLSBBY2NvdW50IEctc3RhZ2UgcGFnZSB0YWJsZSBtZW1vcnkK
PiAtIFNhbml0aXplIFRMQiBvbiBib3RoIHByZXZpb3VzIGFuZCBuZXh0IGhvc3QgQ1BVCj4gLSBJ
bnRyb2R1Y2UgZ3N0YWdlIFRMQiBmbHVzaCBhbmQgeWllbGQgY2FsbGJhY2tzCj4KPiAtLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
Cj4gQW51cCBQYXRlbCAoNCk6Cj4gICAgICAgUklTQy1WOiBLVk06IENvbnZlcnQgSU1TSUMgdnNm
aWxlX2xvY2sgdG8gYSByYXcgc3BpbmxvY2sKPiAgICAgICBSSVNDLVY6IEtWTTogU2FuaXRpemUg
VExCIG9uIGJvdGggcHJldmlvdXMgYW5kIG5leHQgaG9zdCBDUFUKPiAgICAgICBSSVNDLVY6IEtW
TTogSW50cm9kdWNlIGdzdGFnZSBUTEIgZmx1c2ggYW5kIHlpZWxkIGNhbGxiYWNrcwo+ICAgICAg
IFJJU0MtVjogS1ZNOiBVc2UgY29uZF9yZXNjaGVkX3J3bG9ja193cml0ZSgpIGluCj4ga3ZtX3Jp
c2N2X2dzdGFnZV91bm1hcF9hbGwoKQo+Cj4gQmlsbFhpYW5nICgxKToKPiAgICAgICByaXNjdjog
S1ZNOiBBZGQgaGFydC10by12Q1BVIG1hcHBpbmcgZm9yIGZhc3RlciBNU0kgaW5qZWN0aW9uCj4K
PiBLb2ljaGlybyBEZW4gKDQpOgo+ICAgICAgIFJJU0MtVjogS1ZNOiBPcmRlciB3cml0ZXMgdG8g
dGhlIFNCSSBTVEEgc2hhcmVkIHN0cnVjdHVyZQo+ICAgICAgIFJJU0MtVjogS1ZNOiBCYXRjaCB1
c2VyIGFjY2Vzc2VzIHdoZW4gdXBkYXRpbmcgc3RlYWwgdGltZQo+ICAgICAgIFJJU0MtVjogS1ZN
OiBTa2lwIHN0ZWFsLXRpbWUgdXBkYXRlcyB3aGVuIHJ1bl9kZWxheSBpcyB1bmNoYW5nZWQKPiAg
ICAgICBSSVNDLVY6IEtWTTogUnVuIHZDUFUgdGltZXIgY2FsbGJhY2tzIGluIGhhcmRpcnEgY29u
dGV4dCBvbiBSVAo+Cj4gU2V1bmdKdSBDaGVvbiAoNik6Cj4gICAgICAgS1ZNOiByaXNjdjogQWdl
IGFsbCBHLXN0YWdlIFBURXMgaW4gYSBHRk4gcmFuZ2UKPiAgICAgICBLVk06IHJpc2N2OiBSZWFk
IEctc3RhZ2UgUFRFcyBvbmNlIHdoZW4gd2Fsa2luZyBwYWdlIHRhYmxlcwo+ICAgICAgIEtWTTog
cmlzY3Y6IFdyaXRlLXByb3RlY3QgRy1zdGFnZSBQVEVzIGF0b21pY2FsbHkKPiAgICAgICBLVk06
IHJpc2N2OiBGcmVlIEctc3RhZ2UgcGFnZSB0YWJsZXMgYWZ0ZXIgYW4gUkNVIGdyYWNlIHBlcmlv
ZAo+ICAgICAgIEtWTTogcmlzY3Y6IEFnZSBHLXN0YWdlIFBURXMgbG9ja2xlc3NseQo+ICAgICAg
IEtWTTogcmlzY3Y6IE9ubHkgZmFzdC1wYXRoIGRpcnR5LWxvZyB3cml0ZSBmYXVsdHMgb24gaG9z
dC13cml0YWJsZSBsZWF2ZXMKPgo+IFRhbiBDaGkgKDEpOgo+ICAgICAgIFJJU0MtVjogS1ZNOiBB
Y2NvdW50IEctc3RhZ2UgcGFnZSB0YWJsZSBtZW1vcnkKPgo+IFlpY29uZyBZYW5nICgxKToKPiAg
ICAgICBSSVNDLVY6IEtWTTogUmVkaXJlY3QgbWlzYWxpZ25lZCBNTUlPIGZhdWx0IHRvIGd1ZXN0
Cj4KPiAgRG9jdW1lbnRhdGlvbi9hZG1pbi1ndWlkZS9jZ3JvdXAtdjIucnN0IHwgICA0ICstCj4g
IERvY3VtZW50YXRpb24vZmlsZXN5c3RlbXMvcHJvYy5yc3QgICAgICB8ICAgMiArLQo+ICBhcmNo
L3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV9haWEuaCAgICAgICAgfCAgIDQgKwo+ICBhcmNoL3Jpc2N2
L2luY2x1ZGUvYXNtL2t2bV9nc3RhZ2UuaCAgICAgfCAgMTcgKysrLQo+ICBhcmNoL3Jpc2N2L2lu
Y2x1ZGUvYXNtL2t2bV9ob3N0LmggICAgICAgfCAgIDQgKwo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUv
YXNtL2t2bV92Y3B1X2luc24uaCAgfCAgIDQgKy0KPiAgYXJjaC9yaXNjdi9rdm0vS2NvbmZpZyAg
ICAgICAgICAgICAgICAgIHwgICAxICsKPiAgYXJjaC9yaXNjdi9rdm0vYWlhX2RldmljZS5jICAg
ICAgICAgICAgIHwgIDU0ICsrKysrKy0tLS0tCj4gIGFyY2gvcmlzY3Yva3ZtL2FpYV9pbXNpYy5j
ICAgICAgICAgICAgICB8ICA4MiArKysrKysrKy0tLS0tLS0tCj4gIGFyY2gvcmlzY3Yva3ZtL2dz
dGFnZS5jICAgICAgICAgICAgICAgICB8IDE1OSArKysrKysrKysrKysrKysrKysrKysrKystLS0t
LS0tLQo+ICBhcmNoL3Jpc2N2L2t2bS9tbXUuYyAgICAgICAgICAgICAgICAgICAgfCAxMjEgKysr
KysrKysrKysrLS0tLS0tLS0tLS0tCj4gIGFyY2gvcmlzY3Yva3ZtL3RsYi5jICAgICAgICAgICAg
ICAgICAgICB8ICAyOSArKysrKy0KPiAgYXJjaC9yaXNjdi9rdm0vdmNwdS5jICAgICAgICAgICAg
ICAgICAgIHwgICAyICsKPiAgYXJjaC9yaXNjdi9rdm0vdmNwdV9leGl0LmMgICAgICAgICAgICAg
IHwgICA0ICstCj4gIGFyY2gvcmlzY3Yva3ZtL3ZjcHVfaW5zbi5jICAgICAgICAgICAgICB8ICAz
OCArKysrKystLQo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3NiaV9zdGEuYyAgICAgICAgICAgfCAg
NjggKysrKysrKystLS0tLS0KPiAgYXJjaC9yaXNjdi9rdm0vdmNwdV90aW1lci5jICAgICAgICAg
ICAgIHwgICA4ICstCj4gIGFyY2gvcmlzY3Yva3ZtL3ZtLmMgICAgICAgICAgICAgICAgICAgICB8
ICAgMyArCj4gIDE4IGZpbGVzIGNoYW5nZWQsIDM5NyBpbnNlcnRpb25zKCspLCAyMDcgZGVsZXRp
b25zKC0pCgpJIGhhZCByZWJhc2VkIG9mIHJpc2N2X2t2bV9uZXh0IHVwb24gNy42LXJjNiB0byBh
dm9pZCBjb25mbGljdAp3aXRoIHNvbWUgb3RoZXIgcGF0Y2ggd2hpY2ggd2FzIG1lcmdlZCBpbiA3
LjYtcmM2LgoKQSBzbWFsbCBjaGFuZ2Ugd2FzIG1pc3NlZCBpbiB0aGUgYWJvdmUgcmViYXNlIGF0
dGVtcHQgd2hpY2ggaXMKcmVzdWx0aW5nIGluIGNvbXBpbGUtdGltZSB3YXJuaW5nIG9mIHVudXNl
ZCB2YXJpYWJsZS4gVGhpcyBjYW4gYmUKZWFzaWx5IGZpeGVkIGFzIGZvbGxvd3M6CgpkaWZmIC0t
Z2l0IGEvYXJjaC9yaXNjdi9rdm0vbW11LmMgYi9hcmNoL3Jpc2N2L2t2bS9tbXUuYwppbmRleCA2
YjdmZDU2N2Q4MDQuLmMyYTE1MTk3NDE2NiAxMDA2NDQKLS0tIGEvYXJjaC9yaXNjdi9rdm0vbW11
LmMKKysrIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKQEAgLTIwNyw3ICsyMDcsNiBAQCB2b2lkIGt2
bV9hcmNoX2ZsdXNoX3NoYWRvd19tZW1zbG90KHN0cnVjdCBrdm0gKmt2bSwKICBncGFfdCBncGEg
PSBzbG90LT5iYXNlX2dmbiA8PCBQQUdFX1NISUZUOwogIHBoeXNfYWRkcl90IHNpemUgPSBzbG90
LT5ucGFnZXMgPDwgUEFHRV9TSElGVDsKICBzdHJ1Y3Qga3ZtX2dzdGFnZSBnc3RhZ2U7Ci0gYm9v
bCBmbHVzaDsKCiAga3ZtX3Jpc2N2X2dzdGFnZV9pbml0KCZnc3RhZ2UsIGt2bSk7CiAgZ3N0YWdl
LmZsdXNoX3RsYnNfcmFuZ2UgPSBrdm1fZmx1c2hfcmVtb3RlX3RsYnNfcmFuZ2U7CgoKUGxlYXNl
IGxldCBtZSBrbm93IGlmIHlvdSB3YW50IG1lIHRvIHNlbmQgdjIgUFIuCgpSZWdhcmRzLApBbnVw
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1y
aXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
