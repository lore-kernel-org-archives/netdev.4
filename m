Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551515;
	b=wKLiW1aaX1SpRoNGTervee8IggCrg24VlqoWPjVkCW25tOYZOYsleXJZxJtv3AMqOeCg
	 Cqd6D4qJTHcSXUWjtTbt2Zz6jAmvPDOy9NoWXqiytYMd+q1+fG//C4jt65fY0ohirNNPR
	 1Aln+vT/P28K6M+lEBqljXD64whPPsDHP73LSUX3LbZt7U7Pysu8lCSy7cECRlCahxBi4
	 5Yguac58Y/QEmJSmfF9Sa00nMTYeJqTJ34TXy6PacezIg0Na1F7kRrX7FpRIKvQPBsRck
	 Nqpw3t9M7u5KS26VCIIzv/4JswU0KDMeorz6t1luPYY3M19VFacZCAJ0rlq4R263iig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a1/FQ6+gh/Lt2cLLG8H7rqZurCAjkBkdyEahpps2jGA=;
	b=eadubRmoH1FH2vE8m0AGtvismuNUVQaAuIXTzpdB3dE2vKQ3gzSNvml8JbQS/dTtnWv4
	 180IJmLglnNGpbuPivvyfFiFoTwn6t0u4K5aJIxeW8x6p1y4WBZfhhsUGYSk73Xgu36Fj
	 9cfBJuogNSxv8hNPuznfOiXKpW3ZVm01pTBi9TNX/qOB/MpDqGm/t2YuxHbaEifb73jPV
	 JdzYnIkq9PmXZkDrXqE97dEvT5Kmxnt/ciH6LXfUN1+aPF1O6nNDEBVLX5Ly/9JPlx+YH
	 V5RlUHJiOgWh/8ZpDr3ZUNXJuTGlKQyjnopIOUTnE3hAi8my0DIrcalWVdEoxv/I2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hn0t0WdD;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C2E606A686
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C2E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hn0t0WdD
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3321711a12.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551514; x=1797156314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1/FQ6+gh/Lt2cLLG8H7rqZurCAjkBkdyEahpps2jGA=;
        b=Hn0t0WdDvssmXTuJPwtqYd7RBKlWF0K35V7Mj8chR3ABx6GzLecXwKxb1W71uDFU/h
         khhergTpPKs+mpOGrNaFFAU7doQ74aR33ElLOcBn55iiapK22LU6dziRoH+3MwmwQCeQ
         HR0OToIYuM5wlROZOcVViSZJol0iF72Nwx5VzurT/lYxfqUPLo/tSffrUl30apEErsV4
         2BxTY27oinIPwmYpYteuctt5YetILJp8r0NBw06DlmliaFx8XHda+QFrwqz2x8M4L6F2
         aD+VACx7m5hs4KkG5GSBTSZOE7tuT87D0ikaD7sncv+sH9ASAZcIn9wrF+3K1r4/pjRG
         z3IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551514; x=1797156314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1/FQ6+gh/Lt2cLLG8H7rqZurCAjkBkdyEahpps2jGA=;
        b=G2X3zxDjjVh9MlUi9eKQylCKBgfFNoUAmqDK97k99PZdtYU7zyJ1Fh5zmFnw7HGGvo
         Q8SlP2k5kkfCHaWKTPc6bSVon7A6h33ku94qLChUsyemNPNoMWb3u2h9SWXfpi/PuEOZ
         hKqm03JHPt+YgHGQRebg6n5E0Qgv0gljc+CQ5l6+byQgNTMs6sv5u2QsPy92pEfZ/kFL
         nPxCSn2YK3JAJRd/5HpOtHwP4qGs9QDcZkgt7GvRZzN3e3XP4Lq98NZEjUfeEGdhI9Jd
         5fDmOesusSJHcCy8iGyIRafYl90Y0gxHLgbgM/Jt6/fGXTcfXOd3WWOEHsN9VJ+rhecV
         sNRw==
X-Forwarded-Encrypted: i=1; AL+hErG2oldLDjOBJKbpX8MCk0H5GtrCuUqE3sigxHvNmkS2IYO9umB8EslOVWFmD19gfCEbG4NnnLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEWzOAmS9LvKsTkIPfJmC3NdjY83BbESB7bt40PedVEHgmot7o
	vXwNDT/QRW9XqL5gQ6sMHCfEIWl/o4ekW3VFdpnk5PkG8/zJs8KoC4Rt9gs/sKc6bQ==
X-Gm-Gg: AZFdTZdbk7+Q9bIGMqyYFNUracTr7ORWW9SkDsZGjIIM+A6Z1ldlGCEJ3twjVE4UqoZ
	qnjdrq+0Li5Zx55IsUYMML+OR9I1q/SOR/nR4qVfdNaZkOadK6HNMBFJ7XR2NTreEJTZHI9mC+5
	nVFz4zx7+NUCx570Te9XK0AvDFgEhaRWzmYBWGgcCSNDBsqyYnl3j18yRXrdxMeM4+cGs0JRRG5
	kuJdmpDrAj4LvQl3drUw26V86fUk11q7ee7yMUOTkftr7Vr4PJsFYR6TiPqOtivy8hbZlynDHBV
	GV0zV8zGAwDQ/AeBsM/WWi3tJ624hGmMk50miz0VPVHY18wBhLvDfSmu+u8R0ygn775aSZ1FXFV
	GkKaZeBxM8gxVRFTWAtjoWj/6HSCvyBzCPzTppsZvpeylfDe7PQIU47Sve1cJYHTDkaeOravow2
	Kgnq2xZ+qfFQwZ/KEgzl6PzrS9lGCrJMzHjgWPpiGyFT44zcSVo5DRwsvkkcwZ9cItzjoOh9iJG
	D8LpqBK2Jb7j2/flQLJ7Og8ld4loC+yIulig9in0nSZ7HpmJo6/VkPZ1sUZSOc+JDTgqftNT7Mq
	PpyP+i4oM8yVifhTXItjh+OkKjpJ9A/FNQWAelC7SKX9aCNNgUYFru07ykDaGZ3EtEJv686Wvyu
	F+hoSQBshe1SQHf19ql2JLbrOCCeJRZ+Nv3/do2FOdPvq9Yzo/C6Sz6QZqIUCiGdM15PvX9nbO8
	6Lcud8MG62xdj5Nc2EnKBMuSoWogj8csqF/u0Bhbu2toPldZ3pEDLDW94uBHBxr8EuvxeAUFUYo
	tAerrAhYG2/GNrLVB5cya+1mXVXxKuaojuCzR+UOQu4rIfttGlplMrfniPqkYu/DVQpsRk0Cp0B
	GIUSq+MUtZYe9mj0gyLgwq+E87n66dJRqNCr2ZHc8SA=
X-Received: by 2002:a05:6402:84c:b0:6b7:9290:dc59 with SMTP id 4fb4d7f45d1cf-6bcc1f3b4d5mr3629169a12.37.1796551513590;
        Sun, 06 Dec 2026 02:05:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 6/7] net: dsa: undo a failed bridge join in the order of a leave
Date: Sun,  6 Dec 2026 11:05:03 +0100
Message-ID: <20261206100504.1409651-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

When switchdev_bridge_port_offload() or dsa_port_switchdev_sync_attrs()
fails after the BRIDGE_JOIN broadcast, dsa_port_bridge_join() sends
BRIDGE_LEAVE while dp->bridge is still set, and clears it afterwards.
dsa_port_bridge_leave() does it the other way round, and drivers that
recompute membership from dp->bridge in their leave callback rely on
that: mv88e6xxx_port_bridge_leave() rebuilds the port VLAN maps through
mv88e6xxx_port_vlan(), which still counts the failed port as a member
of the bridge, so the port and the other members of the bridge keep
forwarding to each other in the switch although the port is now
standalone. The rollback also sends the copy of the bridge taken before
the join, without the tx_fwd_offload the joining switch set, so
mv88e6xxx skips the remap of the bridge's virtual device in the PVT.
And unlike a leave, the rollback does not undo what
dsa_port_switchdev_sync_attrs() set before it failed, so the now
standalone port keeps the bridge port flags (learning), STP state and
VLAN filtering of the bridge.

Undo the join as a leave does: take the bridge as it is now, clear
dp->bridge, send BRIDGE_LEAVE, then reset the port attributes with
dsa_port_switchdev_unsync_attrs(). When switchdev_bridge_port_offload()
failed and nothing was synced, the reset leaves the port as
dsa_port_bridge_leave() leaves any port: standalone flooding without
learning, the forwarding state, and VLAN filtering changed only if the
bridge's setting differs from what the switch needs standalone.

Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new, found while reviewing 5/7; also resets the port attributes
that dsa_port_switchdev_sync_attrs() set before it failed.
 net/dsa/port.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 7ebdc9ce6b92..f07064384f34 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -548,7 +548,14 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 					&dsa_user_switchdev_blocking_notifier);
 	dsa_flush_workqueue();
 out_rollback_unbridge:
+	/* Undo the join as dsa_port_bridge_leave() does: drivers see the port
+	 * out of the bridge, and the bridge as it is now
+	 */
+	info.bridge = *dp->bridge;
+	dsa_port_bridge_destroy(dp, br);
 	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
+	dsa_port_switchdev_unsync_attrs(dp, info.bridge);
+	return err;
 out_rollback:
 	dsa_port_bridge_destroy(dp, br);
 	return err;
-- 
2.53.0

