Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552883;
	b=pS5SQyPlicAKKzAg0EhQ0CrxIMz6nAWL6qUB3droM+ROyDNsP36aQjBfXIPkyJYn8Iqo
	 8rEX2hpAj4Ze1FriILEZ856p5eo+SFmrcT3+JDZphKfisRs8Pn76LuRuzbU4LI+fCO0QD
	 PCASkf4jWWEf2Jd1oUEOZBFnLcHy8mtGGm1bnizls2xarVDpzKkrmXj62pbbOX6jjx3HO
	 KH33HOPnQzml5sYm0jhAG7q6UZz5WzAghz/0/7rqfuWjHj383TGqzW4zriywYuvJ+J94z
	 3TZMbydxSgLqZJivfEOQWVnbPn7zJhhYEJJFp8FEC7et9lkDCWedVvlgceNAPjZwWQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W0i8Ugv4VSM+mOanPUYDpCwruAp0liZcZqEu2fVnoNQ=;
	b=gFI/6H8b6htM4DDl/o2PP9hkq8wWyvTz43IH97G3n2vI/is5hc1pLk5CDPnjKFo8G/PV
	 AmHzidIJefpfJnA068+Hji2Cfh6lADFCSwOysm7oUnk2aAcj6G1GexXslswTDyhL2/Qid
	 9iANgOlW7vF0IN0O4EGO9xp6psM/p94fM/Fwaqw50PUxOr8qd/LSH0/PCnUE65iIYDQts
	 aQls8PnUkOihsT3ftYxp6ih8NevtodcvpImub72C46mljUhF4BVFm8Lxa6uMfpv+DPQ5o
	 UfXVqnBQ7yMHnMOa6RdC+YSe0rXzTwSf1RPhvSSBRVxoFwVRPD32vmG32TyE0C0bFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoDZa8oS;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5BC606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5BC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoDZa8oS
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so32979165ad.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552882; x=1799157682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0i8Ugv4VSM+mOanPUYDpCwruAp0liZcZqEu2fVnoNQ=;
        b=GoDZa8oS1XvcoSgPwfh9/R3H/cw1ZT+38VqmlsM0gFyls+yWh2N1VzQZ4JiK5z+xiE
         mEueVZ/G2gf+ZNXyecNjg/eB2sUnb5qhV1wDy1kwg77aed0XWozRvgA3WU5uRdRnIBLq
         pMZWZzqElGkHrcInL9vZfPtmEc4T8kc59heiX6uMIsepEIGsfHpBqjJ/bFufG1uxv5I9
         /pjCIM/KMJV5zxtGelbhBRwuixGedE/ql/UoZtTpWAnGfTMfaLvw11hQIG4S1nXwexIY
         gbPg/vy2HfAl+7I2uMNY04Fyh8w4IhFcffpQuZ4vW0fbA75o7ZWyJGjyf2i5dXxNs7Tf
         DzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552882; x=1799157682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0i8Ugv4VSM+mOanPUYDpCwruAp0liZcZqEu2fVnoNQ=;
        b=gozgKMlxuDQ3YtUuGzSrDCmUlovGpLHionxvlHAlIOddNB98MuwM/mzWg57bZVUIvM
         McLpcMMkHbm5JnDKmkT+t/a6VoRATMjmQbLHKlpoVZJpbjs04AfdIF65XgsqUYD/eT9O
         ZPAoYZlPJXceVTshOzbFMS+rrRFESkPfuuK0vz+A5GHHJohvhwxb8tME0L8uEOMotrWp
         tiLdmRRxfk2bLI5156j//h3frtCKBPCE0tBs7pbr+3yuSRDhmeua91/T49VNgIE4M9MJ
         z8wP2iZcSJQNhFG+ZG80kIlmK/5YSWzua3Tf/YXAvktONutWieaU2EywY9dBQ0mef8Rx
         7hfg==
X-Forwarded-Encrypted: i=1; AL+hErHMpZT4IrIsCqk4XT2x8mr+Gx37hLjkmwUZ9/aQ8r79EYFNkgvbrVgRSIT+G/eSM68nrHQK9Ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo+hUYmnELz/ZnkbSW1k5mfKVIodzUCxydNFvn1UrPvve2vQQk
	3SbE0z2jxBHWT6LHn4le59W+E37rR7118zeCyjFFchpYFMb6CwSu5YR6
X-Gm-Gg: AZFdTZfFDpY5fW38tMdmvEAVvzfClgk1RaHoVL2QZufYwVngTilgkvSSRsFNloGmFA1
	qyE1FODBB6F7oqkMpKPda0F5hKtyzjdagSt6wIHptX2KQnmzd91MDnBnndNgpqlYr1AY6S0fLbH
	ebuqGYXHsGfpGRQGc63uNa3tqGVUJ62t/ttUic6vytpbb0ZhpbKnWT+mx5vrZdj4HzXq/DAOEWm
	dKrj++jPQpR62WZXFwc7HctcmimttLL0sJMmVQG/pLrVt7I2XwWAzNf1jeus1knS0k9yrkU2VxT
	9cHcmxKgNfY3zdwy0tFxVPt55KKK6ygfO2iUffY24HOGtDyMgEdpRL7V99Q0+ehZEtcmnPqbFO3
	bvLHhY26dvsLXHUzyYBi5V4gS1V29AVb1IS3IH79Qel8QO/MWBvHK2Oex8i3H7kIqsBPBj5G+yk
	aMOyAFo2lZE04ludcS074EIisJO9Mvw9EFaxAf0P+GIE1KNRHBWOLGPOgilhttr600cp+dSnJJR
	Iagusxo+IGMPscTxCbOrWDaHctxjrAzCEWEOe5hm+4JPNZp0IP6DnEUZ9l6FSOw0/y2+ESaxVHF
	Z860Hp7mbpPbQfteAVkbvgGI/jLHIuubW0rXvG2AqE6l0OA61IFPZmp09Nc9V6hk
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr160486925ad.13.1798552881767;
        Tue, 29 Dec 2026 06:01:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm203511345ad.46.2026.12.29.06.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jay Vosburgh <jv@jvosburgh.net>
Cc: Hangbin Liu <hangbin.liu@linux.dev>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] bonding: don't write to a missing Ethernet header
Date: Tue, 29 Dec 2026 23:01:15 +0900
Message-ID: <20261229140115.682-1-sbfmt06@gmail.com>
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

In balance-tlb and balance-alb mode, bond_do_alb_xmit() writes the address
of the slave to the source address in the packet, but nothing checks that
the packet has an Ethernet header.

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to a bond. If the linear part of such a
packet has only a few bytes left before skb->end, the address is written to
struct skb_shared_info. It can overwrite nr_frags, and skb_release_data()
then releases whatever is in frags[], which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   bond_dev_queue_xmit
   bond_do_alb_xmit
   bond_tlb_xmit
   __bond_start_xmit
   bond_start_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Drop packets that are too short for an Ethernet header, like other Ethernet
devices do. Check this before the slave is chosen, and not only before the
write: bond_xmit_tlb_slave_get() and bond_xmit_alb_slave_get() already read
the destination address from the Ethernet header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
and with PREEMPT_RT: the reproducer does not crash the kernel anymore, and
ping still works over bonds in both modes, also as a bridge port.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Explain why the check is before the slave is chosen (Hangbin Liu)
 - Remove the change to bond_handle_frame(). The receive side is fixed in
   act_mirred instead, for the bridge and for bonding: "net/sched:
   act_mirred: add an Ethernet header for Ethernet devices"
v1: https://lore.kernel.org/netdev/20261228115754.1007-1-sbfmt06@gmail.com/

 drivers/net/bonding/bond_alb.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/bonding/bond_alb.c b/drivers/net/bonding/bond_alb.c
index a5a0f19a2..6cec7148f 100644
--- a/drivers/net/bonding/bond_alb.c
+++ b/drivers/net/bonding/bond_alb.c
@@ -1437,6 +1437,9 @@ netdev_tx_t bond_tlb_xmit(struct sk_buff *skb, struct net_device *bond_dev)
 	struct bonding *bond = netdev_priv(bond_dev);
 	struct slave *tx_slave;
 
+	if (unlikely(!pskb_may_pull(skb, ETH_HLEN)))
+		return bond_tx_drop(bond_dev, skb);
+
 	tx_slave = bond_xmit_tlb_slave_get(bond, skb);
 	return bond_do_alb_xmit(skb, bond, tx_slave);
 }
@@ -1550,6 +1553,9 @@ netdev_tx_t bond_alb_xmit(struct sk_buff *skb, struct net_device *bond_dev)
 	struct bonding *bond = netdev_priv(bond_dev);
 	struct slave *tx_slave = NULL;
 
+	if (unlikely(!pskb_may_pull(skb, ETH_HLEN)))
+		return bond_tx_drop(bond_dev, skb);
+
 	tx_slave = bond_xmit_alb_slave_get(bond, skb);
 	return bond_do_alb_xmit(skb, bond, tx_slave);
 }
-- 
2.43.0

