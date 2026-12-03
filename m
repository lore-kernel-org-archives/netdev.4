Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269601;
	b=nCkoKgaL4It1w98E6KQUQSx4Crypuz6j/YOOyf4co9QqVuPDwD2LxZIuGeNl434Wh7Wb
	 dZRrFpCs7rrqxHt/+n03oVEuOnpH+vF7Kyurc1JBlg4rLC2rD9eUeGE/aVT0wl6w/KjuC
	 58N1p2l2u0uj8WurjvHiLQqcEY2VG2lLQhm3Ib/hS0arsOSfW+BkNYCBBeDNckUDj6pDA
	 ux4ZXVFyd1gcY4qN91SekIKhmoZqDDboQtizdfwSv+/J7swMDCO2rWHN/cEAMFMiTeGdo
	 KqOX3uAsnnDcI20vMKX6eZRQicjOZPuRXcwW2GbhrlDPkY9tvyMf7z1sg3PjB+Zh/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=DxSCYhwxlkcI/WexSMYK/Xrd2DgmE7O3kzAcZyIfTRA=;
	b=ScSgwQLtb5aayuyUgCXORqeKtHyWrB+NIlQijSAyXTZECC6XJA/Vnv/wMRLbSixwY5ct
	 YV7k7QZIJ731Idn2k8XEUS/Ongx2VZRb59r0afg4tYKw4s7l850hMkXChbs5cS2WaHjYl
	 5ksw96fiuY0el1jOYFgHGx5zACVJfqJtIMeWWHmVM90BR/T6XtzdZKNB+Aq7YjHlWqRo/
	 p1Gndms/mihVoG4t1E1rasuleJrKNOWkndumfLlchh4/0rHevgTCFtcMXzJACQLiLqLqV
	 KETCMOy6daEm/RJiD8aE8UJX3An/gh5dE4gcpNrRjBtb8tpco1Q/4Bk/Rru5ANlJNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T87diC0d;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97439606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97439606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T87diC0d
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so2453122385a.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 19:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796269600; x=1796874400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DxSCYhwxlkcI/WexSMYK/Xrd2DgmE7O3kzAcZyIfTRA=;
        b=T87diC0dPFlWd2+qTqRpXpO3sGdf0n/uwy5EJPqmh10jMla4gt9inP41DvCUq05RSB
         Vs7eIaqqNrOVYzNq4EkbxeFU2Zgczg15bT3LyQdtTWOdP+nZd2NZ7lgliIHs9lSc4snG
         Ugun5jmgIRY/S1V0I2pvf2ZPKcddqfvqCHainpXxDZzaebCk3p+doA8IUq2MARjkSblS
         IQKAd7s9ipSkQ8NX3ErNry5BD3HTJKzrON4EBcNtflbzrfrzjA3Uuof+qlg85FdVzG43
         figOPXPe5+ZOZIDRcXO/GXqtWQcPo52NYJ59t/ppogpSWmTezJ5Zt1AGEEIwa1ZP5Bbo
         UPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269600; x=1796874400;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DxSCYhwxlkcI/WexSMYK/Xrd2DgmE7O3kzAcZyIfTRA=;
        b=GcZU1F7nzudQGJq+kbnV4gm4TuSGT5BV3plHsolW6FzqhKo81COuP/CCtwVhcfrEJn
         FUzIF+nZX0AfDBd/F3phgzs8BU+Minc6D/9zrL37tO3fnhWmWCiCysP9ZIPVPVqTKtvN
         o4blukOZzJUOVq7/dnC+Zc0WbSLaM54RlW/NQtaLW1ucfAVkZTwADTXHavnd1lP6zmZm
         +b0B2M7yjtAwYV75PKaQ5qJ/T/2AtsU05z/ZvxEReU1LAFWzCQG/+4DZIk5bUN0mT8T7
         gUcaHFu6ejAcL4lVy7Erufx2rHbZ7TYMxKC3ZmE+LIG2ejMRNpq6M2PIZU5GNP2G8kby
         hWLA==
X-Forwarded-Encrypted: i=1; AL+hErFbAwFJ6gkafM8o5SvKrpYtfyH3aGQ8kqfORCNasD6fAFwZTma0+JJlalS2muH7zaxK1ugHGOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M/MhFSAqd5dNZAv3IXnebRsrYBvdReTnyODuNHKdSlQQohMWe
	PbshzeDiKOg2MjwCKHIc+eauR2jsyKc4rIKhpFqJYr+6+1YQ2UXrVSJY4jd07/XCYfRbG0l+9uq
	cErUA8VhHng==
X-Received: from qkntr5.prod.google.com ([2002:a05:620a:2d85:b0:94a:4bc5:570d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4621:b0:93c:6e1d:96af
 with SMTP id af79cd13be357-949bab31cb8mr8420103185a.49.1796269600330; Wed, 02
 Dec 2026 19:46:40 -0800 (PST)
Date: Wed, 02 Dec 2026 22:46:39 -0500
In-Reply-To: <20261127055334.3156389-1-bjorn@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261127055334.3156389-1-bjorn@kernel.org>
Message-ID: <willemb.2b81c6519c59b@google.com>
Subject: Re: [PATCH net-next] eth: fbnic: Support XDP redirect
From: willemb@google.com
To: "=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, Alexander Duyck <alexanderduyck@fb.com>, 
	Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: "=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, kernel-team@meta.com, 
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, 
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Daniel Zahka <daniel.zahka@gmail.com>, 
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, Mohsin Bashir <hmohsin@meta.com>, 
	Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

QmrDtnJuIFTDtnBlbCB3cm90ZToNCj4gZmJuaWMgdHJlYXRzIFhEUF9SRURJUkVDVCBhcyBhbiBp
bnZhbGlkIGFjdGlvbjogaXQgd2FybnMgYW5kIGRyb3BzIHRoZQ0KPiBwYWNrZXQsIHNvIHByb2dy
YW1zIG9uIGZibmljIGNhbm5vdCByZWRpcmVjdCB0byBkZXZtYXAsIGNwdW1hcCBvcg0KPiBBRl9Y
RFAgc29ja2V0cy4NCg0KPiBTdXBwb3J0IHRoZSB2ZXJkaWN0IGFuZCBhZHZlcnRpc2UgTkVUREVW
X1hEUF9BQ1RfUkVESVJFQ1QuIFRoZSBidWZmZXJzDQo+IG9mIGEgcmVkaXJlY3RlZCBwYWNrZXQg
Z28gdG8gdGhlIHRhcmdldCwgYW5kIGEgZmFpbGVkIHJlZGlyZWN0IGRyb3BzDQo+IHRoZSBwYWNr
ZXQgYXMgWERQX0FCT1JURUQgZG9lcy4gRWFjaCBSWCBxdWV1ZSBmbHVzaGVzIGl0cyByZWRpcmVj
dHMNCj4gb25jZSBwZXIgcG9sbC4NCg0KPiBUaGUgTkFQSSB2ZWN0b3IsIG5vdCBhIHZhcmlhYmxl
IG9mIHRoZSBSWCBsb29wLCBub3RlcyB0aGF0IGEgZmx1c2ggaXMNCj4gZHVlLCBhcyBvbmUgbW9y
ZSBsaXZlIHZhcmlhYmxlIGluIHRoYXQgbG9vcCBjb3N0cyBYRFBfRFJPUCBzaXgNCj4gaW5zdHJ1
Y3Rpb25zIHBlciBwYWNrZXQuDQoNCj4gU2lnbmVkLW9mZi1ieTogQmrDtnJuIFTDtnBlbCA8Ympv
cm5Aa2VybmVsLm9yZz4NCg0KTUVUQSBkcml2ZXIgb3duZXJzLCBQVEFMDQo=
