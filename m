Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514877;
	b=Fw/6FB2L71W9/UltFLcONS5ZICMour0dOMHqbFeAmIJ4AbtWesUqikkS5cjH0LRgA8pj
	 tvR8YW6A6MREb5Q8Fs/t6pdLo7kcavAtvhUscUqFQaj4es0PQShGbGc/IiMzUmd3uE7UI
	 KZ6Wv4mhBz8g6AIR88t8injglllQlRcaWX9vfLTY/9LkN1BFUnz7eEtPqlNG+Bm7sKEX0
	 znhjdiCkvlJP8bzfB0Os0735eI226gad3B2LbZM0aGajsK3M6lkswk5pdGMKkgB/89pWq
	 DbqSip1R5hUsN2szo8xB6cAC8F6iya2Y4XbOew+0KrLsTG+nC+tvWp76Sas1QYsZg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nhj/ZMHPle0rQ2eMfxqXYMN9pSsAPUKS0FOTNaB1YnU=;
	b=u7TXwOtnJPY7eObKvHE9Ch4RfqU4bzEV5eXP+q9/VwmN97vL4543HrqT+SqegDDWZaRf
	 LUX3ZLy3+Zio7B5eeyQKAKZuN+UeUlBnN6zIOhWuy+0t/mks/3TDstfVz3KydzQY/nLr8
	 OQqrwss7DUeGr4R7qCH8Y2vhqsYUcnnE0XaPl+EKoS7hLMuNkXxhxvxPJLHoXilIh2+GR
	 xbvvoikiF+Sqg8gtPYGXDli2+kK74AQoxQpsKfJ9gKveAPxUAncjizFYqhX83oFFrvbK5
	 LoKdDHiLjvPVj0zcNJaDm2Ce1T0DPL6DsqL75rU002Wzo+vjcytGhp+AEBMUCwUBvTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=UuJTRjzx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAE5606A6B5
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAE5606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=UuJTRjzx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5999885e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514876; x=1798119676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nhj/ZMHPle0rQ2eMfxqXYMN9pSsAPUKS0FOTNaB1YnU=;
        b=UuJTRjzxcW47PwaFPEilXo8Ai1dQjpsSJ/HcWSDylUi0hGpUHDDWvVPPJYahb0SBDQ
         qg+YanVZSf4WYtpU5Q5FZGpP/gZb990LELTzRS3no0XY8NjOc+Y2WFsbA5Ia8OaaHgl6
         UMq1fyP+yD3IgP6Itn/y+xdrJ13nFZ3hTJwD/Q6cDcNcgi6he8yb3lUYQpr2hc3qqGUe
         gqKOSTxmGtoJLA9n5IVFH69zxPZcteEXrBxjKmhIsvw/61XDMoAQZKm2ke/rUxaggMz2
         1vwPKBCGU4sdJacrH/7p6PsMpupLHARjLzmEXJ6Cuj221SEPfNkYqGw5zF+hggpmTBPH
         vKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514876; x=1798119676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nhj/ZMHPle0rQ2eMfxqXYMN9pSsAPUKS0FOTNaB1YnU=;
        b=sYX9wdYgT2082qGrqBuAgtoGYf5NMFBJLaxzLhmf9s0rsZDQyZyMCmPl5xpGWi1ZlU
         URnfthFXOTKZSwDCfFCTTLN4JYKvSZmcZugjwlHAzV2w4V6Lr5egtUKclsc9GSkuf2Kj
         Qwxl6uJOnyunB0qRSisee61T4tvdIKGigiPT1Ccw0XAhXhGriHT7939XbkUJsGFhVB9o
         Y9uITbATNTfwKUZnpsa5TJJKkRsSBiCJi1Vc8VIGM8Fwsztb0VFe5cQTAlODF82JY9bd
         HOwO0vtIhe7waBNDsdG4ViUT6UixCn1o/dFMP1FUgaRA66B4/dKBbhZldY4/8jaAfohd
         7c/w==
X-Forwarded-Encrypted: i=1; AL+hErEs7J93YLTgo67o6yDrGSyp+JLHNSqRvX4UfOwc2YwOdGHSkbY+mKsH1xBSG+6TJG1r76OsIK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS+ylyrwi+wkSmVT5uRZDzbVRRvRlg/thQUi97UJqbBvv9mDQx
	Bsg+Ys1q1jT+Aid0pZnLPNQP4NmqDXRyrQGGQuP3uk8e49PFsi6wfjNjTRl4N51PMV0=
X-Gm-Gg: AZFdTZc2ItRtPnPcQWGy111j9nZOJ/+jJ6hTDXv7X0nfxyddYuUcDY77yz52z3Is0nE
	P40y5WkieMVx/y1fuD5vtsFo86pQkiNShX8a6QxH8E6ReY5T5sGkeYsXuDWz0ve+1kaNA3p5ybh
	dQU6koxuhV4jr7OGKhQubgGB79HQzpH/3hntxuRJw9zfnlqnIWLjSxLFmItkqMFj5HSuPaxjONw
	ZZKQpkfa+X2NThwP13UwVuGwfCDAhn+9Dx6cQ57RbjgziRrNuZ9qjPekwwSoq03lClftPdUY0kt
	u21gSexDA6l5SQGW0DILLgbCDwE7zbRvz07qJfbc3XxKP7OyTCqwAO8IogCR4j2mG2p1kymfV+j
	FM0NenG0DkgqV6ftws7ujfrvHxGPPpsnlvIFkeZrypDnbJTY8eFE1EmW9aaPn0+uBIMyEqpPx8N
	FUgII83O0BCO8/IZVaP7nJGoT3zn/q2Xc7oefXfseVx/3/CXrAvXhNOQxdJbSTCUoUJnMH3LA3m
	VZKmuu6tUd/3+vIBv0PjvN1lxDZvAbue7D0vVt/6OZO809vj2hpUQtES2Dt1Md+VURYXom17KWf
	8/XvpL5LfUPqXLarpwivl55pa9vxgBZR0R95KrEBjwxqAoW24g6Wf90YH8FIwBHPi8G/2qtE
X-Received: by 2002:a05:600c:6748:b0:4bd:9711:25d1 with SMTP id 5b1f17b1804b1-4bd9e0b3e80mr30827975e9.11.1797514875887;
        Thu, 17 Dec 2026 05:41:15 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5c327725sm12932160f8f.33.2026.12.17.05.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:15 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 08/12] bpf: report XDP link attach type and mode
Date: Thu, 17 Dec 2026 15:40:58 +0200
Message-ID: <20261217134102.1002987-9-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Report the attach type and the effective mode in XDP link info so
callers can tell multi links from legacy links. The mode is reported as
XDP_FLAGS_SKB_MODE, XDP_FLAGS_DRV_MODE or XDP_FLAGS_HW_MODE. Both device
and mode read as zero once the link is detached from its device. Print the
attach type and mode in fdinfo too, through a helper shared with link
info.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v3:
 - Use dev_xdp_mode_flags from net/core/dev.h (patch 5), which the
   multi link code shares, instead of defining it in dev.c (sashiko)

Notes to Sashiko:
 - The reported mode of an implicit-mode BPF_XDP link follows the
   current netdev_ops, so a driver replacing them (qede VF recovery)
   could change it. Pre-existing: upstream detach and update resolve
   the mode the same way through dev_xdp_mode(). Multi links always
   have an explicit mode.
 - bpftool prints attach_type and mode (patch 10). The selftest checks
   both on a multi link, and that ifindex and mode read 0 once its
   device is deleted (patch 11).
---
 include/uapi/linux/bpf.h       |  2 ++
 net/core/dev.c                 | 34 ++++++++++++++++++++++------------
 tools/include/uapi/linux/bpf.h |  2 ++
 3 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index ce27aaa8bd68..84d97833b180 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -7017,6 +7017,8 @@ struct bpf_link_info {
 		} netns;
 		struct {
 			__u32 ifindex;
+			__u32 attach_type;
+			__u32 mode;
 		} xdp;
 		struct {
 			__u32 map_id;
diff --git a/net/core/dev.c b/net/core/dev.c
index 34fba465a416..553c5425a11f 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10938,32 +10938,42 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
 	kfree(xdp_link);
 }
 
-static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
-				     struct seq_file *seq)
+static void bpf_xdp_link_state(const struct bpf_link *link, u32 *ifindex,
+			       u32 *mode)
 {
 	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
-	u32 ifindex = 0;
 
+	*ifindex = 0;
+	*mode = 0;
 	rtnl_lock();
-	if (xdp_link->dev)
-		ifindex = xdp_link->dev->ifindex;
+	if (xdp_link->dev) {
+		*ifindex = xdp_link->dev->ifindex;
+		*mode = dev_xdp_mode_flags(dev_xdp_mode(xdp_link->dev,
+							xdp_link->flags));
+	}
 	rtnl_unlock();
+}
 
+static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
+				     struct seq_file *seq)
+{
+	u32 ifindex, mode;
+
+	bpf_xdp_link_state(link, &ifindex, &mode);
 	seq_printf(seq, "ifindex:\t%u\n", ifindex);
+	seq_printf(seq, "attach_type:\t%u\n", link->attach_type);
+	seq_printf(seq, "mode:\t%u\n", mode);
 }
 
 static int bpf_xdp_link_fill_link_info(const struct bpf_link *link,
 				       struct bpf_link_info *info)
 {
-	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
-	u32 ifindex = 0;
-
-	rtnl_lock();
-	if (xdp_link->dev)
-		ifindex = xdp_link->dev->ifindex;
-	rtnl_unlock();
+	u32 ifindex, mode;
 
+	bpf_xdp_link_state(link, &ifindex, &mode);
 	info->xdp.ifindex = ifindex;
+	info->xdp.attach_type = link->attach_type;
+	info->xdp.mode = mode;
 	return 0;
 }
 
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index ce27aaa8bd68..84d97833b180 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -7017,6 +7017,8 @@ struct bpf_link_info {
 		} netns;
 		struct {
 			__u32 ifindex;
+			__u32 attach_type;
+			__u32 mode;
 		} xdp;
 		struct {
 			__u32 map_id;
-- 
2.47.3

