Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119026;
	b=InOrAjcy41ewjw0BY41zrJLm9TD1Ax3r0KxcAvxbzxwN9/h8xYqsNpZLtUOh2GGEd52A
	 eGmLsuzN63U/Q45AFXh6dnfOg9KO+VDbayCFPo5rjtVvKLlUsV1YRYR6ED2Q/FpnxTMsi
	 YZfUP54AaFRe4NmHa3S0YIaUANn/ssHmvACdcafAUDW+E03ROkp9mLqTwPrnlOZqJEIeo
	 dskAaf07O5LqaymTPUMnWBQsf/HzoUFjjFT2NKq5iN4RvZLOzAGcWMqx/IFPnctIEXSes
	 f1d6aOYynHEZxEXmtQerzqj1lI7shFa3hhuVEnlvRPf5C0qQnD2mj0dVtucdXTTpIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119026;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 DKIM-Signature;
	bh=79YKUq2R+s+z+VHjkvxOABtj7HL9/Wnb+JjYBTxpNJg=;
	b=s9uLP/3EHqOSF/ArrAAHcjUC9oNa8dZpljIz9PiZvcHFs+mOIUAb83oFsxmzjIhs1xUf
	 +KM3nusGgzIXT5iH0YjZibLA7/BbMEuLd5GNHOnNXnxKUw32qgnZ5Url+21rG4xqv9TYe
	 fYCwP4a5H/+bGOxs6jntjpU3d/eS4btem5sJK4t4YvLbUVLvLJx+xdc76nsiv70Ij4GBP
	 ogMORg4Q7os6hE7jEqSE8y++i9HfyVLP7+s9kXs+JThTWszP2EAwtbt077XKs9T/FQdRX
	 1sa125bmkI3bqHFAS3KEy+3XozofGnuOlolLE2XMoH1GV2eYjIxFmiD5J9Db0yk+TqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=d2+n9ZPB;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 65232606A337
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65232606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=d2+n9ZPB
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.3.13
From: "Li,Rongqing" <lirongqing@baidu.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
	<david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: =?utf-8?B?562U5aSNOiBb5aSW6YOo6YKu5Lu2XSBSZTogW1BBVENIIG5ldF0gaWNlOiBG?=
 =?utf-8?B?aXggdW5pbml0aWFsaXplZCBuZGxpc3QgaW4gaWNlX2xhZ19yZWJ1aWxkKCk=?=
Thread-Topic: =?utf-8?B?W+WklumDqOmCruS7tl0gUmU6IFtQQVRDSCBuZXRdIGljZTogRml4IHVuaW5p?=
 =?utf-8?B?dGlhbGl6ZWQgbmRsaXN0IGluIGljZV9sYWdfcmVidWlsZCgp?=
Thread-Index: AQHdgW1WATHCckZFOUia6J8DK2GhSLdHUwGAgACb7UA=
Date: Tue, 1 Dec 2026 09:56:50 +0000
Message-ID: <7f5d51bda17c493fae4c1d59a778ecbe@baidu.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
 <179611372777.3305.14460916534844535223@kernel.org>
In-Reply-To: <179611372777.3305.14460916534844535223@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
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
	s=selector1; t=1796119022;
	bh=79YKUq2R+s+z+VHjkvxOABtj7HL9/Wnb+JjYBTxpNJg=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=d2+n9ZPBDR4ZnqveA+65xRi4HbX5qQBEZeCskQA4/1IZcnCl4xHGCsbAyI4fnrwaS
	 SIiuxciJrLWcwkPGN3mxw/HeSpDMwHvE1AHb15zO/tt3zGWizXvFaeDonGGQBrMCE5
	 xOtwhhDlLjAzH3cDR8heTkQE02ryIJL+Sn80ybZ2yssT48DF/tcGkj4av1L1PRxzO+
	 1RjM81Nrcu3G8hC5c33iT/n1IdMcB2OAdwkwWsb7INr/ZrmHb83NB6gmv3rYdsqKYA
	 A0Coc4wdNd88k0Em0u99WVrk0TDHi1c6OSpY+ye1HofPn7z9DLQ36aLl6Lrb4rgBwW
	 JZ+2NHSZr+tng==

DQo+IA0KPiBUaGlzIGlzIGFuIGF1dG9tYXRlZCBtZXNzYWdlLiBUaGlzIHNlcmllcyBsb29rcyBs
aWtlIGEgZml4LCBidXQgaXRzIGNvbW1pdCBtZXNzYWdlcw0KPiBzZWVtIHRvIGJlIG1pc3Npbmcg
c29tZSBpbmZvcm1hdGlvbjoNCj4gDQo+ICAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQs
IGUuZy4gaGl0IGluIHByb2R1Y3Rpb24sIGhpdCBkdXJpbmcNCj4gICAgZGV2ZWxvcG1lbnQsIHN5
emJvdCByZXBvcnQsIG1hbnVhbCBjb2RlIGluc3BlY3Rpb24sIExMTSBvciBzdGF0aWMNCj4gICAg
YW5hbHlzaXMgdG9vbCBzY2FuLg0KPiANCj4gIC0gV2hldGhlciB0aGUgaXNzdWUgd2FzIGFjdHVh
bGx5IHRyaWdnZXJlZCwgb3IgaXMgb25seSB0aGVvcmV0aWNhbA0KPiAgICAoZS5nLiBmb3VuZCBi
eSBMTE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0IHdhcyB0cmlnZ2VyZWQNCj4g
ICAgcGxlYXNlIGluY2x1ZGUgdGhlIHN5bXB0b21zLCBsaWtlIHRoZSBzdGFjayB0cmFjZSBvciBr
ZXJuZWwgbWVzc2FnZXMuDQo+IA0KPiAgLSBXaGF0IGhhcmR3YXJlIHRoZSBjaGFuZ2Ugd2FzIHRl
c3RlZCBvbi4gRm9yIGRyaXZlciBmaXhlcyBwbGVhc2UNCj4gICAgbWVudGlvbiB0aGUgZGV2aWNl
IChhbmQgaWYgcmVsZXZhbnQgZmlybXdhcmUgdmVyc2lvbikgdXNlZCBmb3INCj4gICAgdGVzdGlu
Zywgb3Igc2F5IHRoYXQgdGhlIGNoYW5nZSB3YXMgbm90IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJl
Lg0KPiANCg0KMS4gRGlzY292ZXJ5OiBGb3VuZCBkdXJpbmcgYW4gTExNLWFzc2lzdGVkIHN0YXRp
YyBjb2RlIGF1ZGl0DQogICBvZiBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2xh
Zy5jLCBhbmQgdmVyaWZpZWQNCiAgIG1hbnVhbGx5IGFnYWluc3QgdjcuNC1yYzUgYW5kIGN1cnJl
bnQgbWFpbmxpbmUuIEJvdGggc3RpbGwgY29udGFpbg0KICAgdGhlIHVuaW5pdGlhbGl6ZWQgbmRs
aXN0Lg0KDQoyLiBUcmlnZ2VyOiBOb3QgdHJpZ2dlcmVkIGF0IHJ1bnRpbWU7IHRoaXMgaXMgYSBz
dGF0aWMtYW5hbHlzaXMNCiAgIGZpbmRpbmcgY29uZmlybWVkIGJ5IG1hbnVhbCBjb2RlIGluc3Bl
Y3Rpb24sIG5vdCBhIHJ1bnRpbWUgcmVwb3J0Lg0KDQp0aGFua3MNCg0KW0xpLFJvbmdxaW5nXSAN
Cg0K
