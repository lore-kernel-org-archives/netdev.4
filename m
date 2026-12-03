Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263324;
	b=WXHvjFxpMvekLzpFnZ+9b8J0oSkqNsSISwJs6vzIQMsbzzDy4TiYXcKha/SHuW4/Wx11
	 GXdej6angxvQfh0PSxm5jk5HMaixWCJEYW5NFdQz6PFAyofS1qIVPuR4pdnUWba18uSFY
	 1k0Z/7oUfgs2mZpNDoXn1RRMZxT/9mkULeJWShg+3eCP3ZCTLPzNsbPdwF0wpQyJeXvz3
	 YVOfvNwPvdcpnX8TBHls1eKFJ3Iy9z87gH8eRvKiz6uWtmYclQFVjGv4eu2cTvORA5guE
	 OLWSPiPYivPqIChUBe548hvyXsUGhR0HjUtqpsMzAdha7oRhvRZN3GE1+gu4jod5fIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ga7dZCfpRo3n4FfcP6svaRD8YRp58cdgGrciAO2stvk=;
	b=c4wqpldGWubaZZFGs32WINVOFPLMBMdzTQer+MvywrNIB1HM6WZfKkJ3KNeC3+CFVz56
	 Go7AJmU/PBRYjf4X5xzcvjNZfFtEsRVGEv4tRW6OwzBL2cO17n9gDYab8kTmZyIly8eNj
	 w1lmFVZpDxX1PGaSbxaEXZMQD5Fjp9JhuBpzbp7asSISk67293ptjKxjlnhnUgtzrPUj8
	 27N21AknPoou7EBSsrTyv+8aEKXAMGtaci5/PpBuvLUKRIetNaUwwDBWqSV9fUzDdEb0o
	 g30nC+7nMu6o/svMsVUbD2cL2H4oBPaIKO0JOUJxFP9LUJSy6JRasYbd6JKJpwqSjFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuK2JmIN;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19DA606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 02:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuK2JmIN
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363fa3d3e4so231800581cf.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 18:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263323; x=1796868123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ga7dZCfpRo3n4FfcP6svaRD8YRp58cdgGrciAO2stvk=;
        b=kuK2JmINRuD/oCvMZm1TXMTm2RYGBNLIBqWlg8YleH2PavQDUn3xiHWNlW7rkFhf6F
         pW0FHQhMg2vVme3klITW3JZ0dZCD67t5cZZrNkWF5e3eEXj8GJn0YxkiyFLD0TOdr5q4
         owjXLtswngtYmvQe/Lt3WYCY34+SPN1R8bjQrd28XDe/pb4BXXlwY3tfHGEtxEC5dT1W
         YAh7EApIQcm8kxOShT7qCwh/wBDjvRUJIuomjSaZIzPy4Dl6aSVsVoJJVbKTpJG/0tBC
         QTjyMtkpqnd9TcXz6J82jZzZWXVM8faa0lan307Qh1wgFSVm4U9aypLlWy0o9AjVjCNT
         +MfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263323; x=1796868123;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ga7dZCfpRo3n4FfcP6svaRD8YRp58cdgGrciAO2stvk=;
        b=PwvImfSTMFGzQzfaZ6/2MbEeftWUelaNgY5LXibtY0sKkM1a4OvfWVFysf1sepFCD5
         fyw6u3a1kvnrZM6HqDe1cDhIQ9rqT68jk4Y+Ik9HZqmoPwxpoxSw1CbGl3qXiz60IjSX
         hkND07JvICR8QiyePmnmqf4X6PmjKqAwNM1jgqPsY6Lv30ezSez7aRJOJBUfYf8EcwEH
         lhrPibOQcICjgJDxCrcvR/YT6uRBsqDFfS7kIPrGI6z37gkXQvXagluCTD6bbsODcBMO
         zYSJ49hN+UbVC7bMQv33xHvyMbH6UaKkxrUeGgAMo0Xfrd3sgx2f26k4/u2BEhAC4qxk
         lgqA==
X-Forwarded-Encrypted: i=1; AL+hErFFvO84dCw2RzdsDWuNxEr0QRDbYuS1CMBKubg26IWtJwMgFyp6/UzcjAiQATBVIcDDB6mXpEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zlcOr1ruulCpbObTs4E6GJb8LdEX+lw7lClA2zBk0a/MkkdFr
	ecPHoHqSLP6zyAmmNQ+1I21cpashR5qMZZdguwJ4TLGmzepSlPvBvA+Njs7lrJwTOicV3mKy7e2
	F54M7OOZGGQ==
X-Received: from qvno16.prod.google.com ([2002:a0c:fa90:0:b0:921:6cc:117c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:5597:b0:535:70b5:806
 with SMTP id d75a77b69052e-55d76ace246mr818711691cf.62.1796263322284; Wed, 02
 Dec 2026 18:02:02 -0800 (PST)
Date: Wed, 02 Dec 2026 21:02:01 -0500
In-Reply-To: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
Message-ID: <willemb.21a10875e7797@google.com>
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave fails
From: willemb@google.com
To: Hangbin Liu <hangbin.liu@linux.dev>, Jay Vosburgh <jv@jvosburgh.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

SGFuZ2JpbiBMaXUgd3JvdGU6DQo+IEZyb206IEhhbmdiaW4gTGl1IDxsaXVoYW5nYmluQGt5bGlu
b3MuY24+DQoNCj4gYm9uZF9lbnNsYXZlKCkgY2FuIGNoYW5nZSBib25kLT5wYXJhbXMuZmFpbF9v
dmVyX21hYyBhcyBhIHNpZGUNCj4gZWZmZWN0OiB3aGVuIHRoZSBmaXJzdCBzbGF2ZSBjYW5ub3Qg
c2V0IGl0cyBvd24gTUFDIGFkZHJlc3MgYW5kIHRoZQ0KPiBib25kIGlzIGluIGFjdGl2ZS1iYWNr
dXAgbW9kZSwgZmFpbF9vdmVyX21hYyBpcyBmb3JjZWQgdG8gImFjdGl2ZSIgc28NCj4gYm9uZGlu
ZyBuZXZlciB3cml0ZXMgdGhlIHNsYXZlIE1BQy4gSWYgZW5zbGF2ZSBmYWlscyBsYXRlciwgdGhl
DQo+IGZvcmNlZCB2YWx1ZSBzdGF5cyBiZWhpbmQsIHNpbGVudGx5IGNoYW5naW5nIGEgdXNlci1j
b25maWd1cmVkDQo+IG9wdGlvbiBhZnRlciBhIGZhaWxlZCBvcGVyYXRpb24gYW5kIGFmZmVjdGlu
ZyBzdWJzZXF1ZW50IGZhaWxvdmVyDQo+IGJlaGF2aW91ci4NCg0KPiBTbmFwc2hvdCBmYWlsX292
ZXJfbWFjIG9uIGVudHJ5IGFuZCByZXN0b3JlIGl0IG9uIHRoZSBlcnJvciBwYXRoLg0KDQo+IFNp
Z25lZC1vZmYtYnk6IEhhbmdiaW4gTGl1IDxsaXVoYW5nYmluQGt5bGlub3MuY24+DQoNCiAgICAg
V2hlbiByZXNwaW5uaW5nLCBwbGVhc2UgZm9sZCB0aGUgZGlzY292ZXJ5IGNvbnRleHQgYW5kIHRo
ZSBXaXJlR3VhcmQgKyAgDQpYRFANCiAgICAgcmVwcm9kdWNlciBmcm9tIHlvdXIgcmVwbHkgdG8g
UGFvbG8gaW50byB0aGUgY29tbWl0IG1lc3NhZ2UgKHBlciBzaW5mbyksDQogICAgIGFuZCBjb25z
aWRlciBhZGRpbmc6DQoNCiAgICAgICBGaXhlczogMzkxNWMxZTg2MzRhICgiYm9uZGluZzogQWRk
ICJmb2xsb3ciIG9wdGlvbiB0byBmYWlsX292ZXJfbWFjIikNCg0KICAgICBBbHNvIGlmIHRhcmdl
dGluZyBuZXQtbmV4dC4NCg0KPiAtLS0NCj4gICBkcml2ZXJzL25ldC9ib25kaW5nL2JvbmRfbWFp
bi5jIHwgMiArKw0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykNCg0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9uZXQvYm9uZGluZy9ib25kX21haW4uYyAgDQo+IGIvZHJpdmVycy9u
ZXQvYm9uZGluZy9ib25kX21haW4uYw0KPiBpbmRleCA5MjQ5YTc5YTE2OGUuLjM4MTdjODJlODll
MiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvYm9uZGluZy9ib25kX21haW4uYw0KPiArKysg
Yi9kcml2ZXJzL25ldC9ib25kaW5nL2JvbmRfbWFpbi5jDQo+IEBAIC0xODkwLDYgKzE4OTAsNyBA
QCBpbnQgYm9uZF9lbnNsYXZlKHN0cnVjdCBuZXRfZGV2aWNlICpib25kX2RldiwgIA0KPiBzdHJ1
Y3QgbmV0X2RldmljZSAqc2xhdmVfZGV2LA0KPiAgIHsNCj4gICAJc3RydWN0IGJvbmRpbmcgKmJv
bmQgPSBuZXRkZXZfcHJpdihib25kX2Rldik7DQo+ICAgCWNvbnN0IHN0cnVjdCBuZXRfZGV2aWNl
X29wcyAqc2xhdmVfb3BzID0gc2xhdmVfZGV2LT5uZXRkZXZfb3BzOw0KPiArCWludCBvcmlnX2Zh
aWxfb3Zlcl9tYWMgPSBib25kLT5wYXJhbXMuZmFpbF9vdmVyX21hYzsNCj4gICAJc3RydWN0IHNs
YXZlICpuZXdfc2xhdmUgPSBOVUxMLCAqcHJldl9zbGF2ZTsNCj4gICAJc3RydWN0IHNvY2thZGRy
X3N0b3JhZ2Ugc3M7DQo+ICAgCWludCByZXMgPSAwLCBpOw0KPiBAQCAtMjQxMiw2ICsyNDEzLDcg
QEAgaW50IGJvbmRfZW5zbGF2ZShzdHJ1Y3QgbmV0X2RldmljZSAqYm9uZF9kZXYsICANCj4gc3Ry
dWN0IG5ldF9kZXZpY2UgKnNsYXZlX2RldiwNCj4gICAJa29iamVjdF9wdXQoJm5ld19zbGF2ZS0+
a29iaik7DQoNCj4gICBlcnJfdW5kb19mbGFnczoNCj4gKwlib25kLT5wYXJhbXMuZmFpbF9vdmVy
X21hYyA9IG9yaWdfZmFpbF9vdmVyX21hYzsNCg0KICAgICBTaW5jZSBjb21taXRzIDRkYzVhNDBi
M2JjOSAoImJvbmRpbmc6IGFubm90YXRlIGRhdGEtcmFjZXMgaW4gc3lzZnMgYW5kDQogICAgIHBy
b2NmcyIpIGFuZCAzMTdjZWZkY2FhY2MgKCJib25kaW5nOiBubyBsb25nZXIgcmVseSBvbiBSVE5M
IGluDQogICAgIGJvbmRfZmlsbF9pbmZvKCkiKSwgYm9uZC0+cGFyYW1zLmZhaWxfb3Zlcl9tYWMg
aXMgcmVhZCB3aXRob3V0IFJUTkwgdmlhDQogICAgIFJFQURfT05DRSgpIGluIGJvbmRpbmdfc2hv
d19mYWlsX292ZXJfbWFjKCkgKGJvbmRfc3lzZnMuYzoyNjgpLA0KICAgICBib25kX2luZm9fc2hv
d19tYXN0ZXIoKSAoYm9uZF9wcm9jZnMuYzo3MSksIGFuZCBib25kX2ZpbGxfaW5mbygpDQogICAg
IChib25kX25ldGxpbmsuYzo4MDQpLCBwYWlyZWQgd2l0aCBXUklURV9PTkNFKCkgaW4NCiAgICAg
Ym9uZF9vcHRpb25fZmFpbF9vdmVyX21hY19zZXQoKSAoYm9uZF9vcHRpb25zLmM6MTU4NykuDQoN
CiAgICAgRG9pbmcgYW4gdW5hbm5vdGF0ZWQgcGxhaW4gc3RvcmUgaGVyZSDigJQgdW5jb25kaXRp
b25hbGx5IG9uIGV2ZXJ5IGZhaWxlZA0KICAgICBib25kX2Vuc2xhdmUoKSwgZXZlbiB3aGVuIGZh
aWxfb3Zlcl9tYWMgZGlkIG5vdCBjaGFuZ2Ug4oCUIGludHJvZHVjZXMgYQ0KICAgICBLQ1NBTiBk
YXRhIHJhY2UgYWdhaW5zdCB0aG9zZSBsb2NrbGVzcyByZWFkZXJzLiBHdWFyZCB0aGUgcmVzdG9y
ZSBhbmQNCiAgICAgdXNlIFdSSVRFX09OQ0UoKToNCg0KICAgICAgICAgaWYgKGJvbmQtPnBhcmFt
cy5mYWlsX292ZXJfbWFjICE9IG9yaWdfZmFpbF9vdmVyX21hYykNCiAgICAgICAgICAgICBXUklU
RV9PTkNFKGJvbmQtPnBhcmFtcy5mYWlsX292ZXJfbWFjLCBvcmlnX2ZhaWxfb3Zlcl9tYWMpOw0K
DQogICAgIChUaGUgcHJlLWV4aXN0aW5nIGBib25kLT5wYXJhbXMuZmFpbF9vdmVyX21hYyA9IEJP
TkRfRk9NX0FDVElWRTtgIHN0b3JlDQogICAgIGVhcmxpZXIgaW4gYm9uZF9lbnNsYXZlKCkgYXQg
bGluZSAyMDE4IGlzIGFsc28gbWlzc2luZyBXUklURV9PTkNFKCkgYW5kDQogICAgIGlzIHdvcnRo
IGFubm90YXRpbmcgaW4gdGhlIHNhbWUgcGF0Y2guKQ0KDQo+ICAgCS8qIEVuc2xhdmUgb2YgZmly
c3Qgc2xhdmUgaGFzIGZhaWxlZCBhbmQgd2UgbmVlZCB0byBmaXggbWFzdGVyJ3MgbWFjICovDQo+
ICAgCWlmICghYm9uZF9oYXNfc2xhdmVzKGJvbmQpKSB7DQo+ICAgCQlpZiAoZXRoZXJfYWRkcl9l
cXVhbF82NGJpdHMoYm9uZF9kZXYtPmRldl9hZGRyLA0KDQo+IC0tLQ0KPiBiYXNlLWNvbW1pdDog
OTU0NWJmNTI5M2RmYjgzMTM4ZmFlYzAxM2Y3Y2U0MTg0MjE4ZjMwNA0KPiBjaGFuZ2UtaWQ6IDIw
MjYxMTI0LWJvbmRfZmFpbF9vdmVyX21hYy1lNzk1Mjc5N2U4MGINCg0KPiBCZXN0IHJlZ2FyZHMs
DQo+IC0tDQo+IEhhbmdiaW4gTGl1IDxsaXVoYW5nYmluQGt5bGlub3MuY24+DQoNCg0KDQo=
