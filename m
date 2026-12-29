Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528822;
	b=2R1ZhrGGYW+kOI3ybaC0WU8l7xA0Yar+pie1rk33PbPyqojz96iyrnZBoXUc51T9fYqs
	 WIbmujtb1jE56FthtStsMKKAYSQpECGzBDS5hqkUUSaxsxh4xtMvSMKEYo4dI+RFaZkyO
	 Tt49GrfOjN7Alkw2CBosu+eeKoNQgw7/UbglldwFpwuFIuHmpDEIlExAE5Mib++1Gs0wo
	 bimpJru0jFieEw/rRfEt+b+7gpFILDd2KwfIFrS7hn+f95sP35oDojYr8A6xtFoRvYehI
	 lHLxCIrvC9UjvylM549k7yPYpnVTyxT1TvSBLlHlDgDL1xOx+u3CdU+H3eHUa1AxNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3jARmOCwArQxZdlepndtTsDDmCpBTnslIp9usDroew0=;
	b=1g2CZhf77lXnNmDwj60Z4RwJ97l1iZv8+CGlA5wj2/wQZAlnjOqFRdsTl8YKPDstj+7Y
	 Pg061OKZqQiEo15VLDZwQCc9Z/VWSKOwuzx1MtmyALULH28IMbtGh6+R3qQfpwix0bVXd
	 XaNhfV1ZoxCaL8Wz2OO2X0L1hrk0/dkmlIZgtfpGdbTO3jHXJOMAPkOFvf/qKwID1dgkh
	 sugE9J0zk6rBbT27zwdRMN2olKx1n1ZSJLg+CWf8cbA4X9MLvcKOlOhZavuEHnL1YQ+S7
	 /Jc9bfUFtqbFfrrz1uk0VYHkkgUBlaFgccRWsNSaMeuxB1QKCs8bB8JqJS8anr3kVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF7kz3IE;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79A9606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF7kz3IE
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3330128a12.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528821; x=1799133621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jARmOCwArQxZdlepndtTsDDmCpBTnslIp9usDroew0=;
        b=hF7kz3IEJY+2fml3z2t4KQOTkO0QZBJmxVCF7zahnfoJTHot2Bz/p0t6NCYKL7ROUa
         H/EkHyCB34wPC8VL2t7gUxyXUYZ1r4ir+d+5JFzgJmGXLd4DaEuhI1No2weYAe1AjgOc
         vWMyAJ8E+buB6GqNUGWDBZuzB4EHEQAghm3V28l+MmPQt5q+RfY3zMPp4KAEBUH1ORpS
         l0dIUunPR4rhDsRlJFvUxAtynj5iOfkRcqVSnVvAALQuNJZ8S1/A9SkQPVLpcLzU4nKv
         kKYS+lp34iXSUJsbe9/OscOFSjKbhPTRCOCvowfJreKnYyqTphq3LRkFp/hbGDvFqMS+
         My3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528821; x=1799133621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jARmOCwArQxZdlepndtTsDDmCpBTnslIp9usDroew0=;
        b=Mkj2FdzvQuv0sZ7XUFDPYVTMnLYW9zO8xCLSEPdlvvWoX+7M0bYythLPirAHpzXKHL
         tdBJapNAUjgwg8yZ6OrOEvdQx6a+/YijyKie6jpbZfh20LZroBVHbcXQ7/d7MNBieKXA
         EejSbT5REAsq1LdTbp3lluQ8NTzPaKgsDRzymRU+FHDBYKtoFENef6k66IDOGkgpYRgX
         B3A82JZHMgS+BHUC1Pv6hRvljnwnZQkggotyHpAO0YnzX7NAT0byaGKId9724DLK9F15
         Xm8eZgT/vOEqkNQEVnETMSdcB7uohGN+OKqN54JtEpGgWp0PPYLZc3UagLSZCkkz96qp
         MBYg==
X-Forwarded-Encrypted: i=1; AL+hErEtOufqN16pkmvL1IYv5Gla46w64jIlUfLinEaVQ0X3uwOZfIdrAGB/n4YI2/9dnt2tIjMgnO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpUB4RtzgwRVSNd3gVYig+D9SzQUZk2dlTcJ9q4knSnNTHtGZe
	MuN3yOk3VHdZR+xNUrzM/opxlOODG8GY7wKPz6Gywly8arspuGNIkzSL
X-Gm-Gg: AZFdTZfPBsuRZbdL2fL0dztjBiqJ05tQjXhZsqEJBhr5yPsXqvIVtQ9nBRAGA57gcgk
	PauIDxsEDu3ZBEkGaFzUh+h+hMPjtqvsHwi8jHFLHLgPE3kngCmYaL7LU4vFkKzDErPcN9y6e+X
	4Db+WwmjiJJu0qybgWUD/fGj3DEe1fFSlmDZvwaYPami8QUwCzhukrk3jiBVK/GQrzaR+ciqL1m
	mV8ex71DTWTsbrHSke1mLLe0VcDfkbHxcrydWORh5kaONlAK3VCgTXMBglMT5aV8lQQa8BPUf1+
	MxgYxvytrYCCIDaxeQM1J8rO95lWgvh724z7EiiMN4RrWZqzGJjFXrgjHABTzjdnjL/Ix6X8rCH
	Je61uYB26rpePCamYbnh0RL4Re/UhAGLStPtbu1ifIc7OpHiVRfBiZSvnr0eG6+oJY3h8DGBiSV
	L7ztQVaUd+xAbnH+LTg7ap+DecOx78WrgmabgSLWt9SceaPAMaTAvoh8aAHjN+QM284Wa36rZFt
	IhqITTTKTawcinlcbtzgx3Iv1NszRRxsw4N8WLWLHm60FuIReknegL7T5dkxJM93NK2x8U4J0r4
	gjUbYzgM8Ja4X+o2iBo3/8mvMw3N531wgrQGvhxfagdWdPI/tW91Cw3UApnRO9uhJQ==
X-Received: by 2002:a17:90b:2745:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3bbbb6bc28fmr17144069a91.28.1798528821125;
        Mon, 28 Dec 2026 23:20:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:20 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>
Subject: [PATCH ipsec 0/5] xfrm: fix use-after-free of devices and the netns while packets wait
Date: Tue, 29 Dec 2026 16:20:08 +0900
Message-ID: <20261229072014.142-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

Packets can wait in several places of xfrm: in the output queue, the reorder
window and the reassembly of IPTFS, or in the crypto layer if the algorithm
is asynchronous. Some of these places keep a pointer to a device, a tunnel
or the netns without a reference. It can be gone when the packet goes on,
and the freed memory is used. An unprivileged user can trigger all of this
in a user and network namespace. For patches 4 and 5, the crypto has to be
asynchronous, for patches 1 to 3 it does not.

Patch 1: IPTFS output, the input device of queued packets.

Patch 2: IPTFS input, the device of a partly received inner packet.

Patch 3: IPTFS input, the tunnel of packets that VTI received.

Patch 4: crypto on output, the netns and the input device.

Patch 5: crypto on input, the tunnel of packets that VTI received. This was
reported in May by Zhenghang Xiao, but not fixed.

These patches are related, but do not cover the same places:

 - "xfrm: iptfs: fix KASAN use-after-free read of a saved skb's device"
   (Piyus Kedia) for skb->dev in the IPTFS reorder window.
 - "xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto" (Atharva
   Vartak) for output packets that take the xfrm_dev_resume() path. Patch 4
   covers the others. It touches the same functions, so one of the two
   needs a small rebase.

By reading, the policy hold queue (xdst_queue_output()) also keeps the
input device without a reference. It is only used if an administrator sets
net.core.xfrm_larval_drop to 0. It is not part of this series.

The reproducers are not posted here, I send them to the maintainers
separately.

The bugs were found, and the fixes were written, with the help of an AI
assistant (Claude).

Minjun Choi (5):
  xfrm: iptfs: drop the input device of queued packets
  xfrm: iptfs: don't keep the device of a partly received packet
  xfrm: don't receive IPTFS packets through a VTI tunnel
  xfrm: hold the netns and the input device during async crypto on
    output
  xfrm: hold the VTI device during async crypto on input

 include/net/xfrm.h     | 30 +++++++++++++++++++++++++-
 net/ipv4/ah4.c         | 25 ++++++++++++++++++++-
 net/ipv4/esp4.c        | 34 ++++++++++++++++++++++++++++-
 net/ipv6/ah6.c         | 25 ++++++++++++++++++++-
 net/ipv6/esp6.c        | 34 ++++++++++++++++++++++++++++-
 net/xfrm/xfrm_input.c  | 49 ++++++++++++++++++++++++++++++++++++------
 net/xfrm/xfrm_ipcomp.c | 16 ++++++++++++++
 net/xfrm/xfrm_iptfs.c  | 13 ++++++++++-
 8 files changed, 213 insertions(+), 13 deletions(-)

-- 
2.43.0

