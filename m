Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196436;
	b=dDo3GPr63/BQmzjagI+hCec5uRcup2MiTVmhVkpHqMwZ/OdYaOH4N1Lkmr1ybnV4Y3pa
	 EHaWNpe3mIt7UUK+I2SNVZtCZG51JCirhkpMOvp3afqs3qOSbQA9phtpwVsFIYSYn9XZD
	 ZklmuIhB+BY501cP9lOAIAt434qu4EgrajaudojRKqf/yz71dMWMADV6rvP20nfSV3G15
	 X5Iv1IkUWuyQ1PZQzfSi4Q39YAMuTm4BdgPGd8clGyN/7rvPs6tor8E/Q0ixzGjBWRvzz
	 9F2unItB+DbOPVVmEMVh6RMBQkJIUm2zoUeZn+3+XgUwXhKvIqnk1VAL3yvLRSrm6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zNDRQ59Uoz3mzxJvjzhd1HtDAH68qJy0BvddiO9APH8=;
	b=t9k7w/iTHeKn3v7BMSIL4wSwBOE75vby0QYFQ/zO0NqcodMNLtPAmbVql1LU9wxn9UtU
	 D8Er2Hq+nNWucngqoy4ENux8EhIX8P3WhrHSnqBq96sNrL+dZQjAdWt13vOocdUQlah7T
	 WwyEj+o2o51WCdAwbbhx+UEP2Asg5YtAB0T3ED1l6ChMp1tjFWRU/I8DiYUfuFtEAMV5U
	 1zGb/BczVpNIAlluHMat9nqqQcpy7tw58a3dyaZzn47g6YM/KWjzLbPCDQXU8c98SOjPw
	 lGy18Qr6fd7W7apdnRPX8TgkaxFPp5SwQrTwZ4kU0OeK4bWbhZd6G4/uBhwvLT6pDpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="b6qC/g8C";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AADA606A68A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AADA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=b6qC/g8C
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso14509355e9.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196435; x=1797801235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNDRQ59Uoz3mzxJvjzhd1HtDAH68qJy0BvddiO9APH8=;
        b=b6qC/g8CpVFIp2/xPD4Eaoibg/ddNaFrY8vZqF5F4W1S8uF5XKJnUNY039bBMdZVdS
         7M9f+ogB3KQ9dtq50zwD3a4lJWP6OpIpJY7Ag1OPwGqktR6N6GK1CYhBYXVhyrP5Aej2
         GoPT7DxzuCPfQY28z0BSyNohWzjI/su3C1WK1q4JXyf75e6xVxT+ppTmCLsbHsI310CL
         H9sl/LmocyiELaPmkTnasORQtyuKpErFCZpDyg4SJWwksRv+rGSCGOzrjfyayxvwjic2
         7GORbCUUABz8goCVh+znC2Oya2EdxZS+nxxqdrQS4YbPo4l+B7tw2JZjFFeALVEdn3x8
         NqlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196435; x=1797801235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNDRQ59Uoz3mzxJvjzhd1HtDAH68qJy0BvddiO9APH8=;
        b=EJPxkJkcsJx0M+NzjsjD1dXwkk0RU0kK+tDwS94KJ0dE2ENvOtPdonCh9kyQzSQZS1
         ZwDVUqNAdtBA7YJgz7ormP2O/mQGfU6QVVnjuue3J628DP6wqAVGHL7w33xusCs5C1OF
         vwHpfP17oi+SegHG1PrVKb49+etYejlKmnZa8Y6qBe6b786SL50RzDlMImTYkM7sENWl
         ntM0PedpbYKH4b6a9AdlftvpU+lD2tDdj9ZyTONq0wAVmKImiNz4AgXI1cWrFTocB77V
         dqP8Vdsjo3Z/BbbAk+3otsbMZaEwDiwBZY828C/wUbXVYV7WwMDZ7tZKQIqPP1mFVENv
         kGlQ==
X-Forwarded-Encrypted: i=1; AL+hErGsjoqHgFZZvYQf+tjp42p8RVkPJT/I5/gcLxpc9Ffjhg4to75f/hocVdiDohKbswWTi3ybo8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AV9oX6kRInuX10VK2U3SasTmLuwyWjW4WM0GOZIyRfF+5NMWt
	zFMvA2JYv/7b5nZDRvd4B3CxGPEfuWV21MgtB46+0aXzamDlAcM/TYD8oKjbNq4QIZk=
X-Gm-Gg: AZFdTZc+XDuPkFjXfQkEO8ktzJxGbuuXrIt+vpx/zVTW2nCxRIvip3WC99Fl0auNmgK
	FhGQyxmpKBNBM3fALpjYLL4eJ2s6ybxDZlVU1d6Anxl+gSe8btMk+8qCBbCOMiW5j6psGd3xrnV
	toyHHGiUCBfyXlD//Dls9liUSOs8OGkgi4B5MCed9WM3LA4bIalEO+Ks5cREzDYxEZneGPzkuH9
	r5vihh2VI1yRwadCgI1YPrmz0EdPeOkGwoRCTiw9TcHFH7pFrwI5WKAJ3TsTM0S2HzRV2WQja5h
	qBdyrEPimXgGgaLjV/J/zo7gFsvmwKfG2w9p5QTnEk+Y44U+dJE7oFF2Cg0tpl5xIyKyFj0wRpl
	9MHpAf6DIQd5wVPsKGqdqguDTB3vyQTvLF7lnEUy9a0epPK2sJxgOzSDRap7LIhvw2RNx3Mm2f7
	GuGaDzyGN/3hHCyZh3AzSe7KKx3AK7WDX+kbq97/ODwD4qYBdmubLcV11mm6HjSYnHix2IdraMK
	L4KncR9eMwNymJyaOVbJ+P4Mc+J/Ns6SdNyHTMdUysI6xxo87dqjYPmcY/AVdGmkMeh8uFLl596
	oMJc2+M8cyK6zrv0cYciZZuqWQtj0RKWbR6ntTkayCqsljcAI7/Qb1g6g14tbdWm5z3ZyjOoxQ=
	=
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr80374745e9.18.1797196434901;
        Sun, 13 Dec 2026 13:13:54 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64cc9cdf9sm5787622f8f.39.2026.12.13.13.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:54 -0800 (PST)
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
Subject: [PATCH bpf-next v2 08/12] bpf: report XDP link attach type and mode
Date: Sun, 13 Dec 2026 23:13:30 +0200
Message-ID: <20261213211334.3483437-9-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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
 - bpftool prints attach_type and mode (patch 10) and the selftest
   checks both, including 0 after detach (patch 11).
---
 include/uapi/linux/bpf.h       |  2 ++
 net/core/dev.c                 | 46 +++++++++++++++++++++++++---------
 tools/include/uapi/linux/bpf.h |  2 ++
 3 files changed, 38 insertions(+), 12 deletions(-)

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
index 674824ed1d26..3ad024bb482c 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10920,32 +10920,54 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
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

