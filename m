Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709725;
	b=2OFHmCs/H+XXQDhFycXwyjl7whFO//anKZtSZJ0IaCJs46wVGeY7WoeBUiGk53I1P/wa
	 SLcWZA/vFzzV01NjjK3ZG9fBcnutjaV0ZdKqmqZWF1bEQfjvIYQ4v3Yj34k4ri91SkrAN
	 Rbga/CrGUlYLSnSRDso/rZ8nYmgwtQEznpATv2pyrB+h1ZBp3TvRMZern+UjZn+jLQkHG
	 Kblj4f8fuH5BBBilIV1rFaVa38sldt+MMJai/+YlhDZ8q//KszB2TSzl8xpR/NiIQvepn
	 Wx4kgj5KeJ73RD4lXYDmgKeQ4R+eP7b9ZGCd2xCmf1eGmLJ0M4edLb25VhYfaf1ejgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mRgw9WY0jGTdGBpqe0aS3dn7EcTB+znoJgiartiyi9c=;
	b=GPOMeg0AvHDPRGOYKNGuUW2Zmj/m7F9r9QftnW6OqHMs0xVi1+lj4D9QAJfHye9+u8Bz
	 y1s/T4w4m6rp+slkr3exH5oUrQ3WCLfJefbqEoqMIaVk5FTqxP5dccarsU/O1el8LcXQ0
	 eavhgHesnS+pLqsENwsJl4+ZDGCFSdDY6pa/KhyZkhoNdvmMqKPAQeAWufpfMPbqEbCi1
	 MEf99XKg9vPdO46RTRIi/jRq45XcatSDtBrM8URUvbq+jzs6Dk020MmR1NhHK0waaJq7Q
	 h8/23XBn7jykr+8OASh9Ujytogdgvqfzl9sEaIqOYFYOGWGZT1ZX0ZiuJualh/MBR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC66KttD;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7A1606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC66KttD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14846112eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709724; x=1799314524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRgw9WY0jGTdGBpqe0aS3dn7EcTB+znoJgiartiyi9c=;
        b=iC66KttDfY3BFoWgpadwMZqDrzZrZQJfd4CTiGK/eMBa+jPoHviI99H4ba2E9LkpOL
         cmtkj5AvEua2oxZ85YrWlgJokYFCDbkIpCZzbr0XV4vDjrNCZvYtk8u5jgPhA9hsqcR+
         AO9YYH4JtRq1T92w4B5TrbC1dKyouTlT2QYkkME6TTjTR2XGeUwGKXoABJJ7/GpURKn8
         Z5IRiy/lhRLMzDiWClj1PDzDKBuaZGDYbWW05BJI4RsIYFz2x+HZi8h0F0iNXVsm/vJA
         PO1kkQ6mUanZbeNV/xR6W19VO7kuUk4uw/YOTMakBBt4GQOpLwA67TCjTD/hu7OOGL2Z
         49Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709724; x=1799314524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mRgw9WY0jGTdGBpqe0aS3dn7EcTB+znoJgiartiyi9c=;
        b=CU2eCPVsuWN2Db4IuMHely8+u/9Al9uXbb6HgK6kuF3BfcEq7UEGHXg+PeZ3WKSCmM
         RDjqRwZSlK78e2tHY4XL4wKA75/3G7R9UNXVa7D10c9wzGmqSrBrBSAuY1VWtLsi3HK0
         V03YkwhjGDU4rErujWApKOl/JjAnx6An3sKKKMqtX8sjflipQ1KEIuvvxfVI3120U7Kq
         88UzuQHaWNnYQ9d/023rfTyGlewFIssd99tvpwDyAnoIX6J7CTe5mx8Huey3R9NeuzMl
         13v2eKI5wH7NutZr8pxzJWpXh2pPbcJkGms7tKYD/Sx2A9j5+J/qp2Md/dbN6UwZgDVJ
         B9fA==
X-Forwarded-Encrypted: i=1; AL+hErGtXeQqhyM1FYD9RpglXBlzW1conQCT+YlfRLEk38dH6z1D3KDR55VEyW0tJ9a7cruPU2NDD7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuv9XRnXxqdOp0XugVUOnjeJsFgka6AwmMDGpmk9NG96yld0SL
	30f8j75T+PjUFCtcg/PVfsztwfAhAkqzKdAaw2E9temcwYfbuEQVe436
X-Gm-Gg: AZFdTZfL4fq36M2W7fxB4mJoMzAVXjptHJ8I4NQYlR9uODr5TlLnbvZfuP9EBAjs6nR
	RtfGo0MCICKpKSn4oY2N/DKvrO8HNfJx55Tat06z3ysETIWdTmqzQAi1luLCqXjFu8SS8aqHmxE
	XZ5YZ8uhZbH2rZZFzrrcFHJiMe8Xg596BkQXXzhFFPHLBWkeAuShInA6X5Fczd0qSo/mSVEZ901
	09CydbcIfO4QJLS4VAcPbOYRWB5bgbBSCs2lF3cc70w4cFBDfFc7bfjolifi3Lo1miUS+osSvi5
	7mTyhjH5tMNw/O4XDd3pXqb4wBU+v6fHGPEP7AGNJYk/IosGN16Iwtg9RBNub02Y4ZtEzhOrTaT
	WX8C1Xj126jIfUs+J7GaD9L5MPHqEh0iTkT0ZNGsLC+H+OISBB5l0aRcS5Sq3+PCJsjKlc1+jPZ
	/Yypc+ZrXD0HaO89OgRlt/jFD12UxxOdrwEtd1dGQL6h5aFIrslIJxCJ9lvgX4b5kadwXbQyShq
	PCiI/Sdrhp12Q/EX1QBDA8HFDMkY2ZxBabipXgaXwgd6qWX5TJD3yH934sc85/mTB6MMdIUOzVw
	W8Cibs8kR6Kdz2OV5Ig6aiBTu4tgGAE4wqrelC5gxfbFvwnof1++PAC6J1+aBVNX
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr43311298eec.3.1798709724387;
        Thu, 31 Dec 2026 01:35:24 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm95539801eec.15.2026.12.31.01.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:24 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: sbfmt06@gmail.com
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Thu, 31 Dec 2026 09:35:14 +0000
Message-ID: <20261231093514.198437-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229015145.221-2-sbfmt06@gmail.com>
References: <20261229015145.221-1-sbfmt06@gmail.com> <20261229015145.221-2-sbfmt06@gmail.com>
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

Hi Minjun,

Tested on net (32e1a4804), arm64 under QEMU with KASAN and
PROVE_LOCKING, three scenarios:

a) AF_XDP copy mode on veth, two IPv4 fragments with the first one sent
   last, act_ct on the peer's ingress:
     before:  "refcount_t: underflow; use-after-free" from
              sock_wfree() <- xsk_destruct_skb()
     after:   5 pairs reassembled, no warnings

b) A raw IPv4 packet socket sending two fragments directly (no netem)
   through a vrf with act_ct on its egress, closing the socket right
   after:
     before:  BUG: KASAN: slab-use-after-free in __ip_finish_output,
              freed via sock_efree() <- skb_release_head_state() <-
              skb_morph() <- inet_frag_reasm_prepare() <- ip_defrag()
              <- ipv4_conntrack_defrag(), almost exactly your quoted
              trace
     after:   clean

c) The same as (a), over IPv6:
     before:  refcount underflow, same call path
     after:   clean

On the bot's medium concern about refcount_add() bypassing
inet_frag_wmem_reserve()'s bound: reading the code, the new charge is
indeed unconditional, unlike the normal is_skb_wmem() path a few lines
below it, which is bounded. I was not able to test this dynamically: a
tun socket needs close to 2 GiB of in-flight truesize to approach
INT_MAX, more than my test VM's 1.5 GB of RAM.

Not covered: openvswitch (not attempted), and the refcount-saturation
case above.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
