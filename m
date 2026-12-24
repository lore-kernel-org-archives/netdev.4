Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136525;
	b=5tmuL4fUzq4T05jCzotyaA+8imTgKI5iS5wk33xc6ABtOpt4m1adSp01t89NRQAlAUUI
	 IcaqLGTlof8GXIR/xhOb8XPuFQ1Qa6N/gXQ3I0l9paYT+MpnqxIWrhchzVvExt7RUydFi
	 JQhIlHE0VFePCNxstMD4741/6sHzppsJjUh1iEfX6j9tDrNnqq2/8krg4HYzk7Hi33vbt
	 56pejzxHIxzVoBoB09v0dvGuTkDhFfkuH1GCmRpC9HXBUUV1bi4D+hyUpomcPWPZDo65t
	 FLbanXz16bWVl1Y0id/W2CEtlBa1jvDObFYaog0nhRmasZVMkTVkSyb5jJBcvHnJNeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
	b=QxDKL0MXOlT+FiNGMNPw753mkS3B8zYdNVgUgBWqtTenxeflx1mUl/0VixbE7F70JvCV
	 MeYg2nRnxgOxm3NOb2Hkkcf41h/JLRWsVOjBK6+FqErZvXxMTJhgWS5bcC7lLyU5ijeSC
	 wzUdTiV8OYibis+OWMpcq25adkxAYXvhJ8YJdtcYCRDgdObzYa7MuLs2WaZHls5l4al90
	 5S04rPaGKFGDAslgfu6D6m81Nt8LKppcXspKWqrRnQiGkdvPTXjd4PrD+/pLr9gcya64c
	 viemI3APdEm4BUUY5IzFTCyMPZu8SAJ9nrbqNjyeGz6Yderb470s935ew2T0fGnt1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LelN513k;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C36606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C36606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LelN513k
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-46556b9e02cso2394605fac.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798136523; x=1798741323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
        b=LelN513kiJQHvJrd9xM4W+kXiu76AVzWe81fRysGe3uYk0tRDT3GUZ4/aDcmPZQ68l
         Mlz+0R52M8tAo/XsI5zLqSLZceb8twPOlCYbT8Yiy7HZ6EwVrBjUb7Li+3YoQB0vIQzy
         4TcqxS8qf93djEvIE9VVKLLSVNuDmE8dCqLLWDy6m4VzL6KLDzMZv3v9UFDfT36GaU3Z
         iFjJ9/l+Q8vcmC/+XU4wytj/UmoSBpge3HJUVsDls5/Pr1sSwtqbpWFrvNEOmJUFVojT
         dWD9x63/6OdIJctcoOYytptQ0ZLJQrsIfR0D74nEaC3eFE+5e6REDZZUuVYWmmllIft6
         VD4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136523; x=1798741323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
        b=Bdje7EkSH/B8i3J4cj7YmRYvD++RIHaf0llsC7kLbukm8ig0MThxwGQLaaCm6abMCf
         AJ4GfWZsV0edF+HZANEXONQh45/j0FLCHmSjYz0LtNS9gZXSdsu4NAW/X4QdJW5QK/kh
         I2w/Qhi5WCj2+LVw5nqGC9hPXNpJ6LoWoRZyseK6NVjcP/vC7PipBHxp/qnL3hp4TEQD
         gSAwmZepBxTvlrH1h06PgGap28DqsiqX4qJJ/tX7bdxFYFCEcj6FMFE3ZpIuU0J6x0BA
         pDya7JTMbgo4kB5IFCv+JRX2B3kMriMnyJa1HXC9QYtFyDFNKpfZq5L5ZeGjbHC5QUv3
         2SnA==
X-Gm-Message-State: AB4q+uEPPkjyQ1TDvBsKbsjjcWM/d1bpjK6sKirtXNFTcHvKJOc1hX4r
	WfAP1nGL1WONFEyLpYHfgtxsjKj3eu1atLwNhi8xau09ggR/UdP+tCUZ8l82fFDs5N2fNIuByw2
	0Q+sXY7068pQBNA==
X-Gm-Gg: AZFdTZfQ1dkkqiIHvu+eC+7+4hHQJCCpSN8DSuQF3aVN++ayvOgyYQ6+AeE6Fa+jPzX
	JfobH54JDBjBfAs0gdLMoW0Jcr+kauy4+7CYYfUy4nqw3L03FK5foxZ4d2m9aT7VfTAXjZEKfsG
	H8VMAg1tpKVsxLSrcd3STrX1PbU4ijWvt9tZiNsWfV9UPgdRiuGsqMvJ0v5CzjXuhT3MHn50cGZ
	iPcfAcjgJvo9pg4RsNEie/5i/T4KsiPahbkLE5kaLne83QguDVL2+9X9MO5qwwgQaonXe6G0CUX
	JX2gxklkHGG2vLJOsG6BlrtOR2pMy4/LYpGBYbqsOegeXuwOQF3NGgeL2QXiRUGjYExVwa/WQTJ
	TPzz3V17Ig+ZXtk0xTM5iXvEEFHx/rGuYMQ4XlE6ltc43cofZrdJcN9HO8jqoifzbNqL9NCaSJX
	0IHwRFYtiAhSQK/5ETUPG824jYOd9thIX3tTm9JnDa2axwoWUGipN06efElIgqapIU7x+w5I2Tp
	BdWVexclbi8yx2u1ec4Px3NR9vMMI2Z+GlnSa7a+Tv0JFHgmde79eSbTxMZkBxO2XT6R5bmbetg
	BRu025TF0N+e7OtGCHT1AWhiyGrOfiUrQ8DcUnigH8C09n4IDUSs+oLoW+rzVkTz+QMvcWfODZx
	VbVsCkGDxMaTElAQ=
X-Received: by 2002:a05:6870:3189:b0:4e1:9e43:ba52 with SMTP id 586e51a60fabf-51a77bf6c80mr6782316fac.22.1798136522713;
        Thu, 24 Dec 2026 10:22:02 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm8843146fac.11.2026.12.24.10.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:22:01 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: netdev@vger.kernel.org
Cc: cel@kernel.org,
	kernel-tls-handshake@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the tlshd multicast group
Date: Thu, 24 Dec 2026 12:21:47 -0600
Message-ID: <20261224182148.3562938-1-security@opensec.in>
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

Any local user can join the "tlshd" multicast group. The kernel takes
any listener on this group as a sign that a handshake agent is running,
and then waits for that agent to answer.

On an NFS server without tlshd, each AUTH_TLS call then holds an nfsd
thread for 5 seconds instead of failing at once. If the server has few
nfsd threads, a few calls per second slow down NFS for all clients.

ACCEPT and DONE already need CAP_NET_ADMIN, so a listener without it can
never act as an agent. Require CAP_NET_ADMIN to join the group as well.
l2tp got the same change in commit 41055751bb7b ("l2tp: require
CAP_NET_ADMIN to join the l2tp multicast group").

genl.c is generated from the netlink spec, but ynl_gen_c ignores flags
on multicast groups. Add the flag to the spec and teach ynl_gen_c to
emit it.

Reproduced on an unmodified mainline kernel with 8 nfsd threads and no
tlshd. uid 1000 joined the group and made 4 AUTH_TLS calls per second,
while another client ran GETATTR in a loop:

                     nfsd threads waiting   slowest GETATTR
  before this patch  8 of 8                 3.5 s
  with this patch    0 of 8                 0.02 s

With 16 nfsd threads on the same machine only 8 were waiting, and the
other client saw no delay.

With this patch, joining the group as uid 1000 fails with EPERM. tlshd
running as root still works, and a mount with xprtsec=tls succeeds. The
handshake KUnit tests were not run for this change.

Fixes: 3b3009ea8abb ("net/handshake: Create a NETLINK service for handling handshake requests")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 Documentation/netlink/specs/handshake.yaml | 1 +
 net/handshake/genl.c                       | 2 +-
 tools/net/ynl/pyynl/ynl_gen_c.py           | 5 ++++-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 0498ada2dd97..6c55e5b8a42a 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -140,3 +140,4 @@ mcast-groups:
       name: none
     -
       name: tlshd
+      flags: [uns-admin-perm]
diff --git a/net/handshake/genl.c b/net/handshake/genl.c
index 26e3efec64ca..9b7576b0d515 100644
--- a/net/handshake/genl.c
+++ b/net/handshake/genl.c
@@ -44,7 +44,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
 
 static const struct genl_multicast_group handshake_nl_mcgrps[] = {
 	[HANDSHAKE_NLGRP_NONE] = { "none", },
-	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", },
+	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", .flags = GENL_MCAST_CAP_NET_ADMIN, },
 };
 
 struct genl_family handshake_nl_family __ro_after_init = {
diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
index 3fdf5efb618a..cc9579e23a7e 100755
--- a/tools/net/ynl/pyynl/ynl_gen_c.py
+++ b/tools/net/ynl/pyynl/ynl_gen_c.py
@@ -3140,7 +3140,10 @@ def print_kernel_mcgrp_src(family, cw):
     for grp in family.mcgrps['list']:
         name = grp['name']
         grp_id = c_upper(f"{family.ident_name}-nlgrp-{name}")
-        cw.p('[' + grp_id + '] = { "' + name + '", },')
+        flags = ''
+        if 'uns-admin-perm' in grp.get('flags', []):
+            flags = ' .flags = GENL_MCAST_CAP_NET_ADMIN,'
+        cw.p('[' + grp_id + '] = { "' + name + '",' + flags + ' },')
     cw.block_end(';')
     cw.nl()
 

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

