Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527701;
	b=rdn2nU0DlLvxTXRNYoXCoe2MTYFFwX2dVGNDhiDHYko0eajBi4aWvGS9N92iqNlSpi3I
	 vCS1DhrSRWEnTdEWK+cp+rHZdQlSbuKeN85Di/oHW6b7l5FRpHxUCY47vByJ2eGLN0TuT
	 vawjDmo0O0Eq3zlsY3xwtvD2vKYaT7AAo2036g23tGRdLYDBjN0PDWpfIpLn34WIoiDJO
	 0TU+93rUCoee4FvpBBunhKqGyMG1xke+q+/myzjlYlGWV7bdDl+bFrGwwMNJKHpt8IjMA
	 GiLypl6GsfeQ8gUiGpJqQHzFHdUuj5zP9JnosdJizI85wIBdUqx3AvxXwExyeQmc/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527701;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:X-QQ-mid;
	bh=ysA+5RQfVqbAb+SJIxDgwvC6GZ/2FSWmDUqYpvwkehI=;
	b=DDDgOGfMCakeY+bC3Iqh6ZFQ2Nm+U2j1AElhr+DQJ2zhYRoHfc/Zw/EMYBdxvlHjiTP5
	 a7Oin+V1uejpM9CJ+cjh7WohZcDmWdMPGHnJCqswGGKWh/Rul1xOqVdkmPmhFikCz+iwH
	 WsS+yk9V+Hp28lbf8wrq4FfDFVjtml01r5EbAGxYJSsjItAxiG0zjwo6vF1edxEQ+e2iA
	 kRcXV+vSW/8D5bfbSr25Y0G55LSBE8T7nk7L/XZQVnxxaErCqByCxsKxwt03IzJaoyccz
	 tNad05ytdy8qNqbmWUh12IB8O6dyEtg44bDJg3FIf/b9che2IqbKlO7h6ZTaW/wISyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Jh/ZrM5y";
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D31606A33F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D31606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Jh/ZrM5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797527687; bh=ysA+5RQfVqbAb+SJIxDgwvC6GZ/2FSWmDUqYpvwkehI=;
	h=From:To:Cc:Subject:Date;
	b=Jh/ZrM5ynfGS9W8N6veCrMgDgt4nrNjfAyfVm13mUducmw+2PAqbSGZ9PhAk5XFxj
	 Kw8OAA4pdQv/85NUJyIn+dejpEL75uVm+q+D2/1LcntxJ2CT/Z4+DxgUMGgUVWMAub
	 S/Hf0BCrP7SI5s2uzkKInYvBhVqTDKLdPdqFOyCc=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-XMAILINFO: NOCVdBo066pNYCyV5k99QQfeAPLvscP8QFAmYvYikey6Hjob3ibnl+yLahkXDy
	 8cShLMRD4vsqjYOG5WWcA8lyFgpvl1l9xGJd9m8TVCaj7+mHt/H5ucIGt8LG3+w2GRiP0qgr8K0WN
	 4JtwsAPTsX31btgydZkf/qZv2nZJb54/2bu18/hjqXvG6JQOwvYJg0K8jWE+HuFqPGZPnyMkdPA88
	 RW7HyHTYKJEeTbk2m1gRfW7vU+HVplCZ6TwGqf8XFioWPeTa0DQvVYfytwB/WvYf9uLGBuRGnkz7H
	 64DdKpJ4z81vq1zO7cI7OBgsP5XfHnigHuqWoulP/bRbsT7YM8rm501amGHqpwCrDFR0LLzNvoN9x
	 0EcTfZt74Ix431XhSyDZxQv+8lsRZSyc0/fQo2gT5wyIhpzh2KGS/zhDAnw+8ve8E3bk52gw11tta
	 raaP1UeKvGUedKHxAsiQU4WwwPAZEgY9/BbnzmYrPl+QR9+PJoejzon5YSUtZxGhxCk3/TcFmh9e/
	 aX8J1B0rNh1p1WG0WI9n1VhuLwEU5JCKLCMb5nFq9dxzTmdRlLttnm5f4hohQXyYf6vysjAAOYAYK
	 PDL8dGr0ztwyyQdM8DKIoYemU4XtLxfiyIEndqNbffRqiY9OmDd88ka8z0XRlCYC5osTTRpbWAAkg
	 FpVh2wedUPwVmRp4FkKbVnqxBnWP9zGow0m6sQgQ8oBJ7jW/x1Oc8oLa++H1ZeeOoxILER2b7muLS
	 N993POQWxg/Nb2zrxnnaI1CtvUa9dINq66rFMPUVVlNtzv2MUW3pvjEb25FACtajwxdSy+8fVq0fY
	 LQwvIE7/5kMTnkthoC0t71s6gRcQj6KxKDurgQgJFqElyOrY+3FxfPmTei1Ay/xlayGhpsC3UCuJE
	 vYhWtT7Mpunke7z9n4nVWjZ8F3uw3LAnVW3XbOfsoRKwjjOqbBfrCNtoV4IqRGYaEoXum7D0vZ+gP
	 xdeMdvR5yE8V6mT05bhatX0QiNsZp2MC9UzXwFbdmbFhc+RWc2LrNs8nnoWsoCIrFLODS9/ltXjDj
	 v2tr3
From: "=?utf-8?B?UGhyb251cw==?=" <3036798239@qq.com>
To: "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>
Cc: "=?utf-8?B?d2lsbGVtZGVicnVpam4ua2VybmVs?=" <willemdebruijn.kernel@gmail.com>, "=?utf-8?B?amFzb3dhbmdpbw==?=" <jasowangio@gmail.com>, "=?utf-8?B?YW5kcmV3K25ldGRldg==?=" <andrew+netdev@lunn.ch>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?amdn?=" <jgg@ziepe.ca>, "=?utf-8?B?bGVvbg==?=" <leon@kernel.org>, "=?utf-8?B?bGludXgtcmRtYQ==?=" <linux-rdma@vger.kernel.org>
Subject: [PATCH net] tun: reject ARPHRD_INFINIBAND in TUNSETLINK
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Fri, 18 Dec 2026 01:14:45 +0800
X-Priority: 3
Message-ID: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
X-QQ-mid: xmsezb41-0t1797527685t4ux8amle

VFVOU0VUTElOSyBhbGxvd3Mgc2V0dGluZyB0aGUgbGluayB0eXBlIG9mIGEgVFVOIGRldmlj
ZSB0bwpBUlBIUkRfSU5GSU5JQkFORC4gIFRoZSBJUG9JQiBydG5ldGxpbmsgaGFuZGxlciB0
cmVhdHMgYW55IG5ldF9kZXZpY2UKd2l0aCB0aGF0IHR5cGUgYXMgYW4gSVBvSUIgZGV2aWNl
IGFuZCBjYWxscyBpcG9pYl9wcml2KCksIHdoaWNoIGNhc3RzCnRoZSBkZXZpY2UgcHJpdmF0
ZSBkYXRhIHRvIHN0cnVjdCByZG1hX25ldGRldiBhbmQgZGVyZWZlcmVuY2VzCmNsbnRfcHJp
di4KCkZvciBhIFRVTiBkZXZpY2UsIHRoZSBwcml2YXRlIGRhdGEgaXMgc3RydWN0IHR1bl9z
dHJ1Y3Qgd2hvc2UgZmlyc3QKbWVtYmVyIGlzIHRoZSB0ZmlsZXMgYXJyYXkuICBUaGUgcXVl
dWUgcG9pbnRlciBpcyBlaXRoZXIgTlVMTCBhZnRlciB0aGUKcXVldWUgaXMgZGV0YWNoZWQg
d2l0aCBUVU5TRVRRVUVVRShJRkZfREVUQUNIX1FVRVVFKSwgb3IgcG9pbnRzIHRvIGEKc3Ry
dWN0IHR1bl9maWxlIHdob3NlIGNvbnRlbnRzIGFyZSBub3QgYSB2YWxpZCBzdHJ1Y3QgaXBv
aWJfZGV2X3ByaXYuCkNyZWF0aW5nIGFuICJpcG9pYiIgbGluayB3aXRoIHRoZSBUVU4gZGV2
aWNlIGFzIHBhcmVudCB0aGVyZWZvcmUgY2F1c2VzCmEgTlVMTCBwb2ludGVyIGRlcmVmZXJl
bmNlIGluIGlwb2liX25ld19jaGlsZF9saW5rKCkuCgpUVU4gZGV2aWNlcyBjYW5ub3QgZnVu
Y3Rpb24gYXMgSVBvSUIgZGV2aWNlcy4gIFJlamVjdCBBUlBIUkRfSU5GSU5JQkFORAppbiBU
VU5TRVRMSU5LIGxpa2UgdGhlIG90aGVyIGluY29tcGF0aWJsZSBsaW5rIHR5cGVzLgoKRml4
ZXM6IGZmNGNjM2FjOTNlMSAoIltUVU5UQVBdOiBBbGxvdyBzZXR0aW5nIHRoZSBsaW5rdHlw
ZSBvZiB0aGUgdGFwIGRldmljZSBmcm9tIHVzZXJzcGFjZSIpClNpZ25lZC1vZmYtYnk6IFBo
cm9udXMgPDMwMzY3OTgyMzlAcXEuY29tPgotLS0KIGRyaXZlcnMvbmV0L3R1bi5jIHwgMyAr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9kcml2ZXJzL25ldC90dW4uYyBiL2RyaXZlcnMvbmV0L3R1bi5jCmluZGV4
IDk0MWE2YTljODBlLi5iZjM3NGZlYzJhYSAxMDA2NDQKLS0tIGEvZHJpdmVycy9uZXQvdHVu
LmMKKysrIGIvZHJpdmVycy9uZXQvdHVuLmMKQEAgLTM0MTcsNyArMzQxNyw4IEBAIHN0YXRp
YyBsb25nIF9fdHVuX2Nocl9pb2N0bChzdHJ1Y3QgZmlsZSAqZmlsZSwgdW5zaWduZWQgaW50
IGNtZCwKIAkJfSBlbHNlIGlmICgodW5zaWduZWQgc2hvcnQpYXJnID09IEFSUEhSRF9JRUVF
ODAyMTU0IHx8CiAJCQkgICAodW5zaWduZWQgc2hvcnQpYXJnID09IEFSUEhSRF9JRUVFODAy
MTU0X01PTklUT1IgfHwKIAkJCSAgICh1bnNpZ25lZCBzaG9ydClhcmcgPT0gQVJQSFJEXzZM
T1dQQU4gfHwKLQkJCSAgICh1bnNpZ25lZCBzaG9ydClhcmcgPT0gQVJQSFJEX01DVFApIHsK
KwkJCSAgICh1bnNpZ25lZCBzaG9ydClhcmcgPT0gQVJQSFJEX01DVFAgfHwKKwkJCSAgICh1
bnNpZ25lZCBzaG9ydClhcmcgPT0gQVJQSFJEX0lORklOSUJBTkQpIHsKIAkJCXJldCA9IC1F
SU5WQUw7CiAJCX0gZWxzZSB7CiAJCQl1bnNpZ25lZCBjaGFyIGFkZHJfbGVuID0gdHVuX2dl
dF9hZGRyX2xlbihhcmcpOwotLSAKMi40My4wCgo=

