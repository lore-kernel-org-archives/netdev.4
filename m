Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621591;
	b=cM+C5jNDlc0lFOdYQtDMeV0bTM5gfMFtYixiUVvJpasJylgVbmvcZK4O504RAlQJ1iq+
	 Sb62uAmQlZxetjp/OdYLyuEaeovVupWv4GUaF6+nMTApo6vV4sEbRapEYUzmJTM7k7tND
	 vZqkVMjpjcGKIaJhsOCj8EIBSMPuLX1WTlZ9byhiAA2JNO3p2pKPI475wartCxGebcsi7
	 x9k8ahORjBcYIjhfYk4Q76allMVo0jRFRA+IRtbwlV4NbQIisxcZPbF3xkbhN4UTYOyi1
	 CfQJlwyX1T4EzbCOZJlZG8GqtuYIaqwowfy7/C+0Fxa2XPP8AJSSxrppaxb5UYOdl1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dy89z4JJ3aSIduAZHWQGrbv4J81LxFuN3K/zmVh52c8=;
	b=GyshvC4bj6dAPg07MIAXCs+tbd22EUraOzC+P8TKIKVxRABRUMtmkK1leG/XCgOIh1sm
	 g/PYGrUIhp2cgAK5CvJftBE/248SQRdSH50MsUaRWVQfL5jjcp3sOtETOGrcsyLBQxe9F
	 Ks5EZdjzuI4wa0hYEa4X5ZyRSsfJ26Icm7pecV2dF44TURpKXQ6rOGlgXWdrlOXg4Y/jC
	 As43r5qKaMYOASGh1dgrlSWFe3+7jS2CoBbp+nGjX+WqzhfKSqZLAazNf7pzEul21UC7O
	 fY13Mmo1e4Sw2sDcRvk1H53dGrAoYIaFzKQ1IfHqXbZYIr6Ruaf8EPfbMfiGBrMxpeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZLNHeA0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E06606A689
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E06606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZLNHeA0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b467581b98so23485015e9.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621589; x=1797226389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dy89z4JJ3aSIduAZHWQGrbv4J81LxFuN3K/zmVh52c8=;
        b=sZLNHeA0kes4IIyDXRKrN3Zhpr9oao9TUYJi1K9mjjzV0UNzQBqQvA3LDgxjGZ0p9H
         YLHsMRk74VJ2w0CNMt+sH9ggSip3hTpFZrH6/VFIMB46P436TTOQ/mbE8A90E03xvjWs
         BIshVY9cMNq5lY903dKCZkKK4XhWBT0gS9sXDMKJwf1IyUwICMGQ39giFupSfOapFDdH
         LclLBXrUMbm1/GBLIh7pxzUE74rA6uhIm1HUBkhcR5Irfv/Wlv5grfkiSHWWEJds+Q/N
         q0mqkJI3i0OUIfDtaBQxtvjQhQUItNg2tT3fareLihiXxdbByUCZVbnR0b6x4kIVNlvi
         8evg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621589; x=1797226389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dy89z4JJ3aSIduAZHWQGrbv4J81LxFuN3K/zmVh52c8=;
        b=C7/6ub1hOShRKM6iuNaPYtYYGsBR7U25vlmMmQO4piQUjrxRp3CG8+6BjQmM7Ssr5h
         Ke6kfBg+CfXX6b05YBLE8eH38CPD4AVeZC0MV6cveYXs9H1Mq//2Xt/5F+sNXauRUSQm
         c07xWRjuNXzUT+qpJPlSEjJNy2fiatdF+YNGAMumM+/sQGHa8oxbowjFq2TW6q6SF/pW
         yE5fzcgPwYHEcgr1ZeXDFdW3Z0IOjcBj1/FODyubbcWEQr5+bAOlxlZq0Q+rtNblWyU5
         lk3Mr5rBTBIJMiRIELIqY7FwsF1yW3o+6+9ka/MuwsWL/Vk+ZwH46taT6jV1bQbCYRu0
         rQvA==
X-Gm-Message-State: APuU4Z8Ele2J1xBBsk+kylJzlmxUl0D6Q4Mlp0uMQh+5Q1sT09XXNMWM
	pEOT/LgTcY3VVWpBipeFo6Im3jdgEezRXirQgYcq4FGbYoEPBlj1KJzZfg1Mmqe3
X-Gm-Gg: AZFdTZf/stXxwyMXRq5Ceyy5apsuBU+rd1KhhAEkBONR7qrXAQ7D7AifaET1Rm3Nn2y
	vE0S2IPYAnkW+xsLiXKf4+MyFKCm7ywMxS10HZNjbtlQ7sfeydUZPBpOCX+AZqKV2f+HZXzDXmC
	oGGVs9As/w5FEBT7sw6W6wy5Il2N/ZCwQ1RQnzf0ublQWIvOH4iRT5GsAZ3FwAwmmSLZEV0Vh0O
	ehaxhy2yWAcglqpeQx2JlSq04v1qkrTnZscQZQe3/Wx3ywPtbJCmbBp70GZAh3RxQMzfH/zO+38
	1HCTfuMXbDjHbll/+/BBaDMjaT6AR8uW7OuLOlF9bHMxt082KNykiFY93XryuFnGAXcHDNYfCNd
	KBYzvhTpmJoM/zwJVJjZA8jDJRXqT0f5FXEeJ9d9DpVqt3A/Rd8VlgAmrV8zqgMr6u90QW1iPbs
	prNXd/fDWXeXxsXXF+mLb1jwypGCxT9YZYvFaoafMjgapaA2QbpVmJxzQTZQXwmtv8WnU1IBYcQ
	KbA0+jvLXC96Qi4atMD31ej+khCxMDzKf1ng9D1p8TdZu4DaOXU5i1roy4Y6PhOdOItrjn5N30G
	0YZkF6sPPX6TdcHwqfnR1nyK2cg=
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr193183675e9.21.1796621589213;
        Sun, 06 Dec 2026 21:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm385876185e9.6.2026.12.06.21.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:08 -0800 (PST)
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
Subject: [PATCH net-next v2 02/11] selftests: drv-net: Add tc-flower police offload test
Date: Sun,  6 Dec 2026 21:32:56 -0800
Message-ID: <20261207053305.1619757-3-mohsin.bashr@gmail.com>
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

Add tc_flower_police.py to test tc flower police offload, starting with the
offload flags. A skip_sw rule must be reported as in_hw and a skip_hw rule
must not.

The rules match on the destination IPv6 address, so the test needs
LOCAL_PREFIX_V6. Tests skip if the device does not offload the rule and
report XFAIL if hw-tc-offload cannot be turned on.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 103 ++++++++++++++++++
 4 files changed, 108 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py

diff --git a/tools/testing/selftests/drivers/net/hw/Makefile b/tools/testing/selftests/drivers/net/hw/Makefile
index 429cb545a4f0..809d84358d95 100644
--- a/tools/testing/selftests/drivers/net/hw/Makefile
+++ b/tools/testing/selftests/drivers/net/hw/Makefile
@@ -47,6 +47,7 @@ TEST_PROGS = \
 	rss_drv.py \
 	rss_flow_label.py \
 	rss_input_xfrm.py \
+	tc_flower_police.py \
 	tls_hw_offload.py \
 	toeplitz.py \
 	tso.py \
diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index 081155bf7847..f16d22215f09 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -13,8 +13,10 @@ CONFIG_IPV6=y
 CONFIG_IPV6_GRE=y
 CONFIG_IPV6_SIT=y
 CONFIG_IPV6_TUNNEL=y
+CONFIG_NET_ACT_POLICE=y
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_BPF=y
+CONFIG_NET_CLS_FLOWER=y
 CONFIG_NET_DEVMEM=y
 CONFIG_NET_IPGRE=y
 CONFIG_NET_IPGRE_DEMUX=y
diff --git a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
index 4077f5f1a1be..96f2f5659c23 100644
--- a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
+++ b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
@@ -23,7 +23,7 @@ try:
         NlError, RtnlFamily, DevlinkFamily, PSPFamily, Netlink
     from net.lib.py import CmdExitFailure
     from net.lib.py import bkg, cmd, bpftool, bpftrace, defer, ethtool, \
-        fd_read_timeout, ip, rand_port, rand_ports, wait_port_listen, \
+        fd_read_timeout, ip, rand_port, rand_ports, tc, wait_port_listen, \
         wait_file, ctl_file_write, tool
     from net.lib.py import bpf_map_set, bpf_map_dump, bpf_prog_map_ids
     from net.lib.py import KsftSkipEx, KsftFailEx, KsftXfailEx
@@ -40,7 +40,7 @@ try:
                "NlError", "RtnlFamily", "DevlinkFamily", "PSPFamily", "Netlink",
                "CmdExitFailure",
                "bkg", "cmd", "bpftool", "bpftrace", "defer", "ethtool",
-               "fd_read_timeout", "ip", "rand_port", "rand_ports",
+               "fd_read_timeout", "ip", "rand_port", "rand_ports", "tc",
                "wait_port_listen", "wait_file", "ctl_file_write", "tool",
                "bpf_map_set", "bpf_map_dump", "bpf_prog_map_ids",
                "KsftSkipEx", "KsftFailEx", "KsftXfailEx",
diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
new file mode 100755
index 000000000000..a87db0324b71
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -0,0 +1,103 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+"""Test HW offload of tc-flower rules with a police action on ingress."""
+
+import ipaddress
+from lib.py import ksft_run, ksft_exit
+from lib.py import ksft_eq
+from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
+from lib.py import NetDrvEpEnv
+from lib.py import set_ethtool_feat
+from lib.py import cmd, defer, ethtool, tc
+
+
+def _setup_clsact(cfg):
+    feats = ethtool(f"-k {cfg.ifname}", json=True)[0]
+    try:
+        set_ethtool_feat(cfg.ifname, feats, {"hw-tc-offload": True})
+    except CmdExitFailure as ex:
+        raise KsftXfailEx("Cannot turn hw-tc-offload on") from ex
+    res = cmd(f"tc qdisc add dev {cfg.ifname} clsact", fail=False)
+    if res.ret:
+        raise KsftSkipEx(f"Cannot add clsact qdisc: {res.stderr.strip()}")
+    defer(tc, f"qdisc del dev {cfg.ifname} clsact")
+
+
+def _local_prefix(cfg):
+    cfg.require_ipver("6")
+    prefix = cfg.env.get("LOCAL_PREFIX_V6")
+    if not prefix:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 required")
+    net = ipaddress.IPv6Network(prefix, strict=False)
+    if ipaddress.ip_address(cfg.addr_v["6"]) in net:
+        raise KsftSkipEx("LOCAL_V6 must not fall within LOCAL_PREFIX_V6")
+    return net
+
+
+def _police(rate_mbit):
+    return (f"action police rate {rate_mbit}mbit burst 1m "
+            "conform-exceed drop/ok")
+
+
+def _try_filter(cfg, rule, action, pref):
+    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref {pref} handle 1 "
+              f"{rule} skip_sw {action}", fail=False)
+    if res.ret == 0:
+        defer(cmd, f"tc filter del dev {cfg.ifname} ingress pref {pref}",
+              fail=False)
+    return res.ret == 0, res.stderr.strip()
+
+
+def _add_filter(cfg, rule, action, pref):
+    added, err = _try_filter(cfg, rule, action, pref)
+    if not added:
+        raise KsftSkipEx(f"Rule not offloaded: {err}")
+
+
+def _filter_info(cfg, pref):
+    data = tc(f"filter show dev {cfg.ifname} ingress pref {pref}", json=True)
+    for entry in data:
+        if "options" in entry:
+            return entry["options"]
+    return None
+
+
+def _check_in_hw(cfg, pref, expect=True):
+    info = _filter_info(cfg, pref)
+    if info is None:
+        raise KsftFailEx(f"No filter at pref {pref}")
+    ksft_eq(bool(info.get("in_hw")), expect, f"in_hw for pref {pref}: {info}")
+
+
+def _ctrl_rule(cfg, i=0):
+    # The rule sees no traffic, so its address is not added
+    net = _local_prefix(cfg)
+    if i + 1 >= net.num_addresses:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 too small for the control rules")
+    return f"protocol ipv6 flower dst_ip {net[i + 1]}"
+
+
+def offload_flags(cfg):
+    """
+    Check that a skip_sw police rule is offloaded and reported in_hw, and
+    that a skip_hw rule is not.
+    """
+    _setup_clsact(cfg)
+    _add_filter(cfg, _ctrl_rule(cfg, 0), _police(100), pref=10)
+    _check_in_hw(cfg, 10)
+    # A software-only rule only needs flower and act_police
+    tc(f"filter add dev {cfg.ifname} ingress pref 11 {_ctrl_rule(cfg, 1)} "
+       f"skip_hw {_police(100)}")
+    _check_in_hw(cfg, 11, expect=False)
+
+
+def main() -> None:
+    """Ksft boilerplate main."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([offload_flags],
+                 args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

