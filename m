Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621596;
	b=R3JkSoEOeApuZOF2GV7aGQWnJIQwL0g3kr0jkrrVhsyKaTe0YefKPXij18lFMRARRJB0
	 iXu2msVuiKiS8+m0WJbKNbZf67sw+nBPtGF2YAvNgeXAnvTTiOtoU7dcuiyXi1Fu/kg9k
	 +pMU7VhYq2uh5z0DQ89fg7SOi3NNUyB+nCr/sTTAx2lcF5qu1ld70PJb12CU+fJKrhfca
	 FpjxAOFvC+/m7QrYsFMNYtkKEdaAc3eIL6IE9Wi4eQAhsJgFEtHXBEwk06UMQgrARSAJm
	 UdxUXfc9faEsuWsKsdhGKWw7PXuLFVHekiYIwGZ/EJ5fe/kE7tUe6FqXzTJxwAQ4Bww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
	b=YLWWnZw1PpZd9NVgNmoJ8zfpVnmZTbd+d3Oma2I4k17B6f/3uR9I5ZaA/8SzW4q3KOXk
	 XFk4xolx7w9n4MKGMR+vDdnCxNF9TXUFUo1/QUiIZLHhurn4DSW8A6X2CgaAZvzgP7IvJ
	 oFxF5BRGdm2xCCAbV7GNqd9zM3zK2DW5Le65H7Ni36Y+bcjZo8ijpf4bnNCsPaUmjPxT0
	 /kLVNbduV+RzvW/QiDc3NTZIBwqn7BV8ct+09J37wakXAqZSb8+02K2D1yduavR5YPd16
	 3VKlxLSN5sUl/3bzK+bHylls+plyo75PJhU9m+VGnJc4LEYC8khjEZRjvFsvAGIvgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKm7eX7A;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3837A60A260A
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3837A60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKm7eX7A
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2192456f8f.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621595; x=1797226395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
        b=fKm7eX7AHeaB55eYSnUPS+DBiStVWQWXLItx755VDcd4qxgATJtYD9dt8tHiTmuTBx
         HC8J7MZNGaWQoIwzlAmoE1CP2NuJgOwGneocBO81Q/ONAq1HlwMvL0wtYhsNVQxXA3ka
         Qo40Ti8V2Ky9VJOvGasx7JidBi7R27N9CP2Hl8AbEWlSmxaPjpaGXG8LMzE2ko4eYSTN
         Ek5Iinu6O4zyMBOh8rk8nFEsFPlfYnW8mDI36lg6izD4h8vslHJFPgPHNYFuIX3SF1AV
         BHIEBOsDk59lq14703gj4RFwLh/ISiz2UxRhQhf/3LWyrV6uJV9D5Sc3/QwAsYKccGrg
         HPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621595; x=1797226395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
        b=p8rB3f65kAHSvkVtlRqK7G1pODAkpPln9zimN9OjI69ZP3EU4DaxBRgQaNZWHIsnVk
         mI5GllWEfv4Z3jxpzX1GpBAQMizd7oKXCbV2+AVuRjWAK5fgEoQJ4QSVOnAUlDld9jef
         1/mH5MstaGFps8YvvXwrYOSlhOugXpn4kzC7gcKCW9qFMIdaIPI24I9/hx/HYumv+FKx
         JRex5ncw+1KliQMDJMcLxVxY1feJZWoQdhQp3dQeu7MaCUWtA5SvDr2dzyVRBtdu9W54
         2EFPm4mSFsDGrqy26liZELe85fl8tsG8Y8HA5UWyf1OiAiMw11/ul6czAJhWccl9nLgF
         vJ2g==
X-Gm-Message-State: AB4q+uH9F70+KB79ihNPl0ltyg4m1T4rpQ6IZUYewxh/Ir5H8CGQ7Rxl
	Mdl95eRhiOwuck7V54W5SjNAPpW3EGAy/1JhLZkHGUTUR4Mg0yCFKJ75+RSZa48n
X-Gm-Gg: AZFdTZcWqaVpCS54e/1wXXmpqur2PTVPAkR4Xcsko7mJpO8pdKNNHEYh9YNpmzfGF+u
	DMf9/FP2Zr5tP4832Qg0LJdq7HrjoXSCYo8Lc8nu/35nbe5+JOw4fVqdg5x+x6FFDAooY3vQ+y/
	v0TCi0n6m6HDj4vyy65DLj4rStvY6FCgDJtU6MRxGe8GQhFMigM54vtJHo1jRzj3PwM1FMKjo3y
	Qf8c1DPM85TI/SVHhCbitEO8o36aGgp7mf7KXvt9spcYqazslfUw6kxoalcpqDTFMbU2qtI04c+
	g/G7GvHXenZxG6HqLhNHBIPwGYxs+xV45qltJe/J0XjO0WhKIFkhTN7kEHhUm8WZoA+W/hU7tOK
	HEcuULBXmZgwTjmorgqHKza452mDVBQYv+b/6EiVYNnfHtYZ3X5FxGpUrnBf9TjOxk+qYoWS15M
	rbwG3+POJXcF/vM9hTjc7im+XiV65w6yz5rqTOih97vd/Nlox5HkUpEYP78/3huZ0jd5+qiLkz1
	NwdN6jyu6YJRC2OE1enbNJOg4ymNv5ZJMaaCQzIGoEgBPHbMN3sg4qkwyIfc0+J2DSDhy16tUaV
	jHOEHofqAlcjGTWttONEiwUJwQhHuz66/4n0eCDwv735Yjw1gw==
X-Received: by 2002:a05:6000:4207:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4d1e291e169mr17979473f8f.1.1796621594670;
        Sun, 06 Dec 2026 21:33:14 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:13::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm22808797f8f.39.2026.12.06.21.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:14 -0800 (PST)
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
Subject: [PATCH net-next v2 06/11] selftests: drv-net: tc_flower_police: Test police parameters
Date: Sun,  6 Dec 2026 21:33:00 -0800
Message-ID: <20261207053305.1619757-7-mohsin.bashr@gmail.com>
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

act_police supports more than a rate and a burst, and drivers usually
offload only a subset of it. Add police_params to cover the pipe exceed
action, peak rate, overhead and packet rate, and verify that traffic shows
the effect of each option the device accepts. If the device rejects an
option, the test skips. A rejected rule must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 46 +++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 6d99fe036ae6..c1ec94af638c 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -9,6 +9,7 @@ import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
+from lib.py import ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
@@ -68,9 +69,9 @@ def _add_secondary_addr(cfg, want=None):
     return addr
 
 
-def _police(rate_mbit):
+def _police(rate_mbit, extra="", exceed="drop"):
     return (f"action police rate {rate_mbit}mbit burst 1m "
-            "conform-exceed drop/ok")
+            f"conform-exceed {exceed}/ok {extra}")
 
 
 def _try_filter(cfg, rule, action, pref):
@@ -330,6 +331,44 @@ def police_dst_prefix(cfg):
         ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
 
 
+@ksft_variants([
+    KsftNamedVariant("exceed_pipe",
+                     f"{_police(RATE_MBIT, exceed='pipe')} "
+                     f"{_police(RATE_MBIT // 2)}",
+                     RATE_MBIT + RATE_MBIT // 2),
+    KsftNamedVariant("peakrate",
+                     _police(OFFERED_MBIT * 2,
+                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
+                     RATE_MBIT),
+    KsftNamedVariant("overhead",
+                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
+                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
+    KsftNamedVariant("pkts_rate",
+                     "action police pkts_rate 1000 pkts_burst 100 "
+                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
+])
+def police_params(cfg, action, expect):
+    """
+    Check police parameters beyond the rate and burst. A device that
+    offloads the rule must limit the traffic as configured. A device may
+    reject it, and the case is then skipped.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    added, err = _try_filter(cfg, rule, action, pref=10)
+    if added:
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        _check_rate(got, expect, "policed flow")
+        return
+
+    if _filter_info(cfg, 10) is not None:
+        raise KsftFailEx(f"Rejected filter left behind: {err}")
+    reason = err.partition("\n")[0]
+    raise KsftSkipEx(f"Not offloaded: {reason}")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -339,7 +378,8 @@ def main() -> None:
                   link_baseline,
                   police_rate,
                   police_isolation,
-                  police_dst_prefix],
+                  police_dst_prefix,
+                  police_params],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

