Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621595;
	b=twO+lZpTXRWCzY1Mh8EVigXNATjE2cyZDKJAW5TtI8cr205Q9VdFjz6zMhaEPIIqjxbe
	 fwF99SDA8OjOhGyZtY0YtyPOBTKZWoZyphJLv4GXfr/pWN4A0aWJwmFba85kyRvBo55G/
	 xvlCpqQjnW32+/V3jnSThEsd5EylYZ4f38RsT9eNK0cCKDIVZWnuMVyU50t8uk8Lpk1HE
	 ZkjyIuqSTo/gEiNou1ptW2Vq5aFqOenWNXeM5CIa1yBTl+IyFfoSrZ+9tje2siBIoEexZ
	 h5rRnpJ5pIBRQSKFnJ7PyVN7u3UVz2dPn1htz3dDyAiSHatQLqaygC7E+d+KC8YU+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
	b=ABpds6AVurbH8Ap/MCXWU/8elMu3nYMsk8gAd43TWJEGl9egcV2qDDiBoYitsj/xPe3S
	 DPj8rST6ElxEF4HjhOC1e3eIMsxi63XqYkITRoWF9v/ykc29pjWZJ4iARDXFz2EDNHf0m
	 oyahMQuNAvdYCTvnrfxMiwVY2/c3z+eZ8Gl03UH/+pN1BJwTaaIl/PBzJqSK5Yff4mEIt
	 0VVCPFzKsar4OATMxhIubMLBIS0URIPIRWeLPRUT2lccjoOXU9h1ZxZfZYVra9d63Y3wt
	 YclmMb8u2mfRWOU19cGLloQv/ZotmUmQMl6ZSOsDK6AOmKGMPvbF5dg2XJ7f0YfF2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6DRyct0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAF5606A6B3
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAF5606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6DRyct0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so24689385e9.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621593; x=1797226393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
        b=J6DRyct0Yl9KHvsx1aW1KNOrqnmosgnk3i6DTKP/Ehwixs+jwAWX0q7BE5USBsJ8Pm
         xv2lXu81pdPCQuCI1EIkzE5UV7jBbyfrFcgkWI93cbkbkcVDGOikTDv9g1rHx4aCb7gH
         ltmJ/5COsuh5k+fl+01MBGqAZ21m5DSoizMWPD0iaj9LLNJHI6FetNhxzstUk0u+BiZo
         4PSJ8H3/GDB4G8MhHP/Xm16NxEWevVud+OrN6dqKKYYJeUDnAWv1hAQmGnrrIjRK73DO
         /jWPzQH97v49HPvvI9FgOzv0VrsjMM3HfKrrBjI1Y4kXPUakrpo+I+inZK3TR9iKYLdK
         YIDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621593; x=1797226393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
        b=z+EGj7jePlLT9rQssgTdTSmEhvAMPEycBk4CNCVJozaNcj1bCgJBntQEqRgApRyddh
         kgUiEnK2jydms9f8VNQQBh4UmOMWpfr82DGSl1nVRJcskE60C4T+vIbWTXRXaEoRE725
         PaVzqUq7cafV22t2M80UE4dHc99GoXXbsKIg8ExCrj9qAhonJ+w1U8AS0uPApBSD7GzX
         XlPdImnLb0LVC5W6AmZo7E9pFddsMuC7NQwwiemyEeuyekrAqwwJkYK2yL+PEETDbfLR
         awNPMdekv8RIerVC9Mpf6exqPB2Fd0qW3NUZMcAK6H/uLrnq+6+BKdWdViDiCftcLfx+
         eP0Q==
X-Gm-Message-State: APuU4Z/+ZNHDy7FcC27QcqA89Ye7weCbA77dDdIxcAjbfcWAfqmKOal9
	Vp/2oHpi/bb4AWJ0LxbOHON6SWrfzLTUV9r4gEH84saw5l7Y7m906HYVDlKff2Qp
X-Gm-Gg: AZFdTZfmggJtHoW2Irb3tzD/uwOldvTcHCHCiDNf39f6IW6zPnmaSt2s9nDA/bDcIoW
	Bn8enTHF4brma5zUQUzi1X7OIV4v2r64v00nZkv+14b2TS+3nf6P6v1VZ2lqHWYkKf9ofWlBr1L
	6No7r4Rdk0JST7JkG2CiwQVckc11FUm72JZ96fTkiwVnbjqXvoM9t1ythIaXFT0EvaCPNUAKl1E
	ARg1HgaiTQtKUwTsSjJuIq58MTIr61OCvj0Pnk2lO/jdYaULFxOvNCfi0QnKTIh8lFdGmTHPUYl
	p8IKWjgcFPCQlsgupKUbvq94VzdI1QfZYHYHuxPfjfqhaFN1joZzllJTBbUyC7S6L/TLbIqC5+k
	yFHnD8CJwpBaSoXTlyPaSfhXX21Dv1J+34An++7fzpjhbpjg9z8DmLviBNtbpQuNQgOqapofjqM
	lbcLgZg6O+uA/qGwMPhmbunEBpN+kw/2t/qDzDAp71XvWsGxYWDGoeP6qFrOAytrQGzFlb8F/ND
	2P59kTTZmfP5amW54biRBnNSUMFnhHpY9cz6jHulK+KQ1Xi444AWh7Ci0LgvZJ4mjOzfKwvU5sQ
	/T7bMvunaFDzASgz3xCqMtq+KK8=
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr120379065e9.29.1796621593280;
        Sun, 06 Dec 2026 21:33:13 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:19::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm21281529f8f.34.2026.12.06.21.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:12 -0800 (PST)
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
Subject: [PATCH net-next v2 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Sun,  6 Dec 2026 21:32:59 -0800
Message-ID: <20261207053305.1619757-6-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores the
mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone.

The test skips if LOCAL_PREFIX_V6 is longer than /120 or the device rejects
the rule.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index fa88014399dd..6d99fe036ae6 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -298,6 +298,38 @@ def police_isolation(cfg):
     _check_unpoliced(got, RATE_MBIT, "other address")
 
 
+def police_dst_prefix(cfg):
+    """
+    Check that a destination prefix rule polices traffic to an address in
+    the prefix and leaves traffic to an address outside it alone.
+    """
+    _setup_clsact(cfg)
+    if _local_prefix(cfg).prefixlen > 120:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 longer than /120")
+    dst = _add_secondary_addr(cfg,
+                              lambda a: int(ipaddress.IPv6Address(a)) & 0x80)
+    rule = f"protocol ipv6 flower dst_ip {dst}/120"
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _check_in_hw(cfg, 10)
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "matching flow")
+    got = _iperf3(cfg, cfg.addr_v["6"], OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "address outside the prefix")
+    if _local_prefix(cfg).prefixlen < 120:
+        # Just outside the /120, for a device that uses a shorter mask
+        near = ipaddress.IPv6Address(int(ipaddress.IPv6Address(dst)) ^ 0x100)
+        if str(near) not in _dev_addrs(cfg):
+            ip(f"-6 addr add {near}/128 dev {cfg.ifname} nodad")
+            defer(ip, f"-6 addr del {near}/128 dev {cfg.ifname}")
+        got = _iperf3(cfg, near, OFFERED_MBIT)
+        _check_unpoliced(got, RATE_MBIT, "address next to the prefix")
+    else:
+        ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -306,7 +338,8 @@ def main() -> None:
                   police_no_leak,
                   link_baseline,
                   police_rate,
-                  police_isolation],
+                  police_isolation,
+                  police_dst_prefix],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

