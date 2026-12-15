Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378124;
	b=nqv5G4N4lQP1h3CPQVGnpPiwuyJcplPM0JwSUd1lvltyfmOYNcqDThND8TaV499hIaue
	 R7ZcDT6moD3FHrdcqgGFxv/sBjL9NSeSQ5Da+ohCWkXsE/ZWyw8nP6vRL+bkGKtQdLdwF
	 YPeyLEfY6gYVziB1dgpdf0B76v5LOWWeRla7Fopx77SHSHLisLOhLG8vrzOMAk3RDSCnm
	 ZuNmK9AwjYdb1AJkPQXRqnoN4cPsEhp6YydPSdUN9bPMIE+WhzBM4ke/gdgeScFNqtknh
	 asca95+ugo1ILjtPGUHKu4aVVDkXDzdiW4Au6b51Fe4BCfvoZVvY8CVN/f6+NKyVjQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AJjDV3fNPH2uq1zvQP9h8xcjx4kPVzog/2NBFoPJ0Mw=;
	b=xiVGWo/gabpOIRvuMlTOvSK8kZ3wyrEGHaF81IV93aOkENOqrUr3XaCuzbIZ6bH/39i0
	 TN5rky1maLcjS577ObgeqB5PnFyzC+rTE060AcEJ/as1cnVsJky94s14ZCEMIm3NtgilW
	 2EGGy5hheJWhFaZ8DHKmLVNpsxU/VHtjY9kcJk8db7rm9UIydtrNUdAFQfWEp1byWxThu
	 /F4OTUn3WgObTp7fUDOf21GqzWk5pMYn2pCGJiqxYd3jASxHCa8SndPYwScVxeFlsjCwu
	 My6dn3ebGFQcWmtBEdddDspCmD3n94L3Xo07esvxdWkRm11OBxYkH4V2K95LELsQuYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/V2F2QP";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCEC606A6AC
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCEC606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/V2F2QP
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213922de73so16555436d6.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378117; x=1797982917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AJjDV3fNPH2uq1zvQP9h8xcjx4kPVzog/2NBFoPJ0Mw=;
        b=N/V2F2QPMXORzQyeJAt7eTr2rCTYE8SuHmt6EWMqAPSyhtAVhf3hTc0mG0KsaYUDPB
         hRDyeraCNlKQd30VgSqgHk0lvBzyN61kt7X5YLlQsInTuJ8jY7fiWOU1LneXzziwXvK0
         KEJlQ3veeusWV+nRRohc03KiGe077idUmRNxrghrO782nEGs/bjp4OY+FxY2+DqWAnD2
         SHXGxBF83SOWrXXa1AVU6eE3m27a2OzhW0ZPoTDh19IKRGjAIFkZd70PnkLHVgP/Yg5T
         oTVE6QVDfg6hvkElWikqUTRzwExzlBsvZCvrcOxpPtFtNaLljewBm5fA/9C3uVmCslSb
         NEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378117; x=1797982917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AJjDV3fNPH2uq1zvQP9h8xcjx4kPVzog/2NBFoPJ0Mw=;
        b=Y0AZE6GwSI1bdvU+OvG8TcBie9ciug+WXfAK7N5/HLWVU/pJ5xRZxDtUtK7NuEFITi
         oH6zscNpF6ORYmN82VMVBbzF682bCVWWhdrLbOV6kJ7U6hJT9IVGi1N5jL0pb5r8NPF4
         8VzgpSGCvvqqpU7mNGFTnNvu5zBQ1nkh2jmdTNX9WmpWZLcfwhWraxSicyrqiHo+0FXZ
         GiHSrkgv0E7lP7BMooWlfkMeFxotCi0/qiyGmlvRt6peiH6GY9khxWfxZIvke+Sdii6X
         Ub9CcDwakVdu1x3Lm3Mh+ID5jCqQ+O9nXZLzH9LdCx4P4WFBPYezTutpspiJzk+KZF/N
         CmJA==
X-Gm-Message-State: AB4q+uGLAGFHta4eVkMq4bfbdmld1NbPvH4JMTA5EOrlEncC0CXUwmiu
	ZckmImRtEksZ6+JhPm0TSxXZzha8VvmkLR9DK9Vv7HJO8Cj3ODiit39svFSAjTN7
X-Gm-Gg: AZFdTZfI+DKSra/YoIp523gc3sWDlbtuVsPJUKgWzniKMvTyOr1YdIDmh78wSUlZLON
	81cEUhE/bfIn1mcv9Gk828urM4yKNVn3emyVlaN2Dxbirn4Be3qTdNH7a90cLQbNcFfVHhk6jRt
	DOJYhLUkXnVQreq53bk0dcDzaglm4q+WuRvwqiz66D2ZWifi1WHN7+7e8BGg2TM3JMbG1ISIXzs
	QNBmsyEaGlSKpNej7TMpk3Z70wfoW5jlfMZRB91Cc8x9ZUrAluRd9y+mcs5D7gBvA+XFDgFr1vA
	XxWkZPsvTZtFYHxgNiukTujRDQFfB9LgrSIVpLcBeHIv0njp1TOwCqJUUsJZG3m3EoL602be/wY
	BctAq9WyrdqJAuz/LK6OHJfOyzcE1+f4qfGfghCRRcdvU/Mt+yhhiOgW/8NV7hyiFCRuIOQo18+
	WszjPVTvxuTrJVXMh+0k2mtrrILfZ3V8PFAVHWpbWO2rpwkQP1VII1ZfT+qRz20BCgZ2R/SJFO0
	DFWFPZcm+5QGZCIhSog6mXGWSyqH+0Bsmibdp1njdGRrSYvf6o4vgsOL5iBD89/rT7uNtV0D9p2
	5sbMCslIpRxI+eogSunO50xDTA==
X-Received: by 2002:a05:6214:311c:b0:921:c5d5:1e67 with SMTP id 6a1803df08f44-924358b022emr16964536d6.47.1797378117275;
        Tue, 15 Dec 2026 15:41:57 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm5990266d6.20.2026.12.15.15.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:56 -0800 (PST)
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
Subject: [PATCH net-next v3 09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
Date: Tue, 15 Dec 2026 15:41:34 -0800
Message-ID: <20261215234136.574254-10-mohsin.bashr@gmail.com>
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

Changing the channels or RX rings, or taking the link down and up, can be
disruptive to the device. Verify that a policing rule keeps limiting
traffic across each of these, and that a rule added while the link is down
takes effect once it is up.

The ring test doubles the RX ring size, or halves it if doubling would
exceed the maximum. A device that refuses the change is reported as an
expected failure. A device may reject a rule while the link is down, as
long as the rule is gone and does not police traffic once the link is up.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 151 +++++++++++++++++-
 1 file changed, 145 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 2dbe10eb9535..be4f1e204870 100755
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
-from lib.py import rand_ports
+from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
+from lib.py import rand_ports, wait_file
 
 
 RATE_MBIT = 100
@@ -496,9 +496,144 @@ def police_delete(cfg):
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
+        raise KsftXfailEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if not cnt:
+        raise KsftXfailEx("Device does not use combined channels")
+    if cnt > 1:
+        new = cnt - 1
+    elif channels.get("combined-max", 0) > 1:
+        new = 2
+    else:
+        raise KsftXfailEx("Cannot change channel count")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": new})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot change the channel count to {new}: "
+                          f"{ex}") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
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
+        raise KsftXfailEx("ring-get not supported by device") from ex
+    if "rx" not in rings or "rx-max" not in rings:
+        raise KsftXfailEx("Device does not report its RX ring size")
+    cur = rings["rx"]
+    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
+    if not new:
+        raise KsftXfailEx("Cannot change the RX ring size")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    try:
+        cfg.ethnl.rings_set(ehdr | {"rx": new})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot change the RX ring size to {new}: "
+                          f"{ex}") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.rings_set, ehdr | {"rx": cur})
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
+    the link is up. The device may reject the rule instead, as long as it
+    leaves nothing behind.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    # Check that the device offloads the rule while the link is up
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    _link_down(cfg)
+    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _link_up(cfg)
+    if not added:
+        ksft_pr(f"Rule rejected while the link was down: {err}")
+        if _filter_info(cfg, 10) is not None:
+            raise KsftFailEx("Rule rejected while the link was down left "
+                             "behind")
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        _check_unpoliced(got, RATE_MBIT, "rule rejected while down")
+        return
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
@@ -510,7 +645,11 @@ def main() -> None:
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

