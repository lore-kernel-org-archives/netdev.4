Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378102;
	b=kab5/DiJxmCnKEpa0fPUseorVHonsb0kUWLn4MYt9lC1urrEESiyNmBOz55YeLuu71/v
	 m0YiPPpiGsiEd25MRK2dkzxBWPOgSjPVVjVQ3d7Rbrf2eGHv7yilnK0sqxuB9lxTRqz4f
	 52njgInK7TdbEK8YYOfIJWO5WVEYQDlGEkv3sxRxUxrymUIkiEQgq1pzdrceGoG3qDGFk
	 BlWhH3H/mtoHs6bbXTeCPbg2bQZGoH45+X5JLK6WwQZVbHDBGWhteLfycC7jNps2sCXmW
	 PY4bgDDUk1x02dcXQIQkXPMbKT7Urqcqq3KV2osD5e65hS7NIgOtBHkfDyYZXelvU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
	b=FmrMgMZqJ+/LIjvUOltqFeNtVR5vO6OjoN9wKSUDT9i/4GhvTApwMePgwi1V7Cgo1Qr2
	 eWSo9HUQ0QQbDAQVYczNWCp+dplXjeLyVfWkSkhQF1eCW+RUG/QrBjaw2HlyL2444w4aa
	 wpzSPJ9zA+nV/1pp+F0EhJEbbcMo0F256tux3WVHlIaOM0v+T7t+4UPlaNEbuimRBprbM
	 fV1lTqiz1i/0MpVS0zaFndk7LOytcu19BkDUFOlCnl+bpzNAlwjw1sKvK1O5PjiQVrBJs
	 aSm7UfaUSutmmrqaaDb+sHsY9hxvOFYiuJcisrCCvxsaCHthDeMGZU3bB1dqlmwLwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EePd3H+5;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95538606A337
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95538606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EePd3H+5
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5602618c178so13662821cf.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378100; x=1797982900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=EePd3H+5iCF3HLJnxbnFA0xd7RjfiwBRT01HdBKaNFw7jdNEmk6Y4+7Xwm+WDTGMxF
         7xepYgPZLbenl6ce2zd8j5G2XtkZg5c3IIA+uevn6ONwO2nteHA9Kcfv/UHFVmkzonHa
         NmXIvhhg+QQfJLYEf9sJ4l5I5UJpunB9jjhtKfKsUrOWSGLbdEAf8j675X5AyAWYHdu4
         Niqw8ohaIBC9yL+nIjQ9Jpeihf+v+MMIg0VdeX54Zbhy36GKLBVkkTfcFXsoPGAqMOG9
         zA0AS0qCug3AnGTYpJ4GRpxZuGFz0vrYU0RzdBd4kDXyESjjRbhpowWd0SVl5a4/Af7x
         0dSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378100; x=1797982900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=t4ws87wvjDRXYtEXFxiA8K0Q5Kr0NyA+bEmI4mDUgGnEjhv6bzz80DFI0zGMZNRwJs
         qNNO1WAFQXg/n0FS0rpd+9308LdzdQJ/gFSMAzNFKe9xWlQOFeUS52zHhfh/Nyn2+9vr
         hpupy0vWURBeN1MQg4o36iEjFZZfG/ax8Rn1mOHa+EHFpC6fEd80/tbGKTZgPvK2Qx8D
         fAKWOY0WpHR/A9QGftQqZ5fvVDKhAG+me/DVTXE14mdM+oeRHSpBT145xX1IViZfbPI2
         pgDCqWfYJHkz79ILMu3/rcVTef5x3wjifKRWw5Dv1LBP4Q7ueGarC6CmFXTjswuuAw06
         GgLQ==
X-Gm-Message-State: AB4q+uGiGklFtfpAQVbHq3MPQdg3YQ6fhcmkM+8akLaGdBqRxfzdYZjW
	5xY7y5sz3OGIi0JmJ79eemyEl6c4FbE7qEsBZjhD53gIeWyNDPro7LA8ap3UYARV
X-Gm-Gg: AZFdTZcOQXsPFqVHAEtUI+JJwCB5xKkQ5qbnMrPZ9NRyZXR5cDnupuYlH58ecyRPH2T
	+J0J2bZk9GMkyEXLZA3vpP7xpooyVzi5K923qpn6MWnn2Yar9tHpn2jefGCPNkAeSpm2RtkdeYO
	lV+OLGt/ufESP5TfKI5Tz46Uc1RWjbAcS3GlXR4bKoU/CdCfRnL7ITJm8LmcXLKvPr8yQZi95my
	+txRMOo790wLn6QcihP9txgfOdMehS3/QTx9tqIHmfRrC/ju35whEquuXDJN3f0e2W2pGvHSSP1
	UhXx5Ol6Nh+vVWWnFY69L4t2pQSBDZR9m80+Dcr9t7VNE9smPs+FspLXOnCw952qCMni/ZzAq5R
	BuRfkPvJOYLpzN2Uzge17xNyfZmt7zuTnZtnKK+yRrKg8XISxa9q9uRqKv19+fiwbGxq3FHyMd/
	fAwhbW0GsqeL/Eq+RNRTZkCaHL9s6v2FFc2a3V0zPAOtBODxkPpOZkjPCBxUpALy7/7r1Vp90uk
	bn08icXqT2Q76gT9yhtafvfCpbCo3uRWNegt6ZkV1bQ/t7rdsQHafFjohKuVV3Qj8EQsSVYtd1/
	dLvcSFoRfszUunAZalQCJt2JBR0=
X-Received: by 2002:a05:622a:8595:b0:560:22c8:a175 with SMTP id d75a77b69052e-5603da88c84mr17508551cf.9.1797378100496;
        Tue, 15 Dec 2026 15:41:40 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1f::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm6455431cf.1.2026.12.15.15.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:40 -0800 (PST)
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
Subject: [PATCH net-next v3 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Tue, 15 Dec 2026 15:41:26 -0800
Message-ID: <20261215234136.574254-2-mohsin.bashr@gmail.com>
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

