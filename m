Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537380;
	b=M9qXKPpzmXXQZsCGzY1IkOit9m1tNQ4omUiyDBjOK+cg+sD6PLG8wJfWD9KfY5x7jyfh
	 v4JI30XTTkcSGJ5VAgK9nrdRGXLNmYjYXWigMpqdMX+8T3u6fp/bVaD9uAOfV0F7CcQC2
	 soYSTNO0JawsPzHFda62ydSXCcQWfEP/ZgssHZ9P9jucBYJMriU1sWBL46yc+iuOXMZaY
	 t0nayYuIjKgJxzTL7sJKO0Q3t7WSZwirmz7JPJTS/XaGWWxYs5RzgBlp+V8DBJVNSQ5CR
	 VVz443vJz6GZjP9gyJhSlBItNfSmHYzuyOqNJrDw0f/80mrsvb9ZV00LbjEi8nDKxUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:Content-Type:MIME-Version:Content-Transfer-Encoding:
	 From:To:Cc:Subject:In-Reply-To:References;
	bh=qD0Nv6jwThDgyoEczCu06w1rJqGbHc1MuUfQzgwSte8=;
	b=ZNEhhfLbSNk6gWK2WmyzC5aopg4uJCnNWuBR77VtKFRaqaKBRXLSFdtPdKT0WiArvmY2
	 CTlEPmz//kJKN4OsSls4Fd3f53U8sfqlEn7co/M+o+DitfaiEPYbwuNEt/Rwsdi93S2sr
	 1mcCl0CQmUMSvQ/Yf799vgg3HvD81CaFFoApicAun9wVvoPG6bnQLc6RVQVpRm40Vxv40
	 bch9xVsVnM7YiXCsvU8adKnH2NsYGXmztvnn4GkBo6Yx4S83G4sQu7k4OGNb72faSM/7G
	 Ie2SfWR17fBt70z6G/lQljJ6OsVVVd0syvdRdzyL9sTU6LHtIbUDipLqVcbdeJTUj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxCCbMrY;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00631606A33E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00631606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxCCbMrY
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso730124f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537378; x=1798142178; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :mime-version:content-type:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qD0Nv6jwThDgyoEczCu06w1rJqGbHc1MuUfQzgwSte8=;
        b=YxCCbMrYd9PSbhocrL6rHRgPaaG1DXrQIXDoNiAVqPNv0KGWAwy9mcv9/wvIh71qjD
         //MSXIdKD2MYOWMY5+otc48PIpr26F21rdtcXII+/qxVjKbzxHXNDnrUJJaytEUrK1al
         vazxoaiLOSE0ky17gRJVW7kx9C7uA+W5OuT7CgYqrtgeuKV6DudxQRXP27Q6RVYgKxKc
         3oywJ/5I2colMFqIk3r02GW5I1WVFrGztx8bl1kbQ7DjQ0nuIwVnWGV0HCepgoj+VQfB
         y8JCOOJnGMC3Bvvn6hVD1OcCF1692IHQjzq7rWmUDNCKlxlUHugwjFu2i3hXRUTJ3emu
         t/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537378; x=1798142178;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :mime-version:content-type:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qD0Nv6jwThDgyoEczCu06w1rJqGbHc1MuUfQzgwSte8=;
        b=ZNXRxshLmCB3H6Gphua2d3YSjSF4sly6wBeSBV2dag4XBR4R+hfi73kIzuSyif269z
         Ow8SGSXxvjRy+B1pdq0li9Dh5IZhIi4AGtVneBKd4ocUJTP8lDyibnEvizKUJfsAH+3D
         Qi3cEb2A0yNJUZltEf+8Pd1lsV1MGj4Y7un0jBihz070Ht2PI5BSsgP3qksqngJqO+Ba
         9n8E7vD8cHA4hMf3ZBxbhOanoq6RAXsxXpJ20zNcTmTOGUQJr9glt01I+aMrrYta8no7
         f5MBGwv9ItytlZvg2MBqzugO7CUNtDPPiXkLMoC7gYrpzOMy8yBopEjEjbqh+CouqgUx
         hP6A==
X-Forwarded-Encrypted: i=1; AL+hErEharZkkGlFdrWKn+TWmb70YJHJHrxLNGPHe+4g/ytD2LN6zdcx8nOBrvAYDn3Ku3bViqLE8+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJS625Bc4lKoDF8YlGeOWb323IzQtaXeugfbR4Nq6JTANF5ti
	6h5WARvt5wmIRVpn5zNaHubtnr1qUldVfB/C9u6ts7zCj2iJJP0qm6s=
X-Gm-Gg: AZFdTZfrZmXDQC4WSJm2ATHvRS3uvqzI5eTdYg6wuxtqAy2sGgTcE/Dy715xeF982Om
	TVxYdMlcVtI0tytMBSYjQvsI5dhFMkQrA3jXXk7ovgoggaBOVUbnsXDziHgA8+k6mzvQ2hgOi4Z
	Kd/p5OkM6vqD9a+nANcaQGgIy0hmLZwCYuiBqqZ9k7gSUE37BsqHZ3IbVMQmyH6PKPhsnadI8oB
	7j1b1W14bfIppevBXHKc5hnCq4cnm91ypgcUTuYlqppR/ByE9KGwaY1mgOyv+TolHOmQ8AGnFTG
	i1U7KuzGlOLV9MrmKayvxiC3iXIZpKHS8eZscHoXmXhLJkJDy6JJImG49gTEXL4ILPSgtfM5geH
	FWQiJSTEdqqp2UI6Dq18DP6flZKlicXGUMuthkAF8YrebFwEJGcuQkJxnBKbxO4QXpYbsQtLofN
	NJUVOMh+kZD8ynRenqjxho9+oHoHziTWQWqs4lfje5OMSoAa4gLfsIdl/6PWwTcJrkTKrbaeL0F
	bt2VFD9zuyxr5QgJTTheh7EV00hgeo/2W8RlVXmiz7+K4X2LQ==
X-Received: by 2002:a05:6000:438a:b0:4a3:777a:a964 with SMTP id ffacd0b85a97d-4ec17a6a7a9mr5113734f8f.0.1797537378159;
        Thu, 17 Dec 2026 11:56:18 -0800 (PST)
Received: from [127.0.1.1] ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm14726224f8f.30.2026.12.17.11.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:56:17 -0800 (PST)
Message-ID: <6b243e61.486b7074.28f214.81c2@mx.google.com>
Date: Thu, 17 Dec 2026 11:56:17 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch, maheshb@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
In-Reply-To: <179752140186.3303.14598682405966081778@kernel.org>
References: <20261217152434.3619277-1-tristmd@gmail.com> <179752140186.3303.14598682405966081778@kernel.org>

VGhlIGlzc3VlIHdhcyBmb3VuZCBieSBtYW51YWwgY29kZSBpbnNwZWN0aW9uIG9mIHRoZSBYTUlU
X1JFQ1VSU0lPTl9MSU1JVApjb25zdGFudCBjb21iaW5lZCB3aXRoIGkzODYgc3RhY2sgY29uc3Ry
YWludHMgKDhLIFRIUkVBRF9TSVpFLCBubwpWTUFQX1NUQUNLKSwgYW5kIGNvbmZpcm1lZCB3aXRo
IGEgcHJvb2Ytb2YtY29uY2VwdCBvbiBpMzg2IFFFTVUgVk1zLgoKVGhlIFBvQyBjcmVhdGVzIGFu
IGlwdmxhbiBMMyBkZXZpY2Ugd2l0aCBhbiBJUFZTIE5BVCBzZXJ2aWNlIGluc2lkZSBhCnVzZXIv
bmV0IG5hbWVzcGFjZSwgdGhlbiBzZW5kcyBhIHBhY2tldCBpbnRvIHRoZSByZXN1bHRpbmcgcm91
dGluZyBsb29wLgpUaGUgc3RhY2sgb3ZlcmZsb3cgdHJpZ2dlcnMgcmVsaWFibHkgYW5kIHNpbGVu
dGx5IGNvcnJ1cHRzIG1lbW9yeSBiZWxvdwp0aGUgdGhyZWFkIHN0YWNrLCBzaW5jZSBpMzg2IGhh
cyBubyBWTUFQX1NUQUNLIGd1YXJkIHBhZ2UuCg==
