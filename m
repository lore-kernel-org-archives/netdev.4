Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406092;
	b=f3OFZlXwoSXlomAsf2M9yLkULfX84oCA/izSBvm8kje2Dsj8OML0RCHKOxcTYpl9OZGt
	 td4VYw8on+piuuK7c3xzpRiiOml483xhP3EdWiaymE+swK7xzrohyFYSd7NoqKL5R/NBe
	 62+oDrPZQlFPfpDQn98v30dh4G9A4ZPoo9ouLv+YM959hHX4hyiRJpmTm6GRGHXax3Ww4
	 e8hdDMWr1WS0QB8t5g29STEmMMbNaA/hRj3eEDZY3dLJRn2Oa9y2Z3XGcxe69wuHslTsp
	 jSuAS/qixhQtWmT0/7Bux4CPMiMz9ZekRrZwZWK/SG0B+0wfRt7d3YLc+7G8MzC6iFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R7mgRJNTymGL3cF5Nzngf8zdgvQQN08cP4cxOrqtuGM=;
	b=ve1l9WUo9CV7QEQyrNJURqu0Nh+FPL92qVDqF8V7XTlav3o+ighaarHh5oPBEDjbHkgK
	 kHdl3lbs+AzSsMqcPh//VmWuuApwq1zPmBlODOsrAF1FkgiwcwW7ofsfhzPSE8nq5GWF8
	 AMpdmUPQW7TxOnpOaz7iDtfJF3b05f+TCNCBxqAQnTCdoIZaaYf4ZgazHDI+RZNR2tHGr
	 AZ3p4d6vdFgnCw/Y3Xoi1G7+Z1iTz/w/0i433NREpg7hXd9WIp9LyHXf5rmVRs0HZ0uhB
	 S+eUCqIv2nj5/DGcFba9Ewf4ZWsxjTiYzI3UFjPSvMK79LbfE2DzmYB+/h+bK/K2Wlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lv+ETiUu;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DFB606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DFB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lv+ETiUu
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce19537cccdso945001a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406091; x=1798010891; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R7mgRJNTymGL3cF5Nzngf8zdgvQQN08cP4cxOrqtuGM=;
        b=Lv+ETiUunTrLyHn9zOlnSJW+Vu+I3qwMLl6EnPv3M5JBWAq6iqC0obin99idGkA5rN
         7B+5Up8R9mB3GCQ4LRkrJZs/eTqF8wdpCs8a64MekiO43CcaxLiwv1XRLf+795q62Fsp
         /QLk8sHvC4sNgDxOFGL0QOEndIDXRw+0b0HsBHFzZG5Q2vX6tfkpgbXJ9m7Cr03yix7W
         1TSjZhuLkkUAQkTN1ekYBvaQDrqcy4tPPtPaJ65L+HPPjlupviBdta3vmBiKde+vibhO
         nBN/vnAXoeyXPMSDl/ghr0t4N3zfJtVW4Fr3vjPnu5S1yULT88stzws4XTgUE0jO4qtx
         oD+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406091; x=1798010891;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7mgRJNTymGL3cF5Nzngf8zdgvQQN08cP4cxOrqtuGM=;
        b=MiXHn1Xmiv/VhpQ3+NSaB+TqDEWN/JRgkyWCqHgn7mMDmOIyAIg8WfBLWHfsQ1bLXA
         vUgh4hHIUm9A4DpnONVRGovjftyl0cYCneAVBBqm2Gw6pHWq2JnQ3sUFsRoAfTQfr0E1
         eJWzhtw15GJpoJ+49gdjg2IbCoZ2JJkqfzeRBmZaXrczFagBpsbBpeFVF2WmNfzOWcsc
         UC1nHATPIpAzsQRtvtJSIOIU10mJldU12v+ljSc/qqiFFFRnvMTVt4PeHaUcRz530lFy
         zYo/w6O5cWUwnXpphFBnbqvFcl1KWlltXWeHmn8BR6nRhixJaj3hDzBjIsjeEsftYdCa
         mFZA==
X-Forwarded-Encrypted: i=1; AL+hErG8hMCkyigtD5NtFPeb6UkYR0PjDOZvbFotZv3UbrUEESbt0JGOGjazu7SacjwIYbCOa0Fm4/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcD0oE2iGMj2UNX49H7UaVUgStceGL9UWSA8+qE8HQ/j2bpOop
	uhY8rxZ50TtgZLWskkVGvJgmFrGloAHPYZmTHoXdWfD1UxDjUTXjXPJz74BeOjEbj03AFdjudrc
	INNjDqQ==
X-Received: from pguo10.prod.google.com ([2002:a65:6a4a:0:b0:ce1:7589:13a9])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6300:218f:b0:41b:597b:1b09
 with SMTP id adf61e73a8af0-4285fa9460fmr1638046637.33.1797406091162; Tue, 15
 Dec 2026 23:28:11 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:08 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-1-kuniyu@google.com>
Subject: [PATCH v1 net-next 0/6] tcp: Sort listeners in lhash2 by score.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

It has been reported multiple times [0][1] that inet_lhash2_lookup()
and inet6_lhash2_lookup() do not always select the best listener and
the selection depends on listen() order.

For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
calls listen() before sk2, sk2 is placed ahead of sk1 in the same
lhash2 bucket:

        addr            sk->sk_bound_dev_if
  sk1 : 192.168.0.1:80                 eth1
  sk2 : 192.168.0.1:80                    0

Also, it has long been a problem that SO_REUSEPORT and
SO_BINDTODEVICE / SO_BINDTOIFINDEX can be changed at any time
even after bind() / listen(), because such a change introduces
inconsistent states.

This series forbids such a change and then sorts listeners by
score in lhash2.

Link: https://lore.kernel.org/netdev/20250227123137.138778-1-dongml2@chinatelecom.cn/ #[0]
Link: https://lore.kernel.org/netdev/20261120-tcp-l3mdev-exempt-ports-v1-0-ccc2a3a6cd09@nexthop.ai/ #[1]


Kuniyuki Iwashima (6):
  selftest: bpf: Don't flip SO_REUSEPORT from SOCKOPS.
  tcp: Forbid SO_REUSEPORT after bind() or with reuseport group.
  tcp: Forbid SO_BINDTODEVICE and SO_BINDTOIFINDEX for SO_REUSEPORT
    listener.
  tcp: Define priority for reuseport attributes.
  tcp: Sort reuseport groups in lhash2.
  selftest: tcp: Add test for reuseport score.

 include/linux/rculist_nulls.h                 |  21 +
 include/net/sock.h                            |   6 +
 include/net/sock_reuseport.h                  |  11 +-
 net/core/sock.c                               |  10 +
 net/core/sock_reuseport.c                     |  18 +
 net/ipv4/inet_hashtables.c                    |  80 +++-
 net/ipv6/inet6_hashtables.c                   |  37 +-
 .../selftests/bpf/progs/setget_sockopt.c      |   4 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/reuseport_priority.c        | 404 ++++++++++++++++++
 11 files changed, 558 insertions(+), 35 deletions(-)
 create mode 100644 tools/testing/selftests/net/reuseport_priority.c

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

