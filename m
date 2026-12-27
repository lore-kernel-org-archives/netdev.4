Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363734;
	b=VHOSO4nHvRTtESq+jIAmutSFHr6+YVwCJCmjAtn9MFFPE94zIw5aMm5LMZQvWxl50Kfn
	 hWyFWV70d6fHo5dPy/rbDBaeUMJyfj9137LnLBuwShCGbcCSC5T+L+o8sMFrIBwYOnpKF
	 R9yW051ON/OkiIPzlsWvmwykol29bOLskDsYrygdiPOSStKRR+52ubmc6zs2eO8pijXr6
	 9ziC6q6Ox+M5qYw0Ssn7yFCCKSxo/kpNC/s9vIafbd3sxzj5gxs0qBrFaHnnoFvH1LkkI
	 rR9m1x/7qn7nmzLhl60cjIsoTTOUwvrbJITIKA03GrBd/Sd+4IObQV2zZOmkAIs01/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
	b=M9KIFRQO3eUl1bqmFBmkL1d/44P5cdMX9OvHJw6fFevfKao28VGDVuXWs2if30gPDqef
	 A1SKN3eMiByMu/BKq99SwrRptJYIKkvdEBF7BFgjzWrFiRPh1oOiw56R5arN3MVe4CDCM
	 dLGsiakQqtpTvGOU2/kKeCd9PxSRw13R7lIlbkJ04mqDCir1PKsx8aA2zVCz4/+tDPDdj
	 uiMOidMa0DPruiK/BzZhe+dUnhKiMQc0zxddAi+RqoTegLTsRgpPXq0SJ2MEeIMDW5Sg8
	 BbNimRV45nD3PkGHtmZatkr/b1WxYgpgGbF40kCd5VqbEezcAqRjvy52bYG0WkgNRsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIBMdMU4;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05D2606A321
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIBMdMU4
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so5924512eec.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 01:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363733; x=1798968533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
        b=UIBMdMU4TiN7etcyJL0Yb2/4ZvNGrlrkfsJGz63yBAtwRTpNdD63PkqdeRG4Yn30NN
         SHqrETitpTxAtFaRTNJ+OlKwBhYEYeKdcyKmmoW4CUrOW69C3Kz6TQVt+5CVT9Wwq2+H
         tXskkdmSlOiTSKsqPOPZFFm8ZfsEb8sntsmk2Tn7UbrG1wOpAg1bZhAkkSIlVGnHZYNC
         QrUCDR0yaRryjk7iWjOsD0NX7X/w0z0ywJejuHmGjsbFTNCamLs382vBJPB9AtsEu7Iy
         2VgmlXgWv6sSb95gon3X0mIS0y8m8GPSvawy6MNsR+TfqtYeEvxeqHNaeor27EvvFHS3
         ydJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363733; x=1798968533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
        b=Zc2IqDq+uHOvajfTNyJ8aeI0ks0nVsGlpYy18FbuCnqRBKP5ZjDLwH3jKFXAH7yhtg
         2gYLVsHmZ9uhkYETwyZgv9pEkrI062/g4q5iJcBZdoDLgygWUD7ZrfbrLPjwXmm7sxNd
         IV9MuZjdb3zuOXrWgs9ZWfgf7DoYqq3ci4Z4qMJghgzi1snduqYaxAjFU7y5luUe27QB
         OsdTlJkdmS7zPw63YTHo1mOvaJvSt5qVi+7qdbKvoxHZ4uyafa/jLWSv7cZ47lTY3a1C
         N1o8uBlDBKrfSNu9aXqCycz/txsqQnMbOHzXaWZ0dSw5/NunyaV9ulEvUq/yE9aGS4bz
         x4dg==
X-Forwarded-Encrypted: i=1; AL+hErEFXArLVHyU1kAmsGzkS+WZc1vK8MfzZzKoBENrLGRWF70Vlx2IJWmdvCeseSCMtYjTufigOK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcMTD4Tp/ciLmzpKyEfxcZMtpnnZubN/WZRZxjTCxVXMpwMAjq
	Y+MLfy7Zw1h9ZekixdqxQtPG1A3OBMFoxCDkuDWX1/sDpDPQn1RKFgQN
X-Gm-Gg: AZFdTZfcWtG+65PaB11hx+PoH3op21pppqBxVKbMYk5zCufrC50l0vpSJgu4ompVf71
	kHF2oZEyDOZP+LymV6xhzdRlCG+L0YX/B+SNmgbzsp5ZeH2qzAhqX+M8g2RmUYcjRGQC/CboTLO
	TTAVObSQKdm0q3LWrr5UZzw0gzajAP+UdaoI5lDaOZM4MKH1ZC+bAE4yzY/kJ2ulbkK3hxzsAB4
	ad2ptm1Ezj2H4iRD5e/6WN/W28rRubZdvCj56faXdR26yi1y2RB4nGURIEfG21BKKbvvls5hMgN
	9NdyK2ueC81J7TZ3xMmDobCiHf1PQ9l1E226JyWNWTDJjGZXXhPvS+/BosJrPaSNN9AVxalgG3M
	lR/U2R3uB/KZSE1WMX0JegLBssZuzhkVkUel9uYExvIHJjwpU5rW7CdrxRgm9zEi4a7y9mKaIU/
	U0ThP8lhEmZOwcWV46/xcOxUYSq6VK1HirCf+1H2P0Jt/QjHzM7gHC6ItGStZX95Iw5tJgr7u1q
	E233phVo1rTFiDPEnbMSpsnYgjiQuQ3tW9FEzCGmetYDu2gfW4hwnAZE6sIAHO7HEPYqCDswsSi
	somzXM4iZeYywenUm2c0zXOpFRrqeBWNmLaV8QrdSxUHYc+lgjmV+BjOt9Lk3VBRBJti95y+hbr
	HaGIubnlOU9yrA4RJS5n+PT7spAlmd+3Ksvb4NQsdJnqw
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr23574035eec.6.1798363732543;
        Sun, 27 Dec 2026 01:28:52 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm41851943eec.25.2026.12.27.01.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:28:52 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+388b6aaeaf83499b@bugs.sh
Subject: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy
Date: Sun, 27 Dec 2026 01:28:28 -0800
Message-ID: <20261227092827.19088-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
U16_MAX and store it directly in dev->needed_headroom and
dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
tailroom reservation on every locally generated skb, and when
LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
skb_reset_network_header() truncates the 16-bit skb->network_header
offset and leaves skb_network_offset(skb) negative (-65536). In
neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
the link-layer header out of bounds:

  BUG: unable to handle page fault for address: ffffed1040930001
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
   udp_send_skb (net/ipv4/udp.c:1212)
   udp_sendmsg (net/ipv4/udp.c:1494)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
encryption encapsulation while rejecting excessive reservations at
device creation. Found with LLM-assisted review, reproduced on an
unmodified kernel in QEMU, and tested against netkit headroom/tailroom
reproducers and tools/testing/selftests/net selftests.

Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
Cc: stable@vger.kernel.org
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Reported-by: <co+388b6aaeaf83499b@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy instead of adding
    skb_network_offset() checks in neighbour output (Ido Schimmel, Sashiko)
  - Update Fixes tag to commit b9ed315d3c4c
v1: https://lore.kernel.org/netdev/20261220132659.75794-4-bestswngs@gmail.com/

 drivers/net/netkit.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 0753c0b531c6..edc07d646e1e 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -25,6 +25,9 @@
 #define NETKIT_NUM_RX_QUEUES_REAL 1
 #define NETKIT_NUM_TX_QUEUES_REAL 1
 
+#define NETKIT_HEADROOM_MAX       1024
+#define NETKIT_TAILROOM_MAX       1024
+
 struct netkit {
 	__cacheline_group_begin(netkit_fastpath);
 	struct net_device __rcu *peer;
@@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
 	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
 	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
 	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
-	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
-	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
+	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),
+	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),
 	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
 	[IFLA_NETKIT_PEER_SCRUB]	= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
 	[IFLA_NETKIT_PAIRING]		= NLA_POLICY_MAX(NLA_U32, NETKIT_DEVICE_SINGLE),

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

