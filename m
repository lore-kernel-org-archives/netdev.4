Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974856;
	b=Efr9tFrLLJOJBBOceOyBv6vsFA3vBuYSDhYXFuHnTTLo8Lv5QKrc0PZZsWoEV4U+L60a
	 A1/+JrS5evFrHOGIC+n+XT4uWWtw5+hwNlIZAWFYuDOV1hfDBWqjwF++Sn25uCJfRgWbb
	 OPZ8uZQwG/VD00RaJroLkGCMOd2zN+PpnA4uzjg12DtNM+hAD4ms0NN5QopKWtTXuabbx
	 +QvfanjovNstOTcWLSrpLBNZmfQCFFLewwJ0gk32R/yno1lhnOEQLcXhG5tamN+xXW8II
	 7Aim0jmgDBb4/NIACIP9A/UuKLbEDrG/U6670Yk0J6jLbJKfsb/FRoz0L8BicRSlKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ipUC4dWKs2k7wZ2Oez7q4N5ckLvNZ5pFlHlU47qcMAs=;
	b=WyTE6q3w4s6w4CgC+76KgkbdoAzkB15dqdNoE2PbneEWs61Izh3W+SKKf/vczLB1Up2F
	 P0Fg0Tzj2FWFtei8OPk14Uxr8MVV7M5O5y+3oWCKAyE7TT1d/lYDOe1WLM0/n068uTFkZ
	 ja7AFb9fWkWCQMK/QjEsCoL0vxFP3AcnuXdBAo7mRGkuOfZDU1Cq3DNtBejI7J1jqJ9B/
	 8zQnImre62qt/twjV6xjxfXuy0sUF0hCOFD9+3TTqG/D39FV5WkDI7WgxYJNTzxCo5XTW
	 JMB7gVaNeq0FeNlUu6BWjtcJmAQ/NKYa+tOfZQALyHIK5a+TCK0cx5VmM2FhpeUsdEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCBDEi9g;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFE5606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFE5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCBDEi9g
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso454864f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974854; x=1797579654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ipUC4dWKs2k7wZ2Oez7q4N5ckLvNZ5pFlHlU47qcMAs=;
        b=tCBDEi9g/3C49kHp8Z9iuX1GC7Hx1Q8QUqPVzaAdSFr1iRm1Fk1JlsaMeQvhogK6K+
         jt/liyPYbxigXn0wl6UbFp2uuAreBQruM0+XtWppW7DyJ2xhbU8Zif1TL2HNbwgaegun
         ACfESDJr6lUdEGtqtBCFvGzGTE0kQp0IOLoHrFMFqZEcPKawXNWASWBDNLodg8BuVAUg
         aVD1pZDVO1JZ13G7rsjBZ+LokDZALb+g75oohUZznFaS7BB4VAUXJ2j8lhQmMZiRUvkW
         RqTUkI56PizpSXBdqc1Hs4q2iPjCB/BXHnHXyk+rumTbAvwNupidYh+784XUwWGpaxJs
         kFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974854; x=1797579654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ipUC4dWKs2k7wZ2Oez7q4N5ckLvNZ5pFlHlU47qcMAs=;
        b=UhDXEjbAe52hevDVZP313y3m1iND7xvGdxPJ2RkLPLvUvkKSOtm7jz23eDmYLN41cL
         T9VUU4+zRSixoK/vxr5zN5cdafO4SJJ1OlS74LIONei/grk2yiyDe48Dv5LCXCKx+tU7
         A4YKgBFb1ntkuTIXaH608djprrfjzqTg8pyaIxQdFybxeUmxWck1I/zvllvOx0gfRROx
         SCWQVkxQTCvq9jReZ0WzP8Uujq09JsQL+h12uDvncZstVi+sdfkzNANv3q3/nVP7Q13u
         iArsGRHgOkFIae0hefM2YztBfE39zNMs9Thhic4ul2PVQUV4BtrEMKCRzajO5x/yBwRU
         ZK1Q==
X-Gm-Message-State: AB4q+uFQSH6OlxxXjXau9teHhzUofu9aXu9b2TuXymKaugKa/w0wAk/k
	ylZB1T82g9VS60e+IYzyp6DAJaEqYPoZwyODIwq6z81RZQ/dENCjaRwC6XyyRdA1wmw=
X-Gm-Gg: AZFdTZefoCjmuGLbFk3Ha3UaHlOhW1gnkI/nZrXNnmaT+6olDco77arbZPcimvAa1HG
	GhT9RC6HhYsyfL15KFcx7Vwtaz7mq9SpkfC4uh0k6Oy2jnAdTAwSty1pb7iU42yWitcPtqrsjku
	nKBEbf51SQIDjAr9uNw1t/q2IdVVywxMISbVUXbTr1VJnpn4u7b5l0EyPwPZ0V3jYVnX39a+cxk
	r9T4Yj+EKIrBWnfXVve1cgjPFoQaDO+lZDEvTB9QVbuBm1cjDNauzwFX5bNk7XPAt2/Qy9zxC31
	Irbbtq6sfsnbF3mD6AT3RMFzpyALhKrmeDqiBqvaycDoioP58MsSjDTbs77yywlwQY8bEfktT8m
	okurxcDleo4hzplEeGWelQIerKXGeoQxZO4rIaSEj0ajWmmRJcqYMSl++qydsIvOD25u9fvUiMJ
	h1aapbJgBDzgysOA4iU7uSdlSk1GfJTD6ifQVABRvpzIKWt1N6QWdOFg4SQbIqkChPhp2l87rHg
	9CyvCMgacL3FwyjuOW1MXTc7uanKfkiKcPNEWt7Yk7gP0gXqxUwKvpBmiHGW4xjEeKTojT/s6q8
	4Irr/PABnszKkwuinnuyqlVWWz1LuPwVspfsmAcqv6Vl/Ls1I0KRsCpsyBjQ4yN78toTSOThwGx
	3v2A=
X-Received: by 2002:adf:ee4f:0:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4e33facabc2mr2004850f8f.51.1796974854389;
        Thu, 10 Dec 2026 23:40:54 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:54 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	Michele Dionisio <michele.dionisio@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [RFC net-next 1/4] net: arp: let broadcast replies to our requests confirm reachability
Date: Fri, 11 Dec 2026 08:40:43 +0100
Message-ID: <20261211074049.10123-2-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211074049.10123-1-michele.dionisio@gmail.com>
References: <20261211074049.10123-1-michele.dionisio@gmail.com>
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

When an ARP reply is received as link-layer broadcast, arp_process()
sets the neighbour entry to NUD_STALE instead of NUD_REACHABLE: such a
reply may answer the request of another host, so it does not show that
the sender receives our packets.

RFC 3927 section 2.5 requires ARP replies for link-local addresses to be
sent as link-layer broadcast, and implementations that follow it do
that.  A Linux host talking to one of them never gets a confirmation
from ARP: the entry goes STALE -> DELAY -> PROBE, the unicast probes are
answered with broadcast replies that are ignored in PROBE state (an
update to STALE with an unchanged lladdr keeps the current state), and
the entry ends up FAILED and is resolved again.  Without confirmations
from upper layers this repeats every few seconds, with extra ARP
traffic.

The target hardware address of a reply is copied from the sender
hardware address of the request, so it tells whether the broadcast
reply answers a request sent from the receiving device.  Let such a
reply confirm reachability as a unicast reply does.  Broadcast replies
whose target hardware address is not ours, e.g. the answers to the
requests of other hosts, which everybody on the link receives, still
only set NUD_STALE.

The target protocol address is not checked: with the default
arp_announce=0 the request can carry a sender IP address configured on
another interface, and the hardware address is enough to tell that the
request was sent from this device.  Devices whose ARP packets have no
target hardware address (IEEE 1394) are not affected.

This does not make cache poisoning easier: whoever can send us a
broadcast reply with our hardware address as target can already send us
the same reply as unicast.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 net/ipv4/arp.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
index 3bc8db6ccd68e..26f6c2b3b7f3e 100644
--- a/net/ipv4/arp.c
+++ b/net/ipv4/arp.c
@@ -698,6 +698,22 @@ static bool arp_is_garp(struct net *net, struct net_device *dev,
 	return is_garp;
 }
 
+/*
+ * An ARP reply received as link-layer broadcast may answer the request of
+ * another host, so it does not show that the sender receives our packets.
+ * It does when its target hardware address, copied from the sender
+ * hardware address of the request, is the address of this device: then it
+ * answers a request sent from here.  RFC 3927 section 2.5 requires such
+ * replies to be broadcast for link-local addresses.
+ */
+static bool arp_bcast_reply_for_dev(const struct net_device *dev,
+				    const struct sk_buff *skb,
+				    const unsigned char *tha)
+{
+	return skb->pkt_type == PACKET_BROADCAST && tha &&
+	       !memcmp(tha, dev->dev_addr, dev->addr_len);
+}
+
 /*
  *	Process an arp request.
  */
@@ -935,11 +951,13 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 				      NEIGH_VAR(n->parms, LOCKTIME)) ||
 			   is_garp;
 
-		/* Broadcast replies and request packets
-		   do not assert neighbour reachability.
+		/* Broadcast replies and request packets do not assert
+		 * neighbour reachability, unless the broadcast reply
+		 * answers a request sent from this device.
 		 */
 		if (arp->ar_op != htons(ARPOP_REPLY) ||
-		    skb->pkt_type != PACKET_HOST)
+		    (skb->pkt_type != PACKET_HOST &&
+		     !arp_bcast_reply_for_dev(dev, skb, tha)))
 			state = NUD_STALE;
 		neigh_update(n, sha, state,
 			     override ? NEIGH_UPDATE_F_OVERRIDE : 0, 0);
