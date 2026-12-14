Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256716;
	b=47pTqruLx+BmYUMkDlEQd76o6rM5pFvYC7/GP3qtYJzIB6YG0k8tbj8jptWfR8C6yKmW
	 47Snoy5exqlOHCcQT01Q5hbl7OugI8jP6lXmY07WGUUlufaz8L3vrgafTJqdTFRAwu3ht
	 yNOQACLcehF3V4HwVLVAn6+f4DHhqJFwhDzAdTpK2s4YeouccAY4mevwDEMX5GRp5Vvry
	 W6ZX5mDV14KngDbg6S/27+OR9TjH6WVb/9xCxGtiQmiqS/A3/lud/MnpcDCTa8HHPoWtB
	 og8oiwsevZxjlBKgLrPoYgYnsKgn7SSplfYt3zZR1oK0EQsxAOgcHHBpqUc286Wcwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
	b=CrQkYqmtQDJ1c2Iar5n8pH2FrBFKqplsV5G1mjNiAGuX0VvJlRD3i3Ii5SvAg7wS4leZ
	 oi1OoblCdld36hra5gk9qSsgA4qcJ+6ZoEdIrYlnhjukosgA4RxQB2kDf2akIemOS44e2
	 ScU30oc2APxnXiFz/w6vEqD2Xsm7NN+dfYzwisW4LExvKhjTIoAqYuKrD2JuwI9stsAGl
	 kQHutkghmKULTwEqzcuZ9WjCZGkYvVGQreUz8LYks3yM9eUc+HeXbvAJKgevBGZzB1tKi
	 D2Far11PSPUZiT6mStSFXRx4zkVtoU4Em2h7CamcA9tsKZ/0yaSb65zH8aLmnoOqvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DOqKVV0E;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A874F606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A874F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DOqKVV0E
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so2080264f8f.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797256714; x=1797861514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
        b=DOqKVV0E1hW/IJBF1i/v2wcoANWvt+BbjcXWaPCEFt3NfXVBsEYO7eYnSpCJJeYMtp
         DAXYhPlECiDm1ZyU4oxoJxV1k42m5THolSLwjkh4ZBqBqv7znsz9/A4wdoLB/07G9r57
         PP2A1T6O/Cc3rR5kGHcTYqoT9krRZFXf3jTjFvwaZ/DmRi/Qf8RNSHRDu1qUlyti+72z
         KjvMgZ6ifpjCnAc2lLiBVH38F/7LtZEUPYranXqx5vZNTQIg8sl6V7eTJFMTZy0ElDoi
         /KNqODAscer8/YD3s3SoZaT5lnloVpRbRCx281ORyaq6crNV7ZCeLO151ZvUArkv3AN4
         ct2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256714; x=1797861514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
        b=nXJtQHm3rvfo7sG1mREWsjm6thF+8goS+8o1aQTD1uyco98Dszc8gkY9ew9yFNcCfc
         pg5jdBNthcL9A0QvuDMd9Mca/5O8qq7koYZBPz9T7R0ji8ahkn9qk3COcJarhTBb+cln
         a1TMzxBjJEggCvVzShRphCUaYqDND8XiOeu25dp+drKeojYnYVCFjciXDfQ4Y0iPswmH
         V6DZFN+V1ttYyq6N6iBLOAnDCptE6szJAnzpC6P5qN9VM9hAdHYBsE5KFmG0ahaSi03u
         7A6FtSyfjcmdKY0JEYXtioXYPcc8IOVjRR1ejRDrhgbymVxADN/DfzsUPRFzG81H4ey3
         WtWQ==
X-Gm-Message-State: AB4q+uFpevfYqhywSIHJs7oUpZmV4C8BFRObrf5O2Ciz1YdbhUlq7jQp
	pszqe4peGgN0ZB3NCr0N6H0tmZxgshiln9pKTfa1T0IG+eOOESQEwBZOAISpsBAY7fDkd5QncMI
	jGqJC65BwmLuQa2hbMBsNdVgPB6r3GFota0l0QPDkj9q6+6YLe+0KF6Syf6iiqgFp
X-Gm-Gg: AZFdTZeDjerbwxV/81mR1lTcppUGlhoX9LxEzmszjxr5a3JJhcQwXSSzIWOJ0FEkaty
	EpodUEchIWTvuxuY5qNgAGHXUD1kRDXVTqcKlxaVz94JAihVAtsUnJU+NSrJkImXmdBnAW2DcVu
	WKctUqWWuMG/8/at1bRuYJLtBx9b0bDE2mFWcOwP3gX9bgH6BRBywd+pi0NRsIyaYwg389ZbtMo
	8R8nxnyGIbgIffg85W/ZS/MJ+DmOUoT3VBnP8tYVGyYCHs5mBhPfACa2R/khB3uMsTCPvxSjOC5
	R90BiHHSvVaTwUSvTrNSSOQ+KEDbA+K6IAcZX7PgLiidLyZTsWzLD5fP2s14IF0UTIeraYRAMNC
	+WMLlisluI47mEX0ZrTJXrL5lSa1tjLSvVpT42LqpriTeG7QWOkgEanLJTma3MESLmniXV7rIqK
	H0m8t6AcYYCRxjyA6Qv4JAQluabZnL8KcEiems0y5U5R+CYu+wFkAUlUIzxlLDovgLrBDnjO4eZ
	S1RewTGrhi/c7Mskcu2P5uvW7Yo6+5tWuC6tOSkRXmxRyw0opSkLQne+tEE9Czwa//f0lm2m2SH
	PbyQjy3D24UqXAfR7faYE/PZMByI3K9h7KkJd8TMpYyVXDYq9gvBsxf/GIxUzPxNnNIhLc9PXA=
	=
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr10553717f8f.21.1797256713955;
        Mon, 14 Dec 2026 05:58:33 -0800 (PST)
Received: from inifinity.homelan.mandelbit.com ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091f7sm10022283f8f.18.2026.12.14.05.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:58:33 -0800 (PST)
From: Antonio Quartulli <antonio@openvpn.net>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	stable@vger.kernel.org,
	Antonio Quartulli <antonio@openvpn.net>
Subject: [PATCH net 3/4] ovpn: reject UDP remotes incompatible with socket family
Date: Mon, 14 Dec 2026 14:58:26 +0100
Message-ID: <20261214135827.1480856-4-antonio@openvpn.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214135827.1480856-1-antonio@openvpn.net>
References: <20261214135827.1480856-1-antonio@openvpn.net>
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

From: Ralf Lici <ralf@mandelbit.com>

ovpn accepts a userspace-provided socket and a peer remote endpoint
through netlink. For UDP peers, the remote endpoint family selects the
transmit path used later by ovpn_udp_output.

Accepting an IPv6 remote on an AF_INET socket is unsafe. On TX,
ovpn_udp6_output() hands the socket to ip6_dst_lookup_flow(), which
dereferences inet6_sk(sk), e.g. to read srcprefs in
ip6_route_output_flags() when no local address is set. inet6_sk() is
NULL for AF_INET sockets, therefore the first packet sent to such a
peer triggers a NULL pointer dereference.

When a remote is configured through peer new or peer set, reject it if
the socket cannot send to it: an IPv6 remote on a non-AF_INET6 socket,
or an IPv4 remote on an IPv6-only socket. This gives userspace a clear
extack instead of installing a peer that cannot work.

The socket remains owned by userspace after it is attached to ovpn, so
this only covers the socket state visible while the netlink request is
handled. The transmit path still has to re-check socket/remote
compatibility before sending.

Fixes: 1d36a36f6d53 ("ovpn: implement peer add/get/dump/delete via netlink")
Cc: stable@vger.kernel.org
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
---
 drivers/net/ovpn/netlink.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ovpn/netlink.c b/drivers/net/ovpn/netlink.c
index 1af7e0e624ba..0dfafcdb025b 100644
--- a/drivers/net/ovpn/netlink.c
+++ b/drivers/net/ovpn/netlink.c
@@ -319,6 +319,7 @@ static int ovpn_nl_peer_modify(struct ovpn_peer *peer, struct genl_info *info,
 			       struct nlattr **attrs)
 {
 	struct sockaddr_storage ss = {};
+	struct ovpn_socket *sock;
 	void *local_ip = NULL;
 	u32 interv, timeout;
 	bool rehash = false;
@@ -327,6 +328,22 @@ static int ovpn_nl_peer_modify(struct ovpn_peer *peer, struct genl_info *info,
 	spin_lock_bh(&peer->lock);
 
 	if (ovpn_nl_attr_sockaddr_remote(attrs, &ss)) {
+		/* The socket is owned by userspace: make sure it can reach the
+		 * remote. An IPv6 remote on a socket without IPv6 state would
+		 * crash the TX path in ip6_dst_lookup_flow.
+		 */
+		sock = rcu_dereference_bh(peer->sock);
+		if (sock && ((ss.ss_family == AF_INET6 &&
+			      sock->sk->sk_family != AF_INET6) ||
+			     (ss.ss_family == AF_INET &&
+			      sock->sk->sk_family == AF_INET6 &&
+			      ipv6_only_sock(sock->sk)))) {
+			NL_SET_ERR_MSG_MOD(info->extack,
+					   "remote address family not supported by socket");
+			ret = -EAFNOSUPPORT;
+			goto err_unlock;
+		}
+
 		/* we carry the local IP in a generic container.
 		 * ovpn_peer_reset_sockaddr() will properly interpret it
 		 * based on ss.ss_family
-- 
2.56.1

