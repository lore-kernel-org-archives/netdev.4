Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647371;
	b=3CVPQpKd5jnYlDc7nJxFim+MKE3s2+a6hLHaoiWEBzzvGiew0dW+a2zb1W79Fb73T5Qi
	 Bj/vuDX2M1b4ylbPcuamZi+FKp8wA0vzH17jLZ6JsRAl64PpoPCTvBTpZmEZZDTLUy0br
	 EJzRPbwNpCWnavu9sLwiiYyWN5/PosqMvh1IByWMGvRHrjqBhIj/9v9fRCzZs87QR16Zw
	 WMVNTpq91TcYoRux8Z4Lzs+IcmubkA+FIthCN46s21QXH5/fuJz2PAAgNccP0e0fKMBpv
	 HhYbPI9LRYpjr/ezLXIcQIdem95myDVeOu8OHu1U34RMUvhKa3PP97xxO+AlkeUSf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:Autocrypt:
	 Content-Type:Content-Transfer-Encoding;
	bh=fXwhFHgLNZdpsPrC6MNnpGbXUi9SqLXbyl0fkjmYEcw=;
	b=kccmzOkPsmz7hMMjuA0rgm/g8SSCWpb5rre2FJGJLpdkVhM6q3w7Ppa6L8zqO0DKwI7N
	 Fev0rklUAoeOrphzCf307mBHouBioxWJZzpwhmp35jB1x8aL/HpYBqU/g+gg7DHxQhnJF
	 gnQbuH5cn0Nrqn7hMmcMYOOr/8m/F33sf80JTGn+/3apGdyEP1B9Dvq53WtR4JXSWKYpE
	 bsqooOfbPDpPVA70hCoP4V4ptlKmJ46sFqlB/LDQrOP8vi7bg1brqE+RmUloylVX2fZdv
	 0yYV0vKXzN/qdl0qm8GTMGjtlFtXHj/kNlgg6332aPox5qYTqjhQtyxcFyzlG9QjFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=northflank.com;
	spf=pass smtp.mailfrom=northflank.com;
	dkim=pass header.d=northflank.com header.i=@northflank.com header.a=rsa-sha256 header.s=google header.b=DJ0qwhKm;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66739606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66739606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=northflank.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=northflank.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northflank.com header.i=@northflank.com header.a=rsa-sha256 header.s=google header.b=DJ0qwhKm
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3340335f8f.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northflank.com; s=google; t=1798647370; x=1799252170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fXwhFHgLNZdpsPrC6MNnpGbXUi9SqLXbyl0fkjmYEcw=;
        b=DJ0qwhKmduupnheuItPVKiJucCISwQktY/TcI8TfM1eLlr+DjGy7/boSRWxm1kjyZY
         f+8npkn7qSnqxDvnPRj5AenP1nYk214eHALQf2+iSbNjcrC48xElONc84TYceJf4sxs3
         aSyKCfQZSdiccUldOkxPg4TeXUCIktODRl4/cGdi7TyJ9eM64rFOQYj6cMmVqs6YUrxY
         uZlGm9znLredBp1qnfSRRPe/LVIicGx/VNmkdiLBJ/rv9Iasivtx1RLHV5ROHyDaFxU3
         JX8+aU4whAmyPq7tDS8JzrbQomS9360Py3UU/FZcvTU9zsvfPDaKTOw7Dy+5Q2a51bGS
         1YJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647370; x=1799252170;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXwhFHgLNZdpsPrC6MNnpGbXUi9SqLXbyl0fkjmYEcw=;
        b=d/Y6VoDIo8G4ZDjrlgVEZYinJZzY1Tchk4hoI0BVC2QuYOvc0xOdw2MHdZskrrW1sb
         djANhcn3gGhuW/lmYIdwaV+RynaD4sbgIhv5MFFQk7ibSZK3Xi8mf8/xKyZ/3BZCV6kk
         pCnG7+0S/TWbDdPPxAxBYdn4l9AUmFNlfytahtzWPlboCXjZFYE/+Oar9ZPyJdagZ200
         GDm+oR/wME88xNda1GgOawWesLkBpSDajngUuphzUlxk9Fozw0UcBJW7uUy2ZWdWsSq5
         pfdrZCIy3G3CeDmiV5/0JBPH1qEoaEalXJji35eNxsuc8E2HnscXGoS6g/7xP3bEISin
         +FBg==
X-Gm-Message-State: AB4q+uF8bm50Oo4xVC2iZNm+cfDWBlZm4iN4bJd2ORC+mWs6we4dx0W3
	u/fZFpbvvarYvHrSTemfNkDcLXsmzOiZzAwKk4U1dAn9zKJzRTqlVIa8d5H7aXsnvZ4=
X-Gm-Gg: AZFdTZfEzMDpKWuiVdi6hu/sxViFI5zgWrcn5ZwfhcriG28YObKpCRIIk6aQT2DTGIA
	mXLzGK2mARgHrk6EF5Umkc5ehsEZx8qaPPks5DQ8Mcqn/5HNHtTKbruWu1Z/FAaCtn9Lai9iFPU
	/AVo0Yzr7Wo3t57T6ij7Y+Raa0EWGx8QLkH61s2QZK81QJNjuq7j0obwrgZ324KL4Jorm4noRPJ
	q+3oWXiqiwTYrg99gvF0+zIEbxh0BBNRtTVQo0cY6IlnaDrbp2tvRVZFJHqONTDuBmstb4xmjSK
	CX106/WZI+CFjd/wkRfuLty08wPuAuhN1XsYIPRWiOmz7tmW35HQ9P6fosRCJgPvUxKAneNl+3z
	UKKBPyZExv865zA/qaUhwMHN8DWNjMX/rUZC/Rs+pW3UIAzUo4Jzz9ThRpouygKX9SBEcPJu3uB
	HgUB5eHtJpkGx52SV20XQZJ4opWCcACFku7YQaipC82hoFMPHQamfML4+HeO7orLjvufZZPqBRy
	4QL0qffsOFSb1DwuFqh4yuNYtm2TAGUWtKO9uPRCeAmLgVuC9qNn12HqQlwMNZTKaRhUHmWqXsr
	DdzauhOlbLqIPODUXZGbfw+9WasRVkYVK5jyHJq8z291WbEatVQZSEdHDVOa8CQkvr0crQbBlQC
	Tx7UArn4vtN8K36WnOnXHuHyjIA==
X-Received: by 2002:a05:6000:4201:b0:4ef:6649:4c97 with SMTP id ffacd0b85a97d-4effbcba0d4mr39775662f8f.10.1798647369346;
        Wed, 30 Dec 2026 08:16:09 -0800 (PST)
Received: from [100.120.212.1] (201.247.147.34.bc.googleusercontent.com. [34.147.247.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm60956704f8f.54.2026.12.30.08.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:16:09 -0800 (PST)
Message-ID: <c1e82356-9e98-4ece-b2f8-f30ccd7a436b@northflank.com>
Date: Wed, 30 Dec 2026 16:16:08 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org, gmbnomis@gmail.com, edumazet@google.com,
 kuba@kernel.org, matttbe@kernel.org
From: Cameron McDermott <cameron@northflank.com>
Subject: Please backport 0e24d17bd966 ("tcp: implement RFC 7323 window
 retraction receiver requirements") to 6.18.y
Autocrypt: addr=cameron@northflank.com; keydata=
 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
 4r2oTeBB4iAj79bdrHbupArmuSBRDl75ZOep
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGksDQoNClBsZWFzZSBjb25zaWRlciB0aGVzZSBtYWlubGluZSBjb21taXRzIGZvciA2LjE4
Lnk6DQoNCjBlMjRkMTdiZDk2NiAoInRjcDogaW1wbGVtZW50IFJGQyA3MzIzIHdpbmRvdyBy
ZXRyYWN0aW9uIHJlY2VpdmVyIA0KcmVxdWlyZW1lbnRzIikNCjgxNzE0Mzc0YTI5YyAoIm1w
dGNwOiBrZWVwIHJjdl9td25kX3NlcSBpbiBzeW5jIHdpdGggc3ViZmxvdyByY3Zfd25kIikN
CjkxOTM0ZDQ0NDY4ZCAoInRjcDogcmVmaW5lIHRjcF9zZXF1ZW5jZSgpIGZvciB0aGUgRklO
IGV4Y2VwdGlvbiIpDQoNCkFmdGVyIG1vdmluZyBDZXBoIHN0b3JhZ2Ugbm9kZXMgZnJvbSA2
LjEyLjYwIHRvIDYuMTguNzEsIHdlIHNlZSByZXBlYXRlZCANCnJlcGxpY2F0aW9uIHN0YWxs
cyBiZXR3ZWVuIE9TRHMuIE9uIHRoZSBzdGFsbGVkIGNvbm5lY3Rpb24gd2UgZXhhbWluZWQs
IA0KYm90aCBlbmRzIGhlbGQgfjQgTUIgb2YgdW5zZW50IG9yIHVuYWNrZWQgZGF0YSBhbmQg
ZHJvcHBlZCBlYWNoIG90aGVyJ3MgDQpyZXRyYW5zbWl0cywgd2l0aCBCZXlvbmRXaW5kb3cg
YW5kIFRDUEFDS1NraXBwZWRTZXEgaW5jcmVhc2luZyBvbiBib3RoIA0Kc2lkZXMuIE91ciBt
b25pdG9yaW5nIHNob3dzIG5vIHN1Y2ggc3RhbGxzIGluIDYwIGRheXMgb24gNi4xMi42MCwg
YW5kIA0KZG96ZW5zIGluIDYgZGF5cyBvbiA2LjE4LjcxLg0KDQpBbGwgdGhyZWUgYXBwbHkg
dG8gNi4xOC43MSB3aXRob3V0IGNvbmZsaWN0cy4gV2UgaGF2ZSBydW4gNi4xOC43MSB3aXRo
IA0KdGhlIGZpcnN0IHR3bzogdGNwX3Jjdl93bmRfc2hyaW5rX2FsbG93ZWQucGt0IHBhc3Nl
cywgYW5kIGZhaWxzIG9uIHN0b2NrIA0KNi4xOC43MS4gVGhlIHRoaXJkIHdlIGhhdmUgb25s
eSB0ZXN0LWFwcGxpZWQuDQoNCldlIGhhdmUgbm90IHlldCBjb25maXJtZWQgdGhlIHJlc3Vs
dCB1bmRlciB0aGUgQ2VwaCB3b3JrbG9hZCwgYW5kIHdpbGwgDQpmb2xsb3cgdXAgd2hlbiB3
ZSBoYXZlLg0KDQpUaGFua3MsDQpDYW1lcm9uDQo=
