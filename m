Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836849;
	b=OWTe9L0YFUeF0+4jWto21pSPHydCsLKX/K62GPfpVC4/K6ecVcAZRAn5n/iXwDM1wxM/
	 OJw4RmE6vBe6nZC8tBf6psTz4EFLjvzJy6sqxB3B4ogEydPX3CZjEo7j2wJkcwdRSJ3tf
	 VlcR2d+RTLbRZ2J+bxYGeo5mpYx/wrVAD0Ipi1Qgiy9A8+70Qxgpggx7NiBrxmMsBqhC1
	 iJHj9IRrp8zDptDaYs5N1+Kr6UEmwmQdZW4+whaBETYwqClOruT+pWZ8Up5x/omPhDlD+
	 8Juz8+3+wLQirAf2mJ2nBpnfpLCVsKAMSjSXF2BAwKywIdwNx7NR8Ha2vs4qexWU+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TVuLxbMW3ApZcTIQoI8w8QXW57kdQT9w96UTXIBK3Mg=;
	b=H1KadCS5m+sC5nV7UWV8NzUuMlpZv5qvl6wjPW1z9ow2d/nQ6JsKsrOqTwxIIBMqWXS0
	 9UL8OD7ntv3/pLSOPmkEyHFb3Mt4Nt2uq8lhkFR0qE5ZRzZLcb6He2vZ0AXHr2DbitUUX
	 LJ6GRgWjL02qmkhrPjO+jutw7sEqJHYaGR72bR6+jnzAFhL8x3C2C5czn83IOoy0grYDg
	 rSA/+gQsMIxApZ6fSgwpXNnySnQ8cLP1KrLi5PVgkecCsht0d+UbsHFJhoaig9o2eLJ9Q
	 um9cZlUZrPxnw/g82fKVTGjCpfk1ta7ks0Ayn8YL6wJWgZ7lBkJcSJVvoOkFuCPm9SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUxzpAMm;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9F0606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUxzpAMm
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so476752c88.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836848; x=1797441648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVuLxbMW3ApZcTIQoI8w8QXW57kdQT9w96UTXIBK3Mg=;
        b=VUxzpAMmaWmuCVaynE3o/gU1X50BaQuNcXcROlkihkOZY3fxB3+ZBhBtLXmBtwPLG5
         ljA7gb+f/qt81kdtApZk/vZxinGH2hke2E9ADbGZ315nhHNPsnpKyv6G5ByzXk9NCwFU
         hBc9TH1tOg4XiINS1kgYbuBBhQ2Tv2AqU9Y6VcWBBtbka4WDJVVlzkJWJYkZCBE5ZVaC
         ZiVZ+jvZFIgf/h1n2Q7kW0URU0R2qHweDOvZBOubC91vhoaHQMS/La3UizTucR4z9ASI
         K/OZiv8u0vmLl6Gj/CbpBM6EvYeQmx70l0ZehpQHKoZbjzSjXPY/md8mSijzN8qRyCiW
         xd1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836848; x=1797441648;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TVuLxbMW3ApZcTIQoI8w8QXW57kdQT9w96UTXIBK3Mg=;
        b=o4io5YA6o6XxBYhpRBBC8UJc94AqozAHoNcA5ltTSQb+tuk4jnwrMbo4D+NQgFYfPc
         5EorA33c5BRPfUt8ytl0EoI5wbSyLrDlJBfsx2e1XZJyZD+pFisL50qkvQ4jOIeZBtq8
         hiJvdxRIER6DOwO5WWPnBLChgCe1j7T60y2OvXmGARvvpqpRmpDq5vZbyIzoiTY7suxr
         lEwxGhg9EaIUUbbg/ox4+3nGtgOyNxLsbRN1HsfqsLmYd7J/QOWe39Li56KH9JgY1SAL
         r8D8SCx9toVHvQqBEpMnYctV9pMfIEk8AZL3OH0XUg4u0Z9zSyElUGM9f91I1ODT6ApO
         1crg==
X-Gm-Message-State: AB4q+uFHW/+th/Nr0YRqJMbEviQfP4+DjhHjApgnx78pKg1P41dFxUbC
	AbrB09UzE+uAETghbZQHysUlA4GfSHpNQnAogo4uduzSXOMCFKDy+KFzg2xjyiFX
X-Gm-Gg: AZFdTZfbSvXMaWy4OrY4M5HQ8KumzBWTK5eOWF17XS3ChEnfKXo7T5yHSfzgMw3k245
	y6BFuoIkX41Sg2+XhTKvbN8B8zcA0/VnVPqHR8R1cOll/Eeb9YazoWObP2DAoY5oCodHPIeNLXl
	mYDrXqRZZG3whuh4hQyrou0uSnsvgoHP9KAIxcDn/Y7PIebXERwJbZEfoH538Yu9jb6tG3vfCm4
	XatmRZyHgolV66rHBszcEymzTmjI0qKozMMRFaMvWXqQZ1+QTGPwZtRfHJliQTAbUNJsjeStSV2
	zRDDjiC2h31vrZ2DtrblRUAtBfgn+ds346PgMR87Jb/mhON7OrqtRFdJ0JdXc+yf/hiehkmX1vv
	7Yr9lq5gJl6H1s/4QreKOALxLYiQnhnTewmVBLVgXE1wtkZiCYsTdMD2BlFLBQLvrIChM8KktRV
	ta9OGAxSTw5jiFETQv9kJPLBZubBYGf72f/9E9TLPCbxgGQXHwxBLRE0vrwIQVcmy9oy9d8HA6m
	ClHAEQLU/Bxq7STQMw/fyUjb4xSqQaK3+dzBeq4EGmPHSfoQztE0MGPtYrgf4JCmARi4dsxOBAw
	jp5yCHK5/gkYhXFj
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr4984542eec.7.1796836847864;
        Wed, 09 Dec 2026 09:20:47 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm21892872eec.3.2026.12.09.09.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:47 -0800 (PST)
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
Subject: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and add RR
Date: Wed,  9 Dec 2026 09:20:41 -0800
Message-ID: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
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

Recently added iperf throughput runs (918696-924166) have not been stable:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}

Compared to kperf devmem:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}

This is most likely due to --pin-off we are doing with kperf. So replace
iperf with kperf (add regular and zerocopy variants).

At the same time, add closed loop RR stats to estimate the amount PPS
we can take (so I can follow up with open loop RR).

v3:
- rebase on net-next, pass sw_test rather than nsim_test to
  NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
  ("selftests: drv-net: rename nsim_test to sw_test") renamed it
  (Willem)
- add Björn's Reviewed-by

v2:
- fix the ruff UP045 warnings (Willem)
- send with matching From and Signed-off-by addresses (Willem)
- say that the first value kperf reports for each metric is kept, rather
  than the values of the first flow (Sashiko)

Stanislav Fomichev (4):
  selftests: drv-net: kperf: support request-response tests
  selftests: drv-net: add a closed-loop request-response test
  selftests: drv-net: add a kperf stream test
  selftests: drv-net: remove the iperf performance test

 .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
 .../selftests/drivers/net/perf/Makefile       |  3 +-
 .../selftests/drivers/net/perf/iperf.py       | 23 ---------
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
 5 files changed, 120 insertions(+), 26 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

-- 
2.53.1-Meta

