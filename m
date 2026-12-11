Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992516;
	b=pXQPdKaRYOhClrx0GT1w/8n/PvA6LxoH946V8VRuZYoVl/MbNMUjab98lpL1h+EcDUa5
	 4SleFX9ZLWiBSZQ4lB+n23fFqGvYropIcitGWkIgxEb9FXRWGW3vHnPm6jfsRXYpcuGIb
	 QvkVzf66ce5dPGqgKgpG8VYT0nWzpeAZAAVpk//17BsjSSW5jnBGC3dOVHtBax7TL3/MJ
	 ATaFJ1vEU6KgGsVi6G5AJeGM2nizRJ1A5NlcEsBb1i89s0WgHiRSfaIgF4n4POGYOEF1O
	 ZQT3yHmg6iYxBMLjhAoulmeqGaKAg2qd78MLXiV080XcLufQk4uG/baMs76rBV10nQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/ki7XNDSpKMFBwXXqC/h+8eamO5oYPfDc7M5h6IWxE=;
	b=pHzJ5yP7+oRkGOqldVGw7mg4Sa7w3uuJ3j40VATSbGYZ669q/53cEXtaiK0IOYN+Sh9Z
	 rRo4jODxpF0mNzdC/UjmRGRoNJPrfy0ZrUN0Z/x6Wmenj3L0qcrRQR7caiC4R/7ix4c4n
	 euhYU5VjP5BL9Pv4+E1SGxPIsJ+4ZAjt7yyI11x+mQH7gVwzg22QzlLpQF9/f1E+2wWVb
	 KJvvvAL10tpow1fzzqMCaQH4cutePXeOM9qBVgLsA+J3HFLm6wQ9q6wlnqdH4jBYohOmw
	 5rSB3UnrF1gVKi5FpmFelG8SNjmkzwVXa1S8p6b+paHXZUURFCftQLiS9HeynYZp6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LPLeSyKR;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4404B606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4404B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LPLeSyKR
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so688167f8f.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992514; x=1797597314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/ki7XNDSpKMFBwXXqC/h+8eamO5oYPfDc7M5h6IWxE=;
        b=LPLeSyKRRuyquPccokfMCf0NqpN0euc6urUPSL38aGGBDHAIiWKwhGcq4rBzZABOqZ
         YEdvd2YIGqWROEgYYbX/7jsFh1GbCqPEKuwkV1qwtkGegOC6a3hCY2Cqjqr8z2gPb7Fx
         ZLUqle+2azYBtHbSsPupMjVkay0qpRMzowTCXdC17BFbqZZtJZKSyrRUhlVNgPbH3xAS
         8bjTXsPkV7Cg+/GagMFZpOmOMeH63H2TkeZwP1byazNIKA1BYy5OwZ8N1lOuqxTuUEZb
         YlCl9uPWNfQSfDx3oI1/WqSopy5P3xLP2JbGYMV3Bw0wdHObnUvlTBPtSzvBGT4sMcaq
         mU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992514; x=1797597314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/ki7XNDSpKMFBwXXqC/h+8eamO5oYPfDc7M5h6IWxE=;
        b=DmjqFysnFMEvIj+nGzWHtzzc8IVByQm9ukStsE1UnJb7zhgR9uVs0cMhqsYJait0FK
         jGYpxKNDOa+i8iw/kwGegt2r1DVaTLeg8dlJz/EFmWWWABtqy41t5IX9/k1lcg9rRwNu
         gobJpawoEUwY0N0cOzFIcY+DOAPkb6QnqAC0ELraAMw21tmsF9nWTfdYAW8J51h9WQ1y
         vdpAQGI5QmvFaTrMPe/g69jjOjUDS04ckHX97OLvWe8H3QXbPNg9Sp2UFG0yX+5tWi9t
         Ed4TQ8bIflCePXIumLgkvI/Ae/21U3fu9xYowsY0OLGIzp4y7P8YyzT8PCJ5NRIB/Yy9
         RSIA==
X-Forwarded-Encrypted: i=1; AL+hErFiWaes8agaciJldV5Jd8mpf52SKcsKfILJb08B6aPdxBYyC3DAFmnRWhkPhtpHH+JoqFzsbg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCXkqoG/kI5HWR6m63IivawQizJCoh5hW4KW5xYsqnc8IaRjF5
	JzclX83k0PtfvyXeOOtx/Dv77iVySXsjjXCzJW8bi3fc6vynDDkyUWRz0J9X31nSUDQ=
X-Gm-Gg: AZFdTZfgenhKlseBbbyF5POH68jjepmHaKY/6qG0YTbleCuzUceqaCZXn7+FkyorpLH
	v/uhavcj5d9OwI+kVoweyfMsov+MC7b6G/VmVrY291cuavjVeXgSUtnF/V2L+EnyrFIHgm7QSHo
	dl0ZECyodR2ltjmrmDsa05latOPAGh/HQuNn10Rxo9s8hP1RPhAMfAYFWR0GHyY4vVsJBlPN41l
	7UV7d5hLH/6OHBWDJ0spdpo3INnnKk7MSGpJ705fW8LzKRaRE3sKYZq8mxxaAVG+rwYX0ScjyXy
	KcWBfh7bbAZzOUCsUHQIfO9CemiMRQUjUpiZo0fcHAN1pdspCEBQgWyqxCulx6HLeTBfnKvtJ3g
	bdkH5M5RSiLmXWZzNllbuDoikY5MoN/xDddxCm8qDHD5e/uigbfy8nd/zw5KHzk0D1h95MlX7IF
	vbumqfr0xfBqCkrLk3m78Fug88oD6A1EZgieTuvcOcQe+GSZxQbi4ymLY61nGdsNzXHu6UVNBIN
	MYpp9V5P8illrv99Ve2kJw+TxmAxo8ZY47Q+pKZGJxm1SsCWkLjLSO+pvJyEzHjUkaPTRgeUp5s
	bR1Z7ONhSztoHfR5asjvO4oCcGq0bKhsja/3GPmFFGkkS0K9nYo=
X-Received: by 2002:a5d:500a:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e33fdb2b97mr3418380f8f.57.1796992514581;
        Fri, 11 Dec 2026 04:35:14 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b33eesm5434299f8f.9.2026.12.11.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:13 -0800 (PST)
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
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 11/15] bpf: report XDP link attach type and mode
Date: Fri, 11 Dec 2026 14:30:40 +0200
Message-ID: <20261211123044.4037985-12-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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
Notes to Sashiko:
 - The reported mode of an implicit-mode BPF_XDP link follows the
   current netdev_ops, so a driver replacing them (qede VF recovery)
   could change it. Pre-existing: upstream detach and update resolve
   the mode the same way through dev_xdp_mode(). Multi links always
   have an explicit mode.

 include/uapi/linux/bpf.h       |  2 ++
 net/core/dev.c                 | 46 +++++++++++++++++++++++++---------
 tools/include/uapi/linux/bpf.h |  2 ++
 3 files changed, 38 insertions(+), 12 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 284b65015acb..960d963d97ca 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -7020,6 +7020,8 @@ struct bpf_link_info {
 		} netns;
 		struct {
 			__u32 ifindex;
+			__u32 attach_type;
+			__u32 mode;
 		} xdp;
 		struct {
 			__u32 map_id;
diff --git a/net/core/dev.c b/net/core/dev.c
index 0aa0378835a8..122a69d1add6 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10914,32 +10914,54 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
 	kfree(xdp_link);
 }
 
-static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
-				     struct seq_file *seq)
+static u32 dev_xdp_mode_flags(enum bpf_xdp_mode mode)
+{
+	switch (mode) {
+	case XDP_MODE_SKB:
+		return XDP_FLAGS_SKB_MODE;
+	case XDP_MODE_DRV:
+		return XDP_FLAGS_DRV_MODE;
+	default:
+		return XDP_FLAGS_HW_MODE;
+	}
+}
+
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
+
+static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
+				     struct seq_file *seq)
+{
+	u32 ifindex, mode;
 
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
index 284b65015acb..960d963d97ca 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -7020,6 +7020,8 @@ struct bpf_link_info {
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

