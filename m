Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836852;
	b=DZzxw/T0F//S8iTINyt5wtDXm0ThXXYW1VIWcGn9o7OUupLrnk/9IJ+7KvyA/eqcJP06
	 rBoP1iL599P0uKkKjRf/TusJGSghLcug1TFvS2P86T3nLyX8G8iqBs+MMV9uoybjYsdT5
	 gzoSnM20J7ROWIUwwNpHoGx0ttuQLWh7MICFJ66ieFvdjh1ee4gVM1fqa+cJKRRkUBhwe
	 ifFRBGBoavoEtZfAEvNB9bcm7lCDY3HGwBLHEEMA4CjCL6FaBne/SAKtg9OnuzjWZ8Sj1
	 CqzKapBBaVTC3fRl2xelYKsMgwFjLUDMlvvRp1hfPOUUo8Y0+N+04BzayedjNjiCgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
	b=ZQ8rBbsK7KIiJeL8H6XKFP3bj6+r83U7h4oM4IvYErWSyFJewuobKdUVi5fLVeTPz7GU
	 swVn7GAxE8TQQqXPU0jJhUX2v4ViU/BufeRAbdH0eSeT2G7hfQ56UCimz7ReX8fV2BVKp
	 5rhdoSA3vKjEBXwx3T6GPFNNzhxm5p3XJfcas10YTXkq/SF44jDTgqj5WbDBJ8OIgtlsK
	 IBAMFAjwK3E7gKrQwKCzOp7eRdURrsUf7ezzUwq5V70Nm3xfKBLSX9iKCxpcbUpsRijJP
	 W7GErIt3qYcRLYmDmDyg3Spgzo9czyylznogvkqntBiYkri2ht0IqedA6BQJMRNynGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USnHIyK5;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89409606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89409606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USnHIyK5
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so137356c88.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836851; x=1797441651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
        b=USnHIyK5Y2BgwLQQ7gJxt8vK2Zacn5SK4CzwpKTVzP4Nl5uOQLlkMf+cONY7ZuRi1U
         R/zI2nethurSlXzvStUM8TWp6PDUGcOCir/umUc4EitcchsJ7UEtTxSrY/AZU9Q3nvlp
         n8D7e2rp5WBN6yGLXadxDqTQwPLjc1qzxjx5d5+HwDllwtKpZpTiKFuR4DXWkBbnEkdo
         FJgCykenZ7p8QdnynQvtYlBpV2Ew5BR2Q90urFQ+UQ831WVdQgWwNLsUbbM8Bvc7MpW1
         KR48BP4OkhDpWfxE635aayloHYv98DUHDwjXD0ShXsc0Zl0BCPhNtMXNnbMNmy6ZJvt8
         Nm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836851; x=1797441651;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
        b=X2Ys7A9Gq+3vpqcxxk13oFqO/ZTKG864Wmu4/c+CDhePRtr5H+BETqelazMcchpAug
         sqwh2BqfpPKRoh0kqqWoi3oePbwRTT5+LqOpeqbcc2uc7i2e1cb15YLPQAuSuVfFQw1W
         n10Sug4hYNeFTu1PsReU1qnsVqC04o0s+Ux6gAjURjfzEV1ROrcZZh9gNsmuI3JY1HQA
         Yc6NI9w63nldnunw+IvGIFLgTlP8G8MBphZQHdyVyGAvC4+GdZH/J68/wZHUtKwHU1/m
         tvXPn/SCKkDsYMo5sRAD5Hq4kHQEaIn+9QnvG4AiNlYR3gjIudEO2Lp412lDC8kifoDd
         9XSg==
X-Gm-Message-State: APuU4Z95BoASy3Pv59HZ0J0SoAb0DqMmwKth1Vs7DoL17/ehc32fEUHr
	wTfh+WU6R09cZDwVX8iGZKWeU8LHqq2jQI/GqetQmcYx5mJQM8qjz6CP1CRFPnqc
X-Gm-Gg: AZFdTZdHlmiR6VAWw23faUFu/5RbD5FcU4RkBE+SeY0DehAr8UvBte5W9rptMQY03CY
	R40Ep8ji6NGoW05zYl8J6UdefOaoDQqqQm+l3sGx9KDyPEXsrsh+EHWu0l8KEy167Yz1ZYxZtfA
	1cd7Nr/G0WM9hyvrTxYDYkKXUFsn4SXoRSj3lSyO6ZvOHLMqkwFsA6pAuyQs1SKSE9qwyLnhAOZ
	jSbCMUdcbGllWlzlobW3ylP6hueeQ3GyIlMCaVOAtq3Pf5l37NBYa7WZh/du7x6HBBeymh4icqr
	Z/MLaC1ksLyqwtWofp/cOmzJuxD9pMBhe6O62EyTqXXqjvDpOFH3uGhi6mS6VW8jJJeZI9rz3Ug
	CzNcMopBE3p1qzMLgAd973WqLNlSfSdoaPX8wtV9mCXBvXjO5Y0q1RYpFe0fyzYccQNaUzngEDb
	/but5H9SpoT2G9prCW5UyGCnITfbdA5m/xdx6+0HDDp10CE8IXNUNqbDZpiM1yPVS5mtR0kSDRv
	5Zg2GkfJbHlNQ0PeVl/9asU5PBw2rrmkaWzopkY6cIAMNOGKUPsV+TY8mQYaoUOObRXFAhNoSA1
	yUwKYYB4OX44LAhs
X-Received: by 2002:a05:701b:4194:10b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b5fe8cb8e3mr2665294c88.36.1796836850537;
        Wed, 09 Dec 2026 09:20:50 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm9887348c88.7.2026.12.09.09.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:50 -0800 (PST)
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
Subject: [PATCH net-next v3 2/4] selftests: drv-net: add a closed-loop request-response test
Date: Wed,  9 Dec 2026 09:20:43 -0800
Message-ID: <20261209172046.715934-3-sdf.kernel@gmail.com>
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

Add rr.py, which measures back-to-back transactions of a kilobyte each
way, which fits in a 1500 byte MTU, over one connection with kperf, and
reports their rate and the latency percentiles and maximum which kperf
reports.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 +
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index 1a90537d2726..91feb0d62a7b 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -3,6 +3,7 @@
 TEST_PROGS := \
 	devmem.py \
 	iperf.py \
+	rr.py \
 # end of TEST_PROGS
 
 TEST_INCLUDES := \
diff --git a/tools/testing/selftests/drivers/net/perf/rr.py b/tools/testing/selftests/drivers/net/perf/rr.py
new file mode 100755
index 000000000000..e426de74ef08
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/perf/rr.py
@@ -0,0 +1,47 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Measure TCP request-response performance with kperf."""
+
+from lib.py import KperfRunner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
+
+
+# One connection, a kilobyte each way, which fits in a 1500 byte MTU, and
+# latency percentiles
+RR_ARGS = [
+    "--time", "10",
+    "--warmup", "100",
+    "--num-connections", "1",
+    "--req-size", "1024",
+    "--resp-size", "1024",
+    "--time-stats", "2",
+    "--validate", "no",
+]
+
+
+def _report(result) -> None:
+    ksft_metric("rate", result.rate, goal="higher")
+    ksft_metric("latency_p25", result.p25, goal="lower")
+    ksft_metric("latency_p50", result.p50, goal="lower")
+    ksft_metric("latency_p90", result.p90, goal="lower")
+    ksft_metric("latency_p99", result.p99, goal="lower")
+    ksft_metric("latency_p999", result.p999, goal="lower")
+    ksft_metric("latency_p9999", result.p9999, goal="lower")
+    ksft_metric("latency_max", result.lat_max, goal="lower")
+
+
+def closed_loop(cfg) -> None:
+    """Measure back-to-back transactions."""
+    with KperfRunner(cfg) as runner:
+        _report(runner.run(RR_ARGS))
+
+
+def main() -> None:
+    """Run the request-response performance tests."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([closed_loop], args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

