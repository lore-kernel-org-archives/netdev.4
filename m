Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821361;
	b=FCwO/nxtoGWr4Ba5mv1xMjYD/U7wZw5opwrvc+rW7ta6AojbDWa3ONhESx8RXqVMt9et
	 uAHTO/uSHxh/7vyBQAKDHdH3ilHvETU9DcyVcNvvJKbt1zS6xT5giR++m8caMvF22Di+Y
	 eXifwG1C4/l83bQGrhfDpl8kJfQNHdiKYTojUgfoCONIp9Aon+EbvRIyuJOYc4MT2+oFK
	 7uzZOXaJGZWnYhRD8aNSd8qy7zvAB/cEFM5eJW+E5T/ESdyNBMOvfdzDtlTIc2qI/E7fq
	 S5NdZDM2Jxy8MPUmQBEL4BLJHDSDbazxG02XUtvguAAxwt7htZ1MweZxMhAGMoCBXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
	b=bjWGX4NzvKAcxJGear10k1vcda3SDPGsYvgRDGotDRTbJrIllyU7gzBfyiqMB3FaGMQ7
	 z9UsxVZc4TWWQC4bvId1M3tHu0PyS5oFJLn2Sa2C860hPqRVkbICHsPVRLOHu4h7PCZbB
	 5lZUxuqsdR02xgXioagVA4yS60lX9HAFFHAoBlxyXDq0+YKGHhxjp5Nolh67KpZ32Cs0j
	 EMEwL8WHVoF12ZrAuEAVmeEHX0mZ1N44CsdDovfLWlrFOkXtMejuW+SuSNdWtTPfD16Nq
	 yKxiG4XKKu8aIsiJou/44lgLCOLa6AFocfhjReqRooD6xVdvqJnyPudyRHCcvNNzX4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgeC2SOd;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270AA606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 16:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270AA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgeC2SOd
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f21e863430so70680f8f.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 08:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821359; x=1799426159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
        b=GgeC2SOd+Hamm71OIZkRmyAzHyjyAaQC5jo6VEh8dP5BqmQRtbQ7xNeOh0qPZAip61
         zSUw9fNs/gJnj97/PqnwWkAu1xz7aSvYCmZc52GX9e9+zQ3qB5gxf1qa1Fu9FJD0A+bQ
         K0FRwqVW6fZUD9NWNwcvuKxJnbDKXBupnw4xYm6WYT/9XYU/LwZAucZm+zSuZcwaFr9t
         2FbotaBPzgSMmTLvolxwKFlcdLGQ+aLg9/j0UaHDl09jAhg9+jYrv0lkYK3veyGi8kyK
         RCK+KMH1PV5moMNFkAYZdusFan3CxmF1W+p0m0CU6z2Ogbg4M9JA05aDKLAdU3R7PMr9
         4WAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821359; x=1799426159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
        b=wlhhTTslApBuCOJUtU2d+WI3CCBSPs5MSWEmccUucUkgxltFJzL4xmdOWfv7erK7J0
         mLxJRtY1wLeguyM0raEh0kgSkaR03Z6arleBuODdO6dczoxwXwhNgk7swF8MhQoYp7mf
         hTKYWj20MdMmPqztqywriDRyyeJ0WRfcc60SelMGqWkSnht91ttX6uKCc13rAxkVAO1+
         jSiWP+/5yRQXQubVcK7MXAAhPIJpl8QwaAwDlJlovbVIkA/iTSv/wfNDAFtjFQGZJUWl
         r+/qA0+MlsTWVmZePgGtgEFN+d3dApmvKEksc6lrgAz+HVIsEVTl+fOVtRy5PIEq1M0U
         PMqQ==
X-Forwarded-Encrypted: i=1; AL+hErH/KyCM61qRhgX78nIjenJKvjX8iNBEQjTaOnvIuUraRfzEEvRr8xVP2kYuGHLdloyGZ1Isn+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYztCK39p/SKPQ0lQnY3j1WtfYArCYeRju+zpHSf5KnblmgZpj
	Z/+I7xucu1v/anmUavUFmKXtps/mzVTA/qT+ZrXDSnXsl3IOy8RwNM3y
X-Gm-Gg: AZFdTZf1lRNdL47dZ0p2Rb/CmwOoz+HHnJLi80BKcLWH5mVMdWSAb6p+VKC6UjkMx8x
	WLsFO73sBpsY/f8SqqWU2ko7w4Tiiom7rBtgWkH+5GIBgOQMXbvMux2sImeTHP4b6USX0wP/O3e
	S46s1tVFVkn83JTCqhDRF+ZXl52AzmnplriZYZ96hCywNXFrjfKvyb9S83KdcclemqqMCrnE+R+
	rYET3z3uXmicgkQvNmYUW/timByMFHFSJUtsZHXaoo/yR/UbsLoSs2cCs3cq7pG8tF2dVo76uiJ
	J1Y7ZXLoQtOgKauUjZjNNX/dPVJYp9yMBgWSTF7x0tZlsIqq4cIR9c+TRTFCnblT5abY601OK4t
	xIwQ20QczTXV5qw4IW5DZD3X67a213X2zaJcUBs4SV79yOJ/iH3hpdpcMO0eDK8EclnlG2ZZyG1
	AZ+RNi4g5FaGv6d2nmm1gnCsRfnmxKZgMH6bTnKlbYLkndfB3dgtw4AKJc5FzgshSNiOxolVoFm
	3li9TgIcrlrbai+un8RE01TZdsWqd8udkujfQJOs5HZMJTHBPFdYuf7miYQ0XZZUk5f9lTncEny
	wtwKyEXLFRrOG1h7JnrE8juXg4Vz69lyXYZn4nUNE6E2JRqqrEKtn0T4XT6bJYxDYnteHZH094X
	wxKsgsz05BUoH+Gc=
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4effee7c909mr53492303f8f.12.1798821359334;
        Fri, 01 Jan 2027 08:35:59 -0800 (PST)
Received: from omen ([196.189.157.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm75413551f8f.25.2027.01.01.08.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:35:59 -0800 (PST)
From: Kirubel Yonas <picasothedealer.com@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com,
	Kirubel Yonas <picasothedealer.com@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: reject discovery messages that lack the node identity
Date: Fri,  1 Jan 2027 19:35:46 +0300
Message-ID: <20270101163546.145210-1-picasothedealer.com@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tipc_disc_rcv() copies a 16-byte node identity out of an incoming
LINK_CONFIG discovery message when the TIPC_NODE_ID128 capability bit is
set:

	if (caps & TIPC_NODE_ID128)
		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);

tipc_msg_validate() only guarantees that the message header is present;
it does not guarantee that the NODE_ID_LEN (16) bytes of node identity
following the header are there. A peer on the bearer media can send a
discovery message that sets TIPC_NODE_ID128 but declares a total size
equal to the header size, so msg_data_sz(hdr) is 0. The memcpy() then
reads 16 bytes past the end of the message data. The uninitialised bytes
are stored into the new node's peer_id and later consumed by
tipc_nodeid2string(), which syzbot flagged with KMSAN.

A conforming peer advertising a 128-bit identity sets the size to
MAX_H_SIZE + NODE_ID_LEN, so msg_data_sz(hdr) is NODE_ID_LEN, and
tipc_msg_validate() has already dropped any message shorter than its
declared size. Drop a message that advertises the node identity but does
not carry it. Peers that do not use 128-bit identities leave the
capability bit clear and take the other branch, so they are unaffected.

Reported by syzbot. I prepared this fix with help from an AI assistant
(Claude) and reviewed it myself. I tested it on v7.4 with the syzbot
reproducer: without the patch the copy runs with msg_data_sz() == 0,
and with the patch the message is dropped before the copy. I could not
build a KMSAN kernel locally, so I did not reproduce the original KMSAN
splat.

Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")
Reported-by: syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=297acaecb19717d7cc1b
Cc: stable@vger.kernel.org
Signed-off-by: Kirubel Yonas <picasothedealer.com@gmail.com>
---
 net/tipc/discover.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/tipc/discover.c b/net/tipc/discover.c
index b9d06595b067..693430c05d6e 100644
--- a/net/tipc/discover.c
+++ b/net/tipc/discover.c
@@ -219,10 +219,15 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 	}
 	hdr = buf_msg(skb);
 
-	if (caps & TIPC_NODE_ID128)
+	if (caps & TIPC_NODE_ID128) {
+		if (unlikely(msg_data_sz(hdr) < NODE_ID_LEN)) {
+			kfree_skb(skb);
+			return;
+		}
 		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
-	else
+	} else {
 		sprintf(peer_id, "%x", src);
+	}
 
 	err = b->media->msg2addr(b, &maddr, msg_media_addr(hdr));
 	kfree_skb(skb);
-- 
2.56.1

