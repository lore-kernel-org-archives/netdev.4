Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568171;
	b=mRCMuCWcPqhITLvEo53Yiosdci/HBL2fX/8mEJ07s+VvVPRALbWwfRbvUkHDH+0fxhKD
	 hqOn6xDSenC41nBvkjsR81PFAfFCZNUMfjFbX6VGrLY9XTFrvzRoXd9CEzpwZuqGM69Bd
	 aIVJs+yY4Czr+Q5RtizjpS6rkT7eivyYqZY/xY2WQSlRvOu3z2uwoNToCQIO0kP53We4m
	 TJkiYCUFitTtsNFy3pndHYhSb9tkEkWG0b2oRon9yBh/tEFR4ufplusfThVMe38pe5FpO
	 LvHTgQmMVZAZxT0L363BYDZJLeVrpDRPSCh/3/mZ5imdaYcdnEeJh6YRBFnu4prYgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gVhpXvLUarAOSqalunvaC5axcvrrwNb5n2x408WUj4o=;
	b=yuekinCjuwhwzFG1UM5zzjYbXG/M4ggcePSkuP+GAtg8N85D7+cyaLmLVnVtDUkqLgkk
	 mU8pfbdKiprEk0H+KGWK69/zhhoOn8AUElxdRsKgq8n0oksF5Il3YGANu9aexCVJS7px6
	 TGWp5azCPYK/usZ183rPWEK4ImAj2EqN599LXOgjjQ34jPY9Op83ToodeIf+gdxtzW2D5
	 uArgFwJzvwLSGEZhntRhyVxkLfWq+Ry+Qt9c/32uHUohXA7ykN+JdnfPbLOI6OD461IqS
	 2p0uKWEREureIZm1WzNVd6bsH3vzE00KhDYHXPMJ7L2DK42F2lTFLdJU9NuMEvAAVWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=pkTGvezb;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE47606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=pkTGvezb
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2094499eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797568170; x=1798172970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gVhpXvLUarAOSqalunvaC5axcvrrwNb5n2x408WUj4o=;
        b=pkTGvezbQLa5zy7G7NSa+R0T02E8bVjJCQzJs5+6lox/ADUMZy44mUVzAyQlp15JFP
         jVyKpKhYqy9kn5pnMZ3xKSy1lTKvFokyOQOFz7qVp4RCKTrKbzNhd1oe+ODRUl5yCCBn
         9DN8mKRERhF4usbqO1C3BM+nFVJkGCJHovfv5yQES6KmfEjvFLzn5Ew6H73WrsMI3XgB
         T5K9+SyxoS8PyXLQAQQCA6zdNxhX2wSdr6rX3jg5iuRvqjvuc5+VIshCr9dAC1TIHvh6
         sXQnVSl7qn4P3IrosqTROkHUT+c++2bTpXa1JuGh5XczAvdh/CF5UFAdRqZxAL8dmxHr
         LDOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568170; x=1798172970;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gVhpXvLUarAOSqalunvaC5axcvrrwNb5n2x408WUj4o=;
        b=Y9C/jfAlZI8F/c6d33XFPM63gF2eITULBMjyO+IttUbTGbeQCMCrpAlh6pMP0atlKK
         ynl2Jeekqj8oHDwZcNelY3bp/9acYTc8o/8yxL+Sw4J2w8VNgRD2UdxFFEWovOv9JGdY
         Nivou91pXAl+Z9y33j5BMQlYSfYy3OrG+ryfi6a1Fwrhu+13ZLb6QjJG6c82/+hM194k
         iYZYuB1E+1v37Q9UZXOrhVXC3twnrD3opYFKsZlPyh1/8nHLfx0wkXamJu1YyEmwU/4R
         2MtSUtaiDFpczD9T0dTN9FLRBQcYePKl4MTdNoXLfXxmkdD100Xzwwx5JqyVM9Qyk10N
         NZdg==
X-Forwarded-Encrypted: i=1; AL+hErG6KRQedmTww82S24ZMjcVf7C6nJecBYwciiNXhCek6urq9MTBihWcOsLU58EgKd6ooUbj+h7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEV4BUxHZEHySEgeoZ3l24tyRI74iEQ7Xoqyy0+f1sci3UfVK4
	i4hPCoXN0qE5rpPZf380OLgbo7HbYHPaNB1VnXer1LmQ3QgpqfALtDe0Wzq0Nlq04Mk=
X-Gm-Gg: AZFdTZcVA8JdyI5l09iBZp5SPYTdeHMWC3hvXl5iADbkvSdaNUMCzBEY+UKgcnYrC9+
	BvjxuySdzDpoqC9NSkZI8GN3arq1o9UDLpe1p9wgwL/USEnqNkE2KjIDicuOWihj9X0rS+87Sek
	Rh67+F/XmHvVIP9+w2qooBg3sE2Lo/ISdfNMeAE8o4+BXxYUiFtgT8WDwjsvcny6tiCxjYy7dpb
	mhgXDtW6WYX2UYTND9lakWSYphcYRWAOgA3D4LXq3e1itEiDtbyvPl4ogzeNrgTPvRtk78w9j4I
	eKui6KbBVfWvO2yqzdKbQmXP5ETGdp7T1r+tnrvRJolvb0pMPvY3JwRrMHjuEuB1Xo0U+vwyRVw
	EoUKaA2wEx1mO0571x1ZWL9SJWxDOmOphZckgPbhWuaSU2iuircxNro24zHirj+ptIa2jfcB4VS
	Cfd2pz8+mE1XsmFRcFfnyW0qDQggLB1gQb1kdygAnfzVGkn0PMd53hOxNtdqSZTw4d5oke3QpO3
	ZSkbnzDfGiMjRnX595xM9FK58L8P3xyz7VTAjA9qSrVd0MFa9zvqQL16e/Bm4iqSKXAK3FFnKp1
	e05cdxQlqiCDHJ4YluQE9wt1OANFLMssyHjeF3bhGws1rS3LwAJVzQ+aprJ8kDGPZV65O2l1vLw
	z8/XZMsVgQBCffE6p7oLLbJr2QVxz/hHVYrEzwxgUBMpf0rzz
X-Received: by 2002:a05:7300:cb85:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38a725f1210mr5648229eec.22.1797568170209;
        Thu, 17 Dec 2026 20:29:30 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm24223962eec.0.2026.12.17.20.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:29:29 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v6 3/3] amt: make the per-tunnel group and source limits configurable
Date: Fri, 18 Dec 2026 04:29:26 +0000
Message-ID: <20261218042927.3354693-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAEx2XGza7T77MoPMO6W7zyYjJ9MBiPVUcqvOs2ZCiuZjkK_L2Q@mail.gmail.com>
References: <20261210091732.4091243-4-omar@blockcast.net> <179724231455.3136.4045464550964859399@kernel.org> <CAEx2XGza7T77MoPMO6W7zyYjJ9MBiPVUcqvOs2ZCiuZjkK_L2Q@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two corrections to my reply below, after re-reading the code on net
(57f37cc793dc).

I said I would send a [PATCH net] for AMT_ACT_GT. I will not. The arm
is unreachable: its only callers go through AMT_OPS_SUB_REV, which never
acts, because its second lookup, with a narrower filter, searches the
same bucket that the AMT_FILTER_ALL lookup has just missed. The delay
passed to mod_delayed_work() is wrong, but nothing can observe it, and
fixing it alone would change nothing.

I also said that a silent gateway's source and group timers remove its
state one GMI after its last report. That holds after IS_IN, IS_EX,
TO_IN and TO_EX, but not after ALLOW or BLOCK in INCLUDE mode for a
source the relay does not hold: that source stays NONE with no timer,
and its group stays until the tunnel expires, 3 * GMI after the last
Update. So the expiry walk can find the full group and source ceiling,
not only the small state of a gateway that went quiet. This series does
not change that behaviour, and I have not measured the walk.

--
Omar
