Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883812;
	b=ZTT8+pUk+9L6vmM1y3dsGkhYZUW9gD2MK5CImIYCp1x5csCPqf9XjYojT45VpN14t1bO
	 9tz8cVxT9Hx6Tgxhk9bPaDW+L+sU2HTWBwBLDRRMvBQBvFwbBEMu1JP1rdpTmUE48UW51
	 Yva2mogJk/Nh21UXqAFBQjdUzXMMHvNrUHh0YJS2H5QRzbpOon6CsEXsqefWphUn6XD6E
	 ixm6+rFvCUXDZqlX0xVFm4lhtsKjrF894kT3wSyA3trNKJgCRkeqprmb/MWIcx1BXEOFJ
	 1ISRP8cnBadLTyEB0G+E3wttBhu/0uttw8vnTkADqIePlPzvjy7/WP08uif43Vu5ayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K1fbUAmMAuDsm7VpOjnFjG5jsdp6nYQg/OA1VL/RCXk=;
	b=D80+zYEQohnuxZmyjDZX53EPRscd9j+L64mInMMm+ig39FXo5T+B8LaafJLm4uKnm772
	 k5tqBxAyt477m8C7NY7TyZkh6O+ehA8SZw7WRhfv0GguDYzGHZhN1lPbZRkiKbMIIAaY0
	 cs33ilkNxmH6+XJZptwZeYyBIcicav18kp6UenENKWBcM1MWnIRHjJoj3dgcBiPcqtkiQ
	 ydzBI9YhDkzg0Rv2FHpDXtGJ00f/8/pXCHnCRioOTahjsPJcJ0ffLQxPMRLBNqQjQntF4
	 9tJ9hD4O/rxtcNQlAUf7iotFF4DZoi9HEu3ZP3xslVsm6apC6yjypsYPcYydnPuav2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmWvaXBi;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551CF606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmWvaXBi
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b8f7e93005so1020737b3.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797883811; x=1798488611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1fbUAmMAuDsm7VpOjnFjG5jsdp6nYQg/OA1VL/RCXk=;
        b=ZmWvaXBigTbQQQQb3Y1/G0xfMNxgG/mYyLRHTeaTFkTkSE1XvP7y7QSdnayAhqyRFt
         Mg1VUdJDbszBfJVGeZfuxGiwKk+T110dO1k4ZWIcZzAGWlOo/9gAJgIjCORbcxNuloQV
         UTEYVk0ZquCZ9D8B6F5gtCBRd1H9+6pbC4sRe/aq4/GMvj2X7zPTs2v1HtH6BkhIBTbI
         M9LlDtJw2sVQw6pb5qu0/+5VdixoIDuOvy1dLvVAO4iOLtsJUJjpLkqW7dMf6fr33goj
         XA9Va5WNHw5MQICY5DcercpUd7Vm39VJ9CHhNH6rVcVS94YDrTCD4dpTWFcpsZ4LucKA
         quAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883811; x=1798488611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1fbUAmMAuDsm7VpOjnFjG5jsdp6nYQg/OA1VL/RCXk=;
        b=gcLAyiHOEQe6lLfdMgFB/cdUF4PdL0rJbAtsruby66f8FOLc/5kerHqd8f3YtaF6Gp
         HslFsW22BqY5LU73buqhv7FSxp+uw72SRUGhcIG4fuQ8a/QLysJVSZuiv7KDF6lIE+Rf
         OIc58kWEacVSm+sN5WxC0PPYhhoJwb8k3ijkFuUOqxKcGH/lufDIAoWk7S4yL577nQhe
         Awz6CO9RkOscZmIntnaUPnldJiPfyAwfySxuBID83W4YPkf1O2a9qh+z10dNq18kSEfH
         CNF4UdTcO5S6VQvkkQaI8jHdbv52yQJqpTZ43aJGWL0wvUCP/VV5xOwL7tCFcCt+2kBA
         q9xA==
X-Forwarded-Encrypted: i=1; AL+hErFq+v70tKX17FXf+jhermuGrHKs58dtzOUnsX5XpMVgxDhZCPStTzDt1l+t04nV+b9RUMu8Bzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgOeBqq7C+SwFEG3WI0ArA+MscTisuVepF16aElPEKeMFwT8Cg
	CeL33grQLDcb+on/2qq28MyHn0wCe6LdV3kIFngsHdMOpICy7Ol4ny5a3KWVAgXF
X-Gm-Gg: AZFdTZe2XOgkzAgfpwSwRqsiJYX/RAO9asaZU2bkwRlUvlN/gQIpoUgPNPc/x8zXuA3
	NmS/AD2tEgtf/VsR9I5zsX0SkHGhfNVVo2KopvNs3OXJ+tEkwsq0GqRVlBpvcLMUlcrG/qjRW00
	EsteWy1j0WuAqDBoHr4JVLtbOaeSga+EJhwoy+S+Dkyz8EDRDSWNvGp7QG8fHFmbRda1MtA70IQ
	kxRUE/Fi6Q2+ADq03bcznYBw0pJrAeDsnLXzDC/dBCyGtq6YztALLczZVdMR4Y2UUfTgqrth5iP
	WZlslKPd2O58rva50kyrjNh08yfDZOPl4dwSlhXCVXwR0x7QzlrA/TS7bsTrIqVklqyemjOd39w
	7zvAyeCLsQRMD508YWwiGtZ4C0EzuD4+TCz2Us0wBqG9lefmUKsFVZw/1h2NG9aIcVTIzF8Uq6m
	P9/ypMP+KePLixYzDKlqDjOa5jvBwen1q28WdKgbwrI73rFoJt19HqZa5HCPu3eFSdDNzigbVMm
	bbPG+6ntXk0xNzMylJHKyaD2XcQ2TNoKVZS0/I39oISO/amne8g2WemjlijNJru3TMcGJF+OGf1
	y/E51WBmiRsgft8TQHyGnL6mDd66IUrc
X-Received: by 2002:a05:690c:7107:b0:8b4:d554:3244 with SMTP id 00721157ae682-8b8e2efc885mr25060497b3.8.1797883811072;
        Mon, 21 Dec 2026 12:10:11 -0800 (PST)
Received: from host.arpa ([2600:1700:7c:96e0::46])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed99d1sm37893757b3.32.2026.12.21.12.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:10 -0800 (PST)
From: Altan Hacigumus <ahacigu.linux@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Fred Chen <fred.cc@alibaba-inc.com>,
	Cambda Zhu <cambda@linux.alibaba.com>,
	Philo Lu <lulie@linux.alibaba.com>,
	Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>,
	Craig Gallek <kraig@google.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Altan Hacigumus <ahacigu.linux@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] udp: avoid creating duplicate reuseport groups
Date: Mon, 21 Dec 2026 14:09:07 -0600
Message-ID: <20261221200907.33753-1-ahacigu.linux@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When a UDP socket bound to a specific address connects,
udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
reuseport group. For a socket bound to the wildcard address,
udp_lib_rehash() does the same. The socket remains in the port hash
chain, though.

When another socket binds to the same address and port,
udp_reuseport_add_sock() may find the detached socket first and create
a new group instead of joining the existing one. Depending on the hash
chain order, this can leave the new socket as the only receiver, while
the existing group receives no traffic.

The 4-tuple hash was added for servers that connect() a socket per
client on the listening port. When such a server is bound to a specific
IPv4 address and a worker is restarted or added, that worker gets all
new clients and the unconnected sockets of the other workers silently
get none.

BPF_SK_LOOKUP is not enough here. Before the 4-tuple hash, SO_REUSEPORT
spread the new clients of such a server over all its workers, without
a BPF program. With BPF_SK_LOOKUP the server would need CAP_BPF and
CAP_NET_ADMIN, and the program would have to do all the socket selection
work in place of the kernel (BPF_SK_LOOKUP_F_NO_REUSEPORT).

Prefer a matching socket that already belongs to a reuseport group. If
there is none, fall back to the first matching socket, as before. IPv6
sockets share this code and are fixed as well.

The lookup during bind() may now continue past connected sockets to find
an existing group. The receive path is unchanged.

Found in a KVM test bed without error injection. After four SO_REUSEPORT
sockets joined a group, a fifth socket was bound and connected, then a
sixth socket was bound. The sixth one received all 4000 datagrams, while
the original four received none. With the fix, traffic across the
original four sockets and the last (sixth) is balanced.

Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
Fixes: e32ea7e74727 ("soreuseport: fast reuseport UDP socket selection")
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
---
v2: Extended the commit message per review (udp_lib_rehash() and BPF_SK_LOOKUP).
    Added the second Fixes tag and reworded the code comment (Sashiko).
v1: https://lore.kernel.org/netdev/20261207220307.67956-1-ahacigu.linux@gmail.com/
---
 net/ipv4/udp.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 10fb54148d74..985b2270eab8 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -216,9 +216,9 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
 
 static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
 {
+	struct sock *sk2, *match = NULL;
 	struct net *net = sock_net(sk);
 	kuid_t uid = sk_uid(sk);
-	struct sock *sk2;
 
 	sk_for_each(sk2, &hslot->head) {
 		if (net_eq(sock_net(sk2), net) &&
@@ -229,11 +229,23 @@ static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
 		    (sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    sk2->sk_reuseport && uid_eq(uid, sk_uid(sk2)) &&
 		    inet_rcv_saddr_equal(sk, sk2, false)) {
-			return reuseport_add_sock(sk, sk2,
-						  inet_rcv_saddr_any(sk));
+			/* Not every matching socket is in a reuseport group,
+			 * e.g. a socket leaves its group on connect(). Prefer
+			 * an existing group over creating a second one.
+			 */
+			if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
+				match = sk2;
+				break;
+			}
+
+			if (!match)
+				match = sk2;
 		}
 	}
 
+	if (match)
+		return reuseport_add_sock(sk, match, inet_rcv_saddr_any(sk));
+
 	return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
 }
 
-- 
2.98.0

