Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997747;
	b=E11WGRa4BmsWJwWR/hLgIsYnTNgFBsTM3Xkq4gVUMLSZDkYjmcQnr71vQSoViUu65KkQ
	 nI7a9WS+Hkxsliqax0+heHfJClfyuJRQMwBXKHyhunwV2hocsAdSgVoh62bAL9d8Oc9q/
	 yGTMC44YdDsRTeL7inq8noLJLhJ2+rOzfk5YylfazlDqPZJWzxb5P27LfLlfhoD+8RiFu
	 0fcxeF8JDHTnhEAPqdwv3XHT6PXJdRL9qi10s7ycon30qw7yGFKDAiZvxxn+Dg3faM1Le
	 Zic4IeuZj+iIvcc331xGCh829oJB0JiFbNvZXaYd0iCpCgMSqGYcoQmPkwrcRIPIOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N5TPkF7EG8T923RVYjT/y4P1eSurDosmTSIB+oN9xG8=;
	b=lPhUycr3h6xu0WszKCn+rVKhzCHTJLTPzT/ntH8kx6Yiy9fcYGW2k1ow1nKBdpPy7hrH
	 aad3cpDF1HW2FSc1eyCM1TaFpynrx1OQgTve7F0hzvf9mLfX1jQRINsnoXswU/sLb3+lz
	 QcguJRzDxRmQg6o0RQEEDqF0XgRaPSsOe70tW1nx3vDZo1QGka13DPtndtq4oid8yBfeD
	 GPxTj3YsRVef36ZM3bYyASmGOhWkchNd9dsjb1uhk0DC1etM9kcno2XwBpMMFoYVul/r6
	 YHon++Ndd0IiLyOAVQR4S/j2b761ZD/xyTPZaRVtq6GP15qbU8UW7S2qpamd44TD5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYfTwF5Q;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB64606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB64606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYfTwF5Q
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04ad2c46dso5300485ad.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997746; x=1797602546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5TPkF7EG8T923RVYjT/y4P1eSurDosmTSIB+oN9xG8=;
        b=yYfTwF5Q3cbeXOdsc6U0h6xyxWoOl7JOj81d3c8/cd2y6C4CJmOQuWP9P9sX+CLPhW
         xIPVp1ol8j1VTL+mXgO8tYRWmJWVUYgpDUW9ILSOL+6Nu6svwWEWmQNaidpYqOO16Kfp
         j5TCz97hYEev5Jop/X06ydZwWm+/cWqH5GhEdxGViU1b4yvOh0YLT13MfdNJBFz+uYUV
         4r7/tXVzSzLYvyqYrYDrNboRs2+akMMR2Z5w1PPvc0jYn5paff2yCLCfPfYq5H1tllHk
         z/Z2/dUYh8JR/o9RM8Eo6rUduS0elugpT7Btzv0igpH+7QylaOb2rHsFT8w/U4iBF9hv
         jTlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997746; x=1797602546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5TPkF7EG8T923RVYjT/y4P1eSurDosmTSIB+oN9xG8=;
        b=Z8lxMpbwZa0qwKtav3Xe6avNWtot1q9/4WZGI7er7Lcd33x3a2Bc+3VPPBDYUIikxj
         a8FLAcy5ODMvLER4qxrbfaB1hNpJaQm6t+Nl6VKeRVD3+Mbj2+Lew8S7EaglJgba4ZSP
         kAv8FAOfpzarR+9Iv4zCmIhYIjQrlPvGay49tz661JY+7nS3XMVIVaSi2o03Aii3cJYD
         sEff5dB9azWnYz/XY/pNNsrKfr4MrmQnTlMimbmkSDnAIeoqK+gH+4UGAjyYHpX6niBI
         SNpETGCpw2eg0tM8JTYPB9j0c5PaXBcFF1/kt7vZuwoeSYAfmC13eFzxVb34b1mj+BXa
         N0wg==
X-Gm-Message-State: AB4q+uHzYsSdsfkK5yqLgOddcFL0Zp0sJ7v6CJJmPR4yXdA4oM8H8O/w
	FMml/ngwNv0CFENTH/828/as4SK0tQXkaey66vIE6bIM6SfmwIr1ysu8
X-Gm-Gg: AZFdTZe/Vap2FnTVJ4XCUoZBurWnE8mqwjwZv2jz5XVORvjn+ZWzmRLMuqrLcHQevBp
	mmnc3ktx7NHYSd+s/d7sV1vOj1s3OmgpLl08BAM9E5h4e1q8NT5qpsKXSrxCaTPbXVjJPJd0HIx
	w3mQAOieV1tVK5GeeiMr0sS00LNBnFx+swA7aixdJ9023GPxO8bwVvUBPRtKvuRx+TG/UTE3Rw9
	yV6DfmF7Elx3oPvHukub0m849q2FadYwCXWDPrtVWfRX9uuFtX+3rZVI9ADxFZfZ+5rIKxxZ+fc
	uxbZl5pyUbmsP32WX5pSfyua9rFQTBxJtHenZ2lODaRAQcmOEP2ycXZbbR2OlHC0j8o49Jcmc0Y
	9eOJ5vewGAUfQ+XHkEO/8orLy6deNT9oMYoxpGh+2uFhFbM/xQrLEnEfSqZFDD7TsK1cwQZ4QmK
	AwtGGIOK3QYacohjNDWLHqVKRpowwcKdcC637ceciWPzBGKOVB7yB+E5ZEmWBuuGfM1jDQuJgUe
	xzqMvIPrwLUWnDhelJ46rorwR7cS6xEHYLZsBRYVWuidzvTdg3OLJzZfEdZrwP2+FarZimwad5+
	B7grvEuCvpVNuTt8PEh5mT6XIkXrxk3c4kUQujdf558/XJZNl2V+Gui6pU1Bkw==
X-Received: by 2002:a17:903:191:b0:2f1:6ccb:e367 with SMTP id d9443c01a7336-2f47bc5153amr29165925ad.32.1796997745967;
        Fri, 11 Dec 2026 06:02:25 -0800 (PST)
Received: from hjkim.. ([114.29.144.232])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab83esm18784665ad.62.2026.12.11.06.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:02:25 -0800 (PST)
From: Hyunjun Kim <rlaguswns901@gmail.com>
To: jk@codeconstruct.com.au,
	matt@codeconstruct.com.au
Cc: netdev@vger.kernel.org,
	Hyunjun Kim <rlaguswns901@gmail.com>
Subject: [PATCH net v3] net: mctp: propagate local route creation errors
Date: Fri, 11 Dec 2026 14:01:39 +0000
Message-ID: <20261211140139.10887-1-rlaguswns901@gmail.com>
X-Mailer: git-send-email 2.43.0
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

RTM_NEWADDR can return success and leave an EID without a local route
if route allocation fails. Prepare the route before installing the
address and publish it afterward.

Found during a Codex-assisted code review and reproduced in QEMU using
a test-only hook to inject -ENOMEM during local route allocation.
Codex also assisted with implementation and validation.

With the fix, RTM_NEWADDR returned -ENOMEM and left the address and
route tables unchanged. A normal MCTP request/reply also passed in QEMU.

Fixes: 889b7da23abf ("mctp: Add initial routing framework")
Signed-off-by: Hyunjun Kim <rlaguswns901@gmail.com>
---

Changes in v3:
- Spell out validation, continuous RTNL and ownership for route publication.
- Document why publication must remain infallible.
- Restore initialization and cleanup requirements for mctp_route_add().

Changes in v2:
- Prepare and validate the route before installing the EID.
- Publish the route after installing the EID so it is available as a
  source address when the receive path can see the new route.

 include/net/mctp.h |  4 +++-
 net/mctp/device.c  | 11 +++++++++-
 net/mctp/route.c   | 61 ++++++++++++++++++++++++++++++++++++++++--------------
 3 files changed, 58 insertions(+), 18 deletions(-)

diff --git a/include/net/mctp.h b/include/net/mctp.h
index d8bf907..604462c 100644
--- a/include/net/mctp.h
+++ b/include/net/mctp.h
@@ -304,7 +304,9 @@ struct mctp_sk_key *mctp_alloc_local_tag(struct mctp_sock *msk,
 /* routing <--> device interface */
 unsigned int mctp_default_net(struct net *net);
 int mctp_default_net_set(struct net *net, unsigned int index);
-int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr);
+int mctp_route_prepare_local(struct mctp_dev *mdev, mctp_eid_t addr,
+			     struct mctp_route **rtp);
+void mctp_route_publish(struct net *net, struct mctp_route *rt);
 int mctp_route_remove_local(struct mctp_dev *mdev, mctp_eid_t addr);
 void mctp_route_remove_dev(struct mctp_dev *mdev);
 
diff --git a/net/mctp/device.c b/net/mctp/device.c
index 9f76ff0..d73b662 100644
--- a/net/mctp/device.c
+++ b/net/mctp/device.c
@@ -185,6 +185,7 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
 {
 	struct net *net = sock_net(skb->sk);
 	struct nlattr *tb[IFA_MAX + 1];
+	struct mctp_route *rt = NULL;
 	struct net_device *dev;
 	struct mctp_addr *addr;
 	struct mctp_dev *mdev;
@@ -229,16 +230,24 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
 	memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
 	tmp_addrs[mdev->num_addrs] = addr->s_addr;
 
+	rc = mctp_route_prepare_local(mdev, addr->s_addr, &rt);
+	if (rc && rc != -EEXIST) {
+		kfree(tmp_addrs);
+		return rc;
+	}
+
 	/* Lock to write */
 	spin_lock_irqsave(&mdev->addrs_lock, flags);
 	mdev->num_addrs++;
 	swap(mdev->addrs, tmp_addrs);
 	spin_unlock_irqrestore(&mdev->addrs_lock, flags);
 
+	if (rt)
+		mctp_route_publish(net, rt);
+
 	kfree(tmp_addrs);
 
 	mctp_addr_notify(mdev, addr->s_addr, RTM_NEWADDR, skb, nlh);
-	mctp_route_add_local(mdev, addr->s_addr);
 
 	return 0;
 }
diff --git a/net/mctp/route.c b/net/mctp/route.c
index 96fd75e..2e12581 100644
--- a/net/mctp/route.c
+++ b/net/mctp/route.c
@@ -1207,19 +1207,12 @@ int mctp_local_output(struct sock *sk, struct mctp_dst *dst,
 
 /* route management */
 
-/* mctp_route_add(): Add the provided route, previously allocated via
- * mctp_route_alloc(). On success, takes ownership of @rt, which includes a
- * hold on rt->dev for usage in the route table. On failure a caller will want
- * to mctp_route_release().
- *
- * We expect that the caller has set rt->type, rt->dst_type, rt->min, rt->max,
- * rt->mtu and either rt->dev (with a reference held appropriately) or
- * rt->gateway. Other fields will be populated.
- */
-static int mctp_route_add(struct net *net, struct mctp_route *rt)
+static int mctp_route_validate(struct net *net, struct mctp_route *rt)
 {
 	struct mctp_route *ert;
 
+	ASSERT_RTNL();
+
 	if (!mctp_address_unicast(rt->min) || !mctp_address_unicast(rt->max))
 		return -EINVAL;
 
@@ -1240,8 +1233,6 @@ static int mctp_route_add(struct net *net, struct mctp_route *rt)
 		return -EINVAL;
 	}
 
-	ASSERT_RTNL();
-
 	/* Prevent duplicate identical routes. */
 	list_for_each_entry(ert, &net->mctp.routes, list) {
 		if (mctp_rt_compare_exact(rt, ert)) {
@@ -1249,8 +1240,38 @@ static int mctp_route_add(struct net *net, struct mctp_route *rt)
 		}
 	}
 
+	return 0;
+}
+
+/*
+ * @rt must have been successfully validated for @net.
+ * Hold RTNL continuously from before validation through publication.
+ * The route table takes ownership of @rt and any device reference it holds.
+ * Publication must not fail. RTM_NEWADDR has already installed the address.
+ */
+void mctp_route_publish(struct net *net, struct mctp_route *rt)
+{
+	ASSERT_RTNL();
 	list_add_rcu(&rt->list, &net->mctp.routes);
+}
+
+/*
+ * Allocate @rt with mctp_route_alloc() and set type, dst_type, min, max and
+ * mtu. For a direct route, set dev and hold a device reference. For a
+ * gateway route, set gateway.
+ *
+ * On success, the route table takes ownership of @rt and any device
+ * reference it holds. On failure, release @rt with mctp_route_release().
+ */
+static int mctp_route_add(struct net *net, struct mctp_route *rt)
+{
+	int rc;
+
+	rc = mctp_route_validate(net, rt);
+	if (rc)
+		return rc;
 
+	mctp_route_publish(net, rt);
 	return 0;
 }
 
@@ -1284,7 +1305,12 @@ static int mctp_route_remove(struct net *net, unsigned int netid,
 	return dropped ? 0 : -ENOENT;
 }
 
-int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr)
+/*
+ * On success, store a validated route in *@rtp. The caller must publish it
+ * before releasing RTNL.
+ */
+int mctp_route_prepare_local(struct mctp_dev *mdev, mctp_eid_t addr,
+			     struct mctp_route **rtp)
 {
 	struct mctp_route *rt;
 	int rc;
@@ -1301,11 +1327,14 @@ int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr)
 
 	mctp_dev_hold(rt->dev);
 
-	rc = mctp_route_add(dev_net(mdev->dev), rt);
-	if (rc)
+	rc = mctp_route_validate(dev_net(mdev->dev), rt);
+	if (rc) {
 		mctp_route_release(rt);
+		return rc;
+	}
 
-	return rc;
+	*rtp = rt;
+	return 0;
 }
 
 int mctp_route_remove_local(struct mctp_dev *mdev, mctp_eid_t addr)
