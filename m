Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378116;
	b=Vh9dirPNZTsCOxySAoAYVWcWekcE8zE08Yu+AxjwKD4aSg0djjhE4aArtAULqIRGFkxI
	 cCcu2+eYuyL0ivZ3YhFS30aAFG9R44EOUqCUhL88cSbuICUV1IV5sA/m2Yp7nBL6+qUuj
	 EJkJgPCK6+BMx0QOcwUWPmQaGS3l8W9kSFp+uHcuL2MFx3DFdtk2mWhli93Noir7D0k9x
	 swr5cFJ5JSp5rQxPCdkUsYFD18HeTUTao/HDLZe5lkJrAOJOy0NPoHObT5t0MDAFWNIEH
	 HZaBTbfEX/gMTf00JZcnjtLGqFyIwLVItMkNy55VzpU/jAgf8BgsCYW7cMgLKOCsl/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
	b=p/BOrh3ddoSo6D0lFsM/U3a7q1cUYf82h9qPIQO6V8JLzUgAAjCFIjt3ZruQQ0CxTqbo
	 TcicchZ4WEgFCKEr59PbLUmgo1cuKMVO/4iMHtHa8SHPZ5PnMDmdZfuqqFv4Hx87o1dAs
	 8X9niymPFogp8V41iSMxIQVRJvcX6ptd2sFf75lvDv1FTYe5e0/m2ZjEuBPDRVKYBLaRI
	 llVUrWuatbnYvU998c2SFKJ77xcccwmYhk+GWeqRpolo3QLX42YwKN+Z77aAvkFpAI+Bt
	 I6z44TIg6Ew/XiwRm8wgpZR/cV+clGK5MLwwMpLlSSHiwwNrLiRXxFKYOdM/p9fr1sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4afqZ5g;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B0D606A6BF
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B0D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4afqZ5g
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e717f7c9fso13838911cf.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378115; x=1797982915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
        b=D4afqZ5gOgA9jgbhGkahyES9vB9+qWsgOA2Uyks7CQefzejWNSno/SVKvRUeP3BJ2A
         UESMv7GI3RTFq60CoeJu6Ra5E4iK3KFrQ+6IE1QSaV5ugHvDSPW4tf1X8Ao9XRqnDGb7
         48KzON8X35aU8062XaFH3WJsVhnpWCrryUQQ0KlXyaahv4BNARy/p07azOfkLOAYxQ15
         imnE7pBp0Bzu6JtanIDuiCKpjmp+PemeWUgI7ReiPCGgpwQUbsnECqOtORc4WpDZ44GT
         ZM/hbxQSKl7tF4ZwnBW0ZqLybC491h0TW8Hl9iULjGIADID/rw9GUuYhpkxTIsf1zN3C
         sx1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378115; x=1797982915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
        b=X1UQytZfDoqImrphkKb50wLzGpcHTst3KBkXSjPgQXPc7P7uIkPTvwpB4FN9ZGTIhQ
         ju7+YKKFtqM7ZvrdMygZQlx80iyFw5YFMtg1H3m2R0neUMrJ0b1J7lB3hEY2S+Taj8xr
         tIwHRznTVwHz+GateIx3/ijyFsa4qERN0487bCHfJHYdaNA3VS4nnkq2BCpPUp5wkbzc
         7fmTyJWdBtn4Qq4JuUAeoOVN5eM0ea4to7v9gLsNUi27Eb4f3aQND/6uBDuFlQFusif+
         GgPxsnhS6LfvhkR3CKfg9eAFlmd2WXbw4FGJTN9DHwOPBc4ccrO6oJ91T+GPwSe0NEhU
         EFAA==
X-Gm-Message-State: AB4q+uGazMb1ejQlRIjuVLE6D93xwIBfwRYkkxmlh/etw21YbUFH3Onk
	iS/zu07xr0TVJyez6rKH2p1Ndpzpe/WXGbpyGnUEg/4xHC9oU3Hm928ikui6Zkbm
X-Gm-Gg: AZFdTZe07JiHZwqn0SAQ/Gi8SoK2Wuq39bOOiF2nG5wH8EPDQtOZje1IPjotfP+dOKw
	SuFejLT1etbh9Mpo+I6WOrT50NxuDvRjvZ08t1VZCzmy51p/OULJDj9YWvMB6IilHLkbhZ7vDWE
	1BBAOEF6LqOwktEud5avWd1f+6+29HYsRBX5SanUzWwdK1d0rvxKRgL8Ezg0dJgyHrs05H6joxI
	D8gfSQUUh4AF4iLMPjl8MMkqZ/mb/vdg/WKFSGVeQJ1uMll2cYs1tboG3+5kEI7+98GGQnJWGU/
	4RVXHpp3RYCZU0mGwxvuqGGaTb2dj9fp0n11RhNy/p/wKsfTQqaXhpwUOT9s+tbxo2EXSnBgn3k
	+8ooQy2F7dMqpb3R9g/x1BqyfQmAOAmYg76YjtTAsKlRbSoqjNNjDZT/R5e0KP7Hh6D6btUHNAk
	pnJhQMjliUg+wGpsy0TTIDzL7tFs2tLTicpc0JcPr2cVA0mjLFzYQv7uFrb0BJWcALLEcXQIEO6
	sxuvlJq6zSBbq1YLxTcAeni88By1gVQJOGEF6llfVmd5N5il/1TZ2Loz3qJkAfyX/rIY7/oz2QV
	HhxsIe6CGzjRmcSVVBq/YzbdCQ==
X-Received: by 2002:ac8:5d48:0:b0:533:31b5:bec5 with SMTP id d75a77b69052e-5603fe3a196mr4509451cf.17.1797378115106;
        Tue, 15 Dec 2026 15:41:55 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0647sm6032721cf.25.2026.12.15.15.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:54 -0800 (PST)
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
Subject: [PATCH net-next v3 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Tue, 15 Dec 2026 15:41:33 -0800
Message-ID: <20261215234136.574254-9-mohsin.bashr@gmail.com>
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

Removing a policing rule must also remove the rate limit in hardware. Add
police_delete to verify that a flow is no longer limited once its rule is
deleted. _add_filter() takes an optional destination, and then also checks
that the new rule holds traffic to it at the police rate.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 0940a25c29f3..2dbe10eb9535 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -83,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
     return res.ret == 0, res.stderr.strip()
 
 
-def _add_filter(cfg, rule, action, pref):
+def _add_filter(cfg, rule, action, pref, dst=None):
     added, err = _try_filter(cfg, rule, action, pref)
     if not added:
         raise KsftXfailEx(f"Rule not offloaded: {err}")
+    if dst is None:
+        return
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    if not _check_rate(got, RATE_MBIT, f"rule at pref {pref}"):
+        raise KsftFailEx(f"Police rule at pref {pref} not at the "
+                         "expected rate")
 
 
 def _filter_info(cfg, pref):
@@ -475,6 +481,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
     _check_rate(got, expect, "rule with the lower pref")
 
 
+def police_delete(cfg):
+    """
+    Check that deleting a rule removes the limit in hardware.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "after delete")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -488,7 +509,8 @@ def main() -> None:
                   police_params,
                   police_independent,
                   police_shared_action,
-                  police_priority],
+                  police_priority,
+                  police_delete],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

