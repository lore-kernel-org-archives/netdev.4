Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963403;
	b=YxGcAo6CmQIcTpxZrB4Y5frSsQIFEk3wN4WgiSzsLUyMG/UinrvcyDEFjHXN1nc/Ybda
	 kuEeIM3FMuNLD4zjcMesiALeMgaLvtpZydBp4c1RElfEl4WmmK6Af9ysVpydSpLNs+Svy
	 YNhj5OIlfxQwtxDgwC5q7Nr7DWqch3GKeZ6wYs9n/BuCyisFzt5lC8pPO+ndi3lI56d3F
	 DFJQnmSfYGRTtXTSOpcDPTVaMyPb+p/I9WC2R1jrdHkyfChDrGVPRVJ4xIWLZ2aeq10fm
	 PNuYWGaeCWdSlh4fP+SwGOMwtnSgo6YNPpD1sZu2Q1MdbdzmXP2CKg/Wd2Ti5TpHn8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
	b=0O313NPpzMm8XD6syaz7rEG8NX9ngq0CirV54bh922PRTJ1xGCV2Sa/CPWY71qppr/tL
	 i80f0LLXu1LwrdTC/qTMd+RHEq1Wn268b9vm/rUnItMBRC0kagSbQ924mYCKsWN0ieNHX
	 Hz6Hn403jdj8rf6qzLoYClqjw8lrL8kPwTguvs//TMvXiHYr9+jXSAOl87RwyWM4rp1Dp
	 Zr2jt/tW6rpmJhJmcfFX9qKCbB5AO3C5y7shWDiVq1UG085eGoI8CCbJDfD04owqUpvfe
	 XM0epKWNkjvItIHAJYDynaAn8f9LSSTY6932sYzYDRuDbvJ7R5TEJykbfmqql9sNGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AOnkGgA3;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D8A606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 14:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D8A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AOnkGgA3
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4395d31228so1640871966b.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 06:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963401; x=1796568201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
        b=AOnkGgA3E81JwC0p8G2YosScCnekoGMF/ikgNlX0Yf35wmu+4mCFp5YDR+Kv+hypWL
         jRT8kR/wzl17g+qG+5DSznEbU0kBI0Ef5bJ3JQDmvOckZSZRPB5NLtisnlWXov5JUw7l
         Ccxnp/ytCF9O7dvRElu6S1A9RKrJfisjQbVQBTz5hE5sK1tkf131T4zyOvbX2x/t+FW6
         b79kRHxRitEBO+0b5MltZBOg5CMv3N3Yupj5o3L0I8PFlzrzTVa4poi2JEmIWMt/maXf
         oZqzqMUQFnKFkXG7vfNvwLWrAZZPHK2ulsizvvr2nJrB+q+Im9Tzhxc/H5iYBn3ja1Jd
         5FyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963401; x=1796568201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
        b=feLVELwSoll+o5QbG0icIpxiEk8hOuYTX7DFErPcQ2PiVaf8GX/HRIpd89fiA0jH3f
         yL7YkW2BeoE2PX5NLs94uny3z6Ces8dWXajA+El0Ue3+E1DlbrJ+EA/yNkwkWTFjreXX
         uXgaFxBc9Em0WtGCxoGOa4C6vxCOJTsKREoC/L/feNJEWGPdg37KQSPIUAJ7Ms7owSyG
         iKCaLS5bygw0Y5A4j8vVGO6B3+A+28obguHXBlJUivYtXL6qC+3g3x3A5bBt5x+v7Yz7
         ZnEkf/9PKimVyeXs+dUTxEeUSjjRNElOr9qbgkH+43L43lc6WTbnSBo3x+qQJ1G/C90A
         ElVQ==
X-Forwarded-Encrypted: i=1; AL+hErGyjDBtAERjhyUYPnErWShTcHniTweeMhRVV49SBineElagpz3Vh7EuT0YKCstb16XKMYxNmfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e3CbytJ0h0y430fc5FqwSaMt8aeCd9QSKrEwlYtOrfo67MvPe
	e+OCaRmZ1GZNn3yEV/qijew9ja/d4XiPXimNEoTw8uPBQeT+weGUq0QRG7ToY9YktSLmsXEfUlL
	O/nvD4/NU
X-Gm-Gg: AZFdTZfLK/rKdF3BuG21H7yLUl5DzWwqHz048tcngY5xXeH8ll+yavJFIC1HHATVCPW
	iSAj67bVNH2KxdkBmihOl8Iqn+mOFaAF622SPbJiH3YeqA30zEb9LnscWwzwtcM2kDghyokkkLQ
	7wQKec4hhkTJ37C3fUl/DGIGoQV/Vv6lUQI5lsl3pdjT8rqhdqb3VQUsxzG23Y9pt+FcFCFvpTI
	Px4Or7JXlwNmecNkyV1H9CCbPX6q5K17ZjYFz2v1BrEIkqML74F6z9uOH16fQVQMbZP2gk3BWGO
	khG0SxOZv9XqYTMzelxkQoLZsxuBd6RRMak9VXso8PKJAh4ms7wyp3nr49HXdkWd9NZfhI8tC1n
	3ttUrj4VX+nsc5WxoCdOqMMkfczKPQqlbbDDFD01rS75drx2KeCHdW4PTNSVOca4odVGUnBtWoT
	iH7LNbQiWs7s5P6v5kTckQ3K6IoPnEEE8CNwQvdCqdvrpfBHuBmCN3lLzdSRal24tJPWLsafhGr
	Zu9iBrCrO4t9NXV27n6FqFh0WMkuJQKICPIHFaQnhZrtvUZfbUGRKrsm6Tk3YCJRDYQo8JwcWcj
	ZlbmMFVPBCUqtQYw2r7zavmA4LvCqz3lZkueTsTe35kQCjT3ZYOcv5pmNa64crq6w+uVZV9eLzO
	ajfNuM4JSaLvyj291Z+6JSg/CZPBCQflaZN5qCsdWCY0Xdw04ePWxHyRUWrhu9b7ly+5J16Nypu
	bo+E26YWvcEZO1okwIy0MMjgPe7zfqCqMGneqLkV1DWjDMQaEVuJo9KCc773ncTrMOFlp+Pr9Zw
	QeD+R8bPhkp80THjJ1h4JUz05HtQPHzeD8gg+Hvn11+0zbDwoMGrH4ocTQ+VdReMlzggHM7x59m
	+J5Tn3SpSrMB
X-Received: by 2002:a17:907:d02:b0:c51:558c:7654 with SMTP id a640c23a62f3a-c51558cefc9mr2417738766b.7.1795963400857;
        Sun, 29 Nov 2026 06:43:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 0/3] ppp: transmit data frames without the unit and channel locks
Date: Sun, 29 Nov 2026 15:43:16 +0100
Message-ID: <20261129144319.1489366-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Every data frame sent on a PPP unit takes ppp->wlock in
ppp_xmit_process() and the channel's downl in ppp_push(), so CPUs that
send on one unit at the same time go through the channel and the lower
device one frame at a time. On a router that shapes its upload with
cake_mq on an ifb in front of a PPPoE device, the CAKE instance of each
CPU dequeues into that one ppp device.

Patch 1 sends a data frame straight to the channel when none of the work
done under those locks applies, for a channel that opts in with a new
lockless_xmit flag. Patch 2 sets the flag for PPPoE. Patch 3 adds a
selftest that sends from every CPU at once and compares the PPP and
Ethernet counters.

Measured on the bench: on a Xiaomi AX3600 (IPQ8074, four Cortex-A53)
uploading over PPPoE with 8 TCP streams, shaped to 160 Mbit/s by cake_mq
on ifb4pppoe-wan, the router's CPU time fell from 24.2 % to 21.0 % of
400 % with patches 1 and 2 on its 6.18 kernel (three interleaved pairs
of 60 s runs, 23.8-24.8 % against 18.9-22.6 %), at the same goodput of
149.6 to 150.0 Mbit/s and the same latency under load.

Patch 1 relies on ppp_unregister_channel() clearing pch->chan only after
ppp_disconnect_channel() has removed the channel from ppp->channels and
waited for a grace period. A PPPIOCDISCONN running at the same time lets
the unregister skip that wait today; "ppp: serialize channel operations
with unregister" closes that window:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

In a 4-CPU KVM guest, pppoe.sh and ppp_async.sh pass in five runs on a
KASAN and lockdep kernel with the series, and two rounds of stopping the
client pppd while one TCP and one UDP sender per CPU transmit, then
reconnecting, end without a report.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  ppp: transmit data frames without the unit and channel locks
  pppoe: transmit without the PPP channel lock
  selftests: net: ppp: send on PPPoE from every CPU at once

 drivers/net/ppp/ppp_generic.c            | 85 ++++++++++++++++++++++--
 drivers/net/ppp/pppoe.c                  |  7 +-
 include/linux/ppp_channel.h              |  1 +
 tools/testing/selftests/net/ppp/config   |  4 ++
 tools/testing/selftests/net/ppp/pppoe.sh | 83 +++++++++++++++++++++++
 5 files changed, 170 insertions(+), 10 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.53.0

