Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459157;
	b=CXzEVhk6wu2Ar6iLRFgmw60O4COUF8mnP9vDLmbbCvgbmPIPLuh7lOU0UF9RQGyCdt/P
	 oO4UCmI48tK7ENpgij+bpWPU0S5qkAjvBzDLQPlCiAtTtnHwaVgNxAjqNvWcdl7kvpL32
	 sY7KphVslQIZ+8nHyioL7pLSs7dXHD9oYl0DgYj3OH+B7DxtsaWqHYBjYkeAJ/SrqBMXa
	 5nomr6mLOfIvXlNqVaAk/49D7eUFBVC3bcfp8v4Jn1EMXzVyixCO2LG7g2nBiP0hqtjN7
	 WXZh4SLGlp4sRM/EUFzvrqTIvqqZ8Z2mrGWUZ2wlBQjZp8I2nwyYXnkZDgm+jGIzpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ovbuFXERfK1oaGx0JhEpYCc3Ep4xauP/ilG573aepYM=;
	b=V8ezKViTARdhdN7xDSWGSj7mZ7rOWEP8EMDoF1/dcMDFH2RjTkyye0BnP/9aABTlpTc9
	 YyX5Qyuy0K7zxQ6yhDWRaJVeO1kWcqmdrQF32bNog6vQpQGYa1xY4QgNfb7JbHHimoPXJ
	 YnlOvtq9//bPXey+wBdxRdpj0Fej66P+tXbjd9Gmk0FCZsHofHXTzSSE6SFt/duqhpHqm
	 62UzB8/8kWD4rW3KBc8dA09p+TrcAImlIQ+CWd2psCtJbZ8jgoLzSs8P45pZ3aJ9Mfcd8
	 uqXxa3yVMJhMhD2q41D1yW9PavEZiGIRzhqEXj/ZuWF+4s8NMPZ5Yhb7RqRxqUDSJSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDhXDf6H;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30332606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30332606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDhXDf6H
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7309e15a4so43368165ad.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459156; x=1799063956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovbuFXERfK1oaGx0JhEpYCc3Ep4xauP/ilG573aepYM=;
        b=dDhXDf6HLWiEMn/mhuiCVCq2DBuW5tzdXPDXC+eGANFkiIpuJC5fs4E77rn0MqxaVV
         Hu+RR0oGcGWPPUZTsjPGSgK+zOtoxMsFembW9k+Q1/3u7MjDU3hqnXdCEQau/ZuoiUQ1
         Pai0QQYff/ia+A/sU4vjjf8reJpXMZ2KQ4Q2ZK7R8zPB0otAq2344Yeg82TKIxBAoIJL
         ewMf3gGGz5j1jCUqqu6535rP1GBE+z1tUL7hi1py6k1ODGyGloi8y9gOm/+l9uZdNA3y
         kTjvCvQ/BVbSmR+hvAN8w3Lxvmj2rX8L73+JGwcQ87PMmXloNy56MNcpsV7KtKo8s4tX
         jf+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459156; x=1799063956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ovbuFXERfK1oaGx0JhEpYCc3Ep4xauP/ilG573aepYM=;
        b=TnXxghyEsgN7IhkUvaU8kvlVf7GwR6wKrHUFve4LCaInZ/nW6EqDxF2ppFDcTRRv/c
         jYrQ4+d/Q6MDAPfzjOWU5m/G8iyl7m6rNetkMs+eyxALih7zdxnUhnwZWt5pvUWUDB18
         JN+RbpksXKJ/YiD3LKUb308sEzXWXOIRkSqVXk/gS8TxjadNj1ipmZDP+JJ0KnyDJyNS
         3QsqBbcU1M4UwHYVowsKNyY6c6pXs0AREnjkSbBxfcITtSxxheslHShDbg82DU8TFWfy
         QMZw8QyUNwPGbRMR6r47RV2Ruq2sHz+g+pfMgeVoVjJSl2Tcg+U/UE7CfvTKsM6BN8W+
         XO7w==
X-Forwarded-Encrypted: i=1; AL+hErFyHFw4kLi/ZzSDRz2haH29yGJMPUIO47pHRJOSECsyOkmPIgtNHfBP2QOj8C7mzrogeQh2SKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRHctYYR0yhDViUMnaIFDBucaAWBjhLjpftNrMA9v0eOtLcuB2
	0LDXPB1PMvDZAtQIobaN18fDrLLj/v16BtiLX14y5/6zlI761SYAV2ds
X-Gm-Gg: AZFdTZcugZqeYW9u1sqP2mKfYp+hXThu/YIK7vRDk+yOm2VxPe4VMn3+zWFI5k8j6Ds
	osGB4twrYVTE+HpOF4fmnlb5HlHun9w9hJBCT9zdWtWZV973dc9urHodl1h7ONKzb3wY2V+qffw
	VM/dRRUgipngklmUIXFGQ7sXnLHfcPPrpHJ5zsNuH3H37FOsGd5X6CPIl+IEfGFHuOwZUiqv0hl
	A5wN3Vzehl6GPvUrPGnRGWbqmWauTI5FWGgmB6l81HYCYDWMQtF3EvE87jUt5oAvrK9W8IQmwfv
	XII8HgQadvbxx1Gp9oOymJSg+GZFmE3il9OJnZ0JESs3P5GaE2Wvk4Mh2DaHM/6zsJ5ULBZ3Idg
	8BOLAM/UKPYiUDHxqgD/qHpKExO5Q28Mmy9M4wUB5SlxYXmUe8lLBu4ndcKWS0M7LTOPHJEE5jj
	jIxOXt2SZKSx7wdm7ucEyPsHNfXMDXjaY36Z1rnxVWfLDxShCkD+qbjyRPWD5Civyx+647Cbtau
	gKYfFImrJdysAKypfVyvetoXV+OqJTME6xnYUMBJhoaGjLIxuX23sQ1RhJKsHRr+SMIekfPT50N
	ykHsYSwDkjvup4X7SoKtf+FBA3GzeqEdkKUC+/nJI9RR2ehL9zku/lMIF//4pKzAGLM9ZDI/K+j
	wybnV8B9vEC8=
X-Received: by 2002:a17:902:cf12:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f77210dc02mr181890145ad.2.1798459156477;
        Mon, 28 Dec 2026 03:59:16 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm181929465ad.59.2026.12.28.03.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:59:16 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jay Vosburgh <jv@jvosburgh.net>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] bonding: don't write to a missing Ethernet header
Date: Mon, 28 Dec 2026 20:57:54 +0900
Message-ID: <20261228115754.1007-1-sbfmt06@gmail.com>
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
of the slave to the source address in the packet. In balance-alb mode and
as a bridge port, bond_handle_frame() writes the address of the bond to
the destination address. Both don't check that the packet has an Ethernet
header.

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to a bond or to the ingress of a slave. If
the linear part of such a packet has only a few bytes left before
skb->end, the address is written to struct skb_shared_info. It can
overwrite nr_frags, and skb_release_data() then releases whatever is in
frags[], which is not initialized:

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

Drop packets that are too short for an Ethernet header when they are sent,
like other Ethernet devices do. When they are received, leave a packet
without Ethernet header as it is.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducers for both directions do not crash the kernel anymore, and ping
still works over bonds in both modes, also with a balance-alb bond as
bridge port.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

act_mirred itself can't refuse these packets: redirecting packets without a
link layer header to an Ethernet device is a normal setup, for example from
ppp to ifb.

The bridge has a similar bug, I send that fix separately.

 drivers/net/bonding/bond_alb.c  | 6 ++++++
 drivers/net/bonding/bond_main.c | 3 ++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_alb.c b/drivers/net/bonding/bond_alb.c
index a5a0f19a22a..6cec7148fc0 100644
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
diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 649741a9d8b..9b5b3b5c0a4 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1648,7 +1648,8 @@ static rx_handler_result_t bond_handle_frame(struct sk_buff **pskb)
 
 	if (BOND_MODE(bond) == BOND_MODE_ALB &&
 	    netif_is_bridge_port(bond->dev) &&
-	    skb->pkt_type == PACKET_HOST) {
+	    skb->pkt_type == PACKET_HOST &&
+	    skb->data - skb_mac_header(skb) >= ETH_HLEN) {
 
 		if (unlikely(skb_cow_head(skb,
 					  skb->data - skb_mac_header(skb)))) {
-- 
2.43.0

