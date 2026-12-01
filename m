Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112952;
	b=OHIvW70cD1LBY3HjZ8fX4vGiVN/Lleil/S1kNRStFJFeJQlRW0RLGWwET3YUkD1GX/P9
	 lqXYOPg6x6HIdjcBdQggmw8Nj6pMS8AJFYMXMDdGs+jr1tM8BPxC+jXYGwG8AVBBWTbNl
	 eTBUq1mBO9HkgQm77C0xrJ+xYhCBi9PtUZWbZLgW7+LQ0s8H7Nnz9q0mId+S3ISPL85Ul
	 YZ4QrgasxvYtZygO1hP0I0EQ3u0A247bbh9LUqPw00fzaEaUNIVt7njeqJoM500DeQeml
	 aSQshTrv7P4z6tehRsIzxRKPjwwgqS+s+zKbKBmSOosBun1Agw1T82ljQD7YEZYfq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y04YwfCkgn+3ebn+AJ7aEoEHqesVpn3XBu4kfRcNi3A=;
	b=2pvPfWh8cBNI0kpP8AXpO1/Ml/+3KESGA8c48/UAAZVyjOQxKf1nOHEw1wIyMIwk+usz
	 ZmsaG+/FogYhBJppTuMAxNkX+ThG19tOFhwQxzl7TnAi5Z2VF2RrTaUh1TKH/w65W6M90
	 JXrcVwoV4WTkRD32x/zzvXk/M3thPLVPuqOK0j8PLWh4N1OCNTBam3CRrtVTkcOCbqkBW
	 kPvVPHmrnZfe86zroIClRRXX25k9u+IICVIh9+eA//Ndp8nbBtWddf8BUrremkEHgYRXq
	 Ala1yOd+MHbWf7dB5anjBktRa6mUUMio+98t1ELnBasqlz+S8zVefAj6JTWus8R36RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0guPEQWQ;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E5E606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0guPEQWQ
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6850989a91.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112951; x=1796717751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y04YwfCkgn+3ebn+AJ7aEoEHqesVpn3XBu4kfRcNi3A=;
        b=0guPEQWQkqM2xGXeNIWOZ7sEFr6RwQc3TI2crWtqWSsDH7VYLy4Z/a4H4F/0svq7oL
         Jg5ma9EKjZwAAzNOvpGEHcS/Hxc5+3DQUL9jzQS1ZmkpsMQAPK+g+9I7twoaKe7ukOX8
         EmLBXUaSdjTjWfHZjmAyVC40C9rM8zibiVVmvv/mUBdP0k2QpuMaTzTDxbZahNJ2ONkX
         6YSGAU8iL/2Y3F3y+f/CcxhWGjjvBPqHUq8f92igDtKa5uf2kSmMGMpF+mRrknx1201g
         rp4D9+CYsh1AhZ1auFFuu6XRtVbJdq1VEWgbMLsEvq8WUf+ZxSgozOL/0BPMZ/QQaMu2
         zfhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112951; x=1796717751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y04YwfCkgn+3ebn+AJ7aEoEHqesVpn3XBu4kfRcNi3A=;
        b=jZItGI4KrsHewe7LYqAfESzJ4CVSE5Zv1+zLxPn0owq0nWz4DHCzeeWk+DsvmwvKJ+
         VQv1KhaaHjgT6u86bed+SS4HljWlaexFfagAoYgRT6qjjSvtoSYtOCNqWqB+TsSMwN7o
         laeaQ1AuK2ZqQJGBShLTNLbRJd6b95J4MQfLMDnbPCZ7fx/k6DtBCOriV7kd31NFEnyh
         P7eDFLgxwYMSenkpD/MVF59SAISyjzmfG+TGqSz/JjmIDHToW+nEXvYGdJx1I6QgEuxq
         BUh/GCY8kqKTtdU6Mxf0P3yzHkDHQQIpW1+vTXOsMya+vIK3CrsbzRMORZFGoDDCgVkx
         s4dQ==
X-Gm-Message-State: APuU4Z/OiEa7zkDX2fNeRhSFb+RE3+co3nKlQXfFcwfu6GBpiNFa6Ybb
	o9IxL9oMacg5hUJZ6ND1/mnD7N+NANUvyBff3ywflpfjy6mTSSGp3vHNzzHNSxM0
X-Gm-Gg: AZFdTZcZJSp8qix4jqjvFAE0vo8OdjsL9j4TUq/MfZPlG+QRndGQEZoXH9m8rKC94gn
	S2PTc7jJeIsm/1uWMrUuqfwebzANjxYEAXij5AQusrLVv5Z7hRrCpiUOBhC2tW4DL1jYBsp4AXG
	yd/NpuwS8IPo/y4CD1kDnB8LIBEdkPXFvbb/F73v2wRjrRgQCM5htVn3FWGOdomu3ynuiqUPzJw
	arpciYIm8RfhjEEAnFn34VjqAnN/y1zuTONmeINhlV9lPWQL78+AkYGLHi2uerbZqauYw8hXSBg
	0ArDlwnPDT1Z5n7RTA1FaXZnKppFzsJvf9M9ugjiTMTCLNplqkzLxMcCNuBbZJC6dFcZ2lU/fVY
	TseCxx+wXRmWrllyyO5j9FunwO0aBLhg+4YpelLzoqqMFWhxkXrSGJ0XIF7m7fIFRt+7uqAhs37
	uJ0fN6/ZNSRCwkzb7UajtPxsUYyHvq9d6jQ/yn/urhXXxn1Gxj5ZuQuVnW1VRhKWXDxmyHeUB2k
	ByAI+I0pXCLBOl9InTw7plTms6cTK/v8Gf4NL8PTwhWaq9VQzff+BW9WngMtzIaWmrrRr1FxOtn
	LkJbrf8/uPsaEbaU66kjc+LfXpRrSZBRWJByr0BHx/vy7fPC4TbeJoQ=
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b4f983e5f7mr14768881a91.5.1796112951285;
        Tue, 01 Dec 2026 00:15:51 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58456434a91.3.2026.12.01.00.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:15:50 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 0/5] net: dsa: motorcomm: Reject isolated redirect targets
Date: Tue,  1 Dec 2026 16:14:51 +0800
Message-ID: <20261201081459.2104904-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Reject such offloading and handle bridge changes.

Although triggered on YT9215S, target to net-next for low severity but
major refactor.

v3:
 - compute the isolation masks in pre_bridge_flags
 - fix code type
v2: https://lore.kernel.org/r/20261129115556.1669188-1-mmyangfl@gmail.com
 - recompute redirect rules on bridge changes
 - reject bridge flags that break redirect rules
v1: https://lore.kernel.org/r/20261127142732.1337041-1-mmyangfl@gmail.com

David Yang (5):
  net: dsa: motorcomm: Remove local cpu_ports_mask
  net: dsa: motorcomm: Cache port isolation masks
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Reject bridge flags that break redirect rules
  net: dsa: motorcomm: Recompute redirect rules on bridge changes

 drivers/net/dsa/motorcomm/chip.c | 168 ++++++++++++++++++++++---------
 drivers/net/dsa/motorcomm/chip.h |   7 +-
 drivers/net/dsa/motorcomm/tc.c   | 148 +++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |   8 +-
 4 files changed, 273 insertions(+), 58 deletions(-)

-- 
2.53.0

