Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342753;
	b=YpDwXv5RXg/4I2wGlDjleeyynM0CPBGeY27V/fRIxgRF16ksiMkxRyLkmCyMkl/4MmoX
	 spanZFPc6IX8b6K/GJ6sOuTrqjahfhOxE2vlhSyIjF5jcei6EJ5M28Tqtw+ebobXNynP3
	 D8tZijpj6fQAe1C5tzdw34c8UCUyLYI9tudNxYQXsSIs5PJDuKsWdTAb+GBmtHshb+/WD
	 FXm2vPQTIdfi+4of4K6OrZCGR/ZcNRsH/5y+eDdAfSNlsAHUoiRdkVlDgfioE29e1lE4D
	 C6mjrGBzHC0UqoLpYgJlSJh1JF4xVDmu5eRckf3Ek2C1dUwre5zLxhrBLyOkWMFydLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GPHRmwoxsUixX/T6lLS1lzwDLuBkjzOBvGHbbj2ub3s=;
	b=5b47MEZ9zp8ONF2x8wwqbt2lUZ+QHHZ+gE7N8uE+ZMSReiLtQvUlDuwLtBlTVSKu1k1T
	 zTONx3RzvzvHZpaz+HTj4htXVTSO9Do6wBs0MgD4iJyMDgOIHFsirFWs4l638WtLzN7kR
	 y9dEHhqNYhy6CEcNLX3U8L5ksOZZb+2UITSBGYfNmpyHFjWbXr/V/1+JNgB0lONRf/7ZB
	 D8b6xtJV87MKAtNtk4Xy7xAyFwEBIq/U36mL7VFJi2l/rvmZWBJpwLT2BJ5NneJ+AMEhg
	 Y5RTGpy9WqvzEfQ7oeCsONXOBXeB4VImO1T21+HxIDs/JopN9JZmtsvUUtP967w8/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQtBxad0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3583606A68E
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3583606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQtBxad0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso2238975e9.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342751; x=1796947551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPHRmwoxsUixX/T6lLS1lzwDLuBkjzOBvGHbbj2ub3s=;
        b=XQtBxad0eM4NcI9JYsVbXHnBwSgdxMEKooDXDcfev9xR8m1s6b7J8BFrnY+DGoocMd
         2DygAhL7/ff7oUdatU00V7e/zJ+42HuAdP6C0qivaHhoyr7mvWE4N+awNfqqBzShNbni
         DunPG1l+PencU9lWCyTwIrthoi3QRaV82e0mu5UT+lot2fOPrWyibGMSR+vLyXYF1xcM
         B3CP09SmbaLTJzQXKGTrmzhE9hRcK7d5ujix0sil+C0kM6sMq4sEcdEWMb8FUsZA86bt
         MODD0ZJmL3pAptPd01M//OGweih1kWZNtEpxQalYorImOtfz3zsUMqxpxrBmzdyUhWDF
         hMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342751; x=1796947551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GPHRmwoxsUixX/T6lLS1lzwDLuBkjzOBvGHbbj2ub3s=;
        b=w3f0Gcm7UdJUO/XeqRK4B4KP94E+HHAHch8s2YdpSw925QVhIp2eH1MRR2lJSK2ZdQ
         3f/+Zcu1fLtJcQRfU9h/t2zwsQEakkZ7Y4C/r7mx7UZdFYWvQ94CnAnWXWnfi15y4TIi
         RDJv7JI9Sq1Gw9V1qDyOvDNF1dBUnTwKsh1LU8s7OjxiEkqPF4gkm3lKMSztZ6CK0R6m
         Eln7dvJjIPNRTtYPIai8N1s16Crr5nt9AXAafxiGS7geBeGolUw/3wLmdjiDpIb4uj54
         ML5eAUOJS0ysMFJ7LU7q/MOs/3Cxd70hKgN1cj6KCnMibGn9qyRhxBab3280S264I/Wp
         Dg4Q==
X-Gm-Message-State: APuU4Z/Uir/0W/uWcoHL0gwWIkVab3+IAiINlFshGtakgXeSrH94aOC4
	pOAlvMXMsrV17tsswz9HhX0AIwh5EQOB/omxc0IL3pCRL8ye9WFxbrRCtLAVZKxL
X-Gm-Gg: AZFdTZfJEtJjvOugS4tFBcUq+3Ta4Ged+4Bnoa5BIHiZ5//JsmhNPFFhKxqBzSxCeut
	kUG6L5bQ2+MS7D4gXxhDdiX9FtGcxLeAdbBf0cN8Kq7ecP4DNO4XE6gSE+Swk3voFw7A6eIIqUg
	ctaQFwrL2Mg63ioSYavkLQHpXtQF76CWifoh64FR5xRGbksd4bQWmacKxrNPRLShr1i9GEcIRsl
	VqygSlPKmHD3dPZWzSriWP4z69YcQvgtsF6HzLAl3sQBdjll4iFWQYGB7CxfN5yHAXTica4Ch12
	Sne7q0a4nEeCoLPXlxrRvjHr+9lQfsza7gD2MIZ3FJUmGeZ8Y2eL7Tcp8nOZgVHu46qckIWPwgU
	++3uQ75Ktmqo/LyewPjWF2HBcVAp2Ux1kZaeHifCnjbPpQkZZGUbmYmBIPvBf+0/DP8cHlAYqR6
	fF6q9KNZ8EBIXqjXqxSQZNZd3Gsvdyec/DD+SB4te83kAW52lHpChznQsMMNWN086WdlzljWEb+
	eKlPbZJ/2OAB/pDtqVX+33NP/P/+zZUjmPohJf+WpfeJkw0Sc+4Oo3dm+nnYueZAkU59HPfcyB9
	6o4VcccwNKkhJ2b2x95l7hjPKrrfOh04Hh1Cjs6gmxH7rdak
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr4219095e9.20.1796342751284;
        Thu, 03 Dec 2026 16:05:51 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1a::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm14208235e9.14.2026.12.03.16.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:50 -0800 (PST)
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
Subject: [PATCH net-next 11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
Date: Thu,  3 Dec 2026 16:05:21 -0800
Message-ID: <20261204000521.3396802-12-mohsin.bashr@gmail.com>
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

Containers often get their own RSS context, with an ntuple rule steering
the container address to its queues. Add police_rss_ctx to verify that
the policers of two such containers limit their own traffic at their own
rate once it is steered to their context. The test needs 6 combined
channels, ntuple filters and RSS contexts, and skips otherwise.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index d0315e8bf2b2..d3051dda49ed 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -683,6 +683,70 @@ def police_with_ntuple(cfg, ntuple_first):
     ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
 
 
+def police_rss_ctx(cfg):
+    """
+    Check policing of flows steered to RSS contexts: each flow is limited
+    to its own rate and stays on the queues of its context.
+    """
+    _setup_clsact(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt < 6:
+        if channels.get("combined-max", 0) < 6:
+            raise KsftSkipEx("Need 6 combined channels")
+        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+        try:
+            cfg.ethnl.channels_set(ehdr | {"combined-count": 6})
+        except NlError as ex:
+            raise KsftSkipEx("Cannot set 6 combined channels") from ex
+        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+                  lambda x: x.strip() == "1", deadline=30)
+
+    # Steer all other traffic to the default queues 0 and 1
+    _set_rss_indir(cfg, ehdr, [0, 1])
+    flows = []
+    for i in range(2):
+        queues = [2 + 2 * i, 3 + 2 * i]
+        try:
+            ctx = cfg.ethnl.rss_create_act(ehdr | {"indir": queues})["context"]
+        except NlError as ex:
+            raise KsftSkipEx("RSS context not created") from ex
+        defer(cfg.ethnl.rss_delete_act, ehdr | {"context": ctx})
+
+        dst = _add_secondary_addr(cfg)
+        _add_ntuple(cfg, f"flow-type ip6 dst-ip {dst} context {ctx}")
+
+        rule = f"protocol ipv6 flower dst_ip {dst}"
+        limit = RATE_MBIT // 2 * (i + 1)
+        flows.append((rule, dst, limit, queues))
+
+    _check_baseline_rate(cfg)
+    for i, (rule, _, limit, _) in enumerate(flows):
+        _add_filter(cfg, rule, _police(limit), pref=10 + i)
+
+    for i, (_, dst, limit, queues) in enumerate(flows):
+        other = flows[1 - i][3]
+        before = _rx_queue_pkts(cfg)
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        after = _rx_queue_pkts(cfg)
+        delta = {q: after[q] - before.get(q, 0) for q in after}
+        expected = _expected_pkts(got)
+        _check_rate(got, limit, f"context {i}")
+        ksft_ge(sum(delta.get(q, 0) for q in queues), expected * 0.9,
+                f"Context {i} traffic not on queues {queues}: {delta}")
+        ksft_eq(sum(delta.get(q, 0) for q in other), 0,
+                f"Context {i} traffic on the other context: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -758,6 +822,7 @@ def main() -> None:
                   police_channels,
                   police_ring_size,
                   police_with_ntuple,
+                  police_rss_ctx,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

