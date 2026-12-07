Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613308;
	b=fRJ3jHrTgyHj75VicgdkxGIvqEwwmNEmyR4xgroH0tUyAg7Tj5ncBPTVeIhDA3hxkDBO
	 LlEKc2j6VR74udsEH1DkTUGoSQwPXeCJGOJuNGF6+Kcnb63JWhwyHrCEkEZmKjRXWVCMp
	 odsaeHFdpm1DMoVwyCb/ke0kLFifTXgmPcznKSZ6z+RSuFvH5wy7y4I8fvAQdho9z4eJ9
	 WxCBSw0Nk6pdxXOFp6F8a939UkKX9YFPnqVwkPWsYXSKJfV84fZgO8mbtpMi9V2I8sUSe
	 jQoQ6YZTKFe/44cUjKDXpivfA+DHyBd6qast61hDAKt/sDWJzMApfdOT78K3r1NidXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=k+EQU4jHy9/Qjm4XiOzqPJv5cKtHszsITe3J6k3H8GM=;
	b=rOl1EFiUorCC+hQ34c9mZjY9Od1i5xofjVm0uwsW+57oN1AOso77QD7fsPmTAtonHt83
	 ACJ/uaeYWUu8hQGJwpMO8LEwIdNEqIpVxg0i6xHmtDZqWw3QMf2e6Bp6B1BotHLmJFcbG
	 KGFf5JJJmXb4y3GMCvh4zugxxVUTj4qiLk6IPlqg0F+GAbxCM2DCM9lZ+C7jUNtn/DNda
	 hck1p5lVFFYDf+p1MuJ6y2f6U4LaGTVZZi2N3E7QlSjwCfKTbSA+137uOyxgk2yHnIkQs
	 4f1aoU+lFFLyF/QqlV/7ijfyA23A8MiaUqm/rbKrf++FGB46a//pVtlULUTUtRnINNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="RFX2f/yz";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9D3606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RFX2f/yz
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so950477b3a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613308; x=1797218108; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k+EQU4jHy9/Qjm4XiOzqPJv5cKtHszsITe3J6k3H8GM=;
        b=RFX2f/yzxA+34dZbl/INxAVLjZFWURDJf5YUDTY8dxNaN3AwvJIgdWy9GWn02rRiJB
         5Rz3UWq7sa9QTnCKKq69SbjT3/gX/eXjz1fnRhxf+ewkZ45AboPCt6pEnl9dDCjbwcRD
         JIw12QkFW46Csb8SYUajch1VHiHGunBK5tMBVQsM7cakaod5DmiqC3JsyZeg4bXg2+82
         1D0g++6LCWBllngCJPh9RrzL3zs6fKo4i1pQxDX2RxQ/XdNQaRw2iWpQLQkIlcMfiyAS
         hZqt1P1/tTnFP++RULC3uAENH9jAQYiDm2t0NGTLssBhNOwbpAPYdTJpXxCJr4golbd1
         TFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613308; x=1797218108;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+EQU4jHy9/Qjm4XiOzqPJv5cKtHszsITe3J6k3H8GM=;
        b=z47PXT7qTawyFl5+MIrRnYL11x2C5hxaO2eCfKY2lgWwJ8LQnbw/CpNWyvlpNiRQk2
         sluHC4f4pvLmI0T8NIv6SIra6gt8vlJLfQlVPVRNZKdUWcws5bgSLtLFaX2+UxTxYCEY
         KWe/mjHgofCgmE5LB9/beunlocE9WNEIYBi14OaIM+/D5Nmb2VxOC5hA2qpNt+/L26C4
         yGO5QI5xn0uTjMGgNG0Dxgm06L4cbaftZHGZtg1ajEBFcvkHCDsnaHrhgG/3zWCJUyV4
         bM8QxfqT1AGvVf1Ry+VAHJTAIz/ebB+Kfj9exS0Z7zv+Dw96+UxQQgXUQBGZlncF4qXd
         ja/g==
X-Forwarded-Encrypted: i=1; AL+hErHXyMqYB1JdcnCEci0bJAfA6hxzThE0F5garIzl/SEBV01uY4Fqaq7AjeS8tVdfomFZnbg0uw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSC4/jDGRZ0rTjXmZyDWOCBQkqmm77Ay60MG/YG8IWm9elr5Kf
	vZdeIIzR1G8+VsvAqLDDmFB4iIviqgghVvlu7KOLEwqdBQcV3O1Ht9Tw4f7pJWWwXKDZxoo+gPu
	SbMZtCA==
X-Received: from pjbdj16.prod.google.com ([2002:a17:90a:d2d0:b0:3b4:1549:36a6])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:17cd:b0:3b3:c998:6d6d
 with SMTP id 98e67ed59e1d1-3b5e0628800mr8782844a91.47.1796613307324; Sun, 06
 Dec 2026 19:15:07 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:28 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207031505.1813000-1-kuniyu@google.com>
Subject: [PATCH v2 net-next 00/10] tcp: Introduce Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Currently, PLB (Protective Load Balancing) relies on ECN signals
and is only hooked into DCTCP.  However, ECN is often unavailable
in cloud VM and virtualised network environments, and widely deployed
congestion control algorithms such as CUBIC and BBR cannot benefit
from PLB.

This series introduces Generic PLB, a congestion-control-agnostic
PLB mechanism triggered by a combination of packet loss and low
delivery rate.

Generic PLB adds one per-netns sysctl knob:

  net.ipv4.tcp_plb_loss_rehash_prob (default: 128, range: 0 - 255)

Every 5th Fast Recovery, tcp_plb_check_rehash_loss() computes a
rehash probability in [0, 255] from rate_prob and floor, and
rehashes the flow via tcp_plb_rehash() if a random number in
[0, 254] is smaller than the probability:

  prob = max(rate_prob, floor)
  if (get_random_u32_below(255) < prob)
      tcp_plb_rehash(sk);

See patch 8 for detailed test results.

Overview:
  Patch 1 - 2 : Trivial non-urgent fixes (found by Sashiko and triggered)
  Patch 3 - 6 : Factor out common PLB code from ECN-PLB
  Patch 7     : Lower tcp_plb_suspend_rto_sec default for both PLB
  Patch 8     : Introduce Generic PLB
  Patch 9     : Packetdrill tests
  Patch 10    : Deflake ecmp_rehash.sh


Changes:
  v2:
    Patch 3:
      * Update stale comment in tcp_plb_check_rehash()
    Patch 4:
      * Update doc, s/after an RTO/after an RTO triggers a rehash/
    Patch 8:
      * Increment plb_stale_hops and decay max_rate only when cur_rate degrades
      * Add more detailed explanation in doc
    Patch 9:
      * Add --ip_version=ipv6


  v1: https://lore.kernel.org/netdev/20261204085551.1518105-1-kuniyu@google.com/


Kuniyuki Iwashima (10):
  tcp: Return early when tcp_plb_check_rehash() does not rehash a flow.
  tcp: Don't call get_random_u32_below(0) in
    tcp_plb_update_state_upon_rto().
  tcp: Move struct tcp_plb_state to struct tcp_sock.
  tcp: Call tcp_plb_update_state_upon_rto() after rehash in
    tcp_write_timeout().
  tcp: Rename tcp_plb_check_rehash() to tcp_plb_check_rehash_ecn().
  tcp: Factorise tcp_plb_rehash().
  tcp: Lower tcp_plb_suspend_rto_sec default.
  tcp: Introduce Generic PLB.
  selftest: packetdrill: Add tests for Generic PLB.
  selftest: net: Disable Generic PLB in ecmp_rehash.sh.

 Documentation/networking/ip-sysctl.rst        |  39 +++-
 .../net_cachelines/netns_ipv4_sysctl.rst      |   1 +
 .../networking/net_cachelines/tcp_sock.rst    |   5 +
 include/linux/tcp.h                           |   9 +
 include/net/netns/ipv4.h                      |   3 +-
 include/net/tcp.h                             |  21 +--
 net/core/net_namespace.c                      |   2 +
 net/ipv4/sysctl_net_ipv4.c                    |   7 +
 net/ipv4/tcp.c                                |   6 +
 net/ipv4/tcp_dctcp.c                          |  17 +-
 net/ipv4/tcp_input.c                          |  15 ++
 net/ipv4/tcp_ipv4.c                           |   3 +-
 net/ipv4/tcp_plb.c                            | 143 +++++++++++----
 net/ipv4/tcp_timer.c                          |   1 +
 tools/testing/selftests/net/ecmp_rehash.sh    |   1 +
 .../net/packetdrill/tcp_plb_loss_rate.pkt     |  84 +++++++++
 .../packetdrill/tcp_plb_loss_rto_suspend.pkt  | 169 ++++++++++++++++++
 .../net/packetdrill/tcp_plb_loss_tlp.pkt      | 105 +++++++++++
 18 files changed, 561 insertions(+), 70 deletions(-)
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_rto_suspend.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt

-- 
2.56.1.915.g69d5ec7298-goog

