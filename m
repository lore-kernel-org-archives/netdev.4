Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801291;
	b=dUZNAaGfLTXjHuoH1jnYGqdfWtAmKCmu9b0QiuV5685eLakIsXyIAfHUyLoL9mblsz4M
	 kAq2v08QCR6ax0SEzKOC+Aii/SNQ2GGrGq4LitLvYYmZh3PYsrDgMG0Z1LjUOilhsdfkC
	 irRt0Grxk0wzw6y4Hory5QuGAOi16vWz+XyATPpYHOeECF1T/HDXZ5U1vYUS5kCqXwkbJ
	 EO02HGbh+HPr2nEUuwq1GIc4HqNWxJVWEy/gbfBPOmYhUOhnFYR2vB1lAtoYu0FWunEyf
	 XZj6Rn1jdmLh7Qm+I3f1rJu8djB7jYjU9a/m1PmYt3k1YHE1hV+n9pAQOIr7wAp9GWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WeFWbQCsy70U3RwEYltnlg2r6FYO3zNgU82V+W3zTPA=;
	b=5LI2cjECywB+vuTsIxqBqBJ5Ixxzn4Krf6ahixhd/SHSFAT+N6QlDREtYZry8u2WDj3H
	 Ra1DH3v0WRyAwT5DO9tBCCIP3Zdir9XhJsu80c388Lrtz603K0me70ARjgz5s6j+P6Rgq
	 45UNgV139yXiCjqkTgHkVzERFsHvMVYZT9TyDTizBnfVpJni9iT1MGzEwlCBIRIU6LUmT
	 ecCWFL4RqBZs4mzgA9GHbbu14vA57IWyXOQibXOJaeEVN5/dCdOcEdDmMFm395qDTdk6y
	 sGi06VNioQaOa2cDsIR2/RTP5KX5CNIqrY9/gYNQLXrtKvYzB+PxRzPLzIlho7Ivmgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HNgOM5Ou;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03503606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03503606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HNgOM5Ou
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0558afebeso600531b3a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796801290; x=1797406090; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WeFWbQCsy70U3RwEYltnlg2r6FYO3zNgU82V+W3zTPA=;
        b=HNgOM5Ou+aRB0X0hfUkdVhM0QLU5KDnq8P47AJLAgob0h85Dt19OGQYawBneYzcNF4
         9jf15DLwELgFEvZAckSumMTsvbr3mf3ScdDs3xxsrv1v1wOwG2bKJvCarELDhE94ynCt
         CxbzPRKKWCSNsjkt5mRpv1/EI52RsbXZ2MAbX1xjzEi0t/L7aJYjAl02sgiuDvPxFnAW
         q0qLX8zu0K3Vay8YE2b3IEONcnOYub2A1pzcd3KQLQpBSHoAVDOKzrwPzXppmIzVwAqC
         nLr0q/0VrvF2IlX9TaN+pqNnXGX3+1hs8obgBsvtphKNanJPNaTMMcxkqjVmlyUEy0CK
         v7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801290; x=1797406090;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeFWbQCsy70U3RwEYltnlg2r6FYO3zNgU82V+W3zTPA=;
        b=fOzaIqvlJLv5Dp4xsaboumGs8Iu1WceAEu6MO1X4V0LCi0RMNv7mA+h5eCRbtMWOJO
         sppTSYdpu3v+baWb2RGz7aeSoZVGAwu6uFmxp6fa0AT6xHS1ylGLg1t/hDEWE2PGFydH
         /z9A3hJJ+8wUwVzngRhmxfyoOciksUgBhpFOpoM/TfKC5fxoPYi5fZ8Q/aXhK3amg8H5
         5GBfrBQrrWGEbFvr4NbI5pTKhLGNc/iglDjyxapFjEY10w5Fkh+eCo7hEM/Tjz4Tnc/k
         DS1CSggYQp/hmJPQdXaICb3KO07UaGPLmocJKqwSwpFCsFtTFuR5eU61eByO0PZZh3KJ
         Dc1w==
X-Forwarded-Encrypted: i=1; AL+hErGCP2darHPGXEu4+cBqo1QUwDqUZoomRKhN8MFmZ1VgDROvsefvWygUgOYcMlVrJWEW7MWq6h4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbkag08agYaTFT2THoRpB3P5j3/OpgUlqj86Q3f5vLudmejroT
	yTxL0CqDYl15JeueQQC8ZX42hMxVxMZkq0PN3iO3rbavsUS9es4X1QrKBxIHah4pc0KunTDpfA9
	z1aIONMhYDK++PIq69fOBHYlb+A==
X-Received: from pfbhu51.prod.google.com ([2002:a05:6a00:69b3:b0:8e2:54c:98a8])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:27a0:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8e4ff0fb7d0mr2365975b3a.16.1796801289946;
 Tue, 08 Dec 2026 23:28:09 -0800 (PST)
Date: Wed,  9 Dec 2026 16:27:57 +0900
In-Reply-To: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072757.564319-3-yuyanghuang@google.com>
Subject: [PATCH net-next 2/2] selftests: net: test address dumps when a device
 goes away
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Put 1000 addresses on dummy1 so an RTM_GETADDR dump takes more than
two rounds. Delete dummy1 between two recv() calls on a raw netlink
socket, while the dump is still in dummy1. Check that the address of
dummy2 is still returned. Test both IPv4 and IPv6.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 tools/testing/selftests/net/rtnetlink.py | 83 ++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/tools/testing/selftests/net/rtnetlink.py b/tools/testing/selftests/net/rtnetlink.py
index 5534ade056a5..0228057bcbee 100755
--- a/tools/testing/selftests/net/rtnetlink.py
+++ b/tools/testing/selftests/net/rtnetlink.py
@@ -1,8 +1,10 @@
 #!/usr/bin/env python3
 # SPDX-License-Identifier: GPL-2.0
 
+import os
 import socket
 import struct
+import tempfile
 import time
 from lib.py import bkg, ip, ksft_exit, ksft_run, ksft_eq, ksft_ge, ksft_true, KsftSkipEx
 from lib.py import ksft_in, ksft_not_in, ksft_not_none
@@ -18,6 +20,12 @@ ETH_TEST_MULTICAST = bytes.fromhex(ETH_TEST_MULTICAST_STR.replace(':', ''))
 ETH_PEER_MULTICAST_STR = '01:00:5e:02:02:02'
 ETH_PEER_MULTICAST = bytes.fromhex(ETH_PEER_MULTICAST_STR.replace(':', ''))
 
+NLMSG_ERROR = 2
+NLMSG_DONE = 3
+RTM_GETADDR = 22
+NLM_F_REQUEST = 0x1
+NLM_F_DUMP = 0x300
+
 
 def _users_for(rtnl: RtnlAddrFamily, family: int, grp: bytes, ifindex: int):
     """Return mc-users for grp on ifindex, or 0 if absent."""
@@ -173,6 +181,80 @@ def dump_mcaddr_l2_check() -> None:
                     "target-netnsid did not dump the peer device")
 
 
+def _dump_addr_ifindexes(family: int, after_round) -> list[int]:
+    """
+    RTM_GETADDR dump on a raw socket, so that after_round() runs between
+    two rounds. Return the ifindex of each address.
+    """
+
+    ifindexes = []
+    with socket.socket(socket.AF_NETLINK, socket.SOCK_RAW,
+                       socket.NETLINK_ROUTE) as sock:
+        sock.send(struct.pack("=LHHLLB3xI", 16 + 8, RTM_GETADDR,
+                              NLM_F_REQUEST | NLM_F_DUMP, 1, 0, family, 0))
+        while True:
+            buf = sock.recv(65536)
+            off = 0
+            while off < len(buf):
+                length, msg_type = struct.unpack_from("=LH", buf, off)
+                if msg_type in (NLMSG_DONE, NLMSG_ERROR):
+                    err = struct.unpack_from("=i", buf, off + 16)[0]
+                    if err < 0:
+                        raise OSError(-err, os.strerror(-err))
+                    return ifindexes
+                # ifa_index of the ifaddrmsg after the 16 byte nlmsghdr
+                ifindexes.append(struct.unpack_from("=I", buf, off + 20)[0])
+                off += (length + 3) & ~3
+            after_round(ifindexes[-1])
+
+
+def _addr_dump_unregister(family: int, addrs: list[str], addr2: str) -> None:
+    with NetNS() as ns, NetNSEnter(str(ns)):
+        ip("link add name dummy1 type dummy")
+        ip("link add name dummy2 type dummy")
+        idx1 = socket.if_nametoindex("dummy1")
+        idx2 = socket.if_nametoindex("dummy2")
+        with tempfile.NamedTemporaryFile("w", encoding="utf-8") as f:
+            f.writelines(f"addr add {addr} dev dummy1\n" for addr in addrs)
+            f.flush()
+            ip(f"-batch {f.name}")
+        ip(f"addr add {addr2} dev dummy2")
+
+        deleted = False
+
+        def del_dummy1(last_ifindex):
+            nonlocal deleted
+            # The next round is queued before recv() returns, so dummy1
+            # needs more addresses than the first two rounds can hold.
+            if last_ifindex == idx1 and not deleted:
+                ip("link del dummy1")
+                deleted = True
+
+        ifindexes = _dump_addr_ifindexes(family, del_dummy1)
+        ksft_true(deleted, "dump did not stop in dummy1")
+        ksft_eq(ifindexes.count(idx2), 1, "dump skipped the dummy2 address")
+
+
+def dump_addr_unregister_check() -> None:
+    """
+    Delete the device an IPv4 address dump stopped in. The dump must still
+    return the address of the next device.
+    """
+
+    addrs = [f"10.1.{i // 256}.{i % 256}/32" for i in range(1000)]
+    _addr_dump_unregister(socket.AF_INET, addrs, "10.2.0.1/24")
+
+
+def dump_addr6_unregister_check() -> None:
+    """
+    Delete the device an IPv6 address dump stopped in. The dump must still
+    return the address of the next device.
+    """
+
+    addrs = [f"2001:db8:1::{i:x}/128 nodad" for i in range(1000)]
+    _addr_dump_unregister(socket.AF_INET6, addrs, "2001:db8:2::1/64 nodad")
+
+
 def ipv4_devconf_notify() -> None:
     """
     Configure an interface and set ipv4-devconf values through netlink
@@ -493,6 +575,7 @@ def ipv6_verify_inter_scope_addr_order() -> None:
 
 def main() -> None:
     ksft_run([dump_mcaddr_check, dump_mcaddr6_check, dump_mcaddr_l2_check,
+              dump_addr_unregister_check, dump_addr6_unregister_check,
               ipv4_devconf_notify,
               ipv6_route_del_reason_expired,
               ipv6_route_del_reason_ra_withdrawn,
-- 
2.56.1.987.g2ec0ab4260-goog

