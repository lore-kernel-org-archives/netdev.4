Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740061;
	b=OlJf5NUusnWwznwLCERuz+7UdpLxOD5CdjRicfzLPieXLDXKerwX64hJZJzanpaRdCnW
	 GnMQNe21jDBbTDShaWD6AthsAtv3iYmlnCl8Ywu4GS593fZRujl4ihDBOHIl9W8AZnjbm
	 WjgZ4XfonDMm2HOmJkKXGfcx1cYREO9sTjmHrm0wkO5XOSW2nzyukyxdQM/qXSGvnUX5O
	 lI06stpNBgTSlbp+0mI3Uom93KhkRNThDBPAwDC7yXDftEZsqbWa5OHUH/Q5wmErQd/7U
	 hYWEGTdE/G98sR1iYy2IbyXuRXht2FrtxUEOC9LqwpfgzBNXlEGpZXbQyPvO6Njaq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cz4pBIHzCD5vSQsCEqFVDheFKsNmiiyftzni6Xbu4IM=;
	b=U1W7Xq6y+d6ibrrSMOHryOKt7DlIJK/rV4G1vraB5uEfhiy41L6zNjeoH2wG6DYsf02+
	 zUkuOoH8Uf+OKwXSANSlDFxqMNqJA68jmcXCm18fBw4jre+LL5FYqOk+5DxOOebfNr7Ee
	 DSlrKObn82kQSgnUHQYTQ+Kmeq1ep+BFZdZp93zywuTOQ2RjOO+h0TAhXCiSbAWOeqk3Y
	 eeEc2P4v7sqgJHlLPXHph9ROCnXbxoi/GmrEUTWQ9++sMk2JZSnFtwQzWS/HXKwM6tnmn
	 TmuBOOlGOs6jahzoP3FiBXUfHd2CHP6cV5Td1MWrRepfPbMAIs6vDVmegX/YGEFY2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpN2Wx0i;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDB6606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpN2Wx0i
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e04eda5aso23741647b3.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740060; x=1798344860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cz4pBIHzCD5vSQsCEqFVDheFKsNmiiyftzni6Xbu4IM=;
        b=rpN2Wx0ip5jTClTRrqJJ/511cSz0AXc+ngHfgywwoF9DqdmajenEmyu1JUpPuryddn
         ZVaIoVK9l+OIccxS9rj52KY/YVsAd1VoBNRUo2Na2dnXqOb2ogQZ0qrWTFo/LYqBU0bM
         9nOqkk6IWRwVcFjbRAINtIAt863Ij5/e4IOdvRTB+OoclrPBUjoPi6RvUnVgWNmlSdSk
         4R0tymlwLlGScCIVCjoggEx8YHVgqwtQwa3VOLI1btmbCS+C5QPFMtYKdwrCXwx30wvL
         oSoVJDGKuqt1UkBl0Kiwq1eoWhXGdoHOt2yuEx5Iy6U4zCb2D2r8NV5kEkyj/95vB74b
         a0kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740060; x=1798344860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cz4pBIHzCD5vSQsCEqFVDheFKsNmiiyftzni6Xbu4IM=;
        b=cB5/mExO8PnZx+2qpBk1iobd7dkv4Qy7qsZzXBchRH93S01lJZELgmAMd3d3reJS8+
         cW3TCn1FD64pzUnTOCstoPKLvVyO5PpsZ7u+3dVYa7kmXQvV/B0MtDUC9AmadsVKkJdg
         X74j1JFqBwEGrgwvg2pcdVZmKBdddccJLm9KGof921jCaKAUkLsTQXIZ3qIWgceDR0ce
         4fWlIj8Zt07J+Xueu+AAnEmd0DBuzIboXZD4hOrxi4QHRUqq4mH5SUHoXx2X5IQ4jyHV
         Kb4uf2z6TIqzDseWxHg66GqVfFa/v47bxGkzyiow7EuAnTIJZ/HdGxo54tkpF744uBpF
         l6PA==
X-Gm-Message-State: AB4q+uHOzSq952H39jMRzcgmgnS4mSaNcerlvYzhoSp5Md26c/Qt6TV5
	L/tw4c+t9Otwh6YbTtxdJol9D9X24vcMW5T5yuHlC1gvigJJErM7eAGwzZ7cMyXIGYpN5A==
X-Gm-Gg: AZFdTZfNBFc558PqsW5bItsgIw7eQ9g2fRKDQPV5RseiKgVclpdVEBBZUABXNr8P5UY
	0zTw4g1W2UDSt8pOhAaATivLiihnOav0F4FrBGUblMdOyBJXn3lDT9k1EoPRmKemIT+rl6dBJ0B
	j075ZKeNzn3tDzfWiNJRljNkfzdx2DHRjxPT/8XarhUf5jFioNahhhSZ06CYyocJXT24yQX+hLo
	uACvTIpZO7GviCbeIitWUI6AmXopuiEhxJtCHQZufYprtJIcRtCAVPNRtPe9H2z6RVzCF4cohES
	7IewSSaAhZJGuLegaE3ftBudRdXF89gxHfYQRAUdAOrnLohHYM7JGFwpWq/Zynqvywj6B/J3heG
	CGDkVb3uQco01OyL7RXL1572GAL/nqSf7sSCHnAzt+xdkXJalJ8eUOXgxOTk9x1giF+eMVhjn9R
	DBUoTyqFaLkgVdJmW/olRoCqGCGfmtgAdEQV67oULs3oHyq5oV9P8t8lbzOKSX4XqIk9iRllmWM
	8ENk77lFm+olX1Chrp/EPcXYOQzLNwk39v8m0AtnKCsS+F4mVUoJokWMdUcncLA8qMjOlBNMvDv
	aaXOh/PWYBuF/U6TpBWDSe+ni3ZtvEm8txGkQCkegnqH9DkrRFZB0pQdzRiC4HInY1AZDGq8Gxw
	=
X-Received: by 2002:a05:690c:998d:b0:8b7:ae9a:71fe with SMTP id 00721157ae682-8b8e33847cemr12511317b3.20.1797740059979;
        Sat, 19 Dec 2026 20:14:19 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed63b0sm16568417b3.31.2026.12.19.20.14.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:14:19 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net 2/2] tcp: fix IPv4/IPv6 type confusion on ICMPv6 errors
Date: Sat, 19 Dec 2026 23:14:08 -0500
Message-ID: <20261220041408.79968-3-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220041408.79968-1-juanagusnicco@gmail.com>
References: <20261220041408.79968-1-juanagusnicco@gmail.com>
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

tcp_v6_err() looks up the socket that sent the quoted packet by its IPv6
addresses and handles the error as IPv6, but the socket can be one that
sends IPv4: a v4-mapped socket, found when the quoted ::ffff:L ->
::ffff:R header's inet6_ehashfn() value equals its IPv4 hash, or a
native socket that its owner reconnects to a v4-mapped peer before
tcp_v6_err() takes the socket lock.

A Packet Too Big then makes tcp_v6_mtu_reduced() store an IPv6 route in
the socket. If the route uses a nexthop object, ip6_dst_check() keeps it
and __ip_queue_xmit() uses the rt6_info as an rtable; otherwise the IPv4
packets are misrouted until a retransmission timeout. With an IPv4
Record Route option, ip_rt_get_source() then reads rt_is_input from
bits 16-23 of rt6_info.sernum, which are set once the netns has inserted
65536 routes (Packet Too Big messages that create exceptions count), and
dereferences skb->dev, which is still NULL:

  BUG: KASAN: null-ptr-deref in ip_rt_get_source+0x2ef/0x480
  Read of size 4 at addr 00000000000000e0 by task python3/321

A remote attacker can send the error, but must be the connection's IPv4
peer, to know the sequence numbers, and must find a 32-bit hash
collision between the connection's IPv4 tuple and the quoted IPv6 one.
The race needs no collision, but only the socket's owner can reconnect
the socket. The report above is from the collision, with a colliding
tuple given to the reproducer. With a 1 ms delay added before
bh_lock_sock() to widen the window, the race gives the same report
within seconds, with the owner reconnecting fresh sockets in a loop.

Fix this where tcp_v6_err() acts on the socket, as tcp_v4_err() does
since commit 10d1066aa67c ("ipv4: ignore ICMP errors for IPv6 sockets
that never send IPv4"): under bh_lock_sock(), ignore the error if the
socket's icsk_af_ops do not build an IPv6 header. A request socket found
this way can only be dropped, as tcp_req_err() does nothing
family-specific.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
Tested on net f9586e5537ad with KASAN and a colliding tuple: on a
connection with a Record Route option, over a nexthop-object IPv6
route, after 70000 Packet Too Big messages raised fib6_sernum past
65536, one quoting the v4-mapped tuple gives the report above; with the
patch, nothing happens. The misrouting without Record Route was tested
on net a219d9ce3b, with an earlier (not sent) version of this patch that
checked the quoted address instead.

This applies unmodified to all stable releases, 6.1 to 7.3.
dccp_v6_err() in 6.1 to 6.12 has the same lookup and needs a separate
stable-only fix.

 net/ipv6/tcp_ipv6.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 2f13d4f0f511..ffb21142a0cb 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -458,6 +458,14 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	}
 
 	bh_lock_sock(sk);
+	if (unlikely(READ_ONCE(inet_csk(sk)->icsk_af_ops)->net_header_len !=
+		     sizeof(struct ipv6hdr))) {
+		bh_unlock_sock(sk);
+		sock_put(sk);
+		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev),
+				  ICMP6_MIB_INERRORS);
+		return -ENOENT;
+	}
 	if (sock_owned_by_user(sk) && type != ICMPV6_PKT_TOOBIG)
 		__NET_INC_STATS(net, LINUX_MIB_LOCKDROPPEDICMPS);
 
-- 
2.53.0

