Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801283;
	b=q0uj1MVLMpFtbJFDshN2NwDI9ANCtVAEzsSXXosPXuMlooABpQ4/rkqT0ncsyKMeNKMG
	 i/fFDxa3OEBJLhmBafjAGbNC/AxaPxntIMubicyCUA9NqVMAQznM1YRr4t8YvadmIBKfO
	 ZpnD+Q5qmN/EVTPtCHwQYrGx2B2tfXXmB/3Y6Jnt9PKAk13gnoiDLmU0t8yXnzfDTGYhp
	 iqBiYhbJT/VrbkfQKzV6Ditn+CEeJk2itQCHciW7OHRkjHGagP8w2q+FDxBlZbP2qZ+u7
	 NTduDQpbJxXYnLRAFI0Hp0maWjnyQe/E7M1+OIgpKcKS5PvMx+Y7z+Dy/KOIoFibbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=xYrlnC2B9dwtzMzd23wqOza79KwskjtYgKEM6VFJ1XI=;
	b=ZKE3zwwF4FIrgb9AZlzZVWwrYo1nU8wKrWjuq0dwz/26VrnkNwp9CJdQiOh5i1WtDjLd
	 s6gwh8PvDgzaIzIYnBtLoe6zT1mG1Cgy3dnUQmwokWp7gOvQVTU34Xn/oDtHEvQyhcujL
	 SCloWXhen/XrQlCGQxL27mCAFIX7BrzkVIKY5Y5P47c9VVtxo/15FNAOUK2naw6ilz+1F
	 gFMjCD9xZPob64E7WRVTPFUvwz0HWmbB2v6wJOVS5nVPaClNq4EsS7RxaHxQ8a1+dFQOP
	 Oseqnyyvd3VlSwFzfPn91lLXJLiMf/d7qK6hBfKrZO8NgVg09qUmUqysim/EykUKIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFWm1VuR;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0329606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0329606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFWm1VuR
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so567456b3a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796801282; x=1797406082; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xYrlnC2B9dwtzMzd23wqOza79KwskjtYgKEM6VFJ1XI=;
        b=ZFWm1VuRMeA5dvNXY59g3iudR52sD2jBZy0Pij7OEatAhkCRh0OWefaDPas0nE7Mll
         HBOnQKD3JEkwvVjo7OBtCM9Asg+GVpWCXyRc8WmSPzZCw2cHMYYWNFlrEyJ1nfigzk+g
         8rtHmdLHN49SmOh6QwaS8l1YMZARXoYj8syY8MvQw2P4s+DV3Z68yFHRQ9L54VFNYMBX
         3DvuJn5TS70zVdm2+2WEmn0qHtjzG64xR+w6rcqxaZ7ryH58h9lA7pjaAGRaavWPFmNb
         xkd94R4QmGbMqyZaxITjiTMcVKN9Zus1fw0zHUtC3DUxn7ROrgQKVJSDqb1Ep5jrFhZY
         4poA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801282; x=1797406082;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xYrlnC2B9dwtzMzd23wqOza79KwskjtYgKEM6VFJ1XI=;
        b=DwOLjO5g5f1GMUF7CtHozcDb4N+HNh9B38dR/dhvPvXKC4jN3Ic5PzdUi681kETuNS
         zB6zn3qfAJ4viObPy83hzaZXa+Rn1IjEonABoj9/JWiyeTKM55Pa7zocqKNcv6ntUqGw
         lbGn2vXKlgSdSVMpbUsbXBK/6YaOtK2wjOqBAgB6l/F/JXtIQxXNnUGFeRwhyWtgeD9m
         AP+ZbaWQ7Xx3KDBrZbMcPG2PR8XV0Snc9ziBQIomeifokrq/VpkqzE9rVLvVPfaMJHc/
         2iZcsOatnfPtZDPMZr8OLB6MoIl0jF+Fp0rkoflXjObhxY1eJ8zCLKKTB91xYlf4r+wh
         HvXw==
X-Forwarded-Encrypted: i=1; AL+hErFKdpjFmuDN2sC5oH0hUoTE9LBFzjwrxXwPdjC6IGu/mMUP05yYcICDPpLfG2Ti1xPGKeJEonQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBYH/KW8K9ZfDJPaN37/flp45ZKPNXqRNB3nsCY1xTjZollloV
	ZzTCL0vfy5dC26hFJaUSHKt0/hZl30eS5QlbT61OQh8aSBkh6YymXtvpNtEhmYVy6xGBHKyxdH1
	nWTb1BxrfBFHeA+0mSSqc/7XT/Q==
X-Received: from pfbcw22.prod.google.com ([2002:a05:6a00:4516:b0:8e1:6424:8795])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3ccd:b0:8dc:cd0c:9197 with SMTP id d2e1a72fcca58-8e4fb5be821mr1991771b3a.8.1796801281952;
 Tue, 08 Dec 2026 23:28:01 -0800 (PST)
Date: Wed,  9 Dec 2026 16:27:55 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072757.564319-1-yuyanghuang@google.com>
Subject: [PATCH net-next 0/2] net: keep address dumps complete on device removal
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

IPv4 and IPv6 address dumps resume each round from a saved device and
entry index. If that device is unregistered between rounds, the dump
moves to the next device but keeps the old index. It then skips the
first entries of that unchanged device (all if it has that many or
fewer). For IPv6 multicast and anycast, this happens without
NLM_F_DUMP_INTR.

Patch 1 resets the index when the dump resumes on a different device,
like dev_mc_dump() already does. Patch 2 adds a selftest to rtnetlink.py
that deletes the device between two recv() calls and checks that the
next device's address is returned.

In virtme-ng, the new test fails without patch 1 and passes with it
(200/200 runs on 1, 2, and 64 CPUs). Other rtnetlink.py tests pass.

Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/

Yuyang Huang (2):
  net: do not skip addresses when the dumped device is gone
  selftests: net: test address dumps when a device goes away

 net/ipv4/devinet.c                       |  7 ++
 net/ipv6/addrconf.c                      |  7 ++
 tools/testing/selftests/net/rtnetlink.py | 83 ++++++++++++++++++++++++
 3 files changed, 97 insertions(+)

-- 
2.56.1.987.g2ec0ab4260-goog

