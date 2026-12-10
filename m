Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897804;
	b=v5BBlUa/EPIl92EDlB4DjebTdv4smDkIumawuRx/O24XIpcS8/5VtKEsvI4eIdkPRE93
	 orYYBVs/yzgE7a2lvOVTPdtaVM/rFI9FFP0jmu72hR+Tuy57ugGCQp7THn8JnA7CMrKqg
	 Nps4+Jb/Izlm0KrPBcnR6nQMz6MFYWR+jJ4D7nFF06eOIH5aAuqSF0gdHkM6gP3EX+KqM
	 SmZ79JZWZw3RuQLk8aUuTf2FK6SYjnw3TIjdBIERJMvZkNognBvkPWdT2Kgw2W9oAVNkQ
	 Zm5kQRYd+1emOPVRsw36s/kAjDbfzrjzRDRXZuT5w8L/ak8y9mFbLTF4Fba/7HgfL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bTDlygWF+MXtno5I6eMnAIoPYeVaC9u+wzz5q+rzOQY=;
	b=mxEb3LEffaBkf67VhC2F7EES70XrEVV5T1LhLN1gO4cmvaDA3ztBCy8nBLigbgiYfWLv
	 jUY3VwRtWuTh6Jgu73igsKH4oOvtJiZoCwiJwQipRhHZUG6j8BeRyGldngs/wvWZT5qjU
	 Oz20zEtLIpnoYYryexO5TOKTXIiLEv/KS1Len8Psgapat1NwNkMb+EASBR1fYxQaWMZWr
	 Bz1liiJL0vsyyTaezBkkYJHcxQ1jt+RFbWjzJyx5wpmGBkWuqjArd06ONAVULCUctwIU0
	 yqmVMCTjaIuSxt5o6LkURZ5vTceTud7lfyHw2wXpIQcWAdVtJWf2G8UmW4m0mTVdP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzj6Vlh7;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28470606A698
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28470606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzj6Vlh7
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1a4443407so10245585ad.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897802; x=1797502602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTDlygWF+MXtno5I6eMnAIoPYeVaC9u+wzz5q+rzOQY=;
        b=xzj6Vlh7ghOUBe7EQ+cAmdxeJkdG/f3ZhybZKd6QRhdZTIp0LB0b6ITKu+YZpMFrFh
         MDBGUD5XCD1xIeijWStvY3ZrJ49lLCypG3L8XWjta+0B+yancUJWfS59XUoJk5WnagEt
         QVJ9nMtJDQ1UnxuvBoausYOECqEy23L7UGopBJML4VOMIWmagW9n7y3G8eBRRzH6Lxl6
         ksQbWO3S6yKbviOenvdF/F3fmu6qXse2D9S1vQ4mw77vbpCisPwzcoeiFbrWykui9cNt
         jg1LJoPOmdlZfx5Kn6yjz1SCUM+8X7xbx/v0LWQCjlpfBnhXp9BMG/Bk5xT9N5rqHgwW
         YxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897802; x=1797502602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTDlygWF+MXtno5I6eMnAIoPYeVaC9u+wzz5q+rzOQY=;
        b=UHd022a8+r04AleJl4cW63V5JrwzbdMjAAFJS5lpXI8qpvF4po0MZ/zmTg8QJE2FMn
         Ahx3ZC1lH8+dzc8Lvt9HU/OJTImA9wDLl8hHN6gVFSIuPuG5BTrU42RKhyRssLbsoHRy
         dT3/8XCLq8KTvhVz4JXzdadeEP+alhUNsKvXOsV9dHtqN3NSCBlfFrx3aP7MvcJ4TRJH
         /f7nJtwBpMH7TFnidDZObUyW3nwtEzhN9xYk2fBujqPbPBW8iQ22Y8sWt4txVI7JGDDC
         Cj5njbaNuKvJrqm4zghL+6Ap/6wEQ+X45+hECZGhOljQWtkOjwZtETJlt1b4lPAJVvBn
         B7Ng==
X-Gm-Message-State: AB4q+uH6iYjZkf3T6j1JHP+bIp2NQWmKQVkpaEr+am0K98EMBA1VwlJg
	sbOT/zeqXY3cEv7WDWAzenvkP9PRjz3RrtObXTf8+Hwt4kwIyLOHqAn9R64/y7iL
X-Gm-Gg: AZFdTZcR1eeerDbCbikTET9mjy/mZ3T4Q7DF/BxmiM71qx/dkNEjx+pvWKk6GSE5Tqh
	wzny+QDzOQvdurALcLmgk4JcbBQMkP8PMiYrMsN4qR0bK9jPJ/fKM07UEgvfRbadqnp8947nziM
	gYq86J1Sn+8H1C08Pdu8BH1uyT6m7qgVqsOeAh42jefWWJbu6ki7J2hMVO2K2lg7cLq/fU9epkz
	ZjN4Bwdqk2oqUxc4QCkBZ5NH/cbWB8LdcIwvCX+XHMLLK3Kby5k4xfdItX9ie5uR2eOfGAuX5s7
	fVMr6sxkssk0wwihfYvfwghPWg+B9N+h5DAeSfqrSH1rVIk/4EakY6ZaWq0XUs3bGNbI1dMmoXD
	FXCaL0sayMp1KMNWgc3Kat0GsbkWq5zKFJ5+gq2ooTNjQwlMMeer4bHA7+7A48Tmp8Xgx3N+InN
	DOiW6bT3Om+6vqTRaflz1jnv8qb7KIzSra3XTvYmlxHIJmF7F8o3eMd5i2xqFhVsjAdEfRRKo6G
	rEcI1l+sPtaOznyoJcwHbN9WZZwUZqjm4tYR/5OnvGAlg2nYz4+8r4j5e/u6+M5URLTggRqk/4d
	de/zz+62BGUqibjwBDZYEoeLgwZXHSaKmr1Eh2tN
X-Received: by 2002:a17:903:38c4:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f42c587a55mr60340855ad.34.1796897802284;
        Thu, 10 Dec 2026 02:16:42 -0800 (PST)
Received: from hjkim.. ([114.29.144.232])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm36586825ad.1.2026.12.10.02.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:16:41 -0800 (PST)
From: Hyunjun Kim <rlaguswns901@gmail.com>
To: netdev@vger.kernel.org
Cc: jk@codeconstruct.com.au,
	matt@codeconstruct.com.au,
	Hyunjun Kim <rlaguswns901@gmail.com>
Subject: [PATCH net v2] net: mctp: propagate local route creation errors
Date: Thu, 10 Dec 2026 10:16:17 +0000
Message-ID: <20261210101617.40182-1-rlaguswns901@gmail.com>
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

Changes in v2:
- Prepare and validate the route before installing the EID.
- Publish the route after installing the EID so it is available as a
  source address when the receive path can see the new route.

 include/net/mctp.h |  4 +++-
 net/mctp/device.c  | 11 ++++++++++-
 net/mctp/route.c   | 46 ++++++++++++++++++++++++++++++----------------
 3 files changed, 43 insertions(+), 18 deletions(-)

diff --git a/include/net/mctp.h b/include/net/mctp.h
index d8bf90741..604462ceb 100644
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
index 9f76ff092..d73b66207 100644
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
index 96fd75ea7..7d07ab68a 100644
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
@@ -1249,8 +1240,26 @@ static int mctp_route_add(struct net *net, struct mctp_route *rt)
 		}
 	}
 
+	return 0;
+}
+
+/* Take ownership of a route validated in the same RTNL critical section. */
+void mctp_route_publish(struct net *net, struct mctp_route *rt)
+{
+	ASSERT_RTNL();
 	list_add_rcu(&rt->list, &net->mctp.routes);
+}
 
+/* On failure, the caller retains ownership of the route. */
+static int mctp_route_add(struct net *net, struct mctp_route *rt)
+{
+	int rc;
+
+	rc = mctp_route_validate(net, rt);
+	if (rc)
+		return rc;
+
+	mctp_route_publish(net, rt);
 	return 0;
 }
 
@@ -1284,7 +1293,9 @@ static int mctp_route_remove(struct net *net, unsigned int netid,
 	return dropped ? 0 : -ENOENT;
 }
 
-int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr)
+/* On success, return an unpublished route to be published under RTNL. */
+int mctp_route_prepare_local(struct mctp_dev *mdev, mctp_eid_t addr,
+			     struct mctp_route **rtp)
 {
 	struct mctp_route *rt;
 	int rc;
@@ -1301,11 +1312,14 @@ int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr)
 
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

base-commit: 57aa721e12cd829037ac5390f882fca0082d87d0
-- 
2.43.0

