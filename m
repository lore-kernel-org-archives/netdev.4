Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679655;
	b=tEWr8+GBPhwwCqFxFZasoAb9AnOKBz5IksklOGsh4AI4h9ALoNZgLG49bmG7DZHUjpNr
	 hXRvzapJeNvRnqtcTSkOcg5QgBdR9AbDEcPnKtVuBJswKe4WqLVimWQgQS7486t1pi8uF
	 nblOo3TgvjUKcr4UPGcDFsZoywwMzVbeattz0VgJNWFr6WktqgnTVa3Dyek73myKlKDLO
	 CHVexh92XkCNJoTxfj1aIB2IxqUIgUfsbUb6fAG0K28nyKWPsDq5R+PQehgYeq7GsUtgl
	 nbLbhYvsdt5bbiqP6D1Wj03vxUOCf6HSP2ZWDzCoaFGCkeb1MZ2AtAUwhXY+UmqMzjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
	b=4oXaC3AFt8/ySgHck/w+21bK/9NYHJz/J42PrEFbhN0xLXNuUXGZj9R8ppL/kV4FMlku
	 Uxf3VDWJIh2mzprUSL5gXdhDuM95ETLiqE8xERdPFJKn3D6nGMNL+wuw5ZxY2QDooxfsN
	 nDBbqWtyoojlmKihu5ZCX+dwtDFGcdYKxzlXEYn1AZJFtc7Z3lqV2goj94qpQ+IDH4xqR
	 XnK0nHdPbL3HfByOg7Mptyd9ynE1KwcIC/15TOgPG9z6zy0LGgVOjgB61oc9lSj54nYvF
	 WXIdFB3nnrIwkahbpYZyudEQyvofTfbhYO4Afi2CjRP7HPUaJQ3tR+zwoYEyiBcWuQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kK1BbD47;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2462606A684
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2462606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kK1BbD47
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59a1620ef2so23740166b.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679653; x=1798284453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=kK1BbD47HesasBZCe7Sc5WhU5oRp4dCwUoMXfE1O9x0SpazGrIoRd3Wmwsdrs4ZPjB
         3H73B/VzVXF4v3sOhz5k+kOxjvgVpyQFs5fQdWOYrO+RcH0CNPg1NSHsm3Jc14FSnxjN
         Sw3NqvCya278EQzcmrXLa4SbADi+l2kPBELfRYvc0pIzPBRlhjb4rhveGXpRvf0/kSyC
         WSue6hLDYi/1acmWx19Jk59Lrc7Z8AoCBIAraZf2Mif79eQlzyl/7sZaRV/kEHRWxghw
         yK+5ymH7zhGQjKBRnK/RY8HFf+9hfwjejichDL+l1MOLqSUXNrfOV0rqlOng1xHD5QVT
         M07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679653; x=1798284453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=gdKlYIA7+gWn29mnt/dHEh5rVA0SIj7kN9C+aLo4oAXQgOlec/vCcqlw+GvvmyYcZU
         P0Iy/ETeYNTY+UIpBhrXS8V/4lQNSvVLExHyaZWwrHVahZzpZDz3TcwhdAwZQPD4RZk6
         Dn8XRURrtavx66R9gNA4f4qcy9KX9UVPCaPkZNawDoTc14iJg8pMelUl/4JUbDCkv0+S
         ufWowbDMp5lSKH6qHPqv62LlHTl1Rw/yfjNY0a8fnluMetN8wwzGVCbBnfl8V0G6gU1n
         0ehTnUjtfKTPIUSD2l5m4L/czq4wgVrkwK5+c7sgmZ/5RQeNK82UCX3zK6ZQTbP7gkrP
         I/8Q==
X-Forwarded-Encrypted: i=1; AL+hErEbyElzlRI1VK+DbIVkCZtfShlbQTRDTCLC7q11x2cGDgcfMTMBRfE6AIYpnEOr7yLA/w/3f98=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2HbalFdk6S+rdh28YpZ/BKfu/zJyqWmELd0/G1LSMXT6XqUrJ
	hVKFZ4QkRzaRF6p3QufuVdicr/f/OUF11Mwadvr/cotxgW0iJ89pfhY/w6FC4V69Ow==
X-Gm-Gg: AZFdTZdO4/lEOnw7fgY+ywbyHdLuwIAROtP6i2/gvDSnRHZuq8Onx6MIIHOyNYJ9j7+
	0+c/fZ1auEsLxZNQHQNEvLzSUbcQwta/9Af0hFdJFQpVzwp4XuJq1t47uNLPMTZdowQAju12MfE
	n0lEj0/aQcMxOQbFfpHyQV9j/rG/smslD+H1jkVnUDUQskMAc60B05woIT/SkPgQs0rqXkrVnsy
	l7ksH+J6a7qaei7wezdwxqIveWtlLRa1aZCM24Z5hv2cl8pYlwkSG7zAw3QeenfBTzyr1E+L5Di
	RPs1Q68Bv1SA61XGS4IsaBiwSltD7FPetIPxZB9PKH+Ahdo4l+WiZAQdYwC+m7hA4iPncQvetpw
	foxPRnnPfpUGwGqK0agZ+MFdnSpOq7Ot8ZbC/EnAmJBMCeMu/7xEYBok34ZnDOOWH3oWci53sX/
	Fz1+w5fwDpbOufoCwdj4GbU3d1H4vggWqqrKSgzgWXITpTi+33702M+yAFwiPzyjWxlmbaxc6CH
	rYCLq2PHq6o1GRLm5FxCAjELLe67gDPK0yA0yjr5X6UN8d3UNuqSl7LWD+FId7R6OrSRkJjlwrq
	Jqtx5JGLcGp1O9eY8csv8vFKjesh2nL60awzDqxOHhdxv+paa40AkSj3c0UgSmYwfrldCS+eF5g
	ogQ8FYvTi6p63KP/fLC0KBrOGbhrSWQ7UGGue0rMKZKlUU00PO6ySd0MX9Cyhl+l/UUl9KAD+lj
	x0kJtiIaN8PECC5SkWFCtUMVE14z/OsJH8QtU9OGs4UFC8Qi+7WG5RrBSEFYpK5TczlKiGmTsQD
	aXRK0pieLWZweoFY+4/72zb/pT8mZJ9O18bzeIfKZCcJXob+josXn2hwiGszx+PSE1j4wCSTEFh
	U5fZdnk/GWbdFvSDyMbdH/VoyztySQUNIw==
X-Received: by 2002:a17:907:660a:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c599c739334mr68127666b.35.1797679653034;
        Sat, 19 Dec 2026 03:27:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 1/3] net: bridge: fill a forward path only to a port that forwards
Date: Sat, 19 Dec 2026 12:27:28 +0100
Message-ID: <20261219112730.2589380-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219112730.2589380-1-julius@bairaktaris.de>
References: <20261219112730.2589380-1-julius@bairaktaris.de>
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

br_fill_forward_path() resolves the destination port from the fdb and
checks only that the vlan exists on it. A port in STP blocking, learning
or disabled state, or an MST vlan that is not forwarding on it, still
gets a path, so the flowtable transmits straight to a port the bridge
itself does not deliver to (should_deliver()).

Add br_port_forwards(), the port and vlan part of should_deliver(), and
fill a path only to a port it accepts.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/bridge/br_device.c  |  2 +-
 net/bridge/br_forward.c | 26 ++++++++++++++++++++++++++
 net/bridge/br_private.h |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59a4d4..f5860e88dbe95 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -402,7 +402,7 @@ static int br_fill_forward_path(struct net_device_path_ctx *ctx,
 		return -1;
 
 	dst = br_fdb_dst_port(f);
-	if (!dst)
+	if (!dst || !br_port_forwards(dst, path->bridge.vlan_id))
 		return -1;
 
 	if (br_vlan_fill_forward_path_mode(br, dst, path))
diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e63495548c..3015b28905bd4 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -31,6 +31,32 @@ static bool should_deliver_vlan(const struct br_fwd_dst *fwd,
 	return br_allowed_egress(nbp_vlan_group_rcu(fwd->port), skb);
 }
 
+/**
+ * br_port_forwards - whether a bridge port forwards a frame in a vlan
+ * @p: the destination port
+ * @vid: the vlan of the frame, 0 without vlan filtering
+ *
+ * The port and vlan part of should_deliver(), for a frame filtered at input.
+ * Called under RCU.
+ *
+ * Return: true if @p forwards a frame in @vid.
+ */
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid)
+{
+	struct net_bridge_vlan *v;
+
+	if (!br_mst_is_enabled(p) && p->state != BR_STATE_FORWARDING)
+		return false;
+
+	if (!br_opt_get(p->br, BROPT_VLAN_ENABLED))
+		return !vid;
+
+	v = br_vlan_find(nbp_vlan_group_rcu(p), vid);
+
+	return v && br_vlan_should_use(v) &&
+	       br_vlan_state_allowed(br_vlan_get_state(v), false);
+}
+
 /* Don't forward packets to originating port or forwarding disabled */
 static __always_inline bool should_deliver(const struct br_fwd_dst *fwd,
 					   const struct sk_buff *skb)
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 4125289f72648..6e184fdf0f552 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1054,6 +1054,7 @@ int br_dev_queue_push_xmit(struct net *net, struct sock *sk, struct sk_buff *skb
 void br_forward(struct net_bridge_dst dst, struct sk_buff *skb,
 		bool local_rcv, bool local_orig);
 int br_forward_finish(struct net *net, struct sock *sk, struct sk_buff *skb);
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid);
 void br_flood(struct net_bridge *br, struct net_bridge_vlan *v,
 	      struct sk_buff *skb, enum br_pkt_type pkt_type,
 	      bool local_rcv, bool local_orig);
-- 
2.53.0

