Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403742;
	b=kkTFq8PY8Sh/60O+bD2MezTKP1qCg0U9YEBhE1JHMq7KbhGT+GzN0xwKozkEhwmH+aZx
	 bAFEwhCi7nTn+/fHXms3t4U4PdwseWzxcIZpGU76Q7te3T1u7qpzYP8+bjzMS7mIyINPV
	 OfWqHgJZ5JV/5c/O4W1lDj/36T9EBLL4+UhWvMc0xVLKvDlTsnJ7afgkcDeKh0+wGj7LX
	 Z03+Yw7qeEVChHNI/w2NvpwEQC+xRwCjPWVBzpkK7qMXYGDDz/1iFxTlSCczLp0MK18fS
	 L+eC+uvxgCltyqz6p93y9ksi8D1knenW7EydAWwAXh1DwS/Xc/dnxPRMPr1UrmvDSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
	b=D8LyYuA6optcjNSimLUjdQwm66JBWmJh001yAdEm9ijEwksr+aF6tlx13iF9vwWgpNdw
	 3c8a5PNa4MaVM7n3E/bzrt/3cVCjY+jis21AhiMZXO6+3HdVczWhm543lQnCMz/b4dfx4
	 Y41qIejYwaHuwxJquhw8a5LsRTNxooxMgZUZ6FOLbCOaVEg+U1E6/N+5JO9zR+8S9q4pP
	 iMWoF0u9QUJhnbvDZQTmz6U609dhKDNitTboy8atBpPcLKBKBMG4cs/CNd8UZVElHVxGR
	 glv2f5Fpcsmg4XmnEWcCUR4eMT1V1l28LYDsf8TIQvUOieXAb1o0+Yv5Xy9FrQXtuNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1t+iJCI;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0D5606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1t+iJCI
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so759535eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403741; x=1798008541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
        b=m1t+iJCIFn7lMRtkofB1WsUM1o5j7+FZCxfuTwt5EkU9IfLoHO5R2vCYgofSX/p6RZ
         F1CTRJGedSMChR5mPrP9PL4aFnc87xTwcsodbHb6uzub6hTXg6PbN/ADT7aTcDKaMJXf
         yegpQWO8G3bm/jvdLdDvHHFr7SpCO3uPrU5U4NyNdyFluGxGhTmwr7vb7ueWBhunMlHn
         7IRBcv1OYCgwWr7azop85P9SKzx/DEK1poePk23UbCfaHnof4aydE+s/BTweCyrLOIML
         W5tsU1PojWvdV9eqsAqyT1t4WW+2fZiZ7PrOkGsT0NzhBPxll3rdO6+67Ytj6/kHNga3
         KP7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403741; x=1798008541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
        b=cnHIew5ksjSwEM+HLxenyViHos3pJsgk3UQ7ktd0a9YKKs1Ow5A6TxRT5OIPUCDBds
         spzUBo/Mgihm4Qb3lZw5fRGwz0jRbTM5HHjPUZwzdz6JFKUjKkFbPmm+hQIQj/6N6Tll
         /neUCXEdNbOFYdR8EHeXGzt8NJ08M4I4oJpu8seczTUuVcfCr5zecvhcA0z8DW5RVRFW
         ymvPZoF5M9D7kzwlU2Hw9C4c+NCsL4fC3q2jEhaP3Sx1YTjunGh+/almLxY8d058NL6d
         J75FSD+O9ICAHGkTODJqu+RpkPfNszne2YQhWx+J2R/pUAJFa6mxkA5PZzIZ+E1Dfk7k
         /5tA==
X-Forwarded-Encrypted: i=1; AL+hErE/Iqca2/SrkPxX3mJBdWgcMD3jpUcrjxug3j+I7002wE8IYDVTTToBUpCEt3EvWHX0HAp5zpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5b/WR6H7agNI//0T1bafSkOBaTIRlTbFqK8nT/TEIDdtGEdb7
	xM+W2lpk65yjjRVJc/VBywUJNp48LGCJdW9TC9rvL/9GFsMWuzV7qxkI
X-Gm-Gg: AZFdTZfMjZkKYb4xgiK4cl3/uQxp3ZT/0bUTjVhwVfw+6CQV7HtwONW3dqOt0EI3V/n
	ftIJKXd1FWhzfX3hMYpWVg/CbZN0Uzy2EPXxZd0n8397aWfPbnhDYZX8HTDpdVmAfWRfKyIihHf
	tD0HVk41k5z19l55RGG7g5FxhgD4ule5zitMTtDJswvJZIw1EUJCGC5Q8svrHlHDzLLB8DZ6bHn
	DjRYxpSRESXb/sv4MfaSI5jkskDbG7oswoo7FTZhKcJ0AaTVao2FGfTrahDePiXowdArfpJt2T9
	GpbtYP30CTG2MUoWlIfgJDkOwB6gpnzruH6x4HppqCl8GhZ/2Y3OBt22ti2Xv60R1aSxJgNiYih
	0i57Yuh44kMTdmgP/j2KX3GvAeQN7r8Yyc1Oiwiy2srld2qfoUz3IV3BFiUsYuqxQALF1WK6ZxA
	n9D+yDG8E2j8+6XR20nzNHdHijcstwcazwZt6pVSIxJOM+scnwkDcISy6egb52PP2q4UikHdejn
	IIb4ytV8jOHXi2kROH6HZOjeJOhL/WXx8IXgxWFKV4sB5NIyP05VM3ZgkH6FZRF40AhINJrfOhk
	cywFJWCdyOU1006IeThZn5fI2acjZOYGj1srVsR2ol3QfUqlMF58/S2nSDtU0znTpQIcBNc8xKQ
	YVw==
X-Received: by 2002:a05:7300:e42f:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a5769b4aamr1652602eec.19.1797403740834;
        Tue, 15 Dec 2026 22:49:00 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm4918874eec.19.2026.12.15.22.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:49:00 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Aring <alex.aring@gmail.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH net] ieee802154: read the socket state under the socket lock in dgram_sendmsg()
Date: Wed, 16 Dec 2026 06:48:49 +0000
Message-ID: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

dgram_bind(), dgram_connect(), dgram_disconnect() and
dgram_setsockopt() change the state of a datagram socket under
lock_sock(), but dgram_sendmsg() reads it without the lock. KCSAN
reports the race with dgram_bind():

  BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg

  read-write to 0xffff888100371bd8 of 2 bytes by task 18081 on cpu 1:
   dgram_bind+0x50/0x2d0 net/ieee802154/socket.c:503
  ...
  read to 0xffff888100371bd8 of 2 bytes by task 18073 on cpu 0:
   dgram_sendmsg+0x3ae/0x780 net/ieee802154/socket.c:678
  ...
  value changed: 0x0007 -> 0x0006

dgram_bind() clears bound, changes src_addr and then sets bound again.
This affects a dgram_sendmsg() running at the same time in two ways:

 - If it reads bound while bound is cleared, it sends the frame through
   the first IEEE 802.15.4 device instead of the bound one.
 - It reads bound and src_addr twice, once to look up the device and
   once to build the frame header. A bind between the two reads sends
   the frame on the old device with the new source address.

READ_ONCE() is not enough here: bound and the flags are bitfields, and
src_addr is a structure that has to match bound. Take the socket lock
in dgram_sendmsg() while it copies the socket state into local
variables, and release it before the device lookup and the skb
allocation.

Fixes: 9ec767160357 ("net: add IEEE 802.15.4 socket family implementation")
Reported-by: syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ea5147c96f50d27d3f96
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is still in moderation and has no reproducer. Tested
in QEMU with the KCSAN config from the report and a small program: one
datagram socket is bound in turn to the extended addresses of the two
mac802154_hwsim radios, while two other threads send on it. Only races
between dgram_bind() and dgram_sendmsg() were reported.
  without this patch: 1360 reports of this race in 300 s
  with this patch:    none in 300 s (39 million binds, 8 million sends)

The receive path, ieee802154_match_sock(), also reads bound and
src_addr without the socket lock. This patch does not change it.

AI tools assisted with the analysis, the code and the changelog.

 net/ieee802154/socket.c |   37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/net/ieee802154/socket.c b/net/ieee802154/socket.c
index 362457d..c5c1c7a 100644
--- a/net/ieee802154/socket.c
+++ b/net/ieee802154/socket.c
@@ -615,8 +615,10 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 	struct sk_buff *skb;
 	struct ieee802154_mac_cb *cb;
 	struct dgram_sock *ro = dgram_sk(sk);
-	struct ieee802154_addr dst_addr;
+	struct ieee802154_addr dst_addr, src_addr;
 	DECLARE_SOCKADDR(struct sockaddr_ieee802154*, daddr, msg->msg_name);
+	bool connected, bound, want_ack, secen, secen_override, seclevel_override;
+	u8 seclevel;
 	int hlen, tlen;
 	int err;
 
@@ -625,8 +627,20 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 		return -EOPNOTSUPP;
 	}
 
+	lock_sock(sk);
+	connected = ro->connected;
+	dst_addr = ro->dst_addr;
+	bound = ro->bound;
+	src_addr = ro->src_addr;
+	want_ack = ro->want_ack;
+	secen = ro->secen;
+	secen_override = ro->secen_override;
+	seclevel = ro->seclevel;
+	seclevel_override = ro->seclevel_override;
+	release_sock(sk);
+
 	if (msg->msg_name) {
-		if (ro->connected)
+		if (connected)
 			return -EISCONN;
 		if (msg->msg_namelen < IEEE802154_MIN_NAMELEN)
 			return -EINVAL;
@@ -635,15 +649,14 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			return err;
 		ieee802154_addr_from_sa(&dst_addr, &daddr->addr);
 	} else {
-		if (!ro->connected)
+		if (!connected)
 			return -EDESTADDRREQ;
-		dst_addr = ro->dst_addr;
 	}
 
-	if (!ro->bound)
+	if (!bound)
 		dev = dev_getfirstbyhwtype(sock_net(sk), ARPHRD_IEEE802154);
 	else
-		dev = ieee802154_get_dev(sock_net(sk), &ro->src_addr);
+		dev = ieee802154_get_dev(sock_net(sk), &src_addr);
 
 	if (!dev) {
 		pr_debug("no dev\n");
@@ -673,14 +686,14 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 
 	cb = mac_cb_init(skb);
 	cb->type = IEEE802154_FC_TYPE_DATA;
-	cb->ackreq = ro->want_ack;
-	cb->secen = ro->secen;
-	cb->secen_override = ro->secen_override;
-	cb->seclevel = ro->seclevel;
-	cb->seclevel_override = ro->seclevel_override;
+	cb->ackreq = want_ack;
+	cb->secen = secen;
+	cb->secen_override = secen_override;
+	cb->seclevel = seclevel;
+	cb->seclevel_override = seclevel_override;
 
 	err = wpan_dev_hard_header(skb, dev, &dst_addr,
-				   ro->bound ? &ro->src_addr : NULL, size);
+				   bound ? &src_addr : NULL, size);
 	if (err < 0)
 		goto out_skb;
 
-- 
2.53.0

