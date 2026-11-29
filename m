Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924028;
	b=1AwtD1XXIDlsIl0PFwVKWjkZoZ/lrhQOdYf3StvgB87bxmGbG9tV/l3VbvUHS14u/ZI7
	 XF1JUZ3+c3iCRmwkpgQpdtMLxKBtbOZXGkze7OfZrd0NgnpEtI00Is3Hh6jd/taU6xIwi
	 ncPM92MX9BXx2MG1MMak9smd3usrPJmMXIFeqshEZKFZ693QJCU06EDQV2DmM/k48cQZJ
	 PzZr6MKsU63I/+9gcSqil3jv4BJGBXVqXV7CWX5grrrWmPi/V/IsTA2oOaQXsR3qUFwXq
	 y6HAY5EfmdyJnjafFX9vfHbHbwqHusduuM4lmiQPQV8PPdR1yA/tol2oIBlQTUCRg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjDmnpp2MkQfmVhz1dg+dYyr/55KD/PoD7Ov3i7mYcQ=;
	b=vMUbeCkyihAXvRcB3QVYSDfcM6jB0jIbAcxgIabKa029C1SbSt7JbxGD0hlF5MCDtuk7
	 IAQraeqQ/F3LQ5xFRgHuvz2TgYk0tl2Tjd/vhJkdg4/40qCYirkQ3HjeBTiylZhGTtr+Y
	 ik69b2lhlwW9Cqo5DaDM0dOhM8p2ZwgLEpcqeme8mxDUR/LAGudGjPDvJq/vqvfDFvZcy
	 c7Cy1OT/b4O/LLz9fNvMuHTQpqsHOm5jpNiLm7efZCuVj0liupF3un5l8NTqrTn3bkh9w
	 lvlgUqxHhvPmhLTgHtMj8J4X1vcpLbXyCodtVu2TiWdWJo3p1TWzHUz6Gg61a6J6Zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=CgARoCVX;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F13B60A261F
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F13B60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=CgARoCVX
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5485638c88.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924027; x=1796528827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjDmnpp2MkQfmVhz1dg+dYyr/55KD/PoD7Ov3i7mYcQ=;
        b=CgARoCVXvHMR8swKjERoq2r7ZjkYNHUsPca05lAgdXTuhZR5NOlO2xohI3nH4bDYI/
         pNvbcwJnbdv73vc5ZJmcpdNm79tvT+usQ2meiwDYeAKvr4m4dlO6cLT2fAoLlFrdnI1y
         gjFqQf4/GosXnIWxozao0/kYaabHjkpcozn3ybOSV04eqaYyROkWOqiQZV2GZXTkYeqd
         gek7/Wykm8/VE/i6CWfOy905Qm/niU0rzG9Gh02A1XW1qklD03HmEUgdbaiYLmmF9H4M
         nv1jwIdDy//mI6Gc/0aupde13W1UOEQOowvpvKMSvJmOgsP0HoZJO5Z5iMpXHYIosfe5
         cK+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924027; x=1796528827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjDmnpp2MkQfmVhz1dg+dYyr/55KD/PoD7Ov3i7mYcQ=;
        b=xjsMDjyzc6tcgmYVZ5xLs2u+98ChTwwamhUpyCgm2gX4v05TA2VdOyuhazfBTlzM7t
         mMo7wQ8U9XamzE+TXC/y8TFQmAejJOiAE7haBzxBIFUp7kuVMPbtrU1Revd2SV50Tvb0
         vTTaFEmf6HXxxfRIYti00EOnszmMh2BD3RTfyTqy95YsDBIcqP86SCHu4IZ0hkyyS6wq
         oRyz86pHHc1e/XAl4N968fA0xiPQaThMw9Z2Z3dJ46SNTV5ncApviIgc5O/tDtm5vsl5
         JQ/1Zbblun2fQ059uQytplObcH3GuMJrXemoXc9Ks0c9ZuEexmMbVXH29xybMkGlI0Kb
         2yeA==
X-Forwarded-Encrypted: i=1; AL+hErF09ksj1Uw2cDAbh0fxIuBnEqPmXSf+9DXSTZfdAPKUK58gIc+O057Y8QXwUugMYJ9NpM6H2AA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M9/vQDC8QFkdtFTxl8Vuh6byEi6kqK6h8Kw6XlxMDRogGiC7E
	c2mIWIowT3jiarZF5bK4DdwfWgptAAKYSgEzBQZe3LtLcoqA0qOAIfilloH79J0ohZU=
X-Gm-Gg: AZFdTZcgHg4ewDi+J5JeeHWtavVeazmsqeISEC3aUewBPRSDoOE9DcvCmKTUVss2iK0
	X4nE632MzH41VLPDGMX1KOnZ1DHrHw0383jfngxE7J3mXPG+2ppY46COujYdyWQjRJ8DdfKYTOI
	sytSlUN6O0aN5F9GrhoiuAAP4rAFtebKKpxcwyf/X+Eam6QlJy0Seh07xh62skJi68QIklazP6Q
	MlhPuUPfLng23+MXhi5jAqUASGe+k6aqK3kE0YLc9Uo9X5w/Ki98OIDexWHRAq6Hp7dO2dF5Bk6
	HqjJd6MNB6Binfbnt5bHFhV3Pf8TZQticOR6dbDY9lbqvmYU+qAQn1qpTbvWz4naC5uhb+LXjT6
	XL0WGFQmnhQvOkb3OmQWPtvlBTxZN7yuHC7jnJ/LDJYLP6hXCR7Gyu0SvChHqVP8FwPL2AzJkPT
	JzkJweohjq+7uN3up1O6aKWpIOubuXRYKo30KLw9bNaHBWHykig5zwYhn517qM5zfJoqdU0TPqc
	x7BQozBNjKTPct5zaw+xGBVHgSV/IbcQjdHhvkEjk7q4pCYwASeX8WZV7s+CD1vvow5ntIXD82L
	yyoNTmIlY6SP/n0XjGB+s8y8x+fbU61If20BIP/GwfXj3wNdqm/qFEw1lCekcz37uj/AUD0WdYT
	iGel4cSPZgGz64JfqioD1mL29x9k=
X-Received: by 2002:a05:7022:1187:b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5525cd0f9mr28164642c88.15.1795924026587;
        Sat, 28 Nov 2026 19:47:06 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:05 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 07/12] amt: send the AMT gateway control plane over IPv6
Date: Sun, 29 Nov 2026 03:46:47 +0000
Message-ID: <20261129034652.1853485-8-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

A gateway sends three control messages: the Relay Discovery to its
discovery address, then the Request and the Membership Updates to the
relay it learned. All three are built for an IPv4 outer header only, so
a gateway on an IPv6-only access network cannot reach any relay.

Send the Discovery and the Request of a gateway with an IPv6 local
address from amt_send_discovery_v6() and amt_send_request_v6(). Both
messages are a few bytes with no payload, so they are built on the stack
and sent with amt_send_ctrl_v6(), the helper that already sends the
relay's IPv6 Advertisement, rather than with a copy of the IPv4 skb
construction. The Membership Update carries the gateway's IGMP or MLD
report, so amt_send_membership_update() keeps building on that skb: it
sizes the headroom for the outer family and sends through
amt_udp_xmit(), like the relay's Membership Query and Multicast Data,
which avoids an IPv6 copy of the function.

struct amt_dev gains the gateway's IPv6 discovery address and the IPv6
relay address it learns and sends to. Nothing writes the latter until
the next patch, which also adds its synchronisation.

amt_send_ctrl_v6() now holds rcu_read_lock_bh() instead of
rcu_read_lock(). The gateway sends the Discovery and the Request from
its event worker in process context, and udp_tunnel6_xmit_skb() reaches
ip6tunnel_xmit(), which increments and later decrements the per-CPU xmit
recursion counter with __this_cpu_inc() and __this_cpu_dec(). With
preemption enabled the task could migrate in between and leave both
counters wrong. The IPv4 Discovery and Request go through ip_local_out()
and never touch the counter, and the relay's Advertisement is sent from
softirq, so neither is affected.

Nothing can set a local IPv6 address until the netlink attributes
arrive, so none of the IPv6 sender code added here runs yet, and the
conversion of amt_send_membership_update() to amt_ip_hlen() and
amt_udp_xmit() changes no IPv4 behaviour.

The P bit of the Request and the inner protocol of the Update still
follow the inner family, so an IPv6 gateway requests and reports both
IGMP and MLD, as an IPv4 one does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 84 ++++++++++++++++++++++++++++++-----------------
 include/net/amt.h |  8 +++++
 2 files changed, 62 insertions(+), 30 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index a74036d33..78d1e00e3 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -808,8 +808,11 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 	struct sock *sk;
 	int hlen, err;
 
-	rcu_read_lock();
-	sk = rcu_dereference(amt->sk);
+	/* The gateway sends from its event worker, but ip6tunnel_xmit()
+	 * counts xmit recursion per CPU, which needs BH disabled.
+	 */
+	rcu_read_lock_bh();
+	sk = rcu_dereference_bh(amt->sk);
 	if (!sk || !netif_running(amt->stream_dev) ||
 	    !netif_running(amt->dev)) {
 		err = -ENETDOWN;
@@ -841,10 +844,39 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
 	err = 0;
 out:
-	rcu_read_unlock();
+	rcu_read_unlock_bh();
 	return err;
 }
 
+/* IPv6-outer variant of amt_send_discovery(). */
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
+/* IPv6-outer variant of amt_send_request(). The inner-family @v6 sets the
+ * P bit (IGMP vs MLD) independently of the outer transport.
+ */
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
@@ -858,6 +890,11 @@ static void amt_send_discovery(struct amt_dev *amt)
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
@@ -948,6 +985,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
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
@@ -1357,9 +1399,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1368,23 +1408,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
@@ -1396,17 +1424,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
index 1a8f0dbb4..9d27bc6a3 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -390,8 +390,16 @@ struct amt_dev {
 	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
+	/* Outer remote ipv6 (learned from the v6 Relay Advertisement;
+	 * in6addr_any in v4 mode, mutually exclusive with remote_ip)
+	 */
+	struct in6_addr		remote_ipv6;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
+	/* Outer discovery ipv6 (v6 gateway only; in6addr_any in v4 mode,
+	 * mutually exclusive with discovery_ip)
+	 */
+	struct in6_addr		discovery_ipv6;
 	/* Only used in gateway mode */
 	__be32			nonce;
 	/* Gateway sent request and received query */
