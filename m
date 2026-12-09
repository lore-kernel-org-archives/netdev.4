Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836855;
	b=W1qBZUqsCakzpVBFSFAG+fmyRwOGyNvnaS3PNRDJc42haLetTYSqzeHSR7xGIWDA4s1H
	 +DVmocOUjhP1mNZlRQXeJAXuBJSqI4pkEjrbDTXJZIn+iQ4zirPtnXKi9EVS+8iuOyr+A
	 6hjAWgtE1E2g9PceSbvGgleypyDsKMYlPPr0ZUY15vS/3rksZaug93jKzmdpPeEfCEE7i
	 5qVWZXOMymSSKzy/SPBMWSYrtPCRUOtdxb4lut43LSTs0z+CkFHS/pGOtd9B5US8N10iO
	 e/tQB3DCHTYdAmF0DMqjabcKv08WvbwDFrXMr59MrpM4ayfhJzKm+B3HQNwI+5soqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
	b=WrNFZtTCGNP6xPHsLidRtUymGUc4faX2ONX5kc54wD8fBt576Gr+wMh4SIpgGD7zEm7L
	 fxF5jEq7MMRpr5fn4j2eNL3mBTf2iwV+TA+uLrBR3zVKzQQt+PwoW2M9gUZX9n3FdS+NY
	 +S37emJdlmk3WpjkeQIIu1win+p5DraDpiqu42Bm3TO5MMibnqjNfeW6gR5mAQjmlZMgi
	 oGAImR+Gd/3s6wTdaeezwwLaLBuVQkOZII4hcFsu0BJFBKZ9Gk6lwMP1kK/dWbtFIAZZj
	 V492PiL/P73uxNUDqHGBhHv2JeiswE97r7r/EqP+Dj5XoA80VI/2JEQEKmv7gqu60bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olDv4G43;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2FA606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2FA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olDv4G43
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so349415c88.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836854; x=1797441654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
        b=olDv4G43ouTilCA+O9vVuq7eASvXqAmK9DkbTEKCkqywhkvnAFBFE+/ibWxVsG5Cws
         idlyAMQgfr/iKswVxP8jMVyzE0TEvjmIDm0mANQgwr575irSoalA6+1VJ+bo49GPSD+i
         YBZNxw1pCqDNmZUB0Tri6Q4Rtixml1t6C+0IsvzntuYSM4OR7ZN1Ct39c9AmioShUrH0
         9dWFD+e8Yvj+rdc6Pg+HU+IYljA/fZwI4fAXsKkWSse8ryQ8j0o1t1ScKA3R3zv3Q/Rk
         UNMPgT0+W3RfDd3C/A1RQaOBwcbQxUIWSivv4qvQIJ/4M1KDDOA5dmmqutMvWJldyWCj
         EyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836854; x=1797441654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
        b=c1BUkN9IHYcTAI5qDtvAIV+5huDFmyTgyZKwwQFcyquHiH+aNVQuXd2DBLBbDZAxTT
         sgeW8riUTnBxGEeSr62gx73vovOqJvNTT5+E6DIWlhlwrhtM2KPAv+khs6y1VemIZzQw
         Gt3BN1lhx97FtSK0avOE1H0ZNp400GKQ9Pcd1WAN0k8J//cJI8fVrwl3aCX/zdPL4Gga
         ALvS+N3XwSzuwCUYfsLwGGocoaBVawFs4h2AtCKfol0PSy+xMNoZutE3J3FX98o0j1IB
         LCgF+ZzP8dagnXBpEReMlaadYF4iXZ73IPamGAxamdz5lMYmnp5PKCzQQM++/pE1zBg8
         M4vQ==
X-Gm-Message-State: AB4q+uEyi6dhSBeUIxitPyFddQ1C8D1u/4S8Ja5/4Aj43qq0Igz55Hzi
	oW53vzWdOleMrf0Gjs85buMZ6oyHXz6fWCYSa8AZB8Jo1bv0SYBRt/08ACBIr8w6
X-Gm-Gg: AZFdTZfCN+4pspT9zv6TNnBaPfUu4GYzomcKQumEYPY9UqjfBk8vZBzgYVmGBYomqS/
	euU3t3njw0iKabuXsj2YXtjXbXVNsiOFpY3J10tVql7IKH2OPqTZkHd4pi8Z0kct4+pycMZ/VHY
	mHe3gVDx6qSXGMKaDhMVUAmafhAB4HcmJ3Xs5/cXiA3IlTdmOmWIszh7ud+gyz/50J4ADOL/0Cj
	ZRp6uLvCXRJUWApksOetwYypVJmqY3ruvCKnq8ogAznNXuTXy3Awnfh9ULqW7YcCSBPEHy8SjDI
	vIsSuJaJBflpWqV5C3hviP4XhT0EdOoiRJwSOzcu0dUaMDw7snIuxC9kccgbFyfskJo0UbODxml
	pLhIs5j+6SjqUwxRNsSDd/LCLUYcg+X+/sTkqV6cOELc/VIUqCNcLPWFoZ0ynEiokvk0Ved+J+z
	jrRDiYJ1mGUF5y+fV7kucyc5tdK++cZ7NflHTB5ndnB6FKIqSSXmA233hp5E9FVZcSZ1OlhnQey
	K4grgKJiwjjrGaZpv3xiT0BRCskHea8F2Xbb4gI5/2SZEktZyJhWrbvMORBwc+qfG9S7meQCo3B
	gPZCno6aZabH/ihlPJmlDAKUZQ==
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id 5a478bee46e88-389bc373b67mr3138383eec.23.1796836854387;
        Wed, 09 Dec 2026 09:20:54 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm9638755eec.25.2026.12.09.09.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:54 -0800 (PST)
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
Subject: [PATCH net-next v3 3/4] selftests: drv-net: add a kperf stream test
Date: Wed,  9 Dec 2026 09:20:44 -0800
Message-ID: <20261209172046.715934-4-sdf.kernel@gmail.com>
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

Add stream.py, which measures the throughput of one TCP connection with
kperf, with the same settings as devmem.py otherwise: once over copying
sockets, and once with MSG_ZEROCOPY on the sender and
TCP_ZEROCOPY_RECEIVE on the receiver. kperf pins the application a few
CPUs away from the interrupts of the flow, so that the CPUs of a run do
not depend on the scheduler. One connection is bound by the CPU rather
than the line rate, so that the throughput follows changes to the cost
of the stack and the driver.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 +
 .../selftests/drivers/net/perf/stream.py      | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index 91feb0d62a7b..b3f9dcac700b 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -4,6 +4,7 @@ TEST_PROGS := \
 	devmem.py \
 	iperf.py \
 	rr.py \
+	stream.py \
 # end of TEST_PROGS
 
 TEST_INCLUDES := \
diff --git a/tools/testing/selftests/drivers/net/perf/stream.py b/tools/testing/selftests/drivers/net/perf/stream.py
new file mode 100755
index 000000000000..14afb2667fcc
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/perf/stream.py
@@ -0,0 +1,40 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Measure TCP stream throughput with kperf."""
+
+from lib.py import KperfRunner, KsftNamedVariant, NetDrvEpEnv, ksft_exit
+from lib.py import ksft_metric, ksft_run, ksft_variants
+
+
+@ksft_variants([
+    KsftNamedVariant("copy", []),
+    KsftNamedVariant("zerocopy", ["--msg-zerocopy", "--zerocopy-rx"]),
+])
+def tcp(cfg, mode_args) -> None:
+    """Measure the throughput of one TCP connection."""
+    stream_args = [
+        "--time", "15",
+        "--num-connections", "1",
+        "--read-size", str(64 << 20),
+        "--write-size", str(64 << 20),
+        "--pin-off", "4",
+        "--validate", "no",
+        *mode_args,
+    ]
+
+    with KperfRunner(cfg) as runner:
+        result = runner.run(stream_args)
+
+    ksft_metric("throughput", result.target_throughput, goal="higher")
+
+
+def main() -> None:
+    """Run the stream performance test."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([tcp], args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

