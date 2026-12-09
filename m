Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836851;
	b=Gd/TwOCoy6WnX1ATRiFaErDJDQmChlGSFu6nicFW8WpN9qls+GuSmWEhL7VLrfoiKqZk
	 1Ml4WTSePahAW0XrvQuGr91vFQUpHqaToRI+VCxyOHNMRGXlo/IqwXrREJ4A4k86HdkSZ
	 svxZEHwskxI8mHqoPVK2F7VT/gocSOanxjyhyE5WbhoW0a8ujVT6IHoMixw8bJ0fhNBgR
	 4GUx75e/in/l7UENEn5j4uU5t8sizlwDGCbWMjbBHWaqV+Heaan50mWXtdsw1klo3LrIl
	 Am4UUpRNhRiZjCiZ/TKPMJAmLCZwZGznkjrLHde2rRSVyLMrkvNBLkU+60J+EEPQKEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
	b=J0Wp2xNqoiUWOz2CkSrEegIjxjSe/6OGJ+GeQq32OEPyOtERY4lJRqpA6VhEDkoCaBM8
	 Q1TkEciinxNVoVXEjAUVD3/v5MskX1BEASfBr9oiKfVKN7PB/uB1yhfjBgXJ8/SD1fAsD
	 W83ROLT3LX0Pv1vKDRLaNQtucYx3JIk0vydAK8HeqFfOlHh3ngz/+OfBKYvw+BomZZkJ5
	 yI4Gxpo/LzvOL/ltVoUATPnJucNlU0A+jWWUdxZBJWju4KZhmOMhFrHFAI2JF983XoLg4
	 aNkFQS4mjk4mh8QTP6c8BJXQu+egSc8+vIaKvnBHkuqGDw8A0sdwwBcKuPt3GSq3z6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcGX6Z6;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C68606A682
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C68606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcGX6Z6
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so476762c88.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836849; x=1797441649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
        b=oYcGX6Z678lkWybv0mn6/s7prWOTvpf8sxWokppIP1jxjyLmR6667l/KpCjVRU1ojI
         a60J4SKjc6rJ8KIl69F7D5rNUOZbozDS7NbA9e+LpdcUSf2JjeA5pcFy3E5jMEv0V1ZS
         7xw4v+xAChBl925JhDE9L+Hc55OmSKAbzDmrcB6gRHHj8FIUffcEErepvztWtZHE2FWk
         WtdwErF1qr7h5uPNSpx9KWczKSiqs5ej4JesyV08cTz6G9OqZJamnEONAqFfSrL4tC64
         FaIgRdO9FxpxuGpWnQC9aFKVIt1+PtVEGDX1YKWjg/Cl7pSgW1KiKDrEiWOQRa5EHdeb
         zrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836849; x=1797441649;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
        b=iVQKrRbgJ7PlY4YO07PAVWkj6ZIX7Gs0dePPv/93a55FreOwJ2uMs0p8BiAcQyX9Kp
         8Hc3StHT9oroR4eyfVTIIkJiyzHhODGBjcEt+BygON0Xt5N/XLCk1Rgp5vcWu8cejiHF
         ms3eymJD+yCxID+fUnUp0LoKh1EPC+k8kyUqVigQteZwdQyBaDGgZlsaoAByTUXEDQuX
         dvUqKKAC+R5y7Hup047X7Mh7hWpBcIgBOxWwxDnOvckSh7xdtT2pxD1MEJwmhgAJghXc
         TkC5wU/0N6LXpcdqbuY9oVKC/Z2zm5U4+y7q7EM1mk9JtjWjhe5favCnst3ZxnIwFUtk
         nzlg==
X-Gm-Message-State: AB4q+uFMAt3jLd18gaxnaZmetWrha6G+BMygDLI8Txpb+14142ZvURTB
	38iluYmxSPuIEF6AnAbl8aDJ/9HaPdJMyDI5E0nflJuOBQQalTD/+JF5JCE0A6RD
X-Gm-Gg: AZFdTZcst6+yseIGgFvb7chl0S92oJS+JETXZnRJ1qLIc+XYhQiJ1qI+z5FxJtx6Wng
	vbwRcmxAALx9+2K9GCBqVujzffnOCxmP783jmeR6FFubcOosLs/ehknl8gcuj8ErCKHlP8EicX5
	+tWTG1h85EubAuhmLEVJd8Vc/G2hSyUh9XNpzVOeraNQkzh1PR6Oq8LSvqIIg4m79TDWytzpuJK
	trLddU85eO9dyrIG0Uj3jVs94OrjcB4orviNLV8bJONJp603mHxeWRBaHGDkFxyZ3Bw2AbFw24Y
	epYQBTPcfZEB4oQMsV6mdXOrhlyRJ3cD+oDoPmmuKG1eres6F506kozDMqxb5zLkPYnEZdNisWx
	FhEclZgDpjReAToaGw5uaprZU0ydQYVnyk7/8xLj8dwivmckfhVaPcjO2OcMpP01GonPofkI6HJ
	UHe/LMTGz7B3sUeba85HmUXIJNHFNPnyuCOPOWOpfbCLgdEWKp6U/cNhWaTrkZkixCDK/EVNGdn
	1gFkt9e4VkYvTkxFTRQArLTASuY9xvo1hgy2/j7PJIEiId6i/iyZgSlGUDH7JT0LfbdmUtXNeRb
	rh7O8H0Xa3cv9Auo
X-Received: by 2002:a05:693c:26c3:b0:386:240c:19dd with SMTP id 5a478bee46e88-389bc32f03emr2954493eec.9.1796836849455;
        Wed, 09 Dec 2026 09:20:49 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:67::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm9142055eec.19.2026.12.09.09.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:49 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	bjorn@kernel.org,
	sdf@fomichev.me,
	maciej.fijalkowski@intel.com,
	willemb@google.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 1/4] selftests: drv-net: kperf: support request-response tests
Date: Wed,  9 Dec 2026 09:20:42 -0800
Message-ID: <20261209172046.715934-2-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stanislav Fomichev <sdf@fomichev.me>

Let KperfResult tell the rate of the transactions of request-response
tests and, when the client is asked for them with --time-stats 2, their
latency percentiles and maximum, as seen by the source, which sends the
requests. Request-response tests should run one connection; of more,
the first value kperf reports for each metric is kept.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
v2: https://lore.kernel.org/netdev/20261130174609.314114-1-sdf.kernel@gmail.com/
v1: https://lore.kernel.org/netdev/20261123174120.505808-1-sdf@fomichev.me/
---
 .../selftests/drivers/net/lib/py/kperf.py     | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/lib/py/kperf.py b/tools/testing/selftests/drivers/net/lib/py/kperf.py
index 8ee8c5ba2ff7..3092d3c56b7f 100644
--- a/tools/testing/selftests/drivers/net/lib/py/kperf.py
+++ b/tools/testing/selftests/drivers/net/lib/py/kperf.py
@@ -2,6 +2,8 @@
 
 """Run and parse kperf network performance measurements."""
 
+from __future__ import annotations
+
 import re
 import shlex
 import subprocess
@@ -13,14 +15,29 @@ from lib.py import cmd, ksft_pr, rand_port, wait_port_listen
 
 _SECTION_RE = re.compile(r"==\s+(Source|Target)\b")
 _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
+_RPS_RE = re.compile(r"\b([0-9]+(?:\.[0-9]+)?) RPS\b")
+_LAT_RE = re.compile(
+    r"\b(p25|p50|p90|p99|p999|p9999|max):([0-9]+(?:\.[0-9]+)?)us\b")
 
 
 @dataclass
 class KperfResult:
-    """Aggregate throughput (Gbps) of both endpoints."""
+    """Aggregate throughput (Gbps) of both endpoints. Request-response tests
+    also tell the rate (per second) of the source, which sends the requests,
+    and with --time-stats 2 its latencies (usec). They should run one
+    connection: of more, the first value kperf reports for each is kept.
+    """
 
     source_throughput: float
     target_throughput: float
+    rate: float | None = None
+    p25: float | None = None
+    p50: float | None = None
+    p90: float | None = None
+    p99: float | None = None
+    p999: float | None = None
+    p9999: float | None = None
+    lat_max: float | None = None
 
 
 class KperfRunner:
@@ -133,6 +150,7 @@ _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
     def parse(output):
         """Parse human-readable kperf client output."""
         throughput = {"Source": [], "Target": []}
+        rr = {}
         section = None
 
         for line in output.splitlines():
@@ -149,9 +167,20 @@ _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
                 if (section, direction) in (("Source", "Tx"),
                                              ("Target", "Rx")):
                     throughput[section].append(float(value))
+            if section != "Source":
+                continue
+
+            # Request-response tests run one connection, keep the first
+            # value kperf reports for each metric
+            match = _RPS_RE.search(line)
+            if match:
+                rr.setdefault("rate", float(match.group(1)))
+            for name, value in _LAT_RE.findall(line):
+                key = "lat_max" if name == "max" else name
+                rr.setdefault(key, float(value))
 
         if not all(throughput.values()):
             raise ValueError("incomplete kperf result")
 
         return KperfResult(sum(throughput["Source"]),
-                           sum(throughput["Target"]))
+                           sum(throughput["Target"]), **rr)
-- 
2.53.1-Meta

