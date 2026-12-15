Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371267;
	b=O2x65fVk0h7/6Vs9TIyDYdVCI33GyD7k7yoUS4hBPnQXK8eNEmvENxMntyVLs2m46Ziz
	 HrIniah/8aYfSn75WoE/9KPIyNzuw1NjBXRzJmS5qctjWxiUcx2dkfSVLXg7Zq3FDYqRo
	 VjZ1lQ60+jhfsK9nUb73RK3YoBzQAQt1yRiFoiRavVodJADoeCZrLmV/6kE8ij9AaBsXh
	 6UMpz7CzP5pdVMAnP73C1fio+MSFaunmKkWEdi44DzbUjVrfrRMo4D9ghGE4MVwnLzgF4
	 9LyoqR5JN6Eu/S198KYoHQoqNQxSIo+KSAW708dVBrxXPkOLEvhp9tR96C48HBAcoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371267;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Score:X-Spam-Checker-Version:
	 X-Scan-Signature;
	bh=b97IBxF4x13NgcNI3e1NVasauxXs3ZxO+A9fsDgzAoU=;
	b=HdW0x68sXdvwGb318NDLFTWqdtrZfSqitdSDw0+4SqTft5CkDXnyiKk6Hj6Ov/1bA62D
	 St+aEm8X6gZJZt1/5a65B5uKtJswtD2pIfk8Oe6iJzdCmBgRP7gS+uSDZDpq+wBYMe19p
	 ZtOKZeAoA0fQkNqYJSvyh28Z0AuA4IfqeMwq/g58W5I+yXifFclS/NTaM2JJ4FLynZ5gH
	 XSKfjthsd0OZXYyLCy2xHV0YPkmU1zlGo9vEQ05xGK2mLCbNqe3sYT6WOe/UVZoj5mkFp
	 3R60HTuMgbIkXqxTTHukHoLNpVet2nXeJy/WW4YrYAhTppz8t8PppoT+Bb13jAg6GHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=YGT2Mn+0;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A653606A687
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A653606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=YGT2Mn+0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=b97IBxF4x13NgcNI3e1NVasauxXs3ZxO+A9fsDgzAoU=; t=1797371260; x=1798235260; 
	b=YGT2Mn+0zhLKQsQwh4DfbHphlnPNygqIuTsYJS/05ywjFfZnmMcUZ1quBsree95uRkgOaJYxJNZ
	pIop2VMMRcF7asJETI76HjhTQNAKoeLA1hfxaVqQ6hbrJPToLtRxWZlDRg99nSgq3PXdQeChZWPvD
	E7SmT14bIyGjMS/SWPEwKYm54Z19pKyd8zqTkvx5GNECacFEckK8yk0bqqhyH+JEnCOKQu8EbethZ
	/6TGL3pw1RKAw1gvPYKYtl3xARl0euDpwfFESQjIwUEMjBsW39HO1Lch6siR4Nij1Gql4ksHvRVDG
	m0+59nZpjSg4hXGD+4w9nSUbfpI1ZercLG/A==;
Received: from gnat-2.stanford.edu ([171.64.77.62]:60462 helo=cs.stanford.edu)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdaN0-0001NT-Py; Tue, 15 Dec 2026 13:47:39 -0800
From: John Ousterhout <ouster@cs.stanford.edu>
To: netdev@vger.kernel.org
Cc: pabeni@redhat.com,
	edumazet@google.com,
	horms@kernel.org,
	kuba@kernel.org,
	skhan@linuxfoundation.org,
	bagasdotme@gmail.com,
	linux-doc@vger.kernel.org,
	corbet@lwn.net,
	John Ousterhout <ouster@cs.stanford.edu>
Subject: [PATCH net-next v21 15/15] net: homa: create Makefile and Kconfig
Date: Tue, 15 Dec 2026 13:46:35 -0800
Message-ID: <20261215214635.67984-16-ouster@cs.stanford.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215214635.67984-1-ouster@cs.stanford.edu>
References: <20261215214635.67984-1-ouster@cs.stanford.edu>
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
X-Spam-Score: -101.0
X-Scan-Signature: a2fe995cb7ed4309b2d212c2bd713a7d

Before this commit the Homa code is "inert": it won't be compiled
in kernel builds. This commit adds Homa's Makefile and Kconfig, and
also links Homa into net/Makefile and net/Kconfig, so that Homa
will be built during kernel builds if enabled (it is disabled by
default).

Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>

---
Changes for v21:
* Add 'select XXHASH' in Kconfig.
* Add HOMAIOCRELEASE ioctl to release receive buffers without invoking
  recvmsg.
---
 net/Kconfig       |  1 +
 net/Makefile      |  1 +
 net/homa/Kconfig  | 21 +++++++++++++++++++++
 net/homa/Makefile | 16 ++++++++++++++++
 4 files changed, 39 insertions(+)
 create mode 100644 net/homa/Kconfig
 create mode 100644 net/homa/Makefile

diff --git a/net/Kconfig b/net/Kconfig
index 102c7daeb9f..96965d6ad96 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -252,6 +252,7 @@ endif # if NETFILTER
 
 source "net/quic/Kconfig"
 source "net/sctp/Kconfig"
+source "net/homa/Kconfig"
 source "net/rds/Kconfig"
 source "net/tipc/Kconfig"
 source "net/atm/Kconfig"
diff --git a/net/Makefile b/net/Makefile
index e2b25ede017..b3cf7d0faa1 100644
--- a/net/Makefile
+++ b/net/Makefile
@@ -41,6 +41,7 @@ obj-y				+= 8021q/
 endif
 obj-$(CONFIG_IP_QUIC)		+= quic/
 obj-$(CONFIG_IP_SCTP)		+= sctp/
+obj-$(CONFIG_HOMA)		+= homa/
 obj-$(CONFIG_RDS)		+= rds/
 obj-$(CONFIG_WIRELESS)		+= wireless/
 obj-$(CONFIG_MAC80211)		+= mac80211/
diff --git a/net/homa/Kconfig b/net/homa/Kconfig
new file mode 100644
index 00000000000..347d6ce4024
--- /dev/null
+++ b/net/homa/Kconfig
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+#
+# Homa transport protocol
+#
+
+config HOMA
+	tristate "The Homa transport protocol"
+	depends on IPV6
+	select XXHASH
+
+	help
+	  Homa is a network transport protocol for communication within
+	  a datacenter. It provides significantly lower latency than TCP,
+	  particularly for workloads containing a mixture of large and small
+	  messages operating at high network utilization. At present, Homa
+	  has been only partially upstreamed; this version provides bare-bones
+	  functionality but is not performant. For more information see the
+	  homa(7) man page or checkout the Homa Wiki at
+	  https://homa-transport.atlassian.net/wiki/spaces/HOMA/overview.
+
+	  If unsure, say N.
diff --git a/net/homa/Makefile b/net/homa/Makefile
new file mode 100644
index 00000000000..b36e7fca19b
--- /dev/null
+++ b/net/homa/Makefile
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+#
+# Makefile for the Linux implementation of the Homa transport protocol.
+
+obj-$(CONFIG_HOMA) += homa.o
+homa-y:=        homa_incoming.o \
+		homa_interest.o \
+		homa_outgoing.o \
+		homa_peer.o \
+		homa_plumbing.o \
+		homa_pool.o \
+		homa_rpc.o \
+		homa_sock.o \
+		homa_timer.o \
+		homa_tx_pool.o \
+		homa_utils.o
-- 
2.53.0

