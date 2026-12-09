Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785668;
	b=fckMuwNk62UnEcnW8HNZMw/j3rRBVlmqdA1K9j1pfRX8ZW3qQRlMW1gW46L6bZ/fzn9Z
	 JhUB7vEnDnU1spfl5PlFOC2Gt/VGPk7r9Ktw/iM3Q6XpV7VrzpCUelR/BjJVXT8mQ8MEq
	 aaZkVx7GDZbsd62Me/i3GGyflj+x8pXcaw6OTe2v7YKNDX06hauqbzDCaqCSrVskWqd5+
	 4/PZKvsQdoFACdxWzFPnBfgNhPiN9lCUWhYOmIpE4b2Qz+eXo2tG1QrwlTBJZvd1fTuaQ
	 EtD7sphqV7OItFBNswttQFkrpgUomQqS6gBaGpruI482lLciqu6Gmq2mjn24DjbcD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Oe+jBliJkreosbSn1p9G2nrISxdVwQUc6PA7jwLvyWk=;
	b=PvIqp5TL4VdEp8km8t2jeB4EpzdJiW+sypO80RIHqcQgdFqXz2bBqGDuZfhaGOzt+WXF
	 H4vBJ+DCZbdrBx6lHX6DR7iX/7BTfeU3ot4gUhX/w3RwS1QWyTsvjrlIVHyDn2F1dO0W4
	 4tNhesizf3qNg8zxx8qWKL7YfiwPXrGllgMN8ZOj3YmqJHQ9EtmGsSkMFEstNehNgd5r1
	 9lH9gQckICH3wfd+vPhjB92UAsDUrfx0XOFGly4jQhwHgtNNBo5ZgSBIrZ7VXuBZXELvq
	 iy/ZjAeN7KVm0Dyrol1vL8sQpGUBxCuLqAUCdTcoXK6fnymrOkHF9TxuqDNeyWO/VxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Wf99/T9D";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804E5606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wf99/T9D
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so400165a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785668; x=1797390468; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oe+jBliJkreosbSn1p9G2nrISxdVwQUc6PA7jwLvyWk=;
        b=Wf99/T9DoLuSpy7ntGy/rolwULynHhZfNq3rDy6Yh3+EozPs5UNiEcSSt1u8n2ly5n
         poe3Hkiq8g/RK/WpOiwVeZe5r+xo7091RXwfq0wlOHbaBVVwZ8aG9MPHYQpJqwDN0n8v
         SKSugIeLXPLQ9HWIt7sTUvqHRp2aDRvm4MV1nGWmKTxM6K7xwurn1TP6MeUbwKk6ssQ7
         5uX2610Ou0xBQ+LBs9ceFC8oBT2pkxINDgGW/8D5qMIJx/gWk3pkvjGjDkEkMW7mzH4T
         sABxrc6oUvZMzLXvk7cpfHJFyeRE4EpY/royNL20Q7hmEAkLkE9JqcCdbM2WX8xdx08g
         9RBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785668; x=1797390468;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oe+jBliJkreosbSn1p9G2nrISxdVwQUc6PA7jwLvyWk=;
        b=pdY1KHVn/diyj9EJCgoNHo1WIH09Fy5i2zmxVu6STnzflZBSNSui5hrXm9imlpND7n
         c65Uyf2jAlAh8eLcxSFeVhj5fiD8e3B0fqngP2lf15b3LJfWsg+LywK1yw2sWi8neA9Q
         jLV0Ml+PDYIJ7G6NUrKXhHHQyqznvOm6aCTlHGwQ5+bcjHT75Y5oYHiQMQcdoVufX45f
         VqAP+3gxnLpqvGTYO5Y/5vOzpqKRhibqslxt8xgVJw7XyLW6AwmpbdiaqqNHVMbGwcfs
         /T4mHVazrw/LYl7tsP1rGElKCwwo9XxRmAQHFnzr57oi+QcJOaDG7JD8CbMjPWirLza7
         lvWg==
X-Forwarded-Encrypted: i=1; AL+hErEXX9zpY3FJMsmB5zyMLmZ9OzMJWtwfJmFXymRGGhc4e5XygrYQ1PmiZlK8ZxWyEiiAGkdIamk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWEPMOLApczPLPMrvQIVZ02oztII7Lkt04Mm4YvYwIkCKBMVwd
	LCwyHeu0UYLLsK7F4FuFKpdOxjssIJQikxTh7lgGeyj8qVB802Ob5dE8BQOzvKgSf8nfkTDgKFD
	KhUCVyA==
X-Received: from pjbkl15.prod.google.com ([2002:a17:90b:498f:b0:3b3:f122:a04])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4acc:b0:3b4:1877:8d30
 with SMTP id 98e67ed59e1d1-3b86f4f970cmr1904353a91.62.1796785667649; Tue, 08
 Dec 2026 19:07:47 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:15 +0900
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
Message-ID: <20261209030745.2198852-1-kuniyu@google.com>
Subject: [PATCH v3 net-next 00/10] tcp: Introduce Generic PLB.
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
  v3:
    * Patch 8
      * Clear plb_stale_hops in tcp_rate_gen()
      * Mention SO_TXREHASH in doc
    * Patch 9
      * Send new data before DSACK in tcp_plb_loss_tlp.pkt so
         ack > tlp_high_seq in tcp_plb_loss_rate.pkt

  v2: https://lore.kernel.org/netdev/20261207031505.1813000-1-kuniyu@google.com/
    Patch 3:
      * Update stale comment in tcp_plb_check_rehash()
    Patch 4:
      * Update doc, s/after an RTO/after an RTO triggers a rehash/
    Patch 8:
      * increment plb_stale_hops and decay max_rate only when cur_rate degrades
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

 Documentation/networking/ip-sysctl.rst        |  42 ++++-
 .../net_cachelines/netns_ipv4_sysctl.rst      |   1 +
 .../networking/net_cachelines/tcp_sock.rst    |   5 +
 include/linux/tcp.h                           |   9 +
 include/net/netns/ipv4.h                      |   3 +-
 include/net/tcp.h                             |  21 +--
 net/core/net_namespace.c                      |   2 +
 net/ipv4/sysctl_net_ipv4.c                    |   7 +
 net/ipv4/tcp.c                                |   6 +
 net/ipv4/tcp_dctcp.c                          |  17 +-
 net/ipv4/tcp_input.c                          |  17 ++
 net/ipv4/tcp_ipv4.c                           |   3 +-
 net/ipv4/tcp_plb.c                            | 143 +++++++++++----
 net/ipv4/tcp_timer.c                          |   1 +
 tools/testing/selftests/net/ecmp_rehash.sh    |   1 +
 .../net/packetdrill/tcp_plb_loss_rate.pkt     |  84 +++++++++
 .../packetdrill/tcp_plb_loss_rto_suspend.pkt  | 169 ++++++++++++++++++
 .../net/packetdrill/tcp_plb_loss_tlp.pkt      | 112 ++++++++++++
 18 files changed, 573 insertions(+), 70 deletions(-)
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_rto_suspend.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt

-- 
2.56.1.987.g2ec0ab4260-goog

