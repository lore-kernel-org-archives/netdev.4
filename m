Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185937;
	b=xv0QWWbhKYwU5NHgaUrFrj/Xd6KGH+fA7EFhI4pqHz6ytBgGQcZNacWVj4N+z5MWxUK3
	 0mU8Iutlzh/e+E07W+07L7kohgQDDShUsihhHbe4ZHMpPlCsNqbHcMTHvSth2ASCO58XW
	 OcI0eM4b9ZTcUswv08wP90pGseQjuCtRiCFTjVOywKmKpUo74qEVSZIm87Y9Zfyp+n0A6
	 AAFy14lE48GKAH5UBzMhLmN3dDbsGsNZEKh6eqbro6WFeEDtkzbLm1mBmzFqNFfYusRMn
	 vSr5CaGVuVt/h25DO1qXVPMoBq9gUgQeqy+jyTWBkT1EOKMfqVKLBoMlJLqH+mLbJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P0RwrQfPHnswi9Id16QeAGDIuHpZyf6hDk6exaxp9DI=;
	b=svq8lrjqnWwJHWmAthcL3uTiOHvoWlkgKX0WsExJgyuZsHxVwoR0S9LqFm7JxqeZLCqt
	 Kvu1GcfyCcsJJT+7yJ9XquzO18Ns65L/xhiYu0RPQFi1pw0QiU6xSqu0d1JWMcTu1Gde+
	 A5wlv2S9S8ml65HCWkpAI6gW7O8zUbTI/84Mwhd73zK5/rDsilc8awlDmMG2GqK3NVNy/
	 j1uoz8EL4J0u98wezt9NU6NE2bxd2ZF+23H/H9BML+o9BdeDV3faSa6u1T+ps2pzIGrC2
	 SR02KgjUYFZ/t+bKLw40tu16nJjStstPElKjvGWYtzVo1RnLgp2ziTCXmGec/hJI9+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="C/B+kE1V";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246C7606A6B0
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246C7606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=C/B+kE1V
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so10133575eec.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 20:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185935; x=1796790735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0RwrQfPHnswi9Id16QeAGDIuHpZyf6hDk6exaxp9DI=;
        b=C/B+kE1VPhWdeqPSnp7I7OYBfVurfMWsPY6nzQh6Oxt2OVwsiCpGOqqfsDJ+rrxLh7
         kp+cs6NAqD3TTg8YkfjrbZAinz5G/XkxpJSN7FtSBkx4mE5eIUfKdh1X2yFVm0h3QZhq
         A07ROqfOPOrGfgzT7W5lImJAyEv/tEcZKfVeC52rB1mCsN7rle+NJzcTwVckYqYksXk6
         mnYsrHgJcbMR4vUlfh99disLU6FAo+SGVMMFzpxs8BKUnOG8wzFS+bIGQ6xSY/mUqntM
         m8wSKEnJA948IZKHakDz2tjVDw8SeodtjObpC5YXFKWwEOCNNY/uKsDTcEuzxKaO7RHn
         +7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185935; x=1796790735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P0RwrQfPHnswi9Id16QeAGDIuHpZyf6hDk6exaxp9DI=;
        b=027wDI0em96tvTeeOR1UZjTYumXNdBqzWCyl/1mribzIFV86urnqxEMSXgTKT/pCDI
         jwPkDHVo2rBb5+eWjY/DkW+RL7Pak9pVdRcffPqXaM9kXD7JaMJHu6DatoG9oa0oKHqu
         RYesW1GIS6MuO8hOy3gJT9Fmxq12BdvCASQhAYKQEZM7cJri+qRTGwVkp+EneB7f5SjQ
         fu6VzWWaF2vntVdo3f7vYWPeXkSK2KwVub7uGeHM97r90UT5Q+8JqdHXSc4FVj8zakvY
         H/4Z62gDlu8S2ReoBNiRysapI4k8+gqTptkpEY5xBO5RMyyIWw4pfQoGNmNwyTiFlQ5i
         gUSg==
X-Forwarded-Encrypted: i=1; AL+hErGb6k8B1dU6UFI/84H7nIbRg81xPEUYDvPddw7LjvwmC5NcHP1xIvqHG0GN6b8QVO9aKxF4Pf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ql4qXWj0IGYW/EjClkDswFuglDoX7XJc3xNYZYZcZvfpuwUS6
	+ci2FrFJXr9r4lpnBxYbri0iQPPSB9s2R1tqqP6TruAU5TEEKoT47J71q5NJvMCJuSs=
X-Gm-Gg: AZFdTZdwcZ2dl9qczzI1x6s8xekQtyA1sPeAYi+8au6KNUWrSNw9bLAjt8OJs8qOeCX
	RB+F283iZt1r7ETdXMKde+ZobhpG2rwJWPhnlyUslUGusIH5ZzrMbSnK9hsQJvc9/1H5psakIwU
	V93dRWWKLw37EeySml1WsbPh/lsyxPC109PFFmYBt/5klsJ3J65G8f4hBltcEtf+kbdb2p6i72f
	I5lcFRRIkxgj6IRj9Wa3CiQ+rLpsmzPbfK70XYAsvJxBKCLABd8Ma8tXcUdHd9HQHDc7m4H1yJh
	xe3cLKtUDusFDp5AAHKAnhXXlr2K3CP6lcNdoV0T7Ml4mu8hBiumV56wQzdhZ0vPQwg4Wp/tQcb
	ppfF3h/z07SHXcK/OvUFl5eF6JmT9MWwCqqKca2Mx91q00xb2qSFwYYEMWEIPrJNO89TbcJsW0b
	04t/Z/EdNcTnkgf5xd9uIoVgfrYPaCBM9+v/B8sK7wiCThRns3Ssa0/HjLwM2+f9mb/+jLHXxo9
	NxdaCQA4xY310srWQUu9JBL06EePB12XL83X9w3ZlbCwu4irG1vOKLkZwuolKgaJvjUaHuzP/j1
	0RHvWwkuPaF2oPQnp3lof+Jp3h9x2Pb7jImHwnlQounklgx2s3RyS6LDwuRgKkaNClE3t4NMbw1
	y/5tC4RL9PEz6zXCoX/eLfqof+S8=
X-Received: by 2002:a05:7301:2b5:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-386b8a7a885mr29232347eec.2.1796185935243;
        Tue, 01 Dec 2026 20:32:15 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:14 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 07/12] amt: send the AMT gateway control plane over IPv6
Date: Wed,  2 Dec 2026 04:31:55 +0000
Message-ID: <20261202043200.286260-8-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

A gateway builds its Discovery, Request and Membership Updates for an
IPv4 outer header only, so on an IPv6-only access network it cannot
reach a relay.

Send the Discovery and the Request from amt_send_discovery_v6() and
amt_send_request_v6(). They are a few bytes, so they are built on the
stack and sent with amt_send_ctrl_v6(). The Membership Update carries
the IGMP or MLD report, so amt_send_membership_update() keeps its skb,
sizes the headroom with amt_ip_hlen() and sends through amt_udp_xmit().
struct amt_dev gains the IPv6 discovery address and the IPv6 relay
address a gateway learns; nothing writes the latter until the next
patch.

amt_send_ctrl_v6() holds rcu_read_lock_bh(): a gateway sends from its
event worker, and udp_tunnel6_xmit_skb() reaches ip6tunnel_xmit(), which
increments and decrements a per-CPU xmit recursion counter that a
migration in between would unbalance. IPv4 never touches it, and the
relay sends from softirq.

The P bit of the Request and the inner protocol of the Update follow the
inner family, as for IPv4. amt_v6() is still false for every device, so
none of the IPv6 code runs yet and IPv4 behaviour is unchanged.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 79 +++++++++++++++++++++++++++++------------------
 include/net/amt.h |  4 +++
 2 files changed, 53 insertions(+), 30 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 79702b002..40481b0f9 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -791,8 +791,9 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 	struct sock *sk;
 	int hlen, err;
 
-	rcu_read_lock();
-	sk = rcu_dereference(amt->sk);
+	/* ip6tunnel_xmit() counts xmit recursion per CPU: BH must be off. */
+	rcu_read_lock_bh();
+	sk = rcu_dereference_bh(amt->sk);
 	if (!sk || !netif_running(amt->stream_dev) ||
 	    !netif_running(amt->dev)) {
 		err = -ENETDOWN;
@@ -824,10 +825,36 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
 	err = 0;
 out:
-	rcu_read_unlock();
+	rcu_read_unlock_bh();
 	return err;
 }
 
+static void amt_send_discovery_v6(struct amt_dev *amt)
+{
+	struct amt_header_discovery amtd = {
+		.type	= AMT_MSG_DISCOVERY,
+		.nonce	= amt->nonce,
+	};
+
+	if (!amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->discovery_ipv6,
+			      amt->gw_port, amt->relay_port,
+			      &amtd, sizeof(amtd)))
+		amt_update_gw_status(amt, AMT_STATUS_SENT_DISCOVERY, true);
+}
+
+/* The inner family @v6 sets the P bit, independent of the outer one. */
+static void amt_send_request_v6(struct amt_dev *amt, bool v6)
+{
+	struct amt_header_request amtrh = {
+		.type	= AMT_MSG_REQUEST,
+		.p	= v6,
+		.nonce	= amt->nonce,
+	};
+
+	amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->remote_ipv6,
+			 amt->gw_port, amt->relay_port, &amtrh, sizeof(amtrh));
+}
+
 static void amt_send_discovery(struct amt_dev *amt)
 {
 	struct amt_header_discovery *amtd;
@@ -841,6 +868,11 @@ static void amt_send_discovery(struct amt_dev *amt)
 	u32 len;
 	int err;
 
+	if (amt_v6(amt)) {
+		amt_send_discovery_v6(amt);
+		return;
+	}
+
 	rcu_read_lock();
 	sk = rcu_dereference(amt->sk);
 	if (!sk)
@@ -931,6 +963,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
 	u32 len;
 	int err;
 
+	if (amt_v6(amt)) {
+		amt_send_request_v6(amt, v6);
+		return;
+	}
+
 	rcu_read_lock();
 	remote_ip = READ_ONCE(amt->remote_ip);
 	sk = rcu_dereference(amt->sk);
@@ -1335,9 +1372,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1346,23 +1381,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 		return true;
 
 	err = skb_cow_head(skb, LL_RESERVED_SPACE(amt->dev) + sizeof(*amtmu) +
-			   sizeof(*iph) + sizeof(struct udphdr));
+			   amt_ip_hlen(amt) + sizeof(struct udphdr));
 	if (err)
 		return true;
 
 	skb_reset_inner_headers(skb);
-	memset(&fl4, 0, sizeof(struct flowi4));
-	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = remote_ip;
-	fl4.saddr              = amt->local_ip;
-	fl4.flowi4_dscp        = inet_dsfield_to_dscp(AMT_TOS);
-	fl4.flowi4_proto       = IPPROTO_UDP;
-	rt = ip_route_output_key(amt->net, &fl4);
-	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &remote_ip);
-		return true;
-	}
-
 	amtmu			= skb_push(skb, sizeof(*amtmu));
 	amtmu->version		= 0;
 	amtmu->type		= AMT_MSG_MEMBERSHIP_UPDATE;
@@ -1374,17 +1397,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 		skb_set_inner_protocol(skb, htons(ETH_P_IP));
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
-	udp_tunnel_xmit_skb(rt, sk, skb,
-			    fl4.saddr,
-			    fl4.daddr,
-			    AMT_TOS,
-			    ip4_dst_hoplimit(&rt->dst),
-			    0,
-			    amt->gw_port,
-			    amt->relay_port,
-			    false,
-			    false,
-			    0);
+	if (amt_v6(amt))
+		remote.ip6 = amt->remote_ipv6;
+	else
+		remote.ip4 = remote_ip;
+	if (amt_udp_xmit(amt, sk, skb, &remote, amt->gw_port,
+			 amt->relay_port, inet_dsfield_to_dscp(AMT_TOS), NULL))
+		return true;
 	amt_update_gw_status(amt, AMT_STATUS_SENT_UPDATE, true);
 	return false;
 }
diff --git a/include/net/amt.h b/include/net/amt.h
index 726026259..967acaf38 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -385,8 +385,12 @@ struct amt_dev {
 	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
+	/* Outer remote ipv6 (learned from the Advertisement; :: in v4 mode) */
+	struct in6_addr		remote_ipv6;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
+	/* Outer discovery ipv6 (v6 gateway only; :: in v4 mode) */
+	struct in6_addr		discovery_ipv6;
 	/* Only used in gateway mode */
 	__be32			nonce;
 	/* Gateway sent request and received query */
