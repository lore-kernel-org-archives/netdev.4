Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264344;
	b=Cl0vo4UzVnXKsLBoGbQdnge3OVaYujeR/EgaSJGtVx3y3w2x6f9tNUgoQ2XRirV7dyu0
	 WYQLv6Vfu8hQP3krz1ffpkDUj2Gjs99Iwad3QKPWLx54LMP51QTCOIfsjDvNVYuatraUE
	 2THwjATac0EdKqvW5vMqU1gUyx46gEkNs2fZtoe6bUMo5sXlHOdIb0Au7NiD+3lODlG0z
	 IOUKDDsb+XJMxdxutaHUP4zy1fDkmC85NcNrhgvCGQKgPulVztO2hKbU86obkwZS2K0zo
	 ga/jCwrVTBD6sTI81ciHgOvevnRldU0G8w95k4yC0Agq4a75kDYRukB3rtRGfayj7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264344;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 DKIM-Signature;
	bh=mIvoblLPx6pciopTTZq6ESWso9RL3vCb6Ju/UxDBIn0=;
	b=k5CBPutdlV1dbRSYmggg3hKpl9LiO2g2agCmgmks5rL1mC5MzDd4tWf88pEG1W6mQvL3
	 v56+CyMQ+ds8XougFABaQ/OsTlB9VwV9afY518j/Wm9SKgXdcuGwqJ76u4C54fLymXjJZ
	 Nzc7iitA2Den6qeTz1unr5BKXGWiE1dn1BUFTQ9QaqdUdGLsVcrAsgGVgpgEryY6/14yF
	 4NQ8pcl7qOLEDqtG8MR/20JYk85x/VvsN4WKnJnUh5I4DZhfKyuzZYqCB6wgfSIUPIX2H
	 xBP6yqahn+mMSWgZrz3nRrcewxcEjJnONCfksGIuWJEf7rFpJU+UUO1IUPk1u5udBCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=EkgurHm9;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id F2962606A335
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 02:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2962606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=EkgurHm9
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.3.14
From: "Li,Rongqing" <lirongqing@baidu.com>
To: "Ertman, David M" <david.m.ertman@intel.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Daniel Machon
	<daniel.machon@microchip.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: =?gb2312?B?tPC4tDogWz8/Pz9dIFJFOiBbUEFUQ0ggbmV0XSBpY2U6IEZpeCB1bmluaXRp?=
 =?gb2312?B?YWxpemVkIG5kbGlzdCBpbiBpY2VfbGFnX3JlYnVpbGQoKQ==?=
Thread-Topic: [????] RE: [PATCH net] ice: Fix uninitialized ndlist in
 ice_lag_rebuild()
Thread-Index: AQHdgW1WATHCckZFOUia6J8DK2GhSLdJ2puAgAC7a+A=
Date: Thu, 3 Dec 2026 02:18:49 +0000
Message-ID: <c617db10426b486cba5ee60332ffc9f8@baidu.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
 <LVUPR11MB981262EEC6AC4CB3E5C470C5DD4C2@LVUPR11MB9812.namprd11.prod.outlook.com>
In-Reply-To: <LVUPR11MB981262EEC6AC4CB3E5C470C5DD4C2@LVUPR11MB9812.namprd11.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796264331;
	bh=mIvoblLPx6pciopTTZq6ESWso9RL3vCb6Ju/UxDBIn0=;
	h=From:To:Subject:Date:Message-ID:Content-Type;
	b=EkgurHm9En/zaea01fH4MO+S0C4U6k3ZND7ViI/jgOmbfyj6yvi1a9x27y+y8tPEG
	 cdNKMZnpfG+dEEQNFtgOOq2pIdW5xVpcDNUYjKh3k5wpgoFIwP3pqxdNjVNLRXIkH7
	 GoXWt5O7CZ/uEzJufpveBRn0fSu7JIkw2QQWv13XiVh/21DC2R2jgFFUk0mVg0osrY
	 gv7TEg4JPJE7DrHrwJMW1UPpv7gotU3WLDGgb4FQrEA9kD9HzxlWfbhNBvNZpsO5sQ
	 7k0DdjpPW1okX86p/VuLc/FR7L26jl07Pq3zVq3GERu6LKUy03m93HYorLm8Yj0nDi
	 xXHgjiZ/SYNnQ==

DQo+ID4gaWNlX2xhZ19yZWJ1aWxkKCkgb25seSBwb3B1bGF0ZXMgbmRsaXN0IHdoZW4gdGhlIGxv
Y2FsIGludGVyZmFjZSBpcw0KPiA+IG5vdCB0aGUgcHJpbWFyeSBpbnRlcmZhY2Ugb2YgdGhlIGFn
Z3JlZ2F0ZSwgeWV0IGl0IHVuY29uZGl0aW9uYWxseQ0KPiA+IHBhc3NlcyBuZGxpc3QgdG8gaWNl
X2xhZ19kZXN0cm95X25ldGRldl9saXN0KCkgb24gZXhpdC4gV2hlbg0KPiA+IHJlYnVpbGRpbmcg
b24gYSBwcmltYXJ5IGludGVyZmFjZSwgbmRsaXN0Lm5vZGUgcmVtYWlucyB1bmluaXRpYWxpemVk
LA0KPiA+IGNhdXNpbmcgdGhlIGNsZWFudXAgcGF0aCB0byB0cmF2ZXJzZSBnYXJiYWdlIHN0YWNr
IG1lbW9yeSBhbmQgcGFzcyBpbnZhbGlkDQo+IHBvaW50ZXJzIHRvIGtmcmVlKCkuDQo+ID4NCj4g
PiBJbml0aWFsaXplIG5kbGlzdC5ub2RlIHByaW9yIHRvIGFjcXVpcmluZyBsYWdfbXV0ZXggYW5k
IGNoZWNraW5nIHRoZQ0KPiA+IHByaW1hcnkgaW50ZXJmYWNlIHN0YXR1cyBzbyB0aGUgY2xlYW51
cCBwYXRoIGFsd2F5cyBvcGVyYXRlcyBvbiBhDQo+ID4gdmFsaWQgbGlzdCBoZWFkLg0KPiA+DQo+
ID4gRml4ZXM6IDM1NzlhYTg2ZmI0MCAoImljZTogdXBkYXRlIHJlc2V0IHBhdGggZm9yIFNSSU9W
IExBRyBzdXBwb3J0IikNCj4gPiBTaWduZWQtb2ZmLWJ5OiBMaSBSb25nUWluZyA8bGlyb25ncWlu
Z0BiYWlkdS5jb20+DQo+ID4gLS0tDQo+ID4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lj
ZS9pY2VfbGFnLmMgfCAyICsrDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykN
Cj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNl
X2xhZy5jDQo+ID4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2xhZy5jDQo+
ID4gaW5kZXggMDhhMTdkZS4uMThiMTFlZiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL25ldC9l
dGhlcm5ldC9pbnRlbC9pY2UvaWNlX2xhZy5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaWNlL2ljZV9sYWcuYw0KPiA+IEBAIC0yNzA2LDYgKzI3MDYsOCBAQCB2b2lkIGlj
ZV9sYWdfcmVidWlsZChzdHJ1Y3QgaWNlX3BmICpwZikNCj4gPiAgICAgICAgIGlmICghcGYtPmxh
ZyB8fCAhcGYtPmxhZy0+Ym9uZGVkKQ0KPiA+ICAgICAgICAgICAgICAgICByZXR1cm47DQo+ID4N
Cj4gPiArICAgICAgIElOSVRfTElTVF9IRUFEKCZuZGxpc3Qubm9kZSk7DQo+IA0KPiBJIHRoaW5r
IGEgYmV0dGVyIHNvbHV0aW9uIHRvIHRoaXMgaXNzdWUgd291bGQgYmUgdG8gcmVkdWNlIHRoZSBz
Y29wZSBvZiBuZGxpc3QgdG8NCj4gdGhlIGVsc2UgYmxvY2sgd2hlcmUgaXQgaXMgbmVlZGVkIGFu
ZCB1c2VkIGV4Y2x1c2l2ZWx5LiAgSXQgY2FuIGJlIGluaXQnZCwgdXNlZCwNCj4gYW5kIGRlc3Ry
b3llZCB3aXRoaW4gdGhhdCBibG9jay4gIFRoYXQgd2F5IHdlIGF2b2lkIHVubmVjZXNzYXJ5IGxp
c3QgaW5pdCBvciBhbnkNCj4gImlmIiBjbHV0dGVyLg0KPiANCg0KT2ssIEkgd2lsbCBzZW5kIGEg
djINCg0KVGhhbmtzDQoNCltMaSxSb25ncWluZ10gDQoNCg0KDQo+IFRoYW5rcywNCj4gRGF2ZUUN
Cj4gDQo+ID4gKw0KPiA+ICAgICAgICAgbXV0ZXhfbG9jaygmcGYtPmxhZ19tdXRleCk7DQo+ID4N
Cj4gPiAgICAgICAgIGxhZyA9IHBmLT5sYWc7DQo+ID4gLS0NCj4gPiAyLjkuNA0KPiANCg0K
