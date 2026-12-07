Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621589;
	b=TqFTyZ/BWMeDpzuxQy8JUXaCSePivydQH3qCzoaspLWicSKrvqeUIkjgnHTH09mg2+5T
	 RRtDz3J2OFedBplbLos+T6E4Ryi9lkziNnQxPal2/PZ/jv0GMvEW4X43mwQxkCirE1wTb
	 Z+/dnAr4CFxReX/dzhzPktplwDCWq5j5ksgLA1GSL1Bo2tAlVmBQp/oOo0eza+eEAvGfX
	 8s5riTyulPDQGX01miHtcStsTcIAA7Zv4dweLxL7Ig7Q3t2m1V7eiNYQsgM+yCDUeIpFR
	 wFTb6XJAZVEiOvhiMEvZ4/YKmAo629uX+9X0OMgtn5tSqEaKnFvzXJtRmXcYXEI3zug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
	b=S3k6FHx7txfU651UsAeflPyc1cT6RueTb7D8WVDxaK/8H9DnQuml7uETlL9cquLCLxBV
	 Ljpl6ctT076VWU8mXlWi3WmkNy5xupgHZJjRYMTwAdHXqsK2gw07rceff6QeA7XjS/05i
	 m+JoMCD0j3P95179Gr3d4Z3X8JVhcMy8dFEvRHsj0RxIxA9PT9QXZbmvKm+rvHOW+E783
	 ege3j7yQlrL0BCHoWURjyC5BHsMFeWLO4T3MdI7uonnowJRAuv8cxdMi2d8oGpZyGDuwS
	 t7+mSAWhxbaINbKA4ZViWjgpqfp404/P9TGZ0bMwdNy5KIV/rO6EFjb71MEG7PQUeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKH57ZeR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DEC606A338
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DEC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKH57ZeR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso27165975e9.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621588; x=1797226388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=lKH57ZeR9L7wbuic5Skez5wosBfTlb59UmcmWp1r1NMU7/WqTk6ev9vVWt/yxNaQ9Q
         loGyX4WOJYzBhrZ5/BdVOgNox96VtDVWPPejdGT1OGJp1RHn58iVHQSPfiV2RGG+fmQY
         f1V5u0nNgfn/DaiaSnG2Y8QiLl5rkzhbU66PU1D2FqAmKveGwyHsepQAKIVEzJ1rWpbq
         t5WB+Uq0rVAmxEneqU9WgR3XCdx0TViJl+C9F4DmAd33oYblHHl9yqRoXDNDVNj0mlzu
         xDtUybRN/fkBAtGxVf0CuBcpk88bFxGJ/v2NdYKn8oMRWcRWwbNyiDG/s8F3vSb7r+ui
         8nUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621588; x=1797226388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=iUSujniGpfGPkUOm6mPSNNB3KF/DV8kx5p6ellx+s7bUl/1NflonEnovqMw+WUlXKr
         mMe0WEMyRUTfM3445xRznVEIq2ufFV8RA4MhVhO7768j/L9JPPNdixdqRjQk/Ibba984
         qEva6cL6mMbOjdifxem4+/PDt37tuds0aVF56GouX+fiUo51Sb3QGGK2tPjRgMxw8xxD
         e68DDXQIg04KtwHZOuTgdEOxkmEkkGh7wkQM/b7dC4nwO4c/AnO2LjUH9fMTJMhMRi92
         iKKazVbQsh9UpsgS2eA4RS9Jr2+zrv6q2zuNz+XLks5kSOSNNlQcRSXYbGAw2ds3+LUG
         KrhQ==
X-Gm-Message-State: APuU4Z+xeEF4fr0jLrDz91JGAkO3Y8zvMJeeaIuKIo84enYK3AFHOmlx
	Qjjuz14naIK56m5QgWA8vj8tAZX3sfvl+udYplfLeE1p5c1S0HVB4xvKYq5EfA==
X-Gm-Gg: AZFdTZe3DyFFF+booXRhZfEyQs5x2VN6Pge7MshqLFIQR9fCS+S9T6CZScYDnZvLvKI
	DGQekYSyWpGzZdEngAAGgtzEF3bqF0DktTCzpDH4Nk54N1NXz8ssvQ7M0qXiwLKBhYcL9jF3Lla
	zOf83fW6+SNWcoNG0xICF1wPYlVUc5JG5Yg5fbuFhldQTGzhkHZRw9/lAypaYH6cJt0ii2qB9Gz
	tYcaUUeTI2BYOvjcU/zAQfPTSsMInLRem2S7wvg43j0AOduXXz74HZuv9/FPMN0KtToSalVEZAb
	/ieMycm4+Y9q6UR+qnE1bbRh8ZpupkrT2pBr8txnMjc93+TcPCUaK3ItqwoGS50c3SkHnwTmRS+
	UtfT8MYgCrRQQoEScAjJMl4G8/GC3pvpcr8rWx4IJxY4CnvyAK89RICDm/iE/VVq8zCZlNbY+9l
	MYJN8l5pA+3A52rSxe3mSzGHoVVF2WVgsu54jG9AI++l+5jo7U4Fa7GkBN9qvAm3DYVLFdqwskB
	Kf9SOGjqphjR2VOigiphUmPTfRgZMtfVHtQYW/qEo6pAonE4u0o/gR+I/NV7GNJEqe1Vi4BOfey
	S/lK1mLVgux8Ru80Ls80P0SiKw2QJqMN2t2C08+IgViR4Mzl
X-Received: by 2002:a05:600d:13:b0:4a1:f8cb:7d70 with SMTP id 5b1f17b1804b1-4bbeb8e297amr138421445e9.24.1796621587822;
        Sun, 06 Dec 2026 21:33:07 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:5c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285924sm279793535e9.6.2026.12.06.21.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:07 -0800 (PST)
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
Subject: [PATCH net-next v2 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Sun,  6 Dec 2026 21:32:55 -0800
Message-ID: <20261207053305.1619757-2-mohsin.bashr@gmail.com>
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

Iperf3Runner only runs TCP and reports results on the client. Tests that
rate limit traffic on the receive side need to send UDP at a given rate and
read the per-interval results on the server. Add a json option to
start_server() and udp_mbit, length and omit options to start_client().

The defaults keep the current command lines, so existing users are not
affected. start_server() now also stops the server if it does not start
listening in time.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../selftests/drivers/net/lib/py/load.py      | 49 ++++++++++++++-----
 1 file changed, 36 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/lib/py/load.py b/tools/testing/selftests/drivers/net/lib/py/load.py
index f337b576c4b4..97d91f55e11f 100644
--- a/tools/testing/selftests/drivers/net/lib/py/load.py
+++ b/tools/testing/selftests/drivers/net/lib/py/load.py
@@ -2,7 +2,7 @@
 
 import re
 import time
-import json
+import json as _json
 from dataclasses import dataclass
 
 from lib.py import ksft_pr, cmd, ip, rand_port, wait_port_listen
@@ -26,39 +26,62 @@ class Iperf3Runner:
         self.server_ip = server_ip
         self.client_ip = client_ip
 
-    def _build_server(self):
+    def _build_server(self, json):
         cmdline = f"iperf3 -s -1 -p {self.port}"
         if self.server_ip:
             cmdline += f" -B {self.server_ip}"
+        if json:
+            cmdline += " -J"
         return cmdline
 
-    def _build_client(self, streams, duration, reverse):
+    def _build_client(self, streams, duration, reverse, udp_mbit, length,
+                      omit):
         host = self.env.addr if self.server_ip is None else self.server_ip
         cmdline = f"iperf3 -c {host} -p {self.port} -P {streams} -t {duration} -J"
         if self.client_ip:
             cmdline += f" -B {self.client_ip}"
         if reverse:
             cmdline += " --reverse"
+        if udp_mbit is not None:
+            cmdline += f" -u -b {udp_mbit}M"
+        if length is not None:
+            cmdline += f" -l {length}"
+        if omit:
+            cmdline += f" -O {omit}"
         return cmdline
 
-    def start_server(self):
+    def start_server(self, json=None):
         """
-        Starts an iperf3 server with optional bind IP.
+        Starts an iperf3 server with optional bind IP. With @json the
+        server prints its results as JSON when the client is done,
+        including the bytes it received in each interval, or sent if the
+        client runs with @reverse.
         """
-        cmdline = self._build_server()
+        cmdline = self._build_server(json)
         proc = cmd(cmdline, background=True)
-        wait_port_listen(self.port)
+        try:
+            wait_port_listen(self.port)
+        except Exception:
+            # Do not leave a server behind that waits for a client
+            proc.process(terminate=True, fail=False)
+            raise
         time.sleep(0.1)
         return proc
 
-    def start_client(self, background=False, streams=1, duration=10, reverse=False):
+    def start_client(self, background=False, streams=1, duration=10, reverse=False,
+                     udp_mbit=None, length=None, omit=0):
         """
-        Starts the iperf3 client with the configured options.
+        Starts the iperf3 client with the configured options. TCP is used
+        unless @udp_mbit gives the UDP rate to send at, in Mbit/s. The
+        rate applies to each of the @streams. @length is the read/write
+        buffer size (the UDP payload size) and @omit the number of seconds
+        to run before measuring.
         """
-        cmdline = self._build_client(streams, duration, reverse)
+        cmdline = self._build_client(streams, duration, reverse, udp_mbit,
+                                     length, omit)
         kwargs = {"background": background, "host": self.env.remote}
         if not background:
-            kwargs["timeout"] = duration + 5
+            kwargs["timeout"] = duration + omit + 5
         return cmd(cmdline, **kwargs)
 
     def measure(self, reverse=False):
@@ -73,8 +96,8 @@ class Iperf3Runner:
         if result.ret != 0:
             raise RuntimeError("iperf3 failed to run successfully")
         try:
-            out = json.loads(result.stdout)
-        except json.JSONDecodeError as exc:
+            out = _json.loads(result.stdout)
+        except _json.JSONDecodeError as exc:
             raise ValueError("Failed to parse iperf3 JSON output") from exc
 
         intervals = out.get("intervals", [])
-- 
2.53.1-Meta

