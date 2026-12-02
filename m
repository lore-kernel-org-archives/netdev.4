Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183481;
	b=vcFupyk9z7v3/JFQC9/lCax3r2h46yIT0z4VEA9icTDOXtmS9WDTeGEEQfq5Ht/zPyuR
	 ydJtZ8obrX2JXbYCJxFQz9A+YGGqdBbUivBm5EMRGZNfC6TaA9s2RDjRGUUmaI5sA80O4
	 nN8V64V10i3MnYXcFzyOt9o5Ha2+KVuNMn1ekmFWL3Q+BavWsVwZ7XPLoAeDt6ay7aOGh
	 enkc2LeQ8VBUfJJcTtImPDMu8TBV9rFcHM5QQf3tk10xxrM0ma3m2BCT0a/XyovE/KEK2
	 Snuy9SbFqJsaj68FsvUHMOnGgJjB4R/SH0R2A7mN9m5cgQcbINeB7o6Q18aP23qM+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=eLhy6FsMdkLevuRO5Px0wiYU51C6vxnX60Q/knVJl7c=;
	b=2IECTa3zDGCFEcx6/WBge0yHRs8Rw50s6TPr1L7kKYL+bMyRbq/ztQ4tfI60Q0bgxNrG
	 VV8x+CyCIsZlDF9XBuEo6LAyktbosVHbUfkOOJztVr4VOrKihgzezraEznWTeGIsvNb+4
	 71Syry8SnqqsdDKKfI2xQWnXxtl/8EF9Y09Cg9EvMEWyHUTAEPwd4uoGSPh1gKTXKhmhF
	 VyoFu06vEFRYHzDlDUlLQu6nvAwyKmTZoYcXgl7W9pODJb3LrOaq3b/JmLA1NUQZElAUf
	 Yw8M6Ip1b51EjSfodIM1Q86iZotKBzquPuZSOol7E4Ulfjv+AM4TUdGIKoo08NyRBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h9gsqcOh;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943CE606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h9gsqcOh
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213730b07eso201334126d6.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183479; x=1796788279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eLhy6FsMdkLevuRO5Px0wiYU51C6vxnX60Q/knVJl7c=;
        b=h9gsqcOhDJh7ZwV3cfrjl565IWjMftk0r39Wcu+fM4+IcMhv9mJ88IGokJ4j+TO8zP
         hh+c6k+wZluxz7WReW3Vpp7CTWmgFNJ2uwzNv7wyLVwPjSdgQ6gR932UiQ9kiIKzkbwp
         ZqvnY1gZJ9R46y5o6n04T41nPrp5gbOfO14fQhBwl4jwy+54GKxvgdfjZqkCHB2XY3cn
         HMBNPnIN7jZOdLRKX6nhdPyvkIVCBYDbKTtWJvAdIlU5/jA7zbbU8zgEATss3t4Qe2/o
         PPhQ6YBb4F/i7GUxlC8byoIW5VElMC3ySsnD2r5K4s/xSC8VUy4PNd2qa9ww/QclTDOb
         vFng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183479; x=1796788279;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eLhy6FsMdkLevuRO5Px0wiYU51C6vxnX60Q/knVJl7c=;
        b=D8seNW8lsqCg5XliVRPisBFxQyOOM+K23LJCde1AgwOy1uuqe3gDBF6d8Lebd5w+0X
         CTKOLn1k0l8OTC15kqdJOKDdXyl4/HE97Z9ET+VZoi6Z7Hrw8IR3aaW6vY6qSwzf8tqP
         bXixe028dYsWcOaPY8y9z86cnLszLWfagHltTjk074Hovm7ge2FdQMEyxE5ORVzSucax
         cxHcDlJC1Qgymo8rY2rsGxKFBP5Nn6qRRiZ/3MkZuE2UI46CTgocTaCRtOSr2/EWOIFz
         8E1n29luSaZXq6ASRNrJ4hBeyK6y0LA3HBz6wTHfcWouxkY/EB+6bgrx48sw4NtzaiGC
         gR6g==
X-Forwarded-Encrypted: i=1; AL+hErGcEWCc1oiUdDuUNfWHUTPs2m6ETfl8zqKdM/caCHpIR5y7pHSTAJ3oAZwKL/bi8RBfPjbSVK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NNfuIprTRvC0LRnfBGT48BfAQbqezpgEMc4ULfKtB8Qu0og/+
	KnKO+Q37JJ0V6qad4rJufAkxp9Skn8ZOFLMexOeWQBxtlP0Vef7wOl3cCwRAg7SGUAwiNIXDfWw
	6mxPeLLo38g==
X-Received: from qvblf8.prod.google.com ([2002:a05:6214:2cc8:b0:921:7ce:84e0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:260f:b0:921:8733:b8c0
 with SMTP id 6a1803df08f44-9218733bb3dmr381145676d6.41.1796183479289; Tue, 01
 Dec 2026 19:51:19 -0800 (PST)
Date: Tue, 01 Dec 2026 22:51:18 -0500
In-Reply-To: <179573101472.3135.6016882066220406695@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125212032.243064-3-tariqt@nvidia.com> <179573101472.3135.6016882066220406695@kernel.org>
Message-ID: <willemb.265fe9434d38f@google.com>
Subject: Re: [PATCH net-next 2/2] net/mlx5: Add controller number for SF and
 ECVF phys_port_name
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	cjubran@nvidia.com, cmi@nvidia.com, gal@nvidia.com, kees+treewide@kernel.org, 
	leon@kernel.org, linux-rdma@vger.kernel.org, mbloch@nvidia.com, 
	moshe@nvidia.com, ohartoov@nvidia.com, parav@nvidia.com, saeedm@nvidia.com, 
	shayd@nvidia.com
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgNiBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMSDCtyBNZWRpdW06IDUgwrcgTG93
OiAwDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbSGlnaF0gVGhlIGNvbnRyb2xsZXIgcHJlZml4IG9ubHkgcmVhY2hlcyBk
ZXZsaW5rIHBvcnRzIGNyZWF0ZWQgd2hpbGUNCj4gICAgdGhlIHNoYXJlZCBGREIgaXMgYWN0aXZl
LCBzbyBwaHlzX3BvcnRfbmFtZXMgY2FuIHN0aWxsIGNvbGxpZGUuDQo+IC0gW01lZGl1bV0gVGhl
IFNGLWFkZCB2YWxpZGF0b3JzIGRpc2FncmVlIG9uIHdoYXQgdGhlICdzZWxmIGNvbnRyb2xsZXIn
DQo+ICAgIGlzLg0KPiAtIFtNZWRpdW1dIExvY2FsIFNGcyBvbiB0aGUgbm9uLW1hc3RlciBsaW5r
IG5vdyBjYXJyeSBhIG5vbi16ZXJvDQo+ICAgIHNmLT5jb250cm9sbGVyIChwaHlzX3BvcnRfY251
bSwgdmlhIG1seDVfc2ZfZ2V0X3NlbGZfY29udHJvbGxlcigpIC0+4oCmDQo+IC0gW01lZGl1bV0g
Tm90aGluZyBzZXJpYWxpc2VzIGVzd19mdW5jcy0+cGh5c19wb3J0X2NudW0gYmV0d2VlbiBpdHMN
Cj4gICAgd3JpdGVycyBhbmQgdGhlIGRldmxpbmsgU0YgcG9ydF9uZXcgcmVhZGVycy4NCj4gLSBb
TWVkaXVtXSBtbHg1X2Vzd19zZl9jb250cm9sbGVyX3RvX3BmbnVtX3ZhbGlkKCkgbm93IGFjY2Vw
dHMgYW55DQo+ICAgIHNhdGVsbGl0ZSBQRiB3aG9zZSAoaG9zdF9udW1iZXIrMSwgcGZfbnVtKSBt
YXRjaGVzIHRoZSByZXF1ZXN0Lg0KPiAtIFtNZWRpdW1dIFRoZSBwYXRjaCBnaXZlcyB0aGUgc2Vs
ZiBQRiBjb250cm9sbGVyX251bSA9IFFVRVJZX1BGDQo+ICAgIGhvc3RfbnVtYmVyICsgMS4NCg0K
UGxlYXNlIHJlc3BvbmQgdG8gdGhlc2UgZmluZGluZ3MuDQo=
