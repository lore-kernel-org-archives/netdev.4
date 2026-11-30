Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060776;
	b=L6OPuYs22tM6y+WUZl/Fpospjro3d9pLW3/UdBaBa+lQ+epHuR1ypHOBWgs4LgaXYFTy
	 ffvMYQzgV2Hz3aQmvAZsvwtJ4epxteqXa008qYDWe1Az5OK9QsV1juWKdB6Yw25DVjZSV
	 PSgoboU9llPCr/wMnP99+n8EG6lL0R0BXB9z8InbkYztbGUgEd3ehKI2i0nbAgtUONfmF
	 tpmUV4XLZIdwrPcXp5wBJr4STf6lMXBFnzmCJrjIH1L6r9Sv0vYVt8xcE403RkT77CzTj
	 L0LP/crtBmcS8couq72SPvyJ4+BjDZXEEHb2g3vLiJ+x8np++t+yV0SY3rMT53zhXgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
	b=dqpUuP0IdkQAvsTy3h7PQe57U3ZVSZs3SXb3z6Tk08hZYNrC7tG2zOevIwPmboXPqwvq
	 3uXphs85BzjW6r3EbLh8coTpf0oxcG5AIWBkLzGEq0omCSJAsuuW2N0nuhcFFexBUxuU0
	 rGvzRUp1iC7MNj5cTAs8zZhVK7uS2oJCBZjIJdUTcLzAI09lwPeCRnxOvGNF3zCExGhtX
	 kQb1condAgUAP3NzxlTczNgrfc0goOrpRuneA4uk/Bb6vckWBQJ9IiYyqz/3TFdHdFFTj
	 xYvuVb+k7vrUmXUPria5vgPvVGUGuJ0rH0xHipPZ9HDTyLK6Nz3w0QHyG4q62FPBFgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPiDVBA4;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E273F606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E273F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPiDVBA4
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso1189119c88.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060775; x=1796665575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
        b=hPiDVBA4r+2JGtXRcAA10dYsUH5ok1/lBTVTXYPPrsoIei2QTXSTm4hLxVsYy7kdZm
         D9MiLV7YctGqaLdCb0Csxs8K2LOj7KhLV81XgAmj5Q6+r7NHWNBXz1gR0G6R3QSbUIfm
         gaNVF3FgoXW5vEfcAyGNqxK63CSwcza8EzdHzKICiHFSzUdBEE24cx5EFWFC77eHOy1N
         1wRr8RBRFHYk4rsl1XGbB5wZjHvRwqgmtMSAKfu7RRZHx+HWONoJe5xmUwJofQN0FF5j
         omnvjao5xmU/a1yJAywDS4kw6BGSQI1utIUuoSj5omK5VPbITuLlDhBFy2nalAPm/nOf
         RqLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060775; x=1796665575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
        b=Xwp98Q/IcmSfXv7jjXCcJklCeN9fjSwOZgd9xM/f6wxKX9YGWHGiQZRrt8MMI7+MDz
         tlvSfOeUPaXsC77XKl6pdLA61DgdEHk9haNnVZtxg2nY/eqT6LDxJMtcEYroJHUlCKJ9
         eO+W8w9iEMCiQDUy5VUivlcH2OOo+4mEaL6pC8NlCFW7VBPcrOm1rWbgkRlY4ybSbial
         IbsLMNGNuGa0a4B5nAOzrBdMXuw/inVgai9dLctoMO+YEL0+NO9NaZ1TIT5hcLcuOT89
         TGJO8f8m5gLK87Z5qvz2BcK3tO7lkTip/neKfpJU7I3p9ChR4doVNsK9XF66DlXYV7eE
         u4Xw==
X-Gm-Message-State: APuU4Z9l1EUNEQFfZDP2e+j7773uHsYKZ5w66aCC+33ImvkQXfa0MLxO
	kuqKfEJQm1E0Bt+iUPl3BNwqxz4o3HKyq/BsbKT/0wafToACJTRYhC8SJ0ZtwtztyHA=
X-Gm-Gg: AZFdTZdqz/cYIedRvD/p9mbhnCrxjJZmMaq3Uzj9oeD7A35arEYHouvKNFDrxXZ2W3m
	ishTbdeVAEDRj3Eh9TNao3t+JywTBer1QsLmILupeC9m4GnNJ1ysa93nw4kbVTgMlG7jgq64fsX
	Tz1QAdE+rX0f6ZH1bX+7ytqmvkghMxHUIu2D/yFKZa47MQ6RUHSMMqO8Ul9JNH8LV9OrK/6F9VB
	878FXvPPEx8xj2XKK97o9u0f6jminUWByIDX+/C+CZIP2m97cdIRj9O8DPYfDaQxcsnjHM9UX+v
	z2+SqkKp5mF7Ek1+ashHbQbsFD6rkPo0X778SdR8zKc4r4/wMOyLrQ4+4IOZDUzxpHLiS2iSbqK
	JkKmnoD+PZMtGeZG+m3DfNchHS6oZwn/YKH7ZuGQhgsQiMuGHgkbQvr2mPyFxJIfS6FVyj0/2cH
	lvAdss7C8Bd03XX/gNNibxZUH9qXI74lpEC/MSpg1b6AlgnuCRh0AIhesUrohmUXwAaqmWDEQ9G
	2inbqYdBQ0vQl5P1QJpBGWqlOjZG5lIEvaDIsaSRKlcJhqDLU5EYAtaZ81JH51Ys99PNnFB8duw
	wv3bbzHCLRk5Xwte
X-Received: by 2002:a05:7022:f516:b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5568ded03mr29008089c88.25.1796060774770;
        Mon, 30 Nov 2026 09:46:14 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79631620c88.8.2026.11.30.09.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:46:14 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	sdf@fomichev.me,
	bjorn@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v2 4/4] selftests: drv-net: remove the iperf performance test
Date: Mon, 30 Nov 2026 09:46:09 -0800
Message-ID: <20261130174609.314114-5-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130174609.314114-1-sdf.kernel@gmail.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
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

From: Stanislav Fomichev <sdf@fomichev.me>

The throughput of one iperf3 stream changes by about 10% between
back-to-back runs on the same hosts, e.g. from 90.7 to 99.6 Gbps over
four runs, as much as a regression would. stream.py measures one TCP
connection with kperf instead, remove iperf.py.

Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 -
 .../selftests/drivers/net/perf/iperf.py       | 23 -------------------
 2 files changed, 24 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index b3f9dcac700b..898236833c42 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -2,7 +2,6 @@
 
 TEST_PROGS := \
 	devmem.py \
-	iperf.py \
 	rr.py \
 	stream.py \
 # end of TEST_PROGS
diff --git a/tools/testing/selftests/drivers/net/perf/iperf.py b/tools/testing/selftests/drivers/net/perf/iperf.py
deleted file mode 100755
index 5b6f0bce2a03..000000000000
--- a/tools/testing/selftests/drivers/net/perf/iperf.py
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env python3
-# SPDX-License-Identifier: GPL-2.0
-
-"""Measure TCP throughput with iperf3."""
-
-from lib.py import Iperf3Runner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
-
-
-def tcp(cfg):
-    """Measure TCP throughput."""
-    result = Iperf3Runner(cfg).measure()
-    ksft_metric("throughput", result.throughput, goal="higher")
-
-
-def main():
-    """Run the iperf performance test."""
-    with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
-        ksft_run([tcp], args=(cfg,))
-    ksft_exit()
-
-
-if __name__ == "__main__":
-    main()
-- 
2.53.1-Meta

