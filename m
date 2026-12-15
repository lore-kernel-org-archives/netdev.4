Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378105;
	b=fsxwy6hOmBtxiwQxOPB7XOla1GKi1JNNlGETCBeWgNr4W4uH0uDXGf+ilYVqN5RhYs9j
	 qYwKD5G3xF6xYcW3wrcSWkRt3GVUHmriyeFhGL6Pk+ypwblFWyIv3Fa9zLFm3Y/51tXyb
	 dhRdwT6rHhZswy0hQCAbFyouQoEytQWGosqXP30qQ5IiXqtVXUXbb6Nn4TRMxSw+NfAug
	 z5mPtCSHS2fZ25d39fxlSdsZyDDniVZ6fvqORYnqlIv+n5DyzA0e/+NBDA0exok19hxCU
	 8qgK+Z952QCVRJ+V5IhU+fS3dUg2Zhx4Ray066/rV7Zm/0geYRORcKWL8jWyNLYxZrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOQLnfl0ugSbh/soYTTOo+c4IhgFQWwFtHlLLiM4ST0=;
	b=ScpZfkQJ9AZBsb7PXG4rN1ubyUFY6kAv/RFYHs38I38h86GxAAa4wx4MBG69bSrFreu2
	 2rSINeW/aJ0Li7h+QN5xvXdwa2vP7uflj/Cp9bXAeK8Tt2zz+DuHRzo9jpN2EMAK7JeeM
	 uiuZuSqa66zTZJk5kF0pTgs2x/p8eIudpjp9mZ6mh0Hg6vx/HO85GkmnMG6bOSr+0BzHd
	 pBViLThWMREC9g1LKP3bzcU76yTASpVrR2xVjv0jR3UlUsMxtVlqiv7YSxzJTIQFZAD/H
	 LDQ/LlesLS5UIU+nmcQo7iEiXVT5PcvGaLPs5GKHENOY7DJPCnDD+55wzB8XtKT8kEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLnVBnlH;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC09606A339
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC09606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLnVBnlH
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5603d476bc8so5370441cf.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378103; x=1797982903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOQLnfl0ugSbh/soYTTOo+c4IhgFQWwFtHlLLiM4ST0=;
        b=SLnVBnlHKOVFwvaAjNtBM+3azQoCbMCwpAnRF2esxZB+VpoflhJCJyp2Q//ibpSIN4
         uy4xT5ZDsu2ovAoWaJ4LVOHqrvmE5SLRssqF1vA3n+vKA5HF3k2DtT4xsxXvwR1x2qVK
         NIwwnzcqPyySVMSmJKxP7Ru6XITWOB9jAz0THen333MmhEMTeibKPxUCOrcJ2BKHGWgO
         Z5dy0t03OWgjTtEI48hjZYnxMs8304Q/pLpfroTqkrGdbtoPZkc3wH3uAIS8SZmXxLwM
         Tqz9WYOA5OSOC8CHWzRGkoqaTryrgzosxG0HbOJWadbQ2jcTKl7Ld0eRMm67/eSde6QA
         vhpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378103; x=1797982903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dOQLnfl0ugSbh/soYTTOo+c4IhgFQWwFtHlLLiM4ST0=;
        b=eBnJH+KkZkNnCU7whA7H2x6Fju48D/NXOW1yxlUd4PcvEzk/mlMQqxeL+q4aOz+AHR
         t9KFR7BF1NQeUweAF5/w8FC+h291TRyzJ5WuaPwpbcAqe+GPM6KOaeaClq3YxMxI/q84
         KwFSicQtsCDfJIJ6pAXr0vvwCYmXRryOlOdxAgOAiLfJ7wMz4J5kK/90VX38wSk24kTD
         rgaiVetTnW4gRWD5u2UeuuH3NG2yi9gyJuvj3RF3cBvzgtoH+4nYYEm22v8qVJEKvUEk
         xxYHKWYsQkOt7IzcXPCXasdhjVGC4Kijdh3AVs2aPeSJ1ZSAmbqpVT6C+dw6VDzZ6VFG
         l2rQ==
X-Gm-Message-State: AB4q+uFUROhYHicHHm619B2vEO2wwEPORpC9RLlXa5p1i1Raifi/9IIp
	Y/ASU728qxGP7julXd7SlqJBPZudP89ftNMM8Lrg1qvwXPbLE2QaFrggUNJy84aL
X-Gm-Gg: AZFdTZcr7TZXbXuiIFLXhgxYQ89thguNmenPy9lBd55cpq5BPjhVD3/gw/djompba/B
	a90KFgVivy+TpH/JQVKqwzP9z8U2B75IrSe3JKkQk6nGnHcOqU36kVtLanfMvS3mczXxKHyXmM+
	eeQtPhJiBJXMdjeDNlYPPONgO0BTGr2j6RYqOFChZkLexzAurygyitYsCNvRajEc5L/+XyVO92R
	Isyjoy5KjgCnub4MWigDcWVIspQmQV1sldax/67STK70anNsOWdlPFul3n/VUEVjlFZjPcUARBY
	h1V/hwtjcuno02KdP9qQDqANnyEm+FYMmYmsspplCx4LXa5nB23+hfzYCDiwnIpBdeOL3THPlOy
	yo2X+xQgxVw/gMZDmdTdXbR5GCtU6LFYsHgWUHxV6BI9k8IhPCciqQYQub7SycYZ0YFC//QYsKi
	vFkyvNPIhIUKoluIKE+vOCe8O92v0fVyrJyyttJ3OUnBIb2YA8TFIYqRhDd+Xd94KubIcd3pn5m
	GWLhAmqIEAgwT3OIaWE+uCD1nRkm3QERGJq8bnIbeW2dAQqB+PCZUXIERgNnPGhYjuXv3E5m/DD
	rbWkM6tO0orPze766q2p90OyEFY=
X-Received: by 2002:a05:622a:a609:b0:560:26b2:8714 with SMTP id d75a77b69052e-5603dd93c1amr17019211cf.24.1797378102800;
        Tue, 15 Dec 2026 15:41:42 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:24::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ee4sm6221871cf.6.2026.12.15.15.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:42 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 02/11] selftests: drv-net: Add tc-flower police offload test
Date: Tue, 15 Dec 2026 15:41:27 -0800
Message-ID: <20261215234136.574254-3-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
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
LOCAL_PREFIX_V6. Tests report XFAIL if the device does not offload the rule
or hw-tc-offload cannot be turned on.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 104 ++++++++++++++++++
 4 files changed, 109 insertions(+), 2 deletions(-)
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
index 000000000000..fb4fe2ec6901
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -0,0 +1,104 @@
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
+        raise KsftXfailEx(f"Rule not offloaded: {err}")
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
+    hw_rule, sw_rule = _ctrl_rule(cfg, 0), _ctrl_rule(cfg, 1)
+    _setup_clsact(cfg)
+    _add_filter(cfg, hw_rule, _police(100), pref=10)
+    _check_in_hw(cfg, 10)
+    # A software-only rule only needs flower and act_police
+    tc(f"filter add dev {cfg.ifname} ingress pref 11 {sw_rule} skip_hw "
+       f"{_police(100)}")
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

