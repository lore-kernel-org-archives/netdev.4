Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946478;
	b=URarvepN2mok6xT/Qf0ZOWw1KPCd3UkGOS6Wj+WhfZVnGzWLG/FeQNw+FYelJvll/wzJ
	 IS3/PMkQjIj4VCmAEqJGAegMgDzC6mhgzY2hcnZ8qhu1isiFy0QEJZnhXd21jlJsuBX0M
	 Jrhg9ZS42etFKdShS6uOlCSLjNBpC7zLUqzsnAW5XD0N5523oiI5l0x3VccMTbfL3PCq5
	 LHXlRH0J2KZwmiS3PLIByS8q+HEmlgJqSbreLawBsVwubSkRbqxlC8aEwcW317cl1V57X
	 CsW0Djx5LwHkQFgaMgnUtXbQgmU+vaN+k5cYzHA1H5NlVZaIrS1fsBw7PpGe5dwPBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j9UdVu+VqfGe+pEVSyuN8AaYall4pRHPz6fz+K5gi7o=;
	b=IopJRZs4JP45LWYPawdyadcrJJBG0H4AHCt9Hizopwsx+ngkmQtvLBE8uBzMpi8Flj6n
	 SeXTFckckeww5voEBioSK+Ddp7zfJfXdFkkH7LgR/qDwILQZVOAGOGvar4rkrGdf3mQwh
	 KQ9jpHIaATgL5Q97hTyBsUKWboNwEPi6rO4YbGHJ5sQxrhurd07+g47huDTKBvYOZvGKr
	 Gsw13ww72HKu/gc6PgIQq8EB8MzWRumEMqeUaWO98Yo6V46YpwmHj54/3u0aufJFIZdTz
	 iXfSdVyXIzp9jaAj1e0biOJc8PZr+DJhOdV3c8cSEvWVUxtzTXV2cwxxtUkSaW8atYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/CB57iW";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F77606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/CB57iW
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so399895ad.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946477; x=1797551277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j9UdVu+VqfGe+pEVSyuN8AaYall4pRHPz6fz+K5gi7o=;
        b=z/CB57iWatX1W3XKaL2CotOXsgZrGvCEF8UAFuh0S8siPomYEtzK/7nk20u/VMYBx6
         rjlhLoGZ5DjOOxexaQEfXHhEWU73MlbBUeo2FucC9NU/3qYriqPJOfuOC2NG89Nract2
         sy94YC5PzWmnWrz6ZpStcNZC9+iKuA3Xvgqry7hTaRy3JESakHO7ghUJ0+V78i0568Wf
         OeyBtsVQWERZOxybN7hjuehXl8v+BXKHPVq0MvbDB7BUCEAtLT8NbzlE3jV8yGBnZ7Dm
         +7L6iW7p8aLU5q5jZATkDU+N9gUVoo0hKkbQ+wVhzaZAErqPERSlMWFa0iUfGnM7zDhu
         6kbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946477; x=1797551277;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j9UdVu+VqfGe+pEVSyuN8AaYall4pRHPz6fz+K5gi7o=;
        b=LbXTjhb7xnS7F8TqK0eZV5RYaCa54VqhV1a3TlWL3Hfgav8ewIewurkGtPYYTmf6Qd
         o3kabXhqbW7kh6JMdH7C2LaQ3q7NiMj94+egkTAFJFdBKVPhoxOUb0oAaue62rGwQ6tW
         WjCXB13FgOBQy2k/JIqoZkSwD0WlcPcAW/cVoxgPQr8OsKf88oKKxScwlHNliOAnC1Tz
         pG3rKtkyzzKB/srLPbeOtUOqZ0qT9ZI+S+qBwiTsJfGTyIi736bDSX1yDcWkrFWA5++G
         b/x2CQa0dsgx4WZANMCIRnDqomnOM/VzPfMivIU0R8L2/cN9QXPflwfHy/ewpK+jfFBB
         G/Aw==
X-Gm-Message-State: AB4q+uEq2Q+GM4O85Ehvh6Bd+wzBRdLCdF5eJGS2JqX7AnF3F6o89mhN
	ASDJSr4DLg4r/gQ2wEef5weaIrfitcIXk+2uf1ANoCH/a3eVF2jtYZTlHU6Gv5jeLZM=
X-Gm-Gg: AZFdTZegb2Gl2x7lU/s9H2+svngSu7vOiJTTdm5szinOSLe9JrwCiZ8B3uX7i0akJtA
	cpO/YDcpi8E/8u4iqWyk6+Zqy9aw41RaOn9Xh7APzf1aXhkL1PKhDDLMTGLB+1y9o5GIyrV9HDq
	PRRE8IXpyeke/KoITPYK8BwwT9YXD+Bxw6jRXNDhXqhx8NSYB/mIc1SdJOWuYVZeTIqpNkCweqv
	7Swfx5wJC3aCf7dpcu2/mgeqzOviB5J4AuwAbP5TPJRewVYL+yUhAw7jwIXjhxNNwurfDjizhml
	+DUO/kRbt9trCnUCbFDmMOdQ4Ky4S3bd0uDihA5l6b7QSekVDlSSUd8ZOvMAODSqFKGRZpDtswc
	TOQMmW/fH9KSySrfMO+VbZ6SLX2dR/X4sJeNrG16ZPFpJCHVubEBitPgTWxSV/esgalqk/xCjwJ
	5fFYW8NZW+dIf0+hPiXckHpQsg5RRPPOu5IuSxLH8acCs0UraOTo6hWBCoSqTBNNM4crY86ZNiH
	zfVjXI5q2dQkNKrAfq+YRaYzVsNt2wpE+1yMaBeuRcn/DVG2ME6Abr0QotfnQm1U8MFmmwE0atL
	Uqxs4iN8WM/IUNihqUPQryX7wAYAp1+bJuQ5imxmVP4okU9Iid26uGuzSCFrbulx8SLTqKz8u0s
	JeNb6t6b9V0RECqpJds4vA0EpltERt7m2+5KCc90=
X-Received: by 2002:a17:903:8c4:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f47bc32643mr9657535ad.26.1796946477339;
        Thu, 10 Dec 2026 15:47:57 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.47.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:47:55 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next v2 0/8] xsk: reorganize struct xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:35 +0800
Message-ID: <20261210234743.71506-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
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

struct xsk_buff_pool is shared by the application thread calling
sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
processing, but its members are laid out in the order they were added.
As a result, read-mostly geometry fields that every packet needs sit
on the same cache line as fields that the other CPU writes.

The worst case is cq_prod_lock. In copy mode the skb destructor on the
NAPI CPU takes it for every completed packet, while the sending CPU
reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
64 bytes in xp_raw_get_data() and __xsk_generic_xmit().

perf c2c on net-next shows this line as the hottest shared line of
the whole xdpsock txonly -S run:

  cache line            : xsk_buff_pool bytes 256-319
  local HITM            : 2476 (15.9% of all local HITM)
  loads (sending CPU)   : +0x27 unaligned     69.2%
                          +0x28 tx_sw_csum    28.0%
                          +0x24 tx_metadata_len, +0x25 cached_need_wakeup,
                          +0x30 addrs, +0x08 chunk_size   <3%
  stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.99%

With the application thread on the other NUMA node the same line shows
1394 remote HITM at roughly 380 cycles each.

After the series the pool no longer appears in the perf c2c HITM table
in either mode: the cq_prod_lock line is only touched by the NAPI CPU
and the read-mostly lines are only read.

This series is derived from the previous work[1] that was discovered
when implementing batch xmit. The whole idea was originally from tcp[2]
which is beneficial for different workloads.

[1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@gmail.com/
[2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")

Benchmark
---------

  Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
  NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
  Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
              10 rounds, mean pps over the 10 rounds

  copy mode (-S), application on cpu2 (remote NUMA node 0)
    before : 1189320 pps
    after  : 1265621 pps
    delta  : +6.4%

  copy mode (-S), application on cpu30 (same NUMA node as NAPI)
    before : 2263538 pps
    after  : 2289144 pps
    delta  : +1.1%

  zero-copy (-z), application on cpu2 (remote NUMA node 0)
    before : 16.82 M pps
    after  : 17.50 M pps
    delta  : +4.0%

  zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
    before : 19.99 M pps
    after  : 20.38 M pps
    delta  : +2.0%

---
V2
Link: https://lore.kernel.org/all/20261209090933.58563-1-kerneljasonxing@gmail.com/
1. correct the minor description in patch 2
2. add acked-by tag from Magnus and reviewed-by tag from Björn

Jason Xing (8):
  xsk: drop unused control buffer fill helpers
  xsk: group control path only members of xsk_buff_pool together
  xsk: group the read-mostly members shared by Tx and Rx in
    xsk_buff_pool
  xsk: group the Tx read-mostly members of xsk_buff_pool
  xsk: group the Rx read-mostly members of xsk_buff_pool
  xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
    threads
  xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
  xsk: group the Rx read-write members of xsk_buff_pool

 include/net/xdp_sock_drv.h  | 17 ---------
 include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
 net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
 net/xdp/xsk_buff_pool.c     | 12 -------
 4 files changed, 94 insertions(+), 55 deletions(-)

-- 
2.43.7

