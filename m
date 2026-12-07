Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621592;
	b=VZAIqPzJFiuvxZ98cWhz7mR4eGzqiUF7ITm1Xgc2jyEn0agSRgMB5IYDKyaEeCnp8w0k
	 pwVgIV7slI9s5Cg2yAfBq9B3mYTAGFPGeu0j+S+b+TLW5PELADGRSrFin1H/BVGFe/ExU
	 46B7V5yyNSjuROPaEZBIqpG1VVJckdDezdnKzl2d2G3T0ppHJsPRjyRco5Ts4xvo3KE2u
	 20Bm9SIDthBDWpxma4fFDEuL9ntlxKcHrqm381bk9t9Uo9JPtNw8cIE0Z6eAS12GDy16A
	 azxduGGTvbIx8lb+Vj2u2V9+bGNVxTo0Hxo04OQwRdVcLlRqjFNyIehH+KrX70zB7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47pIpLtcz9ia0Yzdyy9Fk8dKoAyeCFxNYpzikpedmQk=;
	b=4hl7nD0INDFNFQ0Id4U+h6gyXvg8X/Z1/5BuAGQqPwc4wyToVtlbTdwQH6Bvs4QSwkVX
	 WS5dMfiD+oHwgp5wXUi55ZRrIB2wFwbfMljxNe9BRJzLe+eyc4ZAEEUUlEJGRAtSa6ZYE
	 7Kbwo65yZGaVg3UfaADUYhLqEEdx0Z+4g0h5409h9oKevCoiWpBr7006Gttmt4dtw4y8u
	 GgY0PwWd3gj6MLAfE1aFhjbDVdmJv0dqJnUQH67wIVOGTv52vuiY7D5SXh9tUNTHJAA62
	 zDa4rl0WvLC/KvS6a3+LTSaMXWF7VYgWqIxakJquwFLmOei1n3W5so3MzYL2ON8px0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOpLeiYn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEC3606A699
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEC3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOpLeiYn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso25803395e9.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621591; x=1797226391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47pIpLtcz9ia0Yzdyy9Fk8dKoAyeCFxNYpzikpedmQk=;
        b=nOpLeiYn6ytnlOkc6NrANAvWq6H/VGpEboTGU/FEXlWHvGAvTMuCmRF8ygUxMXOnRq
         at6szMaN6O6GtnveB2IVR9SFhX746g/rHXJ7DlcwLF4DzvawWlypQ5sN11g1v3UufMEC
         tlaiXImOyHk6Uj4SSnp83KwvV2x6wGvoUIvjQuu0oQhYxPToS030/xpXLiEgI4D+x97M
         nQKX5kADd3gulFmohrKQ1Q8TguM7/WU7Gy2j0h2hBJ+jkIT6ZQHo/oa9z92d12Zi0gVz
         zsM2W+kBW0zjECugi5LitAkUnoZkny6J7ND0HSembllO69UgDBcr+hDvzdC82NoZprmu
         BPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621591; x=1797226391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47pIpLtcz9ia0Yzdyy9Fk8dKoAyeCFxNYpzikpedmQk=;
        b=syxr1TUo2LXLfIOvMKNGkOgVV7aSKboeHmG6kCDm18QKdB4tzTcvCreljTpFfvToQp
         QVc6BOcV2Dc6keJyA7Y4LyZ/698WS8jRGSS6obHIiwka/sEgcIeENySnrNqKeRpqeIEm
         thGr71jPULc3Bozm3sHnB6q/eggJ2V9c/02xqjs9z1PxC/3XAYMpcoo4jv/hofIyKTvE
         gV2fKyrt5AsCsQsbYQFzgSaV4UsSVdf6bWgIjQ/NuidH9i74b5M1vVTqevK4e6AsFO/k
         uLdNqZjJNDCfgfwVlvGB/QSrC3BAWOmCGjXmOERqfKXj/WYPcNokeRhj7JKzcDeZob5O
         sWIA==
X-Gm-Message-State: APuU4Z9YBy3n3FYUVfviHt6q5iOL6mt9+Uui75nqBS7rj+LyA7jbMJ9H
	MI9+eynBOH5XrGctubXcunNNjbDrIU5Ngh4kDleEFzwXkKD7VfW4VhCgT31Kxtxw
X-Gm-Gg: AZFdTZc5Tsy5JVVy1JJzlfaeNyynjEa92FoukawhSJrashByHV6tbvJdAoeAd71sswu
	QRYUIl24HFExEHUdUqLxHCAAfCPLT6NucwEkOUjrqH17RozFw8RWP4YdwJIJn9ApE/5qzmeEz7i
	TiyAQlTt/5KHFwirvbEAfvSLymU9aQahx9BgnJ2WwM4IhLl6JN9aVwZyLGhwXx44OMWIuM5C9Ld
	paT2h5ECA7G73Mrt8oNeFOT49SXJcWZsw8/x0WsnuF6XJkNGC4shob0IrXeM6Lx7zl6J9CEn4Ok
	w7RXkRdQao30a4iPG1cIKi+VKxn3bAIE5k4ZedkmNPQRli6a+cKOxMoDAaZtC+3WBmG3hz46ayN
	hULNxM5QBwV7jWQP0InDwB3Iqro8EB9WfEsyP7Ra17jb3BQOoq5z3kwKycSHT+2aA3PN+oBB4fc
	7UqJa5Smhhc8SKMN/6DE5qhG1EFrEySeuQ+3Cab+hqAlVCfEMSYyQSPFHW4Ge3SOLJjnpZ+wsOG
	dk0IlwwHpJJgXIFP3Umtymoku5hEIT/S+493O/FpXHsh25tZzMlUq0kxsr4hMRo7i941tnk4ppb
	2c8FUuwgFtQ6vD1BYT/SzJ57PGIc7hv0codAouYJuSp3gcs=
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr194090355e9.30.1796621590473;
        Sun, 06 Dec 2026 21:33:10 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:d::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm341824195e9.1.2026.12.06.21.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:10 -0800 (PST)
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
Subject: [PATCH net-next v2 03/11] selftests: drv-net: tc_flower_police: Test that rules do not leak
Date: Sun,  6 Dec 2026 21:32:57 -0800
Message-ID: <20261207053305.1619757-4-mohsin.bashr@gmail.com>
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

Drivers often reserve a policer or a classifier entry before they know
whether a rule can be installed. Missing the release on rule removal or on
a failed install leaks the entry, and the device eventually rejects valid
rules. Add police_no_leak to fill the device until it refuses a rule, flush
the rules and verify that it takes the same number again.

The test cannot tell which resource ran out, so it only catches a leak in
the bottleneck resource that limits the number of rules. The test adds at
most 1025 rules, each with its own address from LOCAL_PREFIX_V6, and skips
if the prefix is too small or the device accepts all of them. Some devices
use the action index as the policer slot, so both fills wait for earlier
police actions to be freed. Police actions still present after 5 seconds
skip the test before the first fill and fail it after the flush.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 66 ++++++++++++++++++-
 1 file changed, 64 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index a87db0324b71..1a283e8d0087 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -3,7 +3,9 @@
 """Test HW offload of tc-flower rules with a police action on ingress."""
 
 import ipaddress
-from lib.py import ksft_run, ksft_exit
+import tempfile
+import time
+from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import NetDrvEpEnv
@@ -91,10 +93,70 @@ def offload_flags(cfg):
     _check_in_hw(cfg, 11, expect=False)
 
 
+def _count_filters(cfg):
+    data = tc(f"filter show dev {cfg.ifname} ingress", json=True)
+    return sum(1 for entry in data if "options" in entry)
+
+
+def _scale_fill(cfg, count, force=False):
+    with tempfile.NamedTemporaryFile("w") as tmp:
+        for i in range(count):
+            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
+                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
+                      f"{_police(100)}\n")
+        tmp.flush()
+        res = cmd(f"tc {'-force ' if force else ''}-batch {tmp.name}",
+                  fail=False)
+    if res.ret and "Command failed" not in res.stderr:
+        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
+    return _count_filters(cfg)
+
+
+def _wait_police_freed():
+    for _ in range(50):
+        if not tc("actions list action police", json=True):
+            return True
+        time.sleep(0.1)
+    return False
+
+
+def police_no_leak(cfg):
+    """
+    Fill the device with police rules, flush them, and check that it then
+    takes exactly as many rules again.
+    """
+    _setup_clsact(cfg)
+
+    limit = 1025
+    # Each rule uses its own address, starting with the second one
+    if _local_prefix(cfg).num_addresses <= limit:
+        raise KsftSkipEx(f"LOCAL_PREFIX_V6 too small, need {limit + 1} "
+                         "addresses")
+    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
+    if not _wait_police_freed():
+        raise KsftSkipEx("Police actions present before the test")
+    full = _scale_fill(cfg, limit)
+    if not full:
+        raise KsftSkipEx("Rule not offloaded")
+    if full == limit:
+        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
+    ksft_pr(f"Device full after {full} rules")
+
+    cmd(f"tc filter del dev {cfg.ifname} ingress")
+    left = _count_filters(cfg)
+    if left:
+        raise KsftFailEx(f"{left} rules left after the flush")
+    if not _wait_police_freed():
+        raise KsftFailEx("Police actions still present after 5 s")
+    refill = _scale_fill(cfg, full + 1, force=True)
+    ksft_eq(refill, full, "Rules taken after the flush")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([offload_flags],
+        ksft_run([offload_flags,
+                  police_no_leak],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

