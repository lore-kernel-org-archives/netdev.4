Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342728;
	b=LrCNjDFVbMqgzc4+JFRESBkKefPfOuEfMBVvnLyusFfCVDE/Hg4fj3xEXwhfJAVyM4Hj
	 g45/kmWBEsKFPZsB0Ien/+FRlesPtwrGMKwF6+CC9o09nI9fbsUmhqmeJF0Eh8mxCByrd
	 cAPRklTB4njJRspP/58TtbnO9HGru6iO49eOGMlrZHxcGXmPGlewlXpJhNjaTI2CFwxxl
	 akmIhNf6gKeCNcg8f9/jVslihRWFCBeFbjx0ZVt0bCX3LXpQKzGUX/NS9TrPYiPiPAMlV
	 IOOGGvEKy/nAeoKoBDZMaFehZajgar1uGe+YmoQRdKGf88YwhKxNZlyTFuYUxlWez4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
	b=W7WTFEk/b46kmq3Yaej6DsArlyNGsJnDsnBhmN9+MpmBMpAYmyob5SWJqkpRC7hPfRvx
	 LyMOUkjaYFdN8QXP6CzpNuL1yItyAiMooJdfP4h6+rH5i5oBCYLsTv1UNfmoiQ2H7yjIz
	 tFk7HwSdr45i8BzGfafBKatYFbWHJWQB8fHCCD0g4vHuZv1IVDK8EGhmXmJlGlasPtmaS
	 OVfu8+lfBTuRL1qftinQ/C9kEDDFaLR8HhjM5JQWIsI+spV2xw0YBj0NZOpu186t7vR+e
	 kRNd/mtuQ21Cr9swvbCJnVfAzKTlK0JAKaRvGLPqjXkdP+7yCed+WWKHBWEN1dz7NYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMPBQ6bH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DC8606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMPBQ6bH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb606491faso241975e9.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342727; x=1796947527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
        b=cMPBQ6bHvNH9qMRkvJfobqBaa3p57YNA1AzVJ0me4ATF3VWkHWZfW6Uku/JcKFeNFG
         6OijNkPcvF0TU319oObmBle5JXH1fcQdYSbXHvrAU95r83M8TthdQQa3etu6dRRj3KqB
         aNGXhjnADrdfsCNDUR8eNVRfOQroZ1OEVqolAw3kSKp+PIdCFQAXAYbqrfgzx7DKbQZE
         2rhf14jkbCA1v0+4ijtYXXbYojumw0fpaYzpE35W13OSUGKCYDcBZuvimqRZmYEiB7t6
         T5Sk3HVm5WZMr7CoWDNUr4Z87Gh/EdId3wozN9AHfLULrUZt1j+sKUVMThmkGe6Q6g2V
         cIcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342727; x=1796947527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
        b=HGqfRMJnry57WojW5wpuaCAAtivOVLmULcJx4VXOj0tW5vX/rhh4Z82u8+vvOkHhlB
         QUqQyepzzz+e9BgiFZ0ohPEY1znTMAJBM0/wdIjaiu1Ezhu6vihDlR3qpsdpK7ckAI8H
         KW5aPQgWCrQE+/3HRLKbqZ7sYeYFu8ASXPZLN43VRzo+/wxroRx36txMSb0YSz+x4AXv
         OGTaTaYfZr8haq6CFdlZqHjVYySZK9qfO51ian1hLrY408Idcvbz64IT+mZslCvZTXOF
         feAlNb0+8FtQLHNyDsqGMtEjK8pdUT7wrqkYw4Cdd5J9DBBSUSoye3oAnefQ8qbejrns
         UQTw==
X-Gm-Message-State: APuU4Z9pi1PewT7iOkayTRnxyucyoU2oGnJwFgeUxzZai48O5zBhtDJA
	pKEISj7IYP/PdVjdMdIiCOvtLPej8AV4/MZPJX/EtZftW2UqdwvP6Y8z8NGZeula
X-Gm-Gg: AZFdTZf635V4pxMspoDHblK4zOiyk81UTpvhTfNvvUFXuOM1dc1COwnfxqTQqKXmLcP
	j6lhWf7pzgHwee7SqTvwFOo1f75idee/WvBZOU4fylP0zcyMnTbp69wODo6fr1JifO5j4MDmxzq
	OsmLDh/hZgEC2axhCW0KAIEEIYy6JaFOgmjtvMhPC9/CgrQ6/KLvDL+W2EXbHrkhsldJYAhgsEa
	japJxLuxzBg/kU6ZUX5AGpkMGtfpTsV2/uSh91Xpvx6YLA7h95U5WLk59F40QEk79SrSai3Rd/6
	RrtitbvWWYw2G0f5Tog2VauqcHzTLsvOlaDSVCLPk8COGUjAdIpg/y+0HLQgcan+nrL8D1gubvs
	gxq9pNLDQCfqnrdRXSHlS1HzchSb84PB0Jpt3dy6S8vCLfkBLIfSWrpjPFZlAYgBGbpsILNxFWU
	yPtDsKLmOe0xZxVbLVrYJPW4EDwmmmhsAd/xT7AJTUmiBaOsHBgHpEuDuFd/x6M2K9iyzBrKCvW
	aLOTQO9hfKWidXiLzEt081/zQSk6GL2s0BrCDUAWc9/asV0CKgRTR/SavYwoTkwEWpVqI3s1stp
	njeDXA6ZDmbnEPZhYxRTs0Fhlg==
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr4320185e9.25.1796342726680;
        Thu, 03 Dec 2026 16:05:26 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:7::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm1821987f8f.55.2026.12.03.16.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:25 -0800 (PST)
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
Subject: [PATCH net-next 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Thu,  3 Dec 2026 16:05:11 -0800
Message-ID: <20261204000521.3396802-2-mohsin.bashr@gmail.com>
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

Iperf3Runner only runs TCP and reports results on the client. Tests that
rate limit traffic on the receive side need to send UDP at a given rate
and read the per-interval results on the server. Add a json option to
start_server() and udp_mbit, length and omit options to start_client().

The defaults keep the current command lines, so existing users are not
affected. start_server() now also stops the server if it does not start
listening in time.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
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

