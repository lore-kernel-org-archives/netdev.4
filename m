Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099000;
	b=mr3wH1yq4DfRue84AoPGhpn9v2Njq2IYNqRnn7QNhvLyCr+DudnXI+X4iA3+ODAyb3am
	 920jeN1mL1antSPL+7kw/yiZEmeb8ujS0ChbBPnmWV22PuNCX3DRu1diCwuOQHVhpT+l+
	 kp8NdNm7dMI6jDdJdep4cvKFhgPgxf7DWXWmQtrmwNt7Hxm+kxbBAM6SB/aQtfHozP76s
	 B0Wjea4kbHIo0GK7yxe4XKdY6vhdLPh0LZSYOD+0/+TJpBj2rSMp4STCWIHX5gxHFguyh
	 9x1IGcdIfHfQHQTv8ssTVYqRyKkTpR0p5dilT+pHcyzekqBi1qAbB/T83MF4IpdXiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
	b=WiIPAkyWbacDPoZlSIgoYH9qlShkV9vMk9Aj5vtdMxh+WBtyNsGSlegKP9Yb+xvZYa1U
	 UTwnGEheKWJGY3UeAOzrjE8lo/6P/jkK/bud8IbusVaZQTxGV3YOvmhDDvQHNVEzlGqaZ
	 fOjz0RofJVLsdiQ+UzpT1X4oalLUztuj/ixlodvBJt8m5P1r8sMVJVbZESQ4fLhHlGx8L
	 cttRzMMTkkA/43XBpZX6gzSrNYRQ4WFc+M876Vmqja4YZ0QtWtW+jX6t6dlltdeIp5Zjc
	 /f29GQaTPLdw0nJqvATU4eebNrFM781nbtJTJxCHk0Epqw1v97WBHGMLd6S16aeFFtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DlG3t9Ib;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34BF606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DlG3t9Ib
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55abbe80d3so392814666b.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798098998; x=1798703798; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
        b=DlG3t9IbwLsme/raL9R6Xfs5mNsDRejbSl6eT2tk4UiSZkF1gugxJs/RZ8pN7/R5DR
         ySeXAI5crQsofWwpSEH9Sa3x4Ur2J+BPPGcfjk/GCcY0SICsNPDs7Bgvowz+J8P4s/5C
         Ar8jKd0VnmiZeNYBYg7xfoGuQpxqyH7i8SzbHa3Gf+38yz7Sm0yXNxeQYsmBnmOpcF6w
         fUBvqFb0KJQvWcrfNSExhPOWwUU+RTyDyjx3dJ0GSW6ZBOLzlTQXak2dqaGZkRfTmZRz
         hA2pp1weYACMu6/mgcIf5Fsrr6lRdD3xTaVzZTNTPPiPeGtIC18d3u8WYzTusCS78Eko
         7ZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098998; x=1798703798;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
        b=kLHoTFQBkU1KKZJwDriqG4oLTFG8fHerw42yZAm5SweWFiQiUEMTHTHTm0nEIrgiKS
         az1UmRuVyDbWsrpuy7unvUAQLwlqbnfFEK3Ry8XDVVytwfit0/XUCKQkpOD9B/rxbptA
         LQFz7CR0wmWJbPGfntWoqYH/um536TlV0jOgjAloywKiuR5e2It168CoxUYFAfawIw/w
         HErqjA8W/urmciNoWaN98URKvC/dz5vqOjtUAY4iS4NGbcxqoQV8TpjdrUqTUA9MnPRv
         MJATGSvnQvJt8BYEmNuWmNHFNlRvdRxQ5dbDIXScgRpkBdBuHnDWPYoAap0qlyDkqn18
         2R1g==
X-Forwarded-Encrypted: i=1; AL+hErHz4F44fZjahPh+Iv8rFKCBzVKwzhxsq5E6nEW4WCmThhO5L78lR4Htwea0yjp18NjyeF2JbMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0z90/euOkBFUxlbE9a40F33yRhNcrH3qP5Ug8koLiiUZPfB3g
	D2SNBCR7t7Wyqhtv8rJIH7uZisggCCA5yRrq5ZSr4R4i9OVuZ3lvbcLAlcw7cq85F10=
X-Gm-Gg: AZFdTZfsm7+fYMgX2q8gnXMQgVf0GnQ6ppbnJMhvRRwRBcI/pc59X/yRnqiS/lO1QDC
	WJyrN5z+sTj+vKrR5ieY17s5/cdEKs7XS5fdFFLDhiVK1kSSD1YVAu8RvV5e7ty0e5QfXvkjGyp
	4WX6wdVgK1gdiG4/3k9ZnPrj7hpisWwiaJHk7CLlPBRBNrnsXOZM4XaEq1CGZRpr/Qu76TzJgGE
	UK274cKpG9RN8UZcQdpw+6LSbvfKHpVl9ZKfYgnDs+aff8aNMI/ytdbP/PXNo/OyMdDjuO/GKVM
	BiDfFystzXEzq84FfWFIlcQk0vjCPhx0wNt4uXG0HDIlH9ftYwURrY/wK2PDromCcxy3vrFNQOA
	NrfM0VFY+o+e2Co/jqo7DXjL7UflO3u54X9SW81BuaiFWCuYIpz7k0nY+WpSllVL3gv4oONmMKr
	LAx9BSIX7A9BKS1RY/wn7YviFsURNUvHG8B5NewPK10x0Q6cdE4FsrpfiK4hPpah/ldm3Tnce69
	b2DQIHu+XR+bmpqYB9pfpufm+giGlNl2JBN/lIdw/x+/lILUuuHkTb+bFHUxc9zOwr93+km+U9N
	daBnFvXyqtt8EsFlnrRhtXneB2BOy1iF/5NlB/a4KP+UJyXweIBGeECdu71TQjVJdA9fjpEpIRu
	tIPx+6G36jh4khsLImCQL7iUrFMpFw+v6yLy/9VZZoTR9lNANav6nK2e/yLssfjEbYb6QUD+v
X-Received: by 2002:a17:907:cf87:b0:c56:8cdc:84d1 with SMTP id a640c23a62f3a-c59ea5fee3amr479814966b.2.1798098998280;
        Wed, 23 Dec 2026 23:56:38 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm412448566b.17.2026.12.23.23.56.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:56:37 -0800 (PST)
Message-ID: <1f52aa81-70ad-4cd7-aaee-7d41337b5cc4@suse.com>
Date: Thu, 24 Dec 2026 08:56:37 +0100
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
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jbeulich@aol.com, sstabellini@kernel.org,
 wei.liu@kernel.org, paul@xen.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------biJkW7ywC6lOamb62q0AAYlo"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------biJkW7ywC6lOamb62q0AAYlo
Content-Type: multipart/mixed; boundary="------------rxDPX5ce4harFr4Jwl0Hbie3";
 protected-headers="v1"; hp="clear"
Message-ID: <1f52aa81-70ad-4cd7-aaee-7d41337b5cc4@suse.com>
Date: Thu, 24 Dec 2026 08:56:37 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jbeulich@aol.com, sstabellini@kernel.org,
 wei.liu@kernel.org, paul@xen.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>

--------------rxDPX5ce4harFr4Jwl0Hbie3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjQuMTIuMjYgMDg6MjksIGNodW5qaWUuemh1QGNpdHJpeC5jb20gd3JvdGU6DQo+IEZy
b206IENodW5qaWUgWmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KPiANCj4gV2VpIExp
dSBhbmQgUGF1bCBEdXJyYW50IGFyZSBsaXN0ZWQgYXMgbWFpbnRhaW5lcnMgb2YgdGhlIFhl
biBuZXR3b3JrDQo+IGJhY2tlbmQgZHJpdmVyLCBidXQgbmVpdGhlciBvZiB0aGVtIGlzIGFj
dGl2ZSBvbiBpdCBhbnkgbW9yZToNCj4gDQo+IC0gV2VpIExpdSBjb25maXJtZWQgYnkgcHJp
dmF0ZSBlbWFpbCB0aGF0IGhlIG5vIGxvbmdlciB3b3JrcyBvbg0KPiAgICB4ZW4tbmV0YmFj
ayBhbmQgYWdyZWVkIHRvIGJlIHJlbW92ZWQuDQo+IA0KPiAtIFBhdWwgRHVycmFudCBzdGF0
ZWQgaW4gaGlzIFFFTVUgTUFJTlRBSU5FUlMgcGF0Y2ggdGhhdCBoZSBpcyBubw0KPiAgICBs
b25nZXIgYWN0aXZlbHkgaW52b2x2ZWQgaW4gdGhlIFhlbiBQcm9qZWN0Og0KPiAgICBodHRw
czovL3BhdGNoZXcub3JnL1FFTVUvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5v
cmcvDQo+IA0KPiBSZW1vdmUgYm90aCBmcm9tIHRoZSBYRU4gTkVUV09SSyBCQUNLRU5EIERS
SVZFUiBlbnRyeSBhbmQgYWRkIHRoZW0gdG8NCj4gQ1JFRElUUyBmb3IgdGhlaXIgd29yayBv
biB0aGUgZHJpdmVyLg0KPiANCj4gVGhhbmsgeW91IGJvdGggZm9yIG1haW50YWluaW5nIHhl
bi1uZXRiYWNrIGZvciBzbyBtYW55IHllYXJzLg0KPiANCj4gSnVlcmdlbiBHcm9zcywgd2hv
IGhhcyByZXZpZXdlZCBhbmQgZml4ZWQgeGVuLW5ldGJhY2sgcGF0Y2hlcyBmb3IgYQ0KPiBs
b25nIHRpbWUsIGFncmVlZCB0byB0YWtlIG92ZXIgYXMgbWFpbnRhaW5lci4gQWRkIG15c2Vs
ZiBhcyByZXZpZXdlci4NCj4gDQo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Fl
bXUtZGV2ZWwvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5vcmcvDQo+IExpbms6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3hlbi1kZXZlbC83MzY1NWIzMS00NmVmLTQ0OTIt
YWFkMC0xMTMwMmUzYzMwZDhAc3VzZS5jb20vDQo+IFNpZ25lZC1vZmYtYnk6IENodW5qaWUg
Wmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KQWNrZWQtYnk6IEp1ZXJnZW4gR3Jvc3Mg
PGpncm9zc0BzdXNlLmNvbT4NCg0KDQpKdWVyZ2VuDQo=

--------------rxDPX5ce4harFr4Jwl0Hbie3--

--------------biJkW7ywC6lOamb62q0AAYlo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmss0DUFAwAAAAAACgkQsN6d1ii/Ey/z
EAf+L0xc38fiZTmdaf2hrRmZoK5gsar9wMj/FqQYMG+GBAkVHs9pPqWsV4nXyqZL7Ugh+ILJP5py
ostMLIuswoxZoERW5Uee0fmvEdEPBgyqncUNxu4RJyiRxu+Fqg4NnAbAn2DlA25q3DOosKF4IxVw
nQDOy83g+dor0yyllVroHyk6W8ciy5xy8ZaMYohXDZvHXXSeyZEcFyvlrft3XjWZ9qeVZXVdwCx+
Wy4FvOSiYMR2D8i7iUobzlKnU00bblUAs8Eltn+O1RKaPR0ckqqksuA0ihWm/O/m7aY8JUlJ0VyO
OqN10AjSyfmJ30sTshiR5APS8LSldGE9xsoAJ0zMcQ==
=MsVq
-----END PGP SIGNATURE-----

--------------biJkW7ywC6lOamb62q0AAYlo--
