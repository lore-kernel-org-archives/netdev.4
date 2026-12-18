Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585144;
	b=S/38gvG80fOmElasZQIvu/qxkbUiiLdRgw0i5IpQ3SHJXvf7iWreXmGp+wgVCERFTjG5
	 deToD52L29ZCt1prxsSe1AetD+56G+bK7QafaG1BYZ2nrlr+Y8bOKyztP9hydY3OmDZLI
	 q5x2YshY+eIid3Jz7CmWigaiA7zSc4KauF3QotrbuBgfkEZ/gU694McKrdTqsvIhTn6lC
	 ZCxSVySw6BFTO5LaxfIcaAeDjtw/nS8Gnh6xSN8/zYpt8E2VyyXZis9uqoVED+me4UTnP
	 R53fQIdGC52Mq8TAY3igNOf9gq/A21cjxx0RXeL6yExtlkmqRbVozL+ns+/pUYibM2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UUHCNxWymSO6G6oFOTyfucUKv2ntWvPYMb8LL71thPg=;
	b=w3cjwz/kJihImszSDg0jTA2OUIhcNoWNV/ErreVHZWDhuyRPDBYugIrl6q0i+bhopBEJ
	 iwqJJCUDk47S47aWYTZDjW+5yATmDZIs+LI6FbZhsXmSUnzTrsAkaocTWlCaR1KqraryZ
	 PUckllcMxv78OUYHA5gbEKE7jiZqwKok6j7slSBEJnjJF1i1xAZ2BXNhX5VIlcYf1yx8k
	 +HX75Ma+3hJjCJPQKLCDxF7nZmTZxDKzGd8R5PoocJ8Xvbs8KKofaFhnp5ebXaom9ESpI
	 IJnTKaFTnttvhmy3tXNBoY2XRe+Gs93cKU7Ff8zs8by/qZjvt6DLHATqWuDag5Zcbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="wzmpS7/3";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D452606A68A
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D452606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wzmpS7/3
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2258645a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585143; x=1798189943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUHCNxWymSO6G6oFOTyfucUKv2ntWvPYMb8LL71thPg=;
        b=wzmpS7/3sXkQ6/NsWaRpdGNkE6tzXZTfVnqSzXAvAcU8UScs4m0j+Yxrcy9JtdNeyW
         hvMXSOXFTL6jXtvkx1eOb1rKJX2mB8ygH0wfdKUggROxC9LN9eDpLIK6uWlDKgWp8Pwi
         XCqCeBjKp/QAIdh+UGFB13yvVvsQyz+BC9NmrwLghAx4ETRdCUW8Lpg089tnCT8vziO4
         RVJ0wr8UCDQRKY92t05qesv3jf8zRVXaC4clkQy6nFqi6s2pY3tcPa6wNqWeUn7P359o
         MuAUpnyNhSkfup0V4Xs4lfJ4haBehOCIRqXEiUfdTK3lJ/OJnsCYCvEFuwqekJccjwf2
         vtMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585143; x=1798189943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUHCNxWymSO6G6oFOTyfucUKv2ntWvPYMb8LL71thPg=;
        b=ir7QpmHmOChjDKM95b8WX+Z6oFO3paM4E6pN6QfnWymz5UfMT7BjVGKuaTT+tEkMZI
         VONb64C0CVLydCre7yS7e0H/u1IOr/Tx/gLqLRGOT8MnL3WgDOq4uW0qBXV6htGS7jNB
         DcHq3MSpYPzoEZkZnXl9VOpl5o2ywi8ZpIChf1rkEVndM/Jk7fk5M6mZ0VECF9biUm/u
         m4ObXA2wsOFnIRiN1eCTOEMFoiXKllhcwG6pa7gvEP4ELz1d8OBmXZ8Pa+0/tkfn1qHg
         IOixSjRt0VXW2Aaocj+Sys7Gz7TB39wBlYrdVaObPskRp2p1p85AurDFZdEORPSyKW5u
         jVwA==
X-Gm-Message-State: AB4q+uE7TpMugGLRQVRxSPVSy+qLFXsvifXSvXf1HVDCrkKzEx5+RDwr
	AOVRsJQjtQ6gDLxdCT0IMd2xYintiCdDD82qVuPScfmo8vBRt+oSlbUugF0v/wFqew==
X-Gm-Gg: AZFdTZcUT+mukPg/E5BNRdVlq5elAPWEi47Pn1/3GjCtrS1F03qydWiumxJ2NIm1+lb
	1CBrhIDUtRaMubFvc4LonLh9XRNRvgc5UeilQve4zoy7WPZ5k+lXz4OvZ0BF/hRJ7j0/qQBMg6X
	TygZ7rakOPXXa6iPGlIgPhmQ8j2o3bztrjLp8EH4v0oZv4Zzhyqkv8PgXWXuEJQXeIp87l+B2v7
	ICV/s0sjuuLTvtdgUiALzDAoUIcoeSRKyRAItyIaDm5IycnuMzGgUCfRfZsuHnuUr91//6/qUds
	e0yJKL4eYPVUuK9KMJTSMLjJ4GnbPkNWxxq27Sd6kFNkMEpw+OkuZ3d1L8+UXRi+et+bx3mE4nZ
	Ix7W5aWpMjSCUMXwZ4y3iy0NpAiQLk0NJ9vLxlV7rekQW2xm9JvlWXYmzppCZgz1aBEqHZC759e
	vQ0EOUx6Y3bWIlaI5/RAaC9ZFCEu0Cjg4BUDQtGWin3AC5yqT6ni9dDWesf5f8NX7vN1GRQgjFQ
	/7OpdzUCzhQfzks4AW14qWvRVRvFbhAgdlqHB/WV0150q0Q2EhmBVADYD5/xf1KcpyRzD2Ho59B
	vx/8hfw9ezHLt5K3xqeFs6geXkKViEIqcr73RKpLDy/wLvcrWDkyCa3WZe/xI+gd7MmlTsyDA/e
	k4vTp47L8SHU2wo44GAgYoaOfbkDkiLo68YS40e5SLGVETsSE8Z8Pwst5pQJlPe17nOg9jAajqa
	/RaSv3PYFykarMbUIkZdNXMfIE3sv0JHBwQmRsotCXuKnP5hjx2wo1/H9PFO8HfZUKA9ZxZ49m+
	esU5sCxXMSFhuCq9p9xhBzLmEJIkWzBoLj2t9WmQ3QrVGDW7LH1ZqIYIrWr+I5pNg573t6lu9fE
	mmpWEGq/g11jxNVIeapBpmGMA2G1bnKMccvm0ixd6xSsU23Tu1gpguQwUNhPQm4m
X-Received: by 2002:a05:6402:1e92:b0:6ac:bd53:d29a with SMTP id 4fb4d7f45d1cf-6cb31afaf82mr2634455a12.3.1797585142621;
        Fri, 18 Dec 2026 01:12:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net-next v5 3/4] net: dsa: grant TX forwarding offload only for a bridge with a number
Date: Fri, 18 Dec 2026 10:12:18 +0100
Message-ID: <20261218091219.1546567-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218091219.1546567-1-julius@bairaktaris.de>
References: <20261218091219.1546567-1-julius@bairaktaris.de>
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

dsa_port_bridge_join() hands the TX forwarding offload that the switch
grants in .port_bridge_join() to the bridge as it is. The bridge then
sends one marked copy of a flood for all ports of the tree in that
bridge, which share one hardware domain, and the tagger has the switch
forward it in the domain of the bridge, which it names by the bridge
number: tag_dsa as the virtual device last_switch + num, the tag_8021q
taggers in the VBID bits of the bridge VLAN. A bridge with number 0 has
no such domain.

mv88e6xxx grants TX forwarding offload on every chip with a cross-chip
port VLAN table, whatever the bridge number. The number is 0 when the
last switch of the tree has index 31, which leaves max_num_bridges at 0,
and for a bridge first joined from a chip without the table in a tree
that mixes chips with and without one. tag_dsa then sends the one copy
as FORWARD from port 0 of device last_switch, a physical switch. The
port VLAN table, which limits where FORWARD frames go, holds for that
source the ports allowed from port 0 of that switch, not the ports of
the bridge.

Grant TX forwarding offload only for a bridge that has a number again,
in dsa_port_bridge_join(), where the grant of every driver reaches the
bridge. The bridge then sends one unmarked copy per port, which the
tagger sends to that port. The tag_8021q drivers set max_num_bridges,
and dsa_port_bridge_create() refuses a bridge they cannot number, so
their bridges keep TX forwarding offload.

DSA refused TX forwarding offload for a bridge without a number until
commit 857fdd74fb38 ("net: dsa: eliminate dsa_switch_ops ::
port_bridge_tx_fwd_{,un}offload") took the grant from
.port_bridge_join() and dropped the check.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
New in v5, after the hosted Sashiko review of v4 of this series. In
QEMU with KASAN, with dsa_loop given the dsa tagger and TX forwarding
offload without bridge numbers (test-only changes, as mv88e6xxx with a
last switch of index 31), 20 broadcasts sent from a bridge with two
dsa_loop ports leave as 20 FORWARD frames for device 0 on net-next, and
as 20 FROM_CPU frames to one of the two ports with v4, in 3 of 3 boots
each. With this change each port gets 20 FROM_CPU frames, in 3 of 3
boots.

 net/dsa/port.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index db835169186b8..296738c6a85e3 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -521,8 +521,11 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 	if (err)
 		goto out_rollback;
 
-	/* Drivers which support bridge TX forwarding should set this */
-	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
+	/* Drivers which support bridge TX forwarding should set this. The
+	 * taggers forward on behalf of a bridge by its number, so a bridge
+	 * without one gets no TX forwarding offload.
+	 */
+	dp->bridge->tx_fwd_offload = info.tx_fwd_offload && dp->bridge->num;
 
 	err = switchdev_bridge_port_offload(brport_dev, dev, dp,
 					    &dsa_user_switchdev_notifier,
-- 
2.53.0

