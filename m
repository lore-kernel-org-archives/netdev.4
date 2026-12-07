Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621601;
	b=Qns1OPpM31tZOlKpo8xjmVdgR7R1ubrykkHu0foS1d/R8ByV9hJGOfly5gNfEc2wFRE2
	 NWqP8zXkgb47dHeClBpt1ORHHeSWhEjMgNTDkZcCLtzF0D/J4ve1M6s6usWve4RxAyRrO
	 6HYder9WIW8rpn2bIVP9RRriiwMOKCQxcpyuSZJq8foi1WhWTHm/8y0J0ysfURSYTQvUx
	 Z+YvF8+rhq7/xHiwzwfLA/q1QJwp3yP+I35D5NVgDmZnyhqKEkpydBbSpaaZuZ/7dVgx8
	 DJ0nEBMvujzj1uiODRKQ3rYwsqehF39sdsO2od4lYwN6T7M+NlOq4deLKMtC/iPgHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vabgRwjSwoHdhj4FXFtqATkFWvHdpQ9VOLXbzjYnY64=;
	b=glzyiVDzMHcoqPiaPRz7u3xDNPRFlg4MpOshtTGk73uCTP4Bv22OlMJxHZhbp+mOFQds
	 LeLyuCGnvnHIVrMXdHUoX/hG6UjKVdAsO2LlehdHiQfGJ7D5eHko5Qiqi00mX/IfxReJV
	 ropzcQ3fjFIQWoomPRKBrKdDCg/1GkLjL29K2JdfVj8S/bGzluIq396t4BdH+QuGHUH6X
	 8tZ0HqbLbeHdwqbpCMiZv38WUtJ4cKtP7LyasFrjU5atvx3+JTG0xGLqe7V4SBC0BnhDD
	 8vduY5nWAN8QcLNq7wkjCn1xOK2rT+7zU5D/9s1IQA5SbtbyHDhU+5Gq665fjRdT/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTkS5Twh;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC41606A6A0
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC41606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTkS5Twh
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso18576995e9.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621599; x=1797226399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vabgRwjSwoHdhj4FXFtqATkFWvHdpQ9VOLXbzjYnY64=;
        b=pTkS5TwhZTOAKL9/gftYmts2KDscl5o2x7dMQHYrfrTX9WGBXy7n3DF8i7eV/Y5b+l
         /3LiWB7nSkaXgYfS6hifcAbLgTZfmqCjjnMBiknZBA7kGItJUBAIeeEO8hT7vp6pk+HC
         Rl5TjO/awJICLT58Ad12z4iRos6Ub9q/TxRu6psW4fvEsXfBYzw7UCNCPOChkcbIX6oT
         S85Pe8X6P1c81xroslogMYCMuQlkJmgwNu1cCNknhNYo15XmjE78HgI33VGxS7xCsWuh
         gFKoUK8Ty8OzQPNCektn5JeeFHQbGEK3TXWcib1oy1m8xfH8pdNna9Ch9TTQVMhCroEA
         fAow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621599; x=1797226399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vabgRwjSwoHdhj4FXFtqATkFWvHdpQ9VOLXbzjYnY64=;
        b=Xzs6c6er7l+B+nw5XpvB8gU4F5TEhxiRoDSpRzJMbLk1osyiQlv09yph+xJMqhmsrK
         nYmFkUBIFNPPcWXY3ZIZAcMvDUpfLtPpDyQQSxwC8e3Xtk8K2jP0DPp4AZx66rGm/0kF
         b9mijcAkXJzteXhdAy7w8VmJeuzRnNJgRe47skqDQtV3T6VnDVAB/m45M2QesYVSCAKy
         WIxH7LU3ZCXvof1viQmYfoWP+oXaKSF+kyx43TZ9xjCIHi5Bo5JSV825GE4qCtsIX+O8
         OXGX6Nn25QrZ1+h21mNm99X+w0XXKuZ99z4eeVrh0n8zDqpbPtEZekYvIMxz1Yj64zzx
         WEvw==
X-Gm-Message-State: APuU4Z/gHJhu95vIYXF6O0czdwlBeCm6HCR7eOOU3tyHFs4Ya9P49B4e
	46nCjxk3whQw2AXad9PLA8/HVyWCaL0oCjem9OWCOCZsRCJUSc/37kxGJrsdkj8t
X-Gm-Gg: AZFdTZfFMvGYWdR0z5/Z31HdeeJZMQuZuLmqqWRcg400tzpLPfQbrSkKygxv0yQOSSb
	uQB+FUZFSpFQFg6h4XVZpEEcKbs0vwulfNIy+zO12IIwHjlsWVli36ucaPWvB+Bho484cSjoUvx
	yI6XEFeKoLqsTHreMFsP6cudjzOl1F2VGJbvADfsggDw6ab6QZopEw5nU6htaF8JHTmuFwualjQ
	8WVtem2Z7QYFqxKtcuaw3HBVSdhg2ovVztV2zcyDXorn6a27/JfWvl/cWjaUq+vhsSf6h2yNxq8
	DTrGw71dRTja5DRusCPA2hpQ1cDIzyBCtg5pcegfA9eeZUd1o8QOPrDRwlsww2QrH6TdMASLeKl
	XGBQnU3X6+G4Qldi8tolJ3hk+MqSrHEDkckIUN8LjwNNzreqs++8di8no2r4KTufny0bZ85J1jX
	SmjbTXba5QNrqAJt+Kkl8r9IoKkBUktWZ7jrVjjL93oS2QEyveUyzkFuMSxcwYYF01tl95V3DF7
	QIZwWA2bpY1Q2HO80y6H5D//nUBih1GrQ0zDkl6oxQGApuJ5KmUVj16alu8uXGcI3TB+1bD0Hip
	UHpyq5W7xSsDEbyhiWXI5ICduVY=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id 5b1f17b1804b1-4bbfb139c57mr54067415e9.7.1796621598609;
        Sun, 06 Dec 2026 21:33:18 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:5c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm118838455e9.3.2026.12.06.21.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:18 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
Date: Sun,  6 Dec 2026 21:33:03 -0800
Message-ID: <20261207053305.1619757-10-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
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

From: Mohsin Bashir <hmohsin@meta.com>

Changing the channels or RX rings, or taking the link down and up, can be
disruptive to the device. Verify that a policing rule keeps limiting
traffic across each of these, and that a rule added while the link is down
takes effect once it is up.

The ring test doubles the RX ring size, or halves it if doubling would
exceed the maximum. A device that refuses the change is skipped. Rejecting
a rule only while the link is down is a failure.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 146 +++++++++++++++++-
 1 file changed, 140 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index ee58885579f6..f6e966f998d4 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -9,12 +9,12 @@ import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
-from lib.py import ksft_variants, KsftNamedVariant
-from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
-from lib.py import Iperf3Runner, NetDrvEpEnv
+from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
+from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
+from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
 from lib.py import set_ethtool_feat
-from lib.py import cmd, defer, ethtool, ip, tc
-from lib.py import rand_port, rand_ports
+from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
+from lib.py import rand_port, rand_ports, wait_file
 
 
 RATE_MBIT = 100
@@ -490,9 +490,139 @@ def police_delete(cfg):
     _check_unpoliced(got, RATE_MBIT, "after delete")
 
 
+def police_channels(cfg):
+    """
+    Check that a police rule keeps working after the channel count changes.
+    """
+    _setup_clsact(cfg)
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if not cnt:
+        raise KsftSkipEx("Device does not use combined channels")
+    if cnt > 1:
+        new = cnt - 1
+    elif channels.get("combined-max", 0) > 1:
+        new = 2
+    else:
+        raise KsftSkipEx("Cannot change channel count")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": new})
+    except NlError as ex:
+        raise KsftSkipEx(f"Cannot change the channel count to {new}: "
+                         f"{ex}") from ex
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    ksft_eq(cfg.ethnl.channels_get(ehdr)["combined-count"], new,
+            "Combined channel count")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after channel change")
+
+
+def police_ring_size(cfg):
+    """
+    Check that a police rule keeps working after the RX ring size changes.
+    """
+    _setup_clsact(cfg)
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        rings = cfg.ethnl.rings_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("ring-get not supported by device") from ex
+    if "rx" not in rings or "rx-max" not in rings:
+        raise KsftSkipEx("Device does not report its RX ring size")
+    cur = rings["rx"]
+    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
+    if not new:
+        raise KsftSkipEx("Cannot change the RX ring size")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.rings_set, ehdr | {"rx": cur})
+    try:
+        cfg.ethnl.rings_set(ehdr | {"rx": new})
+    except NlError as ex:
+        raise KsftSkipEx(f"Cannot change the RX ring size to {new}: "
+                         f"{ex}") from ex
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    ksft_eq(cfg.ethnl.rings_get(ehdr)["rx"], new, "RX ring size")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after ring resize")
+
+
+def _link_down(cfg):
+    ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
+    ip(f"link set dev {cfg.ifname} down")
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(ip, f"link set dev {cfg.ifname} up")
+
+
+def _link_up(cfg):
+    ip(f"link set dev {cfg.ifname} up")
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    if cmd(f"ping -c 1 -w 10 {cfg.remote_addr_v['6']}", fail=False).ret:
+        raise KsftFailEx("Cannot reach the remote after the link flap")
+
+
+@ksft_disruptive
+def police_link_flap(cfg):
+    """
+    Check that a police rule survives the link going down and up.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    _link_down(cfg)
+    _link_up(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after link flap")
+
+
+@ksft_disruptive
+def police_add_while_down(cfg):
+    """
+    Check that a police rule added while the link is down takes effect once
+    the link is up.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _link_down(cfg)
+    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _link_up(cfg)
+    if not added:
+        if _filter_info(cfg, 10) is not None:
+            raise KsftFailEx("Rule rejected while the link was down left "
+                             "behind")
+        if not _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)[0]:
+            raise KsftSkipEx(f"Rule not offloaded: {err}")
+        raise KsftFailEx(f"Rule rejected while the link was down: {err}")
+    _check_in_hw(cfg, 10)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "added while down")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        cfg.ethnl = EthtoolFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -504,7 +634,11 @@ def main() -> None:
                   police_independent,
                   police_shared_action,
                   police_priority,
-                  police_delete],
+                  police_delete,
+                  police_channels,
+                  police_ring_size,
+                  police_link_flap,
+                  police_add_while_down],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

