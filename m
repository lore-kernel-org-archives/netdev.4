Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605571;
	b=t+OfY0YciXJhyF07w55Yji62/RAcG/2nejjQkKiS1xsUzXN0ye967pcibakJ3fzuJp9A
	 lQ410FAMgE9Pd8wjYtrXuLe3H2ZJ23oY+OEXyWS+qmeTWJoneryDVZ+UD9oJrkV3VsmR0
	 nbHJEZKB8OkgrZG4IIxwnUOptaE+7SzXp2use3mCg6xAgtYgO/DNcmucHfajs/XWUmv5G
	 KkYU9Zxzc0WG4LDj4FPhVg2lVYCyWyLKz6YNpEPAuw3TA8ccXy+QlKPsVZpk5rS73eiAe
	 nTV19DdU2QcGZDslMVTI/NBL5KxMZoivcOakShkabBKSFDiQjkFta+aBFCEQvJOrq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/63D4H5LI5vHGImxRvzhg9rko1UURclWUUiQZzpUhA4=;
	b=1NhupOPmTWPTL3LscaZnVBLIuZmlcMk7sTVYVIWA01o1vkx+hN6QnqUYNlByCKAdov77
	 FlNayFOL8OxcDLjH23vWPZ+rwVASQ7VvmuI+AQah5CRojjVn6b21uVbnLghr/ahLSZYu7
	 ccZDcN0Gbz16IWJElkTDl0yFLFpf8inQK1cM+KhUnTl/I82E8N5fWoGUmI33HBrrbDLFK
	 uZuk4B67Yqdl0xYBypARsozRbGfODVjgna7X8b73jRVs2mXz41E41xa/ZymWcMrnt+yO+
	 hlpaQlGr3ER03QDlegvGuHSWoqNkg91BHfQ3rJ8WF+kQgU+mCYn+Ammfx3qGilYLjkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vgk+b3zj;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F5D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vgk+b3zj
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so7248013b3a.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605570; x=1799210370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/63D4H5LI5vHGImxRvzhg9rko1UURclWUUiQZzpUhA4=;
        b=Vgk+b3zjWvuC/akiRY6cAgI2Nsgc7U1KaCVzFtquEvdLBFbmKohj24Ac3NHkgECuKm
         L3uH6CWQI49UWr72UqvS2T1Kv2zaY17ROGaUjfOjGZPB1JSiKnpKTyR9jR1C2uQ6ZdlM
         G2uPyUqyqEZNuA4l7lqMiSfdxhA5+xg/kCtYjyJpBWp+JrsFemEKkO7yR+LL1qedPRI4
         7MrGKdw1EJmA7df14e4dgk+yetY79pMRL+rZrXJrn94mm7Cj0+fcsrCGdLY772rmEOi7
         5cVDK15xStN5d1sOudwpiyMm6MyWQ4ix6i3RJF4bhQ0TyFSnK2vvefqk7Gl0kKYRqr0F
         0jEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605570; x=1799210370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/63D4H5LI5vHGImxRvzhg9rko1UURclWUUiQZzpUhA4=;
        b=suYdjFoI7aJIoIWV2k2rgPrJyaXhe04wVpsBtAIiie413fhcqob3bTuT9mFORIYa+A
         cbUI3bbYS7isgVfUX2mlZtff0rMDMwpheAsOLEVaShUmRIyOJjlZKpdymSdN+l2WRxvG
         YthwFcUuAa0KKjAorzfcz6LGjtNtbL9LunKZqKqsTEpKI7m0dTgxf8ZrwwHVxjERWhBz
         tPdRCi8ObTNQWaQSY3U4h+L5vQFr723ZabLKFWJcyGn/ra/G9CUoCtV+J3natGcYEZpJ
         M4a+SpSoMts9YhkTBLIyafjwPKrcjJ6jF64ei2n0lpmwfSgi3LUxEwdN02vBnaS+9o0H
         Y1YA==
X-Forwarded-Encrypted: i=1; AL+hErHwtcG98hhC1PDtCOPwDwMFxFcWj5gCOm7fQcGZn7vzH40nMc6AfZeVH/U/cSK2mc3dT0dz9Jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjL4P7g33U9dGLiOvjkQV+CUKaIifsVTRcPQ4uzyjv7ihTTWBg
	Me/AIlW6FPl/jEt3s+18LjgEu+NPlk6YAsjOrYrErZs6k9d2Zn4iZYRUOFcWBfNSrdmKzTYW
X-Gm-Gg: AZFdTZdQUAsj942uFO5IfOCeFK+EkE0AvgpkYyJjJ7b3J7k+ByBfQWlOcoee2dcVX4v
	QLR94Vs21r2rf88l31RJKRDfkU81oJjVFWpMZnjG0Ae4tCnvx2A90t2wZZOU9CAI65liWKl5cy/
	8QH/rCWahglVZyNfhn2LUbYekCVB8hJUBqXqLItxI4muHlX4eNf+ez7olxrEph5OVl7EoVnWWAj
	fFlVCJlebVzH2XV8dwmaVvefzZzrelN7KP+VInUYokE5zPheIxt2UPZ4P8H1QhZnnXhljDIla1x
	Ada2YK535ZfhXnp16hj6WAI9SeROiWBj0M136aRVIm+YeLKjgd775mjCu62SJS2p7ui9wMKU3HT
	aQ8n1PgK+R+xIctf6D07SNDOImkeZISrmXSok+Nn6VWMorMCnAyoK5aWNiz2HcL7qUGGqJSKCNx
	F4YYPlaw7/Xq+eoMIWnEZ3s6EbjMx9N+USeOckVeKjXt5oSFqA/geD7HUIDK5hvcQL+5saVnHWN
	gbqyOVdAvJzV32QcHX24n20yBuswYFnhlPIBnAdtvVdN+Vmv7U2G4xaIDzVue4jtJknCDBpPyMv
	xXjt4Dxb4emXqeztjuraQk/qftekM5iEQZAyjWsguCti0Cbspcp1xnp4oteSygn5uLwqevwewbL
	LXJyeN37brIZFjDVfZWeiyhwJ8sNP02E/ZNsu6ZhHWO1trcoSvEL0Ut65D7Jx2M1lENPTZBeCi2
	SUZoP7yeTGlzSdSUYe0xhvSzpw2D83SRxRz1MrKG9EO3F4PqsGH0rumraL5qRL0HTvfFhiVWbgy
	4smT8oqLzIN5fByj9/eSWx4xvmxY14=
X-Received: by 2002:aa7:8885:0:b0:8f2:453b:5b72 with SMTP id d2e1a72fcca58-8f274e05239mr18530010b3a.42.1798605570276;
        Tue, 29 Dec 2026 20:39:30 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm23654944b3a.12.2026.12.29.20.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:39:29 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	Ralf Lici <ralf@mandelbit.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] tcp, ovpn: generalize no_ulp flag and disallow TCP ULP stacking on ovpn
Date: Wed, 30 Dec 2026 12:39:19 +0800
Message-ID: <20261230043921.479-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This 2-patch series replaces the v1 ovpn_tcp_setsockopt() approach with
a generalized tcp_sk(sk)->no_ulp flag, following the design suggested by
Ralf Lici on v1 [1] and addressing the module-unload race flagged by
Sashiko AI review [2].

Patch 1 generalizes the KCM-specific kcm_attached boolean introduced by
commit 746dbdc5fa60 ("kcm: reject TLS on attached TCP sockets") into an
unconditional tcp_sk(sk)->no_ulp flag checked directly in __tcp_set_ulp()
(returning -EBUSY before ulp_ops->init()), removes tcp_kcm_attached() and
its tls_init() check, and updates KCM to use no_ulp.

Patch 2 rejects non-TCP/UDP sockets and TCP sockets with an installed ULP
early in ovpn_socket_new() under lock_sock(), switches ovpn_socket_attach()
to sk_is_tcp()/sk_is_udp(), and sets/clears tcp_sk(sk)->no_ulp in
ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach().

Changes in v2:
- Split into a 2-patch series generalizing commit 746dbdc5fa60's flag as
  tcp_sk(sk)->no_ulp and checking it in __tcp_set_ulp() (Ralf Lici).
- Dropped ovpn_tcp_setsockopt(), eliminating the module-unload race on
  blocking setsockopt() calls (Sashiko) and IPv6 tcp_prot.setsockopt
  hardcoding (Ralf Lici).
- Checked sk_is_tcp()/sk_is_udp() and inet_csk_has_ulp() early in
  ovpn_socket_new() before allocating ovpn_sock or taking references
  (Ralf Lici).
- Updated patch 2 commit description to clarify that "either order"
  applies to kTLS (espintcp already checks sk_user_data) and to note the
  global tls_prots table corruption caused by tls_build_proto() (Sashiko).
- Dropped Cc: stable@vger.kernel.org per netdev guidelines.

Testing:
- Compiled with W=1 across net/ipv4/tcp_ulp.o, net/tls/tls_main.o,
  net/kcm/kcmsock.o, drivers/net/ovpn/socket.o, and drivers/net/ovpn/tcp.o
  with CONFIG_AF_KCM=y, CONFIG_TLS=y, and CONFIG_OVPN=m (0 warnings).
- Verified in QEMU KVM with KASAN, PROVE_LOCKING, and DEBUG_ATOMIC_SLEEP:
  * ovpn: OVPN->kTLS rejected with -EBUSY, kTLS->OVPN rejected, detach
    followed by kTLS succeeds, 40-iteration concurrent attach/ULP race
    (both_wins=0), IPv6, and double kTLS TCP_ULP still returns -EEXIST.
  * KCM: KCM->kTLS rejected with -EBUSY, unattach followed by kTLS
    succeeds, and kTLS->KCM rejected with -EOPNOTSUPP.
- Based on netdev/net commit a522a9955927 ("veth: check NETIF_F_GRO in dev->features instead of wanted_features").

[1] https://lore.kernel.org/netdev/179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4/
[2] https://sashiko.dev/#/patchset/179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1%40b4

Bin Luo (2):
  tcp: generalize kcm_attached flag to disallow TCP ULPs
  ovpn: disallow TCP ULP stacking on ovpn sockets

 drivers/net/ovpn/socket.c | 12 ++++++++----
 drivers/net/ovpn/tcp.c    |  2 ++
 include/linux/tcp.h       |  4 +---
 include/net/tcp.h         |  9 ---------
 net/ipv4/tcp_ulp.c        |  4 ++++
 net/kcm/kcmsock.c         |  4 ++--
 net/tls/tls_main.c        |  3 ---
 7 files changed, 17 insertions(+), 21 deletions(-)

-- 
2.43.0

