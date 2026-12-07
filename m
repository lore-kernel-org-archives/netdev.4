Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621599;
	b=HYUyIYa+BFBjwKmIS8XqpvQ39DroIlGNw25NMBn0rne68zcdc9xLmnq1wZo4ZCbwT9ES
	 cR7Ve1iH7ZjHLjLmJdNYUcqB6fZ6SjMprui60jZjv99Bdx85+gS8KLlpoMAFhbRFc28ar
	 oQREZ17gGGF7YAv96wcqizp6bnE6y94AxSaMPcRjjQvGNP7T89Jad8qjBfcT718MFu4w4
	 edmRyhk4uSA3OMtlHOdh4KAHI8VgGoFJsCn6vMpMo1r9IH6LxQs0tphlIkRsCTk5Jvb4P
	 J43PpPEueZhlmwK4Q4KVorIR+1Mtb+xodL8a4wZb4U0gnTajGHGa5Xj0vMs8opvXJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
	b=Rbdy6zSxETDg/1owwuAYTsvXAIsci37FVzPfJxSvkRHo1jmNKY+UzXHKwVlnmJtNVyjc
	 Oc3TJDNwyIb/cT2qBtaR7Ow9SIuuvKPTASAIkJI1VKplaT2GnnDG+yfh6asanWlItfjpP
	 9ybZqguR2vGT9GDgo1IKZupJrsjasdVGKp3/Jebl4jhQBOhz+ShRcJEZI+vh/Af03Hz9s
	 tM+bPe1SCpE+03BHUrps1jjdJedJAIt/7mRz1WEXoJKpnNsjbc/HNcNxRA4hJwuxNCdPe
	 v6MKZl77lOA+Ay4tNVB3lynMNFFgTk3FXxUrchnuMuw4sMG5EJXrErasYMeHqNslm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zg4k1G;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D438F60A263E
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D438F60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zg4k1G
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so30526285e9.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621597; x=1797226397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
        b=Y6zg4k1GZtrjCMhefS3gmHKx26OYp09yuzT7yBZYC3oBqliv+wSHlcjMWZAZgPp0c9
         UcqEGuGHtKjsk/0lMwZKMwrmyYOuJNoMJARK4n9yvEBrvNW2iiUJL68BPVZuPMRoHJ7s
         zv6Ah3M8QuGlt7xOFlYvd7drttDDtT82bEFpEPBoTfJDQcnAImE6KMEM1IBW0MNaY2Qc
         hF38EVOm6jrlZCi5AMQ8ql+Cya/W04hQ1g+aixgWx+WitnJx5kjqybrJLTHZYdo6cDx3
         SbqP8O9LOgyfsolk0qrDrYmW4QI8+I3hQK8kM0chnOlvFn3xjn+NzSXP7eWKW8dXRaCe
         2IZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621597; x=1797226397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
        b=ZK+rIddgrZEl643mOz5Zo2L7eAj74ZI3nTtUz7ucCDHc/7lCyd4Oz2il205oFOTOcT
         Q/Qb115WNnH7lqQ5EnCtZyXaWV5sHHcZd157SF+auCSxx3ji6XAuH5ILxrhU08yTrX2B
         02izZv9LgGEB0lnXHK2vMJaqrwTrXRSAEhqsxMc85Oi63I31SoUd/HETQP1z9Q3ry16b
         yIu2201WlCSLHvfPWUVJTG8NC/J2AcfPicERonOHs+A2DgfRwy2lS54+eJM4KWtAIeD4
         w1GFoKhC0JItfj3Cx36THvHwy9WhLbAUmfp29vOviZnLhpIRvygqjvvEl1nOtgnt8jGw
         j/Nw==
X-Gm-Message-State: APuU4Z9N4Ayp8XKPyBvyeBuJXBMrrFVxUHyEL4wB+nGRvVnN4Sebz8T9
	FX9VuDzQwqZZoEnwuE5VOYKRTlCUdYzeh9f2e+e+7JHMVBfPvzWIm5Ip8LD5/1x3
X-Gm-Gg: AZFdTZeb1L1hva13G9Lc/8seRrWhxopP9nk2zLShf79lmJ3u0/5BuMQyoLFD1OH2tEp
	7xMQu1tF13pZ/t3RmXsD0cYtLBtdPoO0WUoRsfxXzJOkkpn5kJUc+JqODFqtC4/F86dqY7RPg5W
	KguUzZwCadEbcr80pd523pai+mD0KDxpUUXGYI9Qw1hEC1lfkBmB86iUnbrGhsBJ99K2lnmbnW6
	IhSKTKwTABIXkk4WU2AXHIp8FZoFg3m/gzal+MOczALmfBnf9er+lU8gd4mLNntjxRKglRuw951
	bn81Y6ksAo+gZsZXvwnacpDGr+kLW03wsUxlFVzUiZhDpQkAR85ylBokWwcrxoPJ9cH850CNCnu
	UozHRs4YRZ5qdnMkNwx89NwPlx+uBNPY2iRPeU/otGeZASYEQ8j+NK4FVUC7vwOq6+fzQ69uwzl
	j7zV0bVW0TfmKggutls9L0T4vqst92gyCTYveM0b2SdgDMsTS5vn8UK1B5dAWk2DB5JdOC4ToCb
	96QBDryR9HFJnok3j66MjapANSnvXfZeLRhQaXnsLE5cNPQ5NYbefOTdbKzP2yX4NvY60zNC9Lj
	BA7+h0H3tPA+ReUsPgIyhkS6QZQ=
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr120380425e9.29.1796621597246;
        Sun, 06 Dec 2026 21:33:17 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:13::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm356925075e9.10.2026.12.06.21.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:16 -0800 (PST)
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
Subject: [PATCH net-next v2 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Sun,  6 Dec 2026 21:33:02 -0800
Message-ID: <20261207053305.1619757-9-mohsin.bashr@gmail.com>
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

Removing a policing rule must also remove the rate limit in hardware. Add
police_delete to verify that a flow is no longer limited once its rule is
deleted.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index c48cb2b69574..ee58885579f6 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -83,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
     return res.ret == 0, res.stderr.strip()
 
 
-def _add_filter(cfg, rule, action, pref):
+def _add_filter(cfg, rule, action, pref, dst=None):
     added, err = _try_filter(cfg, rule, action, pref)
     if not added:
         raise KsftSkipEx(f"Rule not offloaded: {err}")
+    if dst is None:
+        return
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    if not _check_rate(got, RATE_MBIT, f"rule at pref {pref}"):
+        raise KsftFailEx(f"Police rule at pref {pref} not at the "
+                         "expected rate")
 
 
 def _filter_info(cfg, pref):
@@ -469,6 +475,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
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
@@ -482,7 +503,8 @@ def main() -> None:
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

