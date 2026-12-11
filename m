Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961424;
	b=mt04vMUCFD9Dxf4DM218+/++SviLvcBv/ic7QOJwYHO5ELeBBni7tpJCLQbG55C3xYkq
	 2Xb+MCfT4m95YBg97mGdJgyCYnam3RGr7NWpKSQnuxOr8ZhhWdbOyNIjgvt5S2x2yDP5B
	 JZrnGLmTW6CZ0Q3sMXZ9Wogx+LbE4GHQzPcUlgOTIk1hIaDdKPAVTsh6q+SbXxbvYi8ZJ
	 DEm+XU0HSo6cjAyvo2reIEdXOzEi/syDToD9hy13VtbvBaHW4UPw1d/rBhnWA3klJO4BZ
	 eNA7amsvd4wpthNPogGlK1p6KKGQKaK9GkeuXQbGhOPNZlC5yU9rrp/L9/loyZkZHQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
	b=BQIzhDNc5jCr40E9gMloPwy0RhhzEfJDVt2YvIdWcb5vT9F2R5AArTYo2thN9ALk27dn
	 yXPsTizI2mmyzvt40MAnnCzTWGsmgeAC8utqnf+dYdHJ6vNrLrQ0O9UM6HsYfjbJeE26X
	 3/s4oCmesuy8emgbN9LV0Xg7T/fXvcwwEH18Yb2jazr3KM3fkFd/8fndAs242/xd6k9s5
	 iCjRvWLb7c667jPQZESleN06YAJHgGzSDxgMILl1FfpOIKpXtI9UuNlsi1ciHPe+wPIdf
	 6RRNCwjqdD7sr/Q3KgKovxtZa9abFTB7+g5c/ott60KFI15OS27kMNqrLva8Co8muIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXaLQhV+;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0110606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0110606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXaLQhV+
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so5230731fa.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961422; x=1797566222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
        b=yXaLQhV+G2c4sw1TNZEcuAtY58AyR0StXQ5DPdjQIt1hxPTKMzmT9tRQx9oJ8rcpyJ
         dnIw4FQXAsGibw30OLA1ukpJaZw4c1axr7ZC6aAFoJbE1JVksL4cKex4qSIryfj8OJb2
         fWbgUBmZmygB6XO8QHNsqDf7BxNuwdqUAAw6LjEWQD4B/uRS8tYX7Kq8EhKBkyP06Eek
         DN70nvCZhCjDZckSOuCZkoPwhrthtrH7Zg+OfOGFXvzN+mdUF11tCxpEr9pRelPMnBMG
         fSGBMP6+Orm0OKChUSkk1xwt4EkS74rvE4CdeAG0/2NEm+bS1N/0JxFO2ohMhc3goeJO
         lpzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961422; x=1797566222;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
        b=C+SVP0oKGBtHa6CkpdBobT29O+vXMD/SUAULOl5pyy0GGE0yU6YbP2xLFgPntP/eW/
         bg3EwPY3EdS4vbItA18k4j4ieJjsbowojC+6rHAQ1bgkOAcd7sWmPOEvPkidvbE1RDvj
         LTlkScZJiCW3TsEN/RKAOz24kZ85SbMEIF9QfqJ8CMZ076gqfxFHVx4PCi8DKk2IiFK9
         55PKfHb5RASSDqrwVwHr6+BPoSS9/UV6RBuUGQQQhwZlX2oOb19LSkcabe++wbf3sthh
         ihP9PLeNI7Kd5JNW696ETtgjaWfbZffNEM8dAdZ/V5lFdga2PfsDvYZYNmGYSB7vk0gs
         fAtw==
X-Gm-Message-State: AB4q+uFa/hMOE+EPfxZ5C2l4Ul5/FNu78j017HRE5qnMOVLl9UqGonz6
	vU0ZW3QlU2uQYzBkR306n8BcV9Fio3gl9HS0WpcG3Gh4tDBX1vFcwsyv9z1fuQ0pX1tj7A==
X-Gm-Gg: AZFdTZcO1ia6+urC1t7odOtSiyKom9nWBAJKt2349fnVMmBC5Ujdj1rEdJXjt6L+GDu
	iNXNjULS0b9EM63sX0YamNFTVU+TEG6igA+TspnKcdFn2CvBFWgraBUU0mepPDz/eWIIUwXDM+7
	R7tEB8BlEO2VwNmz3fvpcEMu+Zj4BhVtpQBt8jd64ZPSdHljGpZspUz9bz6lrdJKNZb1s4oC5Cu
	75CQv2uk1VxSmKt9e0RIuoKiJ7ANTCloYEMX7vtONWQ3R2ecvlj1kBtlVX19RVPhBNKgFT0z/u2
	2q6AYFQiI0SB9chY9jUyEyqy7XyBMOg15Zq6b+E/1Ee7xuuTJJ4ffAo0CCcMpXEkdfzNqlIlf+j
	8gj9kkbtAN2qzRf6POgnIsSbVPAtwsrx5PnAo23Us0VRKmdMK0sIm1CZGfYchtHcTNj6FZUN8Wy
	EyRqFJwOw8jvXoy3VWbtbOmHpvHFFT0JbuksOxN5BtdNvcPM6ZxeyOO0qRwba2vMV7qTc9wEnbY
	Jwz+InGnwnNULx0TFg+IfnAnmu6XxtQKj9YAD0vpt0qT3OmnVA+5cxM86KQb6ntPvOvj0U33BQm
	PwcjGofdm/JOOE6UlMX09+a6GioWlwm8vMXKhWsQKYkenUON6XNpmFH/RxXgWIGtevQjZZG2iQ=
	=
X-Received: by 2002:a05:6512:6d0:b0:5c3:a142:baac with SMTP id 2adb3069b0e04-5c505569c88mr270163e87.55.1796961421690;
        Thu, 10 Dec 2026 19:57:01 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a66c9bsm266900e87.79.2026.12.10.19.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:56:59 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: Matthias May <matthias.may@westermo.com>
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap
Date: Fri, 11 Dec 2026 06:56:52 +0300
Message-ID: <20261211035653.666630-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com> <20261208033824.215908-6-littlesmilingcloud@gmail.com> <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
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
Content-Transfer-Encoding: 8bit

Hi Matthias,

Thanks for the revised test and for pointing out the ARP case.
I'll rework patch 5/5 using your version as the starting point,
keeping the changes smaller and retaining the ERSPAN COS checks.

> I did not expect a failure when sending "other" frames in IPv6 as outer
> with fixed values.

I checked ARP through native ip6erspan in a VM on net-next
d61ae230f2f0 and on the same base with the full v9 series. I configured
a fixed traffic class of 0xb8 and hop limit of 37, leaving encaplimit
at its default of 4.

Capturing on the receiving underlay veth gave the following outer
IPv6 fields. Each pair is traffic class / hop limit.

                              Base          With v9
  ERSPAN v1, ARP              0x00 / 37     0x00 / 37
  ERSPAN v1, ARP + VLAN       0x00 / 37     0x00 / 37
  ERSPAN v2, ARP              0x00 / 37     0x00 / 37
  ERSPAN v2, ARP + VLAN       0x00 / 37     0x00 / 37

The VLAN cases used a single 802.1Q tag with VID 100. Untagged IPv4
Echo Requests through the same tunnels provided a control and had
the configured 0xb8 / 37 on both kernels, for both ERSPAN versions.
I verified the captured fields with tshark and directly from the
outer IPv6 header bytes.

So the fixed traffic class is already lost for ARP on the base
kernel, while the fixed hop limit is honored. The v9 series
preserves that behavior.

This agrees with the non-IP path in ip6erspan_tunnel_xmit():
dsfield starts at zero, and the default branch only copies the
flow template into fl6. ip6_tnl_xmit() then uses dsfield to build
the outer IPv6 header.

I already have this issue in my list of findings. I'll follow up
with a separate fix in the future.

Thanks,
Anton Danilov
