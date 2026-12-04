Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342748;
	b=bPn8MsDXVnWDqtK1Cj1mjJbqqQJ/G/Hx3YV96a9wB50UxI10JuyMlM4aXsa0RdizgO62
	 NxbYXCFQxUj0GBxaQnHGHjP1LC084xFFaqDolnUAwZp4sk3hBwmnB6WLFLlGensvQv45I
	 iPTcTjsVJXdH1chQzGYRNzqwL8OlUT+wxEHdI4GqG9QQkwwewmetjRq1pBBrh/d+dFZUN
	 qJro/cPoT//RwNezc1n+bSskc0mibzY3d4FTo88ovugoqdnm9D4Yl9TNFAQCc8v10frcD
	 0x5OhkM40FnNTRQmoQnrMBNgub82qk+OyD6Y+s0xNd2Xfx2ta/4f8NeNCA2AJ4AAGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KEXIaBMHWc6hlklcPpjKX4gEgstWoJl/At0Gw3/9xFo=;
	b=jjxIXwMmXS44yCPefvrPEMnV2rhQ3tBmKrMSfspY4AkHEOJewj70lRG0DUEk0YEkdWuj
	 /uDihVkAoOMNYh4UdHihRDNhqXBEVlfwvJUJp6kg7kiliLpuQ7swy8LLZeHl2yHfQObeS
	 KAAsc58koavXuEc8y303IMHAvIWUHwyPZ1ya7w6s1isHxy2733ZUf1ugNnKA9N4ECKMEu
	 QtfALebF0CGx81MX887Kp7jU0JUt2vN0heUpPTz9TiJm/fxo73D/9TjIE8rD6fe6x3qaJ
	 iY78ogaN01ifQTrBOI5AEESKIUpZV9k+3pO5wzBriidU6jYbLdByBIV+osM3pBagPwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la5LAWy6;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9775606A680
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9775606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la5LAWy6
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso2723935e9.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342746; x=1796947546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEXIaBMHWc6hlklcPpjKX4gEgstWoJl/At0Gw3/9xFo=;
        b=la5LAWy6bXI0z49PKF6ByNO7gx5Rm/VnpITIIT+Oy6BGcYBFEOh05fgvwXc2FgR51H
         Jg9cAwQtyba1M5m7DW5tKwPdG8dr6cIIuGISv+Ew4zSahGyO8tzWpk3KaDCjf7YrTeI9
         tadqF09RgpFOQEnwnT9zs23Bld1asmmCiHhBYRF8b4awVREdRugzH3Et/QbuwsSGm+cc
         hxiZJEMUaIczuRZSdeB40BM0l6vyCvWW6ZNtsmW6LY3qumzOctjV09mJh45zKq5ouUw2
         gJE8I3zZFfYBTTB8xaWXikZekmgXFJ5coJ71wEmZV6iVjDljGLmKKxwiB5dFsAULwDRP
         sKuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342746; x=1796947546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEXIaBMHWc6hlklcPpjKX4gEgstWoJl/At0Gw3/9xFo=;
        b=VxLmRLPOocqxOAHJfoey+vf54LmVHu+qbkY55dmkeRowk7wZe+pYLZ9dGINO4pPhvn
         fUMnAsqauALCUPUH1RCe0FJV2+PVWWq1QA8R87WmfBzc3CpcZ5ed19PX9QD/1bhAAbwU
         0RoH56G4yiF8xdsRWUnTVlx9YGbgFi9qO2lbGqO6JoxeUoQ5P3hYnScJ35jcSDAi0T4A
         OJ5gj+lzdayz/wz/17rGz0E0vhHW2je8Ys4pBcKt+NZc2LgohnII8Dv8Lw8qqBE/Vb+F
         5/0LLVxJZSl6vVNoOrC+N9A2Rqys8bJXV9RooqvaliyAX6WxVjVQVGhc1djrVu1cOY0X
         yZtg==
X-Gm-Message-State: APuU4Z9HMS81++WZZL5CR0+1j6u4ISnUB+1N9Ld+O3zvLHHz3QtUXKBs
	A3zJr7zSncvzH9+6J10/w4vePG8cLIoP1zdWeSrJL9GNh9kzBwMGLRGAq4wLoIxu
X-Gm-Gg: AZFdTZdQljRkoSJMqfzEZBf065wBQA9IIM+Q5ozGn/kFWdxDvyWAbprnxPzsnktQpI+
	/Jk1E3YSGHz3Ud97s699YTnuQVmVKsH2O70MIKyZSaF+igq6ZfRhoktrSKT0PWdJFyA3ucLExPE
	5HvzlooqSNceXJtAFdSiE2tX9uxR26in0Xe9kkK9t4dpOYnSAJ3tqGHjlHkfyGYxWYW4frkDDPo
	KYd8KGNuhy5EmSj5xWQ9HmkN/Kv8r5/+ShH8508MmJiadqt5r5qGGKjp1ppINPQ/BSfT99oBGHJ
	Vs+z5lo+Ytf3p9iydOP4VoEOCRDmE9E4G+Ad7gUVmDlP4WLjLVIEBCdJjXkdgcrb1HQJYBITUNw
	dNGgPyogrSo7DW5nvIQ1NcuDbos6xlSh3dSOPklNIGYl9g+5Q35zoQbl92SNsEqCyOXqh83KW3O
	LgkkRM1OQ3kFdsNDb7e8QcuAifdN0qURWwhE48kB+e3oUMmacmpAeln4FDb46AcBSbvnUwaNhzf
	ERdWkZpLiT38GSiAEQEsdHbj0WZBVX96BYnO0P64eb5xopW7KQxdi0vktllz770svztKvya12bY
	bcGOEcHeQPwM+ZwepevQOMHUcm0=
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr4329085e9.30.1796342746233;
        Thu, 03 Dec 2026 16:05:46 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:4a::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6ea33bsm4057015e9.4.2026.12.03.16.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:45 -0800 (PST)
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
Subject: [PATCH net-next 09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
Date: Thu,  3 Dec 2026 16:05:19 -0800
Message-ID: <20261204000521.3396802-10-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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

Changing the channels or RX rings, or taking the link down and up, can
be disruptive to the device. Verify that a policing rule keeps limiting
traffic across each of these, and that a rule added while the link is
down takes effect once it is up.

The ring test doubles the RX ring size, or halves it if doubling would
exceed the maximum. A device that refuses the change is skipped. Rejecting a
rule only while the link is down is a failure.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 146 +++++++++++++++++-
 1 file changed, 140 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 73162c31bd59..368882984411 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -10,12 +10,12 @@ import tempfile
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
@@ -495,9 +495,139 @@ def police_delete(cfg):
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
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
+        cfg.ethnl = EthtoolFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -509,7 +639,11 @@ def main() -> None:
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

