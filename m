Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917436;
	b=D5GfpJ+SZwK7tWU86U+EKVZPQWQbR2tz0Ywz8HgqAG94By2M1zLMHkLsSgAxYxdPQlst
	 T41tEv1g2O+Q24+5CDw8lWoGoTbG8vvSJsfADFjE7gRok/+0Ifj3tLz0TCQKXXfNBhwUY
	 fxVKgV9qJ2LoMO174iFWCSu9QDSPTnHypCGA8dn/GNu/gseIIS4uNxiOMs/qZxe83xuOe
	 sxbglHnc4qLMqoIw3EF5Tlr5rCvP3gYb1Y56UKxbeBn/Nf/LOAeZavU83X+bXG89Qc40Q
	 iVj0pQIE61W8Nub7eo7XLCMbluBc0zIIyikP0t9Wzgg333uo+A6y9SvQNzBR3uUv/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917436;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=edH6yYMR2KYM8M0VRhBcL/YXtBm1Wlpi3O7gxsniC90=;
	b=SJUeGtXGbb4Oyf++L//ajL7UgrzhEQFleZg02Ms9iWEyOq+97JolgRFnsXpdL/OpFXJA
	 FSE7WoOI/WvQFEmW4GACHr0AZpcoDg8SOqAn2DEvR6fipDVhXwW5Eoybmpcupee5joHZN
	 e5LDgjqBrTBQdwzuyVBQo3phGqOx8ZT2l2roXWyjZO4Gk0t7ejqG0fpU3bAjLBTrnnl5O
	 nQ8/q5bMnIZ/ElSYVZ0uM6OG5LdE+Iqg8hsvjuONrG2Pu+8Tn4b0kbiItY8/kexNYIUp2
	 karWClc/5aLH+Xs2WZ9Iq9l/z5yYA8Lv9sqAkawfYf+2u9tk4kt8eR7WkC12KoPdqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=AW2wDYrx;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9F7606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=AW2wDYrx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797917431;
	bh=edH6yYMR2KYM8M0VRhBcL/YXtBm1Wlpi3O7gxsniC90=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=AW2wDYrx5rHGLrYN1d/QbhDKoqWOd69oycN6BDKxaaeOw+OCIe10gdxD8YYd7iFY+
	 UMOZiXMr6T/TnLtwaHivEJ8o9hZRBei58L5asR9ec+Ri20tE6lO/1n22iFRu1yAJ5x
	 8lilGc+VcEhB9/XfhfF+VFRceASJ7LOUwCz+UNvg=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-XMAILINFO: Ni24FD4hLGY+mQSCrpkl498yvLKqBoUAOiphqjXlzeu95Dn3wLq1m9TrUtkIlR
	 4djiIoybJJ7MFk+jUv6g8TfF4fMTE7LM1SW3hQcUYm9Fg4Ny8Q3eVSfSVVx8l8bLwQ7+OmYN+9kZU
	 rTKDll4nbrJa9Z5i1nlMBST25Fmv7TBI4tNEkvZYukZwWkJp/xHo8/Gh2TZQfZNxF9pcGYLyKb5tp
	 WGaXG63PQze0ixZjjYFeOFW74L5UTKZDaIt4lsQ0L4BGBiznMrryn8sGpCH44h+A82/rtg1ldtdpA
	 S4/O0TDkU3XKPnyeQp8kY4MFSxhUm4JGV+5GVjAyI8mfqIvHx5jkGYpO5mH8aNiH4RsB2SzYgN/6W
	 dUQN6gmHhT0/klX2pWS6AGVqk5TP8lK5mLtS77uTTCq9JGn6Nl7i0Ua4cMCxTz/64tQ2cHfOrqm8g
	 7KqIAS9yZG6YauCp//H/5tiXiTJ/AsOn5prAfw/6Ox1NGhOoNRKrk2nztCgaDABpnQjHpI/NRSRYX
	 PxjV5lnD7ZRbtenDk3w4eSUG6TQUgt7evn/6fT0U5K5Y0eBETNr4aPCvRTPiZoK6xJIcnYIyG980D
	 EJ2MkRGu1o82LEMPaez7hfWbDIQed1RVJKHvBoJe8ZZNAeG5ELaL8HMqAwXWsbJmwSE3ydrHQMJuT
	 B+Okpy/3Y6wgz3EuXsSvzciestZzpkdrgU8/BMjDTyEsz73QtInPpp6Zra2qrgH9jY3xVBn8aSXNx
	 th6Gm45bINUrlm2SCiUF4r+FIHZbteYSvZ7sTeH5Bq/6KUUd/Kz4dlEuu9zbE866T97k2fZ0OGZYQ
	 9m+VCuvS6aynccgJvbuJA5+LGBBDo5zGT0+nUd9AvxmLE3GF35QSF/zds0KkzCkuTWDrGaUlOGkTo
	 DhQ0nij9gxhPLh/edbhoUQJAy8NNhnf96jXM1erWhBYVIixO2GFCFCBRTHcuGtibpJaqJYrmpx2iP
	 DudUenmefKmEWUMpNrJcQwynZNMq63HAhfLcp+/EF3tQ7G+UUIBW5oCrw+eSvACcTwJ53Ap7FynJV
	 cqC4VSepw7LidQ67Wu55+uFSWGh2KJXIzk/QNUwyKprI4uMzB4ZB5Klbo1vG2/1NvPUq/
From: "=?utf-8?B?ZXZhbmdhby5kZXY=?=" <evangao.dev@foxmail.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzaW5mbw==?=" <netdev-bot+sinfo@kernel.org>
Cc: "=?utf-8?B?V2lsbGVtIGRlIEJydWlqbg==?=" <willemdebruijn.kernel@gmail.com>, "=?utf-8?B?SmFrdWIgS2ljaW5za2k=?=" <kuba@kernel.org>, "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>, "=?utf-8?B?RGFuaWVsIFphaGth?=" <daniel.zahka@gmail.com>, "=?utf-8?B?QmhhcmdhdmEgTWFycmVkZHk=?=" <bhargava.marreddy@broadcom.com>, "=?utf-8?B?S2lyYW4gS2VsbGE=?=" <kiran.kella@broadcom.com>, "=?utf-8?B?QWtoaWxlc2ggU2FtaW5lbmk=?=" <akhilesh.samineni@broadcom.com>, "=?utf-8?B?RXJpYyBEdW1hemV0?=" <edumazet@kernel.org>, "=?utf-8?B?UGFvbG8gQWJlbmk=?=" <pabeni@redhat.com>, "=?utf-8?B?RGF2aWQgUy4gTWlsbGVy?=" <davem@davemloft.net>, "=?utf-8?B?V2VpIFdhbmc=?=" <weiwan@google.com>, "=?utf-8?B?U2ltb24gSG9ybWFu?=" <horms@kernel.org>
Subject: Re: [PATCH net] psp: restore psd->generation when key_rotate() fails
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
Date: Tue, 22 Dec 2026 13:30:28 +0800
X-Priority: 3
Message-ID: <tencent_4846B83FDCB1D2702FD4DD6F74C3CA69C909@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
	<179791677863.3287.17460863895060969728@kernel.org>
In-Reply-To: <179791677863.3287.17460863895060969728@kernel.org>
X-QQ-mid: xmsezc57-0t1797917428t0vb6fq78

PiAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQsIGUuZy4gaGl0IGluIHByb2R1Y3Rp
b24sIGhpdCBkdXJpbmcKPiAgIGRldmVsb3BtZW50LCBzeXpib3QgcmVwb3J0LCBtYW51YWwg
Y29kZSBpbnNwZWN0aW9uLCBMTE0gb3Igc3RhdGljCj4gICBhbmFseXNpcyB0b29sIHNjYW4u
CgpIaSwKClRoaXMgaXNzdWUgd2FzIGZvdW5kIGJ5IG1hbnVhbCBjb2RlIGluc3BlY3Rpb24g
b2YgbmV0L3BzcCB3aGlsZSB3cml0aW5nCmxvY2FsIGZ1enppbmcgdGFyZ2V0cywgYW5kIHZl
cmlmaWVkIGluIGEgUUVNVSBWTSB3aXRoIG5ldGRldnNpbSBhcwpkZXNjcmliZWQgaW4gdGhl
IGNvbW1pdCBtZXNzYWdlLgoKVGhhbmtzLApZdSBHYW8=

