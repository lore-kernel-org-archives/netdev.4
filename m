Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291313;
	b=3Gobk3gOxZUin0YcKYlF0Tk2KuBJEf7GhQc2yxOhGT5RDE5Qrz3rDbsltkJ5qfxI33i3
	 iMgwen6asEPUG/bVFFD2bc2ivbV3zR8UrE9IjhvmIqJJ9GLJWD36JDxIrqrTxDQpBqhP1
	 CiRPURKYqTcVFhRA66O8+MkaDoZNXjF1bpNXfYokgRB3i9PdAEXVg+j3qnpSE+A6xxlTI
	 TV/iDnmPlJeotLxeenODS3zDeUpLThmZM6sFadptYSV6WkQXdwU0RRCeLyAhHnPYXU2Bs
	 PMAOe4t3p67I/jmr5h3P+9ARziZn6fDjqChfrENi6VXBkej3mXQjFH6cfDK84iGg+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
	b=DIhQU6FSfZMFou0f2wbg1KPsCIXn2/8LHzi/90UBp0I8n7AsdxmgCilvZwPCvECslkFl
	 +Vsmas+9dZwNwepbulvtiyo93qtR1xWBWWdZurmR53k/pCf5JUPjfBiybFkSDGSOqsP/7
	 f8XyfBgFDppI5h6zG+Ju/vjoMIonMIAvl2SMR/A7tpIVpUeyKhy2tfZNAKl9hXOK5LSNh
	 zcvf5ALw/M2TcvFSmrKP78MOYsFMlKpRdyDkiwcQze76sTkSHGv4Xzu/HOUXpPksFOpDc
	 Rlj005ZdRmtShHUwGNXwzM3E8N5pywqAagpIAgiibByuN6yg7GYB6nbX4414lKLzkIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Slace0sq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D8A606A6A4
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D8A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Slace0sq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so258799eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291312; x=1797896112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
        b=Slace0sqN16DuqT3wlnkA9JfFsprfa5fu1KXCVtKcifXcwzLRVXae5/pMIGGvDNuTD
         pD+FIyK93OOq/FHETv/X5LyUtEIFuDwxtjt/Z5UQ8ecnlWDaRO4nxXGBgqp00hHNJsGn
         VKG0U9cGWvp2IRDyl3SDsOArQFfwRAnfORzSqFOk/LTKU73pUYn/cQ4LmGZTlOdeF5sq
         CjyxthWPFxRhNuOfoRPyPSsR+sIpAjH1cI+LQCR/exWr7Lheo9OpZh5hxBhiM5W5ZFcw
         6T6nd33Epqp3EBGJ5m4vKhQN681YMXJvbNZHnxNNqNn7n8yX6m1jjiXkMPYAnHv2jYGL
         0bNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291312; x=1797896112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
        b=sUQZq1g8kpmXmCyNXxCSlaY5RRGgE0mom0IYItz8/vQZTFJSdMllX1Zgeg7RxXVqB/
         K+mZhkWCwu+fN66QKp7/2dcF9Om8P1y9/3m3ffDZqJG1F56tPv/iLc7UIFs8N6dq1IGT
         iR3qcAecrJ+S/K+F/NfseisnojWeM1zahGCkb25+GyipKOuzsQ6x85pKl2OCYxhkMwyg
         z+bb13ilI1CUOMDsiEwN2plGtxsm1HE8A5Rga9nDeDgam8Bk8lzZkDlCJ3ItOiWbhQ71
         ZcVC4EtGiGWKo3AH8yFxYBfJ5G9quZHb9s5+chpPUWS0K3ibp2fEYO1rx6DA1WIHAbZ2
         5sVg==
X-Forwarded-Encrypted: i=1; AL+hErHvwhfCMoxA15LGQuumTa0r4Wrmfy2sH5PEcoSihVundyumMAc1t6eMj9L3GZoi//WlSVk/nlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0RnnWRJFQMrHlpb6tKe0C9xiQ4swOHBU5ygEcv1QpqALRWf6M
	o2687nrlYct8ChmPfa613YgHEKSJTaiZQxQ1xllOVw0Sb1F13BOWIoJ45VCIBmilnEM=
X-Gm-Gg: AZFdTZcUtfV0SSSCYMTuEpbkvWjESiUkSoz1kGhYk4IpItgz3Xjc3OyRKjiHUQbXxpm
	o78bgjUm1lpU21otlAfelE1Qfq+2lUrJwBEaEqEyEN7wt0CjOdXHZAbEfjwrvVYYWVdQhf39o4P
	6SQKj618XX3vYkKfSyz2R6UU+YpfMp4UM0O/uV78yx6BCANDoA8JO90zFe7E2oDYKnG8OwpSkmq
	fELM5TnuaHxsPNpxkkPd98kp2o8O6V1bq2ZmqgZ29ePUokcvTtqa8WQRFz/aHo/tcHD7FLn1yuG
	pbys9GNRlPVoBjd5cWN2QNn+kAsEcs9jD1sUkiDAeqKcnL6rR/THW2euyx7mAcyyvaymAuROw5/
	FFsu95bXfttXiCnVzP//zndY+KmLA/GpXfUI5/kwEN4sftEWsICv75J1b8i+wwsCTQ21JX8Girn
	sdhNYyBKtTlLfjFv9E4guUx7duRmGE1tYylSzHRYMPrYkRS7ByuJawkdQwvNohRthBr6ezSJyQo
	STnhQJ2H0Q2wc8eKqgZoqm4cvCXEpcV+JrWjcho0VKzN1RXhMxalszwlHgafBwiuiDjoPq6k/OE
	Zvd6rPITiLJWgbRUr1HwOSeUssjahUsc2K6UT0ApEbR9KF5FIU5JTdwykaU88NfaaNGIy81mfge
	KB8L1FdN2lKvDz7l37AZBM5I12xD4HIJoWUY3KkgH+zwFHb13
X-Received: by 2002:a05:7300:1909:b0:386:119b:731c with SMTP id 5a478bee46e88-38a40b6b8afmr307422eec.35.1797291311847;
        Mon, 14 Dec 2026 15:35:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:11 -0800 (PST)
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
Subject: [PATCH net-next v7 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 23:34:49 +0000
Message-ID: <20261214233455.666983-8-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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
index aeb768ce0..40c58ed0c 100644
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
@@ -827,10 +828,36 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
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
@@ -844,6 +871,11 @@ static void amt_send_discovery(struct amt_dev *amt)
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
@@ -934,6 +966,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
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
@@ -1342,9 +1379,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1353,23 +1388,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
@@ -1381,17 +1404,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
