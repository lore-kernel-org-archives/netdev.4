Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195117;
	b=TdUC7GTGWeQHuWjSIdGaeWv1XPNORg0lBkzWDv7CS4A7d53cTbI4qlQjBvIbKAzoM8/v
	 U/fXoAW+J6Sl2SRmPmhMhJoh+JYKyoY8nA2Gqzocs48cFCgTKpXGLxNdVU5BJwQRwGKan
	 9Ua88EjVvE4si48hYk08+1zAUg7NKxwUnp4iywxPCd2Xu8o42vNViGBX3lT8wNqFdie+w
	 Ry23oJAS/kU3KRjato6KwMisubR0KNDtVvr1Ryz3vISzwa0myE+qDe1acHjanpUBg0Czd
	 ldZQCZAEQ6gLC0gECzE0d4q7EwYQoXFGB5BLlcvdwM/P6puoNX88LyQ11l7+Rt8tPfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EOssR9eVIrKpQywOnIMjNB+Bek5VX37z3skWug45Zfk=;
	b=tUmzlgmfiklg9k55odrzwsyV5bRNIH3kaTCfcYQzfBIb43qnIm+tj+K1G4+9hvwQklcj
	 OGLSF93VefQUJoOGq+BQlMyM0U7xI0lMKiHeCJrid7kXu2DdEMVhayT2KezX9/YpaLsDz
	 ffms3+Xawh6jG83MxNDNCtvQiihp7rRcI2Zu48dZGha8eBNWtlczLX1N6EzwhQ20XHY3z
	 l6rZ1hxpunYfXYRKRcgS8sAEfuUao3sf4YJCMCTevOuIzO+71hF0gaSDf1PmL6JMgV8L0
	 OkvxGaB5ybcBd1xzAjyx7vJi5yQQpJ/WWq71aw17hDGiiAITCmroUvKozaokv/hUOnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVvATQJx;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41338606A325
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 07:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41338606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVvATQJx
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8bee140cdd7so392900b3a.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 23:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195116; x=1796799916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOssR9eVIrKpQywOnIMjNB+Bek5VX37z3skWug45Zfk=;
        b=rVvATQJxMole/WXWBqocduyUjOV8KY+BiPciXNaCZQfmrmGt5x2nep0/rkSbP0gWW6
         aJCrTl0TaFHdwMhTLbf3aZBYn7vnHMFbGMPIPu2CqgVVuk67szSULzYz2ybJIa8+J0qz
         Jt8QfA4z9j4w5g5audFbUDVwi+uz/5ydxreMH7CqTFouv09xbwJpj34RDw36gbC0pw5x
         hcH4N8RbeOPBVgNvOy3lS07DdNfVm8tsfzd94NJUxrbANSsVppLlexmYMt097KZMYxzI
         7VSicKVlx7ZeyLW8yOllbClG6B+l3O9gYYhfZK0rAZDgqhv2JXbffVnLR6JPNOnbgT8+
         advA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195116; x=1796799916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOssR9eVIrKpQywOnIMjNB+Bek5VX37z3skWug45Zfk=;
        b=f8I1rmncCOERYZOCJWtNmbdwJr/zgXQKw4QSwNfKC4ZpmH34m01ZAs+JIhH7tLZ2Tb
         sJ2E8ChJGR5AKissPQqnmnRWMCVu2+zu5AdvbHbV2SGXG0Os89xAzIISjQKfB8EU4O76
         xLfW72ZpqM0F/nXOPxUDcttAMlOdXYvHV/f3435oRikUVKNO+CdBlbNYgRdvxRVYWKQv
         JctRgonzk/MXnzjxYhNy4CCdKOkokqAFyt9YtL46SPJ2/3aS9O8khEmngZFzBis42Jzl
         HlEJ3H7Y7cBmILOeZ5eY9mnX0IYlL2nBt1ceMUtvanc5lR+638zx38/R9UwihZzs3voM
         7ldQ==
X-Gm-Message-State: APuU4Z9BTw2xDEDgcUgK9wsOxxXgybMQ3KFqhrbkiv9YzbWETrnKVTE9
	RKJDgBPlQqd3xoNH98awWJC6DvdITvkqpjHBV8cJYul0JyTl2drZ4yHImYV14drlUk8=
X-Gm-Gg: AZFdTZeH7bzEAuwa2lKCXYsLUI1plmh2W1dUZgQNVv24Tau5dE1wNuvifh13RnAxW2Y
	8cDhSEmka4CLEmUp5brehiqS6eFhIwOvHO1yhdW0hpMTjUjWZomMZwUS+9tq3ULg4QDy9q8yeT3
	J7F7tmznUo4N+7nxP5sW6myEcQcjRyxe9l/FGGCv9NgkIV7LFzvxBU6U7nrjE2D3CTWOPdY/tY0
	Ka3V5I4RM7TPIJqW8DwQG0cOZDbKz63S6J0LDePZS8urS6Y1sWRLZe8NnJx0I2nvovzRbRvZcqe
	l//IVDhfuKh39Pz+AHDpyXgosAdsIziVonCamFCoJN0uOxDtqxSQXurKHuzUSVMOcqsPW6ptcGe
	1GV494hm3J0810kdzhLmZ3Y+Lzl0Gf27tbW4yH8lU2o8CfYwrIEIUUaeV3UW6IKMKKK2nBGoZlb
	WhcMAn59dn/VG1+zA5tj7H/i8iAYrPL2X4xtZ2w83mqycuP+/wScxyFa8Ktpdr93PEIkn/6oyh/
	3pNus9mrg7AX1mDvHDx6LlccmV5H4umVg8Vvq+0alw9Lx4Xfnqa6vZOb0VFldhxdeSCH9io49mY
	KoIp457QwKrH0C4CqazrOm1CsaCGpt+BVndagyrPMv8AyK6ZyA==
X-Received: by 2002:a05:6a00:93d9:b0:8bc:35d4:a983 with SMTP id d2e1a72fcca58-8c87bead563mr45501518b3a.3.1796195116399;
        Tue, 01 Dec 2026 23:05:16 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm21212213b3a.56.2026.12.01.23.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:15 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>,
	David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] ipv4: unregister_netdevice hang after flushing a DVMRP tunnel vif
Date: Wed,  2 Dec 2026 07:05:12 +0000
Message-ID: <20261202070513.331-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks, Ido. I retested the exact reproducer on v7.4-rc5 with ref tracking enabled. It exits cleanly and no unregister wait appears.
