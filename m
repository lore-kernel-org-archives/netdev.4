Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348346;
	b=vlhyxVgtTrdwjn5Rf5dY+zKD4udir+lLRTSUCcl1ZxNkPCNO1d7korp93q2CXPYEwr0z
	 GyJqzkYAIJVkDoY1eTFKqYItxA3kaeXhhj9F1mbWhT5xH/bsN67iBdoxY/RNr2tgjZOm8
	 fGOJe0nWo39yB+/7/vr+hDQQRbqkvH1o9WIy47CTKB/9NbX9KoVGp9/drSiRfbPMv6wDm
	 Aj4yJNlMnGXji9JALpKWGvEKWSIfHVqse08uLl0XekxchegYag8Dd2iSiPx2UtRGca/6G
	 cTEZiM60mQw+hgK4SU3CxFTNAgYXLiqflTgFpWOjIj6C1LHJTOOtbNv1qqUYhJNVY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ingimBxvXkBndJNmJhMy1AsXX/PTM7XLpRV1V5O6yGE=;
	b=2GCmDvu6WQQRuZwnz7GSvldzaPX9SbqO7b1TszI9oGYCEdwIuwN13imf9tOSxBIqWqL8
	 gGEoN7k0gI2EAcS5xGupWlqA+8dhZgI5uVqhLG1WVSuourxGvazUiUiBcVnT4AJhCu0q2
	 pvte9gOyihnhOhKRGoW4uKE1s6QNWFym6DUVyNUr8N133H5N7fkxvKSuvgmuSxqTKrHFQ
	 u8wNEVi81TYdTQvsCsUjiRWFQK0Do9mxpVyXq5HREmbjbzG0EHnI9J0N/+bnegZIl6GoK
	 br/nUlNtq4Cj1EB+I2mF1f6Rc+XogPIe5X8NXMv9BLyuR7k0Z+jaPxNW8tXI1RGpeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgi1gLZQ;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF0F606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgi1gLZQ
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so55619785a.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 17:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348345; x=1796953145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ingimBxvXkBndJNmJhMy1AsXX/PTM7XLpRV1V5O6yGE=;
        b=dgi1gLZQ3b0gs2LjsWC9Y5qL/cUbzN51z6yCl8AuFgKW6EZFwGr512PI6VBqaEkIPN
         0UQs9Ehdv+hT6LEzoD1Pgm6VTy2B8fRyzlvp25188HsIsT/XihXBA/texRN3d/gK0FUA
         55cUVYIGoDTelYNWMmeaTzeVUAHx2LtqFVFlInwTslfizeVK+a88npPcPW0UP9HWUFu3
         Zr+wcdK0QbansiQ/SBNJwFVo4m2FTh8Gm0yEEz38hKsAhagrev+mSgkSmuo5FrD5CpDY
         0RB4oeM12cza0aZoxfUJJAOvo2uevXzjtE2JJRUdoGhLpM7iYjvbyYxjupTCCoEknfbZ
         2sbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348345; x=1796953145;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ingimBxvXkBndJNmJhMy1AsXX/PTM7XLpRV1V5O6yGE=;
        b=NbTa4ixrKq0i3vt9ufOCx+ti8kEFkLPGz5OosKp1/5q8zORkBiEzC8sI13eJeQfP7B
         kw+P9wUKCmoxZ9hjidmfSBT3pMd/d390bKkyIaAhI6VVN6JjX3HP0agvaameJF/Pi//r
         WLQjoS6OrrGEiwwN3MyYMSNFuQhqnxt4sx9rblev2LJkUNdl8gwaApSOeLizYAalzQaJ
         HD0jbHGgw9m+MpYo0NndgDPSFrc7bIuPydRNiNHCT/pNPTvcaShcdhZMx3q4vO25me2a
         8YMxl5F0cF143+PhS0l2DWtsTPR3ryXlooFe3HFVSeI3PcDvMHC5LemdtTD+W1ZHnWZQ
         JsRg==
X-Gm-Message-State: APuU4Z/WuLANcuNYOsuqmXJIIpZSE7OjU4rtD0grMaTmA+IXT63m1rqz
	/0kClQ4/aZ0ANAkHtwmaK5azifxaKwn9j6vYfXePnamJVAvvQuGbJQGH63KwmvE54aO6dHxgCPS
	jrqmkf9BrFA==
X-Received: from qkbdc1-n1.prod.google.com ([2002:a05:620a:5401:10b0:93e:75af:554d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:45ab:b0:93f:1936:b1fc
 with SMTP id af79cd13be357-94a82f52638mr85974685a.78.1796348344674; Thu, 03
 Dec 2026 17:39:04 -0800 (PST)
Date: Thu, 03 Dec 2026 20:39:03 -0500
In-Reply-To: <20261125165417.3422927-1-pawlik.dan@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125165417.3422927-1-pawlik.dan@gmail.com>
Message-ID: <willemb.2e525425c0b24@google.com>
Subject: Re: [PATCH net-next v5] net: sfp: probe RollBall bridge with one MDIO
 read before the PHY probe
From: willemb@google.com
To: Daniel Pawlik <pawlik.dan@gmail.com>, kabel@kernel.org, andrew@lunn.ch, 
	hkallweit1@gmail.com, linux@armlinux.org.uk
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	petr.wozniak@gmail.com, maxime.chevallier@bootlin.com, olek2@wp.pl, 
	Daniel Pawlik <pawlik.dan@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

RGFuaWVsIFBhd2xpayB3cm90ZToNCj4gTW9kdWxlcyB3aXRob3V0IGEgUm9sbEJhbGwgSTJDLXRv
LU1ESU8gYnJpZGdlIHRpbWUgb3V0IG9uIGV2ZXJ5IFJvbGxCYWxsDQo+IGNvbW1hbmQsIGJ1dCB0
aGUgcXVpcmtzIGZvciBzdWNoIG1vZHVsZXMgZm9yY2UgTURJT19JMkNfUk9MTEJBTEwuIFRoZQ0K
PiBQSFkgcHJvYmUgdGhlbiByZXRyaWVzIDI1IHRpbWVzIGF0IH4yMSBzZWNvbmRzIHBlciBhdHRl
bXB0LCBpLmUuIGZvcg0KPiBvdmVyIG5pbmUgbWludXRlcywgYmVmb3JlIHRoZSBtb2R1bGUgbGlu
a3MgdXAgd2l0aG91dCBhIFBIWS4gRWFjaA0KPiBhdHRlbXB0IHJ1bnMgZnJvbSBzZnBfdGltZW91
dCgpIHdpdGggcnRubF9sb2NrIGhlbGQsIHNvIGZvciB0aGUgd2hvbGUNCj4gd2luZG93IGV2ZXJ5
IHJ0bmwgdXNlciBvbiB0aGUgc3lzdGVtIHN0YWxscyBpbiB+MjEgc2Vjb25kIGNodW5rcywNCj4g
aW5jbHVkaW5nIHRoZSBzdGF0ZSBtYWNoaW5lcyBvZiBvdGhlciBTRlAgY2FnZXM6IGluIG9uZSB0
ZXN0LCBwdWxsaW5nIGENCj4gbW9kdWxlIGZyb20gYW5vdGhlciBjYWdlIHdhcyBvbmx5IHByb2Nl
c3NlZCBhZnRlciB0aGUgY3VycmVudCBhdHRlbXB0DQo+IGVuZGVkLCB0cmlnZ2VyaW5nIGEgV0FS
TiBmcm9tIHBoeV9lcnJvcl9wcmVjaXNlKCkuDQoNCj4gbWRpby1pMmMgcmVwb3J0cyBhIFJvbGxC
YWxsIGNvbW1hbmQgdGltZW91dCBhcyAweGZmZmYsIGJvdGggZm9yIGENCj4gYnJpZGdlIHRoYXQg
aXMgc3RpbGwgYm9vdGluZyBhbmQgZm9yIGEgbW9kdWxlIHdpdGhvdXQgYSBicmlkZ2UuIERvIG9u
ZQ0KPiBjaGVhcCBNRElPIHJlYWQgb2YgdGhlIFBIWSBJRCBiZWZvcmUgdGhlIGZ1bGwgUEhZIHBy
b2JlIGFuZCByZXR1cm4NCj4gLUVOT0RFViBvbiAweGZmZmY6IHRoZSBleGlzdGluZyAyNSB4IDEg
cyByZXRyeSBsb29wIHN0aWxsIHByb3RlY3RzDQo+IHNsb3ctYm9vdGluZyBnZW51aW5lIGJyaWRn
ZXMsIGJ1dCBhIGZhaWxlZCBhdHRlbXB0IGNvc3RzIG9uZSByZWFkDQo+IGluc3RlYWQgb2YgYSBm
dWxsIHByb2JlIHRpbWluZyBvdXQgb24gZXZlcnkgcmVnaXN0ZXIuDQoNCj4gVGhlIElEIHJlZ2lz
dGVyIGlzIHVzZWQgYmVjYXVzZSBwaHlsaWIgaWdub3JlcyBhIEM0NSBNTUQgd2hvc2UgSUQgcmVh
ZHMNCj4gYWxsLW9uZXMgd2hlbiBtYXRjaGluZyBkcml2ZXJzLCBzbyBhIFBIWSBmYWlsaW5nIHRo
aXMgY2hlY2sgY291bGQgbm90DQo+IGJpbmQgYSBkcml2ZXIgdGhyb3VnaCB0aGF0IE1NRCBhbnl3
YXkuDQoNCj4gVGhlIHRyYWRlLW9mZiBpcyBhIHNob3J0ZXIgd2luZG93IGZvciBhIGJyaWRnZSB0
aGF0IHN0YXlzIGNvbXBsZXRlbHkNCj4gc2lsZW50OiB0aGUgcmV0cnkgbG9vcCBub3cgZ2l2ZXMg
dXAgYWZ0ZXIgYWJvdXQgNDUgc2Vjb25kcyBpbnN0ZWFkIG9mDQo+IHRoZSB+OSBtaW51dGVzIHRo
ZSBzbG93IHByb2JlIGFjY2lkZW50YWxseSBwcm92aWRlZC4gVGhlIFJvbGxCYWxsDQo+IGZpeHVw
IGFsbG93cyBtb2R1bGVzIHRvIGJsb2NrIFBIWSBhY2Nlc3MgZm9yIHVwIHRvIDI1IHNlY29uZHMg
YWZ0ZXINCj4gaW5zZXJ0aW9uLCBzbyB0aGlzIHNob3VsZCBiZSBzdWZmaWNpZW50Lg0KDQo+IFRl
c3RlZCBvbiBhIEJhbmFuYSBQaSBCUEktUjQgd2l0aCBhIGJyaWRnZS1sZXNzICJPRU0gU0ZQLTEw
Ry1UIiByZXYgQQ0KPiBtb2R1bGUgYW5kIGEgZ2VudWluZSByZXYgMDIgbW9kdWxlIHdpdGggYW4g
QVFSMTEzQzogdGhlIHJldiBBIG1vZHVsZQ0KPiBsaW5rcyB1cCBhdCAxMEcgNTcgcyBhZnRlciBi
b290IGluc3RlYWQgb2Ygb3ZlciBuaW5lIG1pbnV0ZXMsIGFuZCB0aGUNCj4gcmV2IDAyIG1vZHVs
ZSBhdHRhY2hlcyBpdHMgUEhZIGFzIGJlZm9yZS4NCg0KPiBTdWdnZXN0ZWQtYnk6IE1hcmVrIEJl
aMO6biA8a2FiZWxAa2VybmVsLm9yZz4NCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIFBhd2xpayA8
cGF3bGlrLmRhbkBnbWFpbC5jb20+DQo+IExpbms6ICANCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvbmV0ZGV2LzIwMjYwNjI0MDg0ODE0LjIwOTcyLTEtcGV0ci53b3puaWFrQGdtYWlsLmNvbS8N
Cg0KPiAtLS0NCg0KPiBSZXBsYWNlcyB0aGUgcmV2aXNpb24tcXVpcmsgYXBwcm9hY2ggb2YgdjQg
d2l0aCB0aGUgZ2VuZXJpYyBjaGVjaw0KPiBzdWdnZXN0ZWQgYnkgTWFyZWsgQmVow7puLCB1c2lu
ZyB0aGUgUEhZIElEIHJlZ2lzdGVyIHBlciBoaXMgYW5kIEFuZHJldw0KPiBMdW5uJ3MgcmV2aWV3
LiBUaGlzIGFsc28gZHJvcHMgdGhlIHNmcF9zdHJsZW4oKSBtb3ZlIGZyb20gdjQsIG1ha2luZw0K
PiB0aGlzIGEgc2luZ2xlIHBhdGNoLg0KDQo+IHY0OiAgDQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL25ldGRldi8yMDI2MTEyMTA5MTIzNS4xNDQ3MjkxLTEtcGF3bGlrLmRhbkBnbWFpbC5jb20v
DQo+IHYzOiAgDQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL25ldGRldi8yMDI2MTEyMDA2Mzc1
Ni4zNjc3NTU0LTEtcGF3bGlrLmRhbkBnbWFpbC5jb20vDQo+IHYyOiAgDQo+IGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL25ldGRldi8yMDI2MTExODIyMTQ1MC4xNzY0NzkwLTEtcGF3bGlrLmRhbkBn
bWFpbC5jb20vDQo+IHYxOiAgDQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL25ldGRldi8yMDI2
MTExNjA5MzYwNS4yOTQzNjUtMS1wYXdsaWsuZGFuQGdtYWlsLmNvbS8NCj4gLS0tDQo+ICAgZHJp
dmVycy9uZXQvcGh5L3NmcC5jIHwgMTEgKysrKysrKysrKysNCj4gICAxIGZpbGUgY2hhbmdlZCwg
MTEgaW5zZXJ0aW9ucygrKQ0KDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9waHkvc2ZwLmMg
Yi9kcml2ZXJzL25ldC9waHkvc2ZwLmMNCj4gaW5kZXggOTE1MTU2NzQzNzAxLi45NTgyZGQyMWFl
ZTggMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L3BoeS9zZnAuYw0KPiArKysgYi9kcml2ZXJz
L25ldC9waHkvc2ZwLmMNCj4gQEAgLTIyNDksNiArMjI0OSw3IEBAIHN0YXRpYyBpbnQgc2ZwX3Nt
X2FkZF9tZGlvX2J1cyhzdHJ1Y3Qgc2ZwICpzZnApDQo+ICAgc3RhdGljIGludCBzZnBfc21fcHJv
YmVfZm9yX3BoeShzdHJ1Y3Qgc2ZwICpzZnApDQo+ICAgew0KPiAgIAlpbnQgZXJyID0gMDsNCj4g
KwlpbnQgcmV0Ow0KDQo+ICAgCXN3aXRjaCAoc2ZwLT5tZGlvX3Byb3RvY29sKSB7DQo+ICAgCWNh
c2UgTURJT19JMkNfTk9ORToNCj4gQEAgLTIyNjMsNiArMjI2NCwxNiBAQCBzdGF0aWMgaW50IHNm
cF9zbV9wcm9iZV9mb3JfcGh5KHN0cnVjdCBzZnAgKnNmcCkNCj4gICAJCWJyZWFrOw0KDQo+ICAg
CWNhc2UgTURJT19JMkNfUk9MTEJBTEw6DQo+ICsJCS8qIG1kaW8taTJjIHJlcG9ydHMgYSBSb2xs
QmFsbCBjb21tYW5kIHRpbWVvdXQgYXMgMHhmZmZmLCBib3RoDQo+ICsJCSAqIGZvciBhIGJyaWRn
ZSB0aGF0IGlzIHN0aWxsIGJvb3RpbmcgYW5kIGZvciBhIG1vZHVsZSB3aXRob3V0DQo+ICsJCSAq
IGEgYnJpZGdlLiBSZXRyeSBhZnRlciBvbmUgY2hlYXAgcmVhZCBpbnN0ZWFkIG9mIGEgZnVsbCBQ
SFkNCj4gKwkJICogcHJvYmUsIHdoaWNoIHRpbWVzIG91dCBvbiBldmVyeSByZWdpc3RlciB1bmRl
ciBydG5sX2xvY2suDQo+ICsJCSAqLw0KPiArCQlyZXQgPSBtZGlvYnVzX2M0NV9yZWFkKHNmcC0+
aTJjX21paSwgU0ZQX1BIWV9BRERSX1JPTExCQUxMLA0KPiArCQkJCSAgICAgICBNRElPX01NRF9Q
TUFQTUQsIE1JSV9QSFlTSUQxKTsNCj4gKwkJaWYgKHJldCA9PSAweGZmZmYpDQo+ICsJCQlyZXR1
cm4gLUVOT0RFVjsNCj4gKw0KDQoNCiAgICAgcmV0IDwgMCBmcm9tIG1kaW9idXNfYzQ1X3JlYWQo
KSBpcyBpZ25vcmVkIGFuZCBmYWxscyB0aHJvdWdoIHRvDQogICAgIHNmcF9zbV9wcm9iZV9waHko
KS4gT24gYSBwZXJzaXN0ZW50IEkyQyBlcnJvciAoZS5nLiBtb2R1bGUgIA0KaG90LXVucGx1Z2dl
ZCBkdXJpbmcNCiAgICAgdGhlIHJldHJ5IHdpbmRvdyBvciBhbiBJMkMgYnVzIHRpbWVvdXQgaW4g
aTJjX3JvbGxiYWxsX21paV9jbWQoKSksIHRoaXMgIA0KdHJpZ2dlcnMNCiAgICAgYSByZWR1bmRh
bnQgZmFpbGluZyBJMkMgdHJhbnNmZXIgdW5kZXIgcnRubF9sb2NrOyBvbiBhIHRyYW5zaWVudCBJ
MkMgIA0KZXJyb3Igb24gYQ0KICAgICBicmlkZ2UtbGVzcyBvciBib290aW5nIG1vZHVsZSwgaXQg
YnlwYXNzZXMgdGhlIDB4ZmZmZiBndWFyZCBhbmQgZmFsbHMgIA0Kc3RyYWlnaHQNCiAgICAgaW50
byB0aGUgfjIxIHMgZnVsbCBDNDUgc2Nhbi4NCg0KICAgICBIYW5kbGUgcmV0IDwgMCBleHBsaWNp
dGx5LiBOb3RlIHRoYXQgc2ZwX3NtX21haW4oKSB0cmFuc2l0aW9ucyB0byAgDQpTRlBfU19GQUlM
DQogICAgIHdpdGhvdXQgbG9nZ2luZyBvbiBub24tLUVOT0RFViBlcnJvcnMgYW5kIHRyZWF0cyAt
RU5PREVWIGFzIHJldHJ5YWJsZSAgDQooYW5kIHNvbWUNCiAgICAgSTJDIGNvbnRyb2xsZXIgZHJp
dmVycyBjYW4gcmV0dXJuIC1FTk9ERVYpLCB3aGVyZWFzICANCmdldF9waHlfYzQ1X2RldnNfaW5f
cGtnKCkNCiAgICAgbWFwcyBhbGwgbmVnYXRpdmUgcmVhZHMgdG8gLUVJTyBhbmQgc2ZwX3NtX3By
b2JlX3BoeSgpIGxvZ3MgdmlhICANCmRldl9lcnIoKToNCg0KICAgICAgICAgaWYgKHJldCA8IDAp
IHsNCiAgICAgICAgICAgICBkZXZfZXJyKHNmcC0+ZGV2LCAibWRpb2J1cyByZWFkIHJldHVybmVk
ICVwZVxuIiwgRVJSX1BUUihyZXQpKTsNCiAgICAgICAgICAgICByZXR1cm4gLUVJTzsNCiAgICAg
ICAgIH0NCg0KPiAgIAkJZXJyID0gc2ZwX3NtX3Byb2JlX3BoeShzZnAsIFNGUF9QSFlfQUREUl9S
T0xMQkFMTCwgdHJ1ZSk7DQo+ICAgCQlicmVhazsNCj4gICAJfQ0KPiAtLQ0KPiAyLjU2LjENCg0K
DQoNCg==
