Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094262;
	b=3BKc5XOH+VNiCYHNMgd7ZjTS2krtCLriS/JeHwmk90+h55A9QHKaLCjKGBspXvhLa1w2
	 qceTjJ2NCKmxXOhXsKEvgN1nxsPFt19rMGdvQGh9W9zKwfxipGXp0BsrqPA7JYNvfvADE
	 /WE+eYZ17QL4NpIkDB/u9LnL0j6t90+hIjqBwJM2stq8bU3mcT7NMTkm0BTazgW6trjtX
	 pSVKGXYmZEOVxrEzVPuai+y8xgq2kTyyYSbq9G6Sc4HpNOySGERirTO73zzNVgRHeP86R
	 5hDuVZE3WaEvoHSBFz9gyNm2TAw/Zp3P3JtojqEzGDQjj5iBxw7YwWRHik+bW+51ETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M50CY1QE/A6/wAkg47guuH3R9VPnXNhMNrMyDXxTBE8=;
	b=SoMH79KrW1yxqpDgyKQxX7dXhrZEE/u+bL5h7CvI/Zpnf9WeVk/cgQ7yg0vGLMlgW+qQ
	 qbTdtU0JkqDMmHqzhYm2SxIAxC2djv9vMPPexk4d4NabmvJhwWswsslhCIHTq9rl7xvZ0
	 yX8X4p4sWAYoBOq9ST254W0Bqw4a1KpxWubSx1DKQStvmpE6LxshPaFXIvoSVjsMGueie
	 HZGT1Fy4vMkvR9MUhsUm0tgMylUpcLJz9WCJo57zSQTvqrA+dIZqeq0QTqTc06+0GwqLs
	 CUhwNWRrwLcQIOm1Q93NRIAop3t3/B1xZf8Y5eYGhHTDnfrMS2uUvnSeJEprtvcs9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jdh27yc3;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EEE606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78EEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jdh27yc3
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1786843a91.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796094262; x=1796699062; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M50CY1QE/A6/wAkg47guuH3R9VPnXNhMNrMyDXxTBE8=;
        b=Jdh27yc3Sk/xSoWjbwO7eGpXIpeAe1PSzVd3ALxxZWfAhG4PoGz+5Qh6U2c0+YSP2C
         m9KsDGFgAmJAtgvgGdVquJfsihWZJByJKWM9ausw39aM2T2Tu59DZJVJh11bVcXFVx5m
         g3ZddIlF02oantbN1ERT5PKkskZpk48cnSzWKbWXDfrVswwc41F9t6joVEQnIeOV2242
         1JMwKBPawuvfQvP2z0Nx/PZB/t0Ce+6Eyh0hTRbo5rjkkttg3uXE5z8ATqlxluTNvoTW
         SQiT89/r92aPDxgEzsJTLk4sWAORVB3ZGDbkr/dKyeBOWzGPuNxqUkWTf8uVZkkLvDpu
         fu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094262; x=1796699062;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M50CY1QE/A6/wAkg47guuH3R9VPnXNhMNrMyDXxTBE8=;
        b=fXP9eGDg5q4TGQLDIQkLliK4B5+dIQAM2H0arpQ9od6NZXKx62Pyx6kqkD+BsP+BA5
         ZvLKh1umYOzxDHlUzA+ZNiNYl8yKApjGCcQZsa6mFwZ8N7Z22W016koPV++9rcXFU23g
         2qf2ppNXxoOKtMUINB1XJosf/AYW6nb2gx+QuU800Ox3q45WCm7qllmVIEHMOxgTPW67
         kvKiOdXNbE1jOJa70dmRpGSg2w3rYugChaIFeoE0VOTrjixW66629kIZRFVnknJTZ+Nf
         flXVJYczet+FptOiAMTLslU5dlZ/2y4pVPD5YaMcX6I4fu4+7aU0jmZde21YL3+xWKa8
         +4ww==
X-Forwarded-Encrypted: i=1; AL+hErHK2CGGwHEKvct5zeP2b/Q8m1Rz2b1WwUEJ9YPeOGyxv3Iuces9Ik8b5xIBKBTH45g2MYm64QM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/O2t0w3ym+cC8DvNfC7r/eofQ5lDFDhF4nQ6wq6+X6MTIZ+3Dz
	heleWcifH+hV+qyyJAqxacsaMSszgbCinEk2qNxtVpfHuiUmZPDSG/iFRc6GUHr95DNqH+BQ4My
	Is1YDuyTc34YFm4RG2jNz/3lvKg==
X-Received: from pgme8-n2.prod.google.com ([2002:a05:6a02:6c88:20b0:cdd:e359:6c4a])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2b46:b0:3ac:7f4c:a68c with SMTP id 98e67ed59e1d1-3b41cb0d0e2mr38999679a91.49.1796094261458;
 Mon, 30 Nov 2026 19:04:21 -0800 (PST)
Date: Tue,  1 Dec 2026 12:04:16 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201030417.49274-1-yuyanghuang@google.com>
Subject: [PATCH iproute2-next v2 0/1] ipmaddr: read link-layer multicast
 addresses via netlink
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: David Ahern <dsahern@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

"ip maddr show" gets the IPv4 and IPv6 multicast addresses from
RTM_GETMULTICAST dumps, but it still parses /proc/net/dev_mcast for the
link-layer addresses. The kernel now also supports RTM_GETMULTICAST
dumps with ifa_family AF_PACKET, which report the device multicast list
with every column of /proc/net/dev_mcast. This patch uses this dump. The
output does not change. Older kernels reject the AF_PACKET dump with
EOPNOTSUPP, and "ip maddr" then reads /proc/net/dev_mcast as before.

The kernel side is the net-next series "rtnetlink: dump link-layer
multicast addresses":
https://patch.msgid.link/20261012011707.3378-1-sigefriedhyy@gmail.com

Testing:
- net-next kernel in vng: "ip maddr show" output is byte-identical to
  the current code for plain, -0/-4/-6, -o, -j, dev and -n <netns>, and
  /proc/net/dev_mcast is not read. This includes a multi-part dump with
  2000 entries on one device.
- 7.1 kernel without AF_PACKET support: falls back to
  /proc/net/dev_mcast, with the same output.

Changes in v2:
- Rebased on current iproute2-next.
- Dropped the "uapi: update if_addr.h" patch. IFA_F_GLOBAL is now in
  iproute2-next.

v1: https://lore.kernel.org/netdev/20261108012949.3943642-1-yuyanghuang@google.com/

Yuyang Huang (1):
  ipmaddr: read link-layer multicast addresses via netlink

 ip/ipmaddr.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

