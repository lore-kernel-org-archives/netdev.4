Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369716;
	b=UekXbRgis0LogErrQpBY4ZWhNYBy4xWuxpR9295u14mpbrtD9TXggpoFvxZIk+i/Xq6E
	 jmNG5yhcOxDZv0DyS53aXL+HIgRpXh/rS2gR9u4c5nKF6aKV6Qh3wP1yrqUScNxcFfrAn
	 45mfXfkX7rft4wEDysB+vrlkymWEFO9ch+LyWuzhK/7OP8LWJZRxD3zwIV1+zyGUcTi+v
	 bUmmDalgQqcORFhA7jDlMGvzKiJsHUswyTJ9p180qfXWEbk589FmVe4dL4WZJHQ3idwKB
	 tlqXR0HyBBHFGIzoFYI2PTx3sw6NFVjF37uv7FRgAI+OPG/7kfWqy8EBXz2/8aPBE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VrXlHHGVnf9++1N7KMq+tjKa9qi9TZ74Y/e15tLVolQ=;
	b=etUnTIYcGmxCSN9KofDsqTOhUAsib8AoZmx4Sl1yJHXZCD0S5/TSz1934cfg0cpLvfCr
	 6cxpjgcTj+tPq+ALEjcRmiwx5A9SToc674rA8MVpSHW8M4JmuH6tb3lg+Odxuy0I5Tm1D
	 uu1PieRcU0mDjLc4fvwLRMH/deKdJPNR9VjUVY5Bmayoyax7yTi0Cok+gFwv0x+ZMnmj5
	 nUZfbyrplc8oLocoR6Q/nZ99U+wUs6CRdrbxq6jb0+Pk5IuDyNV7Koqhef2coPOeRCjTw
	 moNSXk/TSqImD+qRwvog4PdK92xYDa8u5vQR7mWwsz5lgjICwsCh4Tnsk/FSy66HzwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=EH4vpJMA;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5451606A333
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5451606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=EH4vpJMA
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8d1aec63541so317471b3a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369715; x=1796974515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrXlHHGVnf9++1N7KMq+tjKa9qi9TZ74Y/e15tLVolQ=;
        b=EH4vpJMAJewBUOrv7jvLpddq9jR+mgQodd+pvgsUD9C3EB3JeA08P5QEQZ+kwwmCoA
         s2hIvsNIkZrrm0+W6bxlLa7ln8pc1AfAqVP3NKZ+iLOan25kwG6bGOdI4tOroPmjTMXm
         FM5AqQjlXUT0Io9gfKmHhmZdWFxnfLCds+DDEkeoEcdwxLTK7YmQBnnEfPllCyP3+Z3p
         LKNWiNi/EZkFJ9IyFQAMRKXxiQcwm2lNClq6ExIfVxHz071YPQ65QVKhZQZckIQXUQY5
         FS04CUOxyw14uOcYIGz7pqqhnTjtuBM8cnQ0a2icQ1tcjAqdWEM75u2eDJWVYzCpVDmZ
         8i+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369715; x=1796974515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VrXlHHGVnf9++1N7KMq+tjKa9qi9TZ74Y/e15tLVolQ=;
        b=bBG72qGi4a2I9zU+xbfXovN87vbnqqXvMDckSpoy7cCoig1DIQnxd1ZEUU4CuwbN66
         JzZgsxwgIX8VBRYHXNH0fDT+HhQM94QkOUceHDyIS1g2hVl+aHSVu+GW5ft+RZ/9VoLJ
         zAJ5l8WJwQrZ0XUxG8DzBtWVbYk2/H0D/uO3xo6JdotHEsbyVkxWZhpDR5tiIzq8N80e
         GR42FSOQxsMFdvaJzeyavr9vTdKdsBG1Z8uhd8KkYyHnwIlktBmBv6QDH4Mb3zTB1CgQ
         EKkoxAdezMrjSa99W5gL6jdfJZrndULQNPMhq4yRPMHD1HcrmN6rjQIbHfMD5JctD0c9
         ShBg==
X-Forwarded-Encrypted: i=1; AL+hErHjDzop+vesZ+QDSQ+bYAff58FoKg88xFcfUa0vi6k1tyD1J05MyPVFyebSM7XpXJlJl5O7jp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BP9eglGkemyvCiTbWCgSGDBIkaNRc08vqv+KQN9TyQWMprr1m
	IYoUuReSO80JZAzXtiVlUJRJzxu2Co12xKQ0SKv/ggxY2txD/e9+V+yR2eugVuI5NKRFqIBt+XZ
	IwhdLAXndrdr5BIibKi5yVq2zPb88fXvESIY8wjr6OnlpvjvSqHZO
X-Gm-Gg: AZFdTZcGjuM0AIqrN54aGgvRPGF+9hJnK4sFCTLsMCoQKN9KWj6+O1WVDlDTAVBwlHi
	Vz+DBHrQrdXEUTerm/WLmFGHZKA0lc1XDcwbDr9VqMh1TI75mJOf+IHM2HNsWynOYeWh91i8plg
	pQs02Nw5Jl7s0YKVrf3/NHMhwyITX2qMRfPDdDPZFsRJ6ikbVYFNh4oa3NkO/XNg1cufilbB0FJ
	1B4ysBcmy5VRWsZb+3PFASkwEYiX4Bcbbp5jzT4pJygAUZCyhq+dGvCPVBydzifEGyBrMqj4e6Z
	vsIX/A41fXMPJnv8518+yvIYSfyxgo320pSGkMRScNIPEOyjAhda3eOcL6Nc7J4ySigQlNs1npc
	VZHPEronE+ejLGTTqzQ+ZNzzOjZbU+U7V5ojSJ22vZFn5CQ==
X-Received: by 2002:a17:90b:4a8b:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3b5e054f18cmr1052427a91.1.1796369715101;
        Thu, 03 Dec 2026 23:35:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 3/9] ip: refuse overflowing rtt and rttvar
Date: Thu,  3 Dec 2026 23:35:09 -0800
Message-ID: <5756b476-a4df-4fe7-b8f7-98223099ec2f@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

ip scales rtt by 8 and rttvar by 4 without checking the product, so
"rtt 536870912ms" sends 0.

Refuse values that do not fit after scaling.

Fixes: 54e0b2e71d72 ("rto support for ip command")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
rtt 536870912ms: was rtt 0, now "rtt" value is invalid.

 ip/iproute.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/ip/iproute.c b/ip/iproute.c
index ce7c9ef2..ce92c7df 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -19,6 +19,7 @@
 #include <linux/in_route.h>
 #include <linux/icmpv6.h>
 #include <errno.h>
+#include <limits.h>
 
 #include "rt_names.h"
 #include "utils.h"
@@ -1332,7 +1333,8 @@ static int iproute_modify(int cmd, unsigned int flags, int argc, char **argv)
 				mxlock |= (1<<RTAX_RTT);
 				NEXT_ARG();
 			}
-			if (get_time_rtt(&rtt, *argv, &raw))
+			if (get_time_rtt(&rtt, *argv, &raw) ||
+			    (!raw && rtt > UINT_MAX / 8))
 				invarg("\"rtt\" value is invalid\n", *argv);
 			rta_addattr32(mxrta, sizeof(mxbuf), RTAX_RTT,
 				(raw) ? rtt : rtt * 8);
@@ -1432,7 +1434,8 @@ static int iproute_modify(int cmd, unsigned int flags, int argc, char **argv)
 				mxlock |= (1<<RTAX_RTTVAR);
 				NEXT_ARG();
 			}
-			if (get_time_rtt(&win, *argv, &raw))
+			if (get_time_rtt(&win, *argv, &raw) ||
+			    (!raw && win > UINT_MAX / 4))
 				invarg("\"rttvar\" value is invalid\n", *argv);
 			rta_addattr32(mxrta, sizeof(mxbuf), RTAX_RTTVAR,
 				(raw) ? win : win * 4);
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

