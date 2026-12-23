Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009115;
	b=hVhTjFs4UHJ+TrBMqqCfUxNLinMMj1M0/q5cvfSN1f55BE+VHFYZRTMJh/EEiZjYILMR
	 Mz9c+nsOOe4VE0y51VdEV2m1pVGqjrsum2j28Oy5V0NNxdl68/Q4TwBAIk6XHfo5velud
	 KOATg8BWykdvk9jXRTjTGSH4rhEPQxR0NYYCZyQqzW4vm97TgG6B2uKoNwvXIGCzknFn6
	 Uh3MiL1SgYX8twZZea2/PTYcqv/0kaOEinM/jJipOfKKDdHUJaJAlcNRHRUbjvqMZumln
	 85a3mx3mBeBMTkzUsj7oUIXvhL58wGGzwxhh4XggRCjcp4SyN6u+LrWUJVeyehU3L3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pvkyV8uMBNsdyIWzHKb356ZjsXA/YwkUWhDXA8AJP/A=;
	b=yfRN3Bzr+B+VgwOR9QGryG9B664PfaMEhlQgCY5I9TCUF2XBZmMDAVHj8oybEkMuaPJ8
	 nLgBImIsHVuN3wkW7GPn44YrOISelH8J8THSMVUuBetVrIAYy5/WXmlN85dOER7dcGtSA
	 DGo4OUPdHj9L+y4qJckxj959rZ25qkCyx+jDoHI3Ypcs8O4V4fdG8n55MJItMYfsRzIyc
	 K4Zb1ieKhYlIOH+aHxdMQ/Y8i+WQ3ukQOggMg+QnTrm7jdiKFj/TL14I7WBQSknwb95Kv
	 LA/kP5B8EfopWExf/anFFsVSOKUetEJ0jPfq/6xLOstLyeO+Nm/GIW84/ZghiNG4C5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yc4lQAkg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7670860A381D
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7670860A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yc4lQAkg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so935232f8f.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009114; x=1798613914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvkyV8uMBNsdyIWzHKb356ZjsXA/YwkUWhDXA8AJP/A=;
        b=Yc4lQAkg9EfqAVucalWNW8HWAsH9YHCFHGPgmMlrI3TIrusw6MTBVyIDi96KldSMZf
         /MEkKYdlZ8UlZ+BVN0q+UXeWIiWXasikmoVY0K+kJzQv1EgddVGc/qifsHxeJIUdaZv6
         9jWUmYg3b6yPC4uF6RUQmI1vTXq2T2mAhL3mWdi9HXxTiGMz7Gb9DQSs18XNy3Y4lUhU
         +EN6jeVRkNTTQQhYZiRenxScXnw8ky6jEUgj2eQHuBtWI9WsWSlhXth9luflrCyrU+jw
         xR5ErLmPea3daaDBScUSekxjSGC85W4E+QNlucmXYKTtVxTnF2hws/4BKsz8+ZhnY0bk
         F7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009114; x=1798613914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pvkyV8uMBNsdyIWzHKb356ZjsXA/YwkUWhDXA8AJP/A=;
        b=1h30tCb/lRvZX9+QnIf0oXANwtym8B2Dhe4SJUngDHieMNZ7RvT/8XQ8K9BHASqG/t
         BK02RrhqlJfwL5M7ovq3mC6ZycdOL602WO+guGvR/wvb5UmKlBRdgx0MfdvIagJbEJ1L
         UoVK+FvSjGgQFo9CmfPRNEu44TmxjALyvCLUjuMMEUFMUQY0IV7nwf+lDt0ZW5hg7f8A
         1Lu01rz/dXm/S43cY/9pRHyUVFOLlGhMs9Nx4sTmRTtqiKDZKBoNbELqxkWqU79VEOa2
         iUqOTC1vY3sPzXELCNL4HIdLzSkXt8d7WBNdrzxZlzPdn9t5VL4WVaeaKhorlB2L71rM
         jepQ==
X-Gm-Message-State: AB4q+uEDg7sIRE1j0Gv1RkMfPPUaPFbmZa+fkMynDxFWxtDspG7NocaY
	GHySisj7uKd2cQOv0uDQeVCTngXFwiPbSZDTqFLX+m7bZKmYk0efJyk5znKf5syl
X-Gm-Gg: AZFdTZfAhV97k7KB4dTaM5JCy6+3DF1iiAGmhIWrjor48far2tZkoUqSAfulwTDe34Z
	V4lr127WG5VFfC4qwaSDffgnMt4wNweOKipzzv0SN7vwtiAVUT0DlfDv5aUnJzAb0IJIedfcfhW
	/ynPyBy6jKC0DBORQ30eyczpeyJFzGmz+irQNFVYoBquBMylbN/JJ2vHUfOU4UqEpEcc0O4iVKT
	C7fAv6WlG/dH4WplApeTEV1Wo/AsqyyLaNfHm6w6fDyzqXEa05Kn25E5I7Tk1WJHE8kXyd1xmwF
	twnaGkMRSGKzGFvpL35gfeOV1vHPj8asApGpOxF/CRbrW7Qf2z2cLcMyHpEBx2fbHgJKcKNBR/j
	8wmy9JcucUKCuycAFg/aI13soidfZ5QUJyCqFbU5hDmt2ZlBzeVN75hGmpV2AD0b+BphOOhX/6/
	EhTAlCvtno97SxHq0Wwvn08CG+uSuVuNcY3KZwLqVJ0j0oslhEKS7KmWfuo6BkphL3nYRuzpmAM
	2TWKz/QVfmtwo6M0oQcmkZ9+m3mHfEh0iTwc0D9GEQbNsEZ4IYH9HwAINN37WV6oS+DNVZfPEJQ
	KchSnxvmNPmoX/1UDdYAzd/Y8U48WCPgbiyNPR+zUqJIANjCbEQyI+KSeJ09ZOsEiSw+ie8ly7R
	XTAerHLWA1jARV5h7GSvqTcNMpnvgtvxSOmUDmoRZwfbnlgY=
X-Received: by 2002:a5d:6f0a:0:b0:4f1:3e35:e755 with SMTP id ffacd0b85a97d-4f13e35e857mr3188196f8f.5.1798009113833;
        Tue, 22 Dec 2026 22:58:33 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it (host-5-99-65-66.business.telecomitalia.it. [5.99.65.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm24504339f8f.12.2026.12.22.22.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:58:33 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Michele Dionisio <michele.dionisio@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 1/2] net: arp: let broadcast replies to our requests confirm reachability
Date: Wed, 23 Dec 2026 07:58:06 +0100
Message-ID: <20261223065811.94575-2-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223065811.94575-1-michele.dionisio@gmail.com>
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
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
sets the neighbour entry to NUD_STALE instead of NUD_REACHABLE, whatever
the sender IP address is: such a reply may answer the request of another
host, so it does not show that the sender receives our packets.

RFC 3927 section 2.5 requires ARP replies for link-local addresses to be
sent as link-layer broadcast, and implementations that follow it do
that.  A Linux host talking to one of them never gets a confirmation
from ARP: the entry goes STALE -> DELAY -> PROBE, the unicast probes are
answered with broadcast replies that are ignored in PROBE state (an
update to STALE with an unchanged lladdr keeps the current state), and
the entry ends up FAILED and is resolved again.  Without confirmations
from upper layers this repeats every few seconds, with extra ARP
traffic.  This was observed with a Linux 7.0 host pinging an embedded
device that broadcasts its replies: the capture shows the unicast probe
5 seconds after the resolution.

The target hardware address of a reply is copied from the sender
hardware address of the request, so it tells whether the broadcast
reply answers a request sent from the receiving device.  Let such a
reply confirm reachability as a unicast reply does.  Broadcast replies
whose target hardware address is not ours, e.g. the answers to the
requests of other hosts, which everybody on the link receives, still
only set NUD_STALE.

The check is deliberately not limited to link-local addresses.  RFC 3927
is the reason why such replies are sent, but what shows that the sender
receives our packets is the target hardware address, and that holds for
any IP address.

A pending request (entry in INCOMPLETE or PROBE state) is not required,
because it is not required for a unicast reply either.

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
index 3bc8db6ccd68..26f6c2b3b7f3 100644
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
