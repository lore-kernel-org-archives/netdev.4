Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928536;
	b=a8RLp2eZMPLAMds9I9sAg86ICPCIPirg1HIaUEWu7QsFupiATCHiOf657VNqzr+OWOM6
	 1M+geadIt1psd37pgmat2dG1ScFyEGMo1c7u04ipeQ90ZysL7H4P0J/vrj3LIg6uujnHq
	 eilihkWK/Mux0ymctWV9jbgnjLVAsXsLhtlFFa8Ew1G9E4APq0Vtf0uOMtnjh2CFc0CdB
	 uFwp64stNyyQI6A/NBuwZypbeJx2zH44Cbcj/Llqd9SSTFcd5+NQ2J0LeA+AeoOB74mSx
	 mjVBLbJtFyHDt6ChFDcI8m8MBfZkq2ilUULHx0wAoJP472iDe1ckJdKZN4x+0498NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9b6T+S4mqud5f3rMlGHz/uehDxaJ9w3n7QxkwkPkjTA=;
	b=XD+8ufd8mEu3my21ns/C+wlQnXpT7XS3IqCorI3Yl+9CuJWZNdsqYARzlmcJmuTZ0oaC
	 nvGfNjU3dbFgroXmmojm0yU6+9BnyvhQg/aE4VZwyatZ/haxK8GfWo/IOQ50mNch35bFb
	 isWLG6PjG5kUGcElDQPd8cPgJYFlMTkybbxeoayszsG5N6aFucLgQU3BKV6l0mwfQi6sO
	 KkSk3oBR7MIvcYZySutL5kYl5qcbakLi1m73UHSBCSkOLMYM1OmkgSE2ZJ7pGlsYedze1
	 qFGOw3OBsTId5fiERkzucirAbTv7/mJDFqo4qS4i7UL/xUytcSfGapoo2wdNIrTZNxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NPka8r4Q;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D09606A69B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D09606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NPka8r4Q
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so68957a91.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928535; x=1797533335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9b6T+S4mqud5f3rMlGHz/uehDxaJ9w3n7QxkwkPkjTA=;
        b=NPka8r4Q0A7VUA+6SoeOzSRrQcGG9ho5Na0ImBI+PtkKdPVjLS0sjXTHmDnf5xfavh
         RBHXkBuWqzCvp76x5tw1SNmlkCMC/ysjhF4GSICxxdlDPCe1AO+UVXViGomhI2ixW0LL
         DFlU1K8Qiw/E5H6qe1N6PnKSijePBRsRWzfVpeHW8wEwIBUXSrmGmUhqB0u7MiBjry7c
         HN5Qq+yPujCuxUgGBh5Cdtzxubl3stDhiCD+H3w0I20y8eceGRk820V1vMwFE2LezWhr
         OF/y1YzKTFvXoIR2tVTV+FlZVKPKgkvZ29dZd/t4ZPoxYRSJsCMIMquezJz2GotEelZx
         ELAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928535; x=1797533335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9b6T+S4mqud5f3rMlGHz/uehDxaJ9w3n7QxkwkPkjTA=;
        b=PxlJtfMNUmiOlsrCDBXg0Qk389cpVgIofZNM1GQncTh5lL4zaYBW2WLVkFjDn0zbPE
         er6NPUmpE9t1hEXdvi/kXLz64y2p55mludWmDH2TCfWq1nAz4P6+yGMEVB4UKmuMyVPK
         x0WZVGwzIdX0H2TBibUMe1m2p8G5rjCu+Dhd57jb9MLUh23AbOfXF8CLl0F/M4Dfo3Kb
         9fP7ZRxQCrX9K/thEY+rxPMgaqy1lqyMw62Edt9VZZ08TaeBawMMEwbTK/Ykpn2EO9IQ
         D7ITZ5Ik77xZGaHWJR1X5qpSAbxjyxgdfjdXLvSilnlAE2R5rQWWKX1Xywutn0+YKpSS
         YqSw==
X-Gm-Message-State: AB4q+uEV+8/xZpGChi9/z/Qw21OgNAXDZDtLjxJQ5Jv5h686TZ6Bh0/v
	x8EUvoK+hYlZhQG0PnCi/j59d+XQo0YmnzcB//KpzsApW3YsrkgSIKh50SM6Jh9/R0OEBctyazb
	7KV0kD4G8i8ePjFC0lCVx0gvd5+pgsuWifTmw
X-Gm-Gg: AZFdTZcKetilyafAX6DiCMtEpRENt6Ssi/7iM98uWsCaxbJCTjYsqSKLoK4gXGLyVIV
	iqVJJzE7bkBDoT/YwKdZbdGmEDs7I8l+MTruNatsrv2AgYNL68ZF5EVbZKVJxuyNWIjCSOZm6QP
	pFoUvv2tRBe6GuKzo6hakwbkzO0ZCpN7mUj9lYtg5+lK9a+IjDgrJH75kQf7YTKJ4yz50dFChsV
	5KGSWBF44zAo386ptOb0FRSpZMKHmHb8tQ6ck0VdlI5uQ6kxdLvtCxNGDL3zdoIqCwFWCXwC6Ci
	vC3m0FlPqyi5S3AMYKsMvfYjHuN1W2xoAqBgz9oGmUZUVJlXcYDknuL5oMaeFvrKglTjSxBtehr
	E24QYEe/mtIFH/+nwauxa2P1ndxJPD9+uJII=
X-Received: by 2002:a17:90b:3952:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b86f3cadd7mr7198650a91.45.1796928535196;
        Thu, 10 Dec 2026 10:48:55 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c33dfb1sm2052865ad.4.2026.12.10.10.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:55 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 8B30A400B7;
	Thu, 10 Dec 2026 11:48:54 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 88159DCE176; Thu, 10 Dec 2026 11:48:54 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v5 7/8] selftests: net: test TLS fallback after rerouting to an upper device
Date: Thu, 10 Dec 2026 11:46:56 -0700
Message-ID: <20261210184843.1791918-8-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

Reroute an offloaded connection through a macvlan on the same NIC so
the NIC stays up and the socket stays offloaded. Verify that the echo
traverses the macvlan and matches the input. It differs if the NIC
encrypts software fallback output again.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/drivers/net/hw/config |  1 +
 .../drivers/net/hw/tls_hw_offload.py          | 75 ++++++++++++++++++-
 2 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index ee658188670a..dab194fb27ee 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -14,6 +14,7 @@ CONFIG_IPV6=y
 CONFIG_IPV6_GRE=y
 CONFIG_IPV6_SIT=y
 CONFIG_IPV6_TUNNEL=y
+CONFIG_MACVLAN=m
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_BPF=y
 CONFIG_NET_DEVMEM=y
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 9f3f299937a5..75e269effe79 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -23,6 +23,7 @@ from lib.py import (
     NetDrvEpEnv,
     bkg,
     cmd,
+    ctl_file_write,
     defer,
     ethtool,
     ip,
@@ -39,6 +40,10 @@ from lib.py import (
 )
 
 BOND_IFNAME = "tlsbond0"
+MACVLAN_IFNAME = "tlsmv0"
+
+# Second half of the helper's default echo (-n 100, -b 16384).
+RESUMED_ECHO_BYTES = 50 * 16384
 
 BOND_READY_DEADLINE_S = 30
 INFLIGHT_OUTAGE_S = 2
@@ -829,6 +834,73 @@ def test_tls_offload_bond_bounce(cfg, bounce, cap_rto):
     run_tls_test(cfg, pause=bounce, cap_rto=cap_rto)
 
 
+def read_tx_bytes(ifname):
+    """Read the link's 64-bit TX byte counter."""
+    link = ip(f"-s link show dev {ifname}", json=True)[0]
+    return link["stats64"]["tx"]["bytes"]
+
+
+def require_onlink_peer(cfg):
+    """The test's /32 in table main must win without changing the next hop."""
+    peer, local = cfg.remote_addr_v["4"], cfg.addr_v["4"]
+    route = ip(f"-d route get {peer} from {local}", json=True)[0]
+    if route.get("dev") != cfg.ifname or "gateway" in route:
+        raise KsftSkipEx(f"{peer} is not on-link through {cfg.ifname}")
+    if route.get("table", "main") != "main":
+        raise KsftSkipEx(f"{peer} is routed by table {route['table']}, "
+                         f"not main")
+    if ip(f"route show table main exact {peer}/32", json=True):
+        raise KsftSkipEx(f"A host route to {peer} already exists")
+
+
+def setup_macvlan(cfg):
+    """Keep peers from learning the temporary macvlan's MAC for the DUT.
+
+    A static neighbour and arp_ignore suppress ARP on the macvlan. Replies
+    still arrive on the lower NIC, which needs loose reverse-path filtering.
+    """
+    ip(f"link add {MACVLAN_IFNAME} link {cfg.ifname} type macvlan "
+       "mode bridge")
+    defer(ip, f"link del {MACVLAN_IFNAME}")
+    with open(f"/proc/sys/net/ipv4/conf/{MACVLAN_IFNAME}/arp_ignore", "w",
+              encoding="utf-8") as fp:
+        fp.write("1")
+    ctl_file_write(f"/proc/sys/net/ipv4/conf/{cfg.ifname}/rp_filter", 2)
+    ip(f"link set dev {MACVLAN_IFNAME} up")
+    wait_carrier(MACVLAN_IFNAME)
+    ip(f"neigh add {cfg.remote_addr_v['4']} "
+       f"lladdr {cfg.remote_dev['address']} dev {MACVLAN_IFNAME} "
+       "nud permanent")
+
+
+def reroute_macvlan(cfg, _port):
+    """Pin the source address because the macvlan is unnumbered."""
+    peer = cfg.remote_addr_v["4"]
+    ip(f"route add {peer}/32 dev {MACVLAN_IFNAME} src {cfg.addr_v['4']}")
+    defer(ip, f"route del {peer}/32 dev {MACVLAN_IFNAME}")
+    # A ping bound to the macvlan would miss replies arriving on the NIC.
+    route = ip(f"route get {peer} from {cfg.addr_v['4']}", json=True)[0]
+    if route.get("dev") != MACVLAN_IFNAME:
+        raise KsftFailEx(f"{peer} still routed through {route.get('dev')}")
+
+
+@ksft_disruptive
+def test_tls_offload_upper_reroute(cfg):
+    """The NIC must send fallback ciphertext unchanged after the reroute."""
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("Upper device reroute requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+    require_onlink_peer(cfg)
+    setup_macvlan(cfg)
+    before = read_tx_bytes(MACVLAN_IFNAME)
+    run_tls_test(cfg, pause=reroute_macvlan)
+    sent = read_tx_bytes(MACVLAN_IFNAME) - before
+    ksft_ge(sent, RESUMED_ECHO_BYTES,
+            comment=f"resumed echo did not go through {MACVLAN_IFNAME} "
+                    f"({sent} bytes)")
+
+
 def main() -> None:
     """Set up the DUT/peer environment and run the offload test suites."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -838,7 +910,8 @@ def main() -> None:
 
         # Flap the NIC last, so a slow retrain cannot fail later cases.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
-                  test_tls_offload_record_type, test_tls_offload_bond,
+                  test_tls_offload_record_type,
+                  test_tls_offload_upper_reroute, test_tls_offload_bond,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
-- 
2.50.1

