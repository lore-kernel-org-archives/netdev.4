Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429038;
	b=dq9p0UMaSuywfEruzjuOlzRBUo3npKjiz52XpqwFkwzCm0GDV7MKmjAyBI0DzP4/DFBE
	 eSzzYHs0/PFLQ3TjIEI8gzyDnumfmfk+tx+ErFMqXnLFX0Njkj8efj9VOuYYbSqV3qaVn
	 MkkeIzqAE7TiRe6DrPxgNy8bIfe6MrSIN4HElxhScQoCyW+yMoBlJWeJAikKBQyZN9AVj
	 ppKhX4S+WUcpHFK5BqP+riexx36ABjIvCllm37FpOwE9Fc2C7tEuzQkFsDLT8tptj8T2p
	 c7pf3j/VtmYuZr9uwv73tfhO121BPnVjenloffz5gZFSi+0FrvPpIGlfczbWfI853Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fFRyQSKgMKmqcJp4d/Fq/8s/o1EntY1Bxq0XNAvvJgI=;
	b=Ec4fwSgyeows65+k/kCo6d/JCcJZo/YFE4JqgszZRIPMiZoCNJ2undKpY6Q3e6E3cve4
	 Hft7gxgk+BDmEJZUyr4aF8yLfDpQmm8kiNbTcLvYkSf5TRcgnAODtvWmMHvIEQH3bfBKm
	 GWoLSrMQnT09gyaTuQyk09ZFTrwfBDdb01Yres3eGwUDOpKWRWIX2z7v6YwUYXonNZ3SZ
	 eICxin6LDw7MmIRKnXEKzy0IOemp5fbqq4erAC0ipztHGGy5tgWrk7Nn0hLju8goLCnPZ
	 C1KDlEgS6m+5BRU/yo+NXie5EjTNrW7E6ZzIPUD9wTkYOfZ3Xt/5HIzWo0Ak8xynMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTq5ER98;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C98C606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C98C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTq5ER98
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-38754910f39so180019eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429037; x=1798033837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFRyQSKgMKmqcJp4d/Fq/8s/o1EntY1Bxq0XNAvvJgI=;
        b=fTq5ER98b6sdAU5TdiTRRnr3Na3z+YuY902zXkp6Ke/feGJ11mKLofAVCpjrgg1sOL
         BpEcN2DcF122m399pr5MAGmP7thdM03ouZB4CBAvWDO1Pr/G7nGl9211ZzNBF8vt7B/e
         nb6x6RYfL3ymLkP47ttGsKq2n7opln0USEsa+aHK09CUZyXNFLSs5N8e+eWktnRUyw3f
         jOpMLYnjIAakcXEYeEaRcMu1ZEI4FrWczj57BLoQaYCmjUErvr6/SEqHVlPEUhxeAhSr
         Lrp3pQQgy4F4WkxES0YT0NWXNLCQUAB7ZuEWE6pXHE8QsUn8YvNwmE7zAdlCLBlTDU49
         3MHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429037; x=1798033837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFRyQSKgMKmqcJp4d/Fq/8s/o1EntY1Bxq0XNAvvJgI=;
        b=WDekFA8mg2Qd8tOxR5ACGwiy7xFy7RrszuUidZUQ1QZJQwEnH8rQJZZkoIp4SZwn6/
         rPsHjiR4NHLpdjaXSASN9NzK6x+pyD9P4DaNo/fik/872ts/DfCejJ+GdIaZ7l3s0bCg
         R3AetElmdetVhmLJ8p8IMQjxU+gnYdIbgh3aRyJO1Bhmb7inxlQcJL6+1MvAKLoefo6Y
         k0B/HkHFE2M4yCiqBqHNU3UXW6zmZnR3DdFWo+ouD8TT/23l1AArtCuidRLPU+N7J110
         m6exVPSCopSlbStfmc0RsPkxdaXwJ6qVBtFVhRsOS3Aw8IVLMhxCp2faUUN0zNYY/ErP
         6bwg==
X-Gm-Message-State: AB4q+uEFAqYjouWp7kXJdfdepTIHCN7/1tT/jRd94oC0guOMiSWfBY+e
	6eyCrOH9CoGmBxOAkFnitN/RfllbcrXGu+1qKMYvz1QZmmQuvmY7PTJzR4Nt2dkzb10=
X-Gm-Gg: AZFdTZdDPFE87V9W9yrq5cucave+vv1ergsug7LrKsVKcz5c+KkGrQfPZ6DXf7p6+or
	CUxx9+0Ql2YvoTWuEM4aeuWC/od4PtublIElzmSV4uSYRaE6m9UpZbFXtIyv+KrwPNcU6+dz/F3
	VXU6YWy2/891qvIcoKDohDVOJ/B2oz8lfpNCExwvfG89za2HvJkRAWweBJqjt/CYY7LnUv1zslt
	VypdVk4FocLeU1eTtH5FYAtDLDbcgD1srHkvZUA3JHvKEa6vBQikgwN04R0vuoakudeuc1ccJ56
	5lrAYxmNDp8Qx63mSktDOyiWuQH8e70mwgvLQQRUTVKG0Z3JDNcaqqMrMj2RbYYXSj/dMc0TDZE
	T+3GqyZLXsUq7XPn4TkWFphmQvk+UmvpV8Rrs2PCbTi8WCwGh3dvEPd0odoibMc/Z0BnhP14pDK
	kza2uGAjnNS2s4wYSMkuDZuTN3HkVRWiI2LdpcvEVlvGCThU4gA5BSfuylS/WxOuCgNjLIBvbBt
	GWicLgCDf0j6DuXWzpV/dPm4T8RjhLJ8wUJPKpSVr+HRDkSMh24moPqGLSMz0+cxdexiVVllFcE
	ehHKQoBivBv5mr0g6rNF8RT1qy/t5XjrrezuHYV/hBdyf7pG4iaP4g==
X-Received: by 2002:a05:693c:8801:10b0:386:b429:fe0 with SMTP id 5a478bee46e88-38a57663656mr2033017eec.16.1797429036478;
        Wed, 16 Dec 2026 05:50:36 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:36 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 3/5] ipv6: route: protect confirm_neigh device access
Date: Wed, 16 Dec 2026 21:50:15 +0800
Message-ID: <20261216135017.742-4-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216135017.742-1-n0ps1edzz@gmail.com>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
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

Route teardown can replace dst->dev and release the old net_device while
ip6_confirm_neigh() is checking its flags or confirming a neighbour.  Use
dst_dev_rcu() and cover every device access with an RCU read-side critical
section.

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/cover.1795754281.git.n0ps1edzz@gmail.com/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv6/route.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73e..8e1d155 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -257,16 +257,20 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
 static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
 {
 	const struct rt6_info *rt = dst_rt6_info(dst);
-	struct net_device *dev = dst_dev(dst);
+	struct net_device *dev;
 
+	rcu_read_lock();
+	dev = dst_dev_rcu(dst);
 	daddr = choose_neigh_daddr(rt6_nexthop(rt, &in6addr_any), NULL, daddr);
 	if (!daddr)
-		return;
+		goto out;
 	if (dev->flags & (IFF_NOARP | IFF_LOOPBACK))
-		return;
+		goto out;
 	if (ipv6_addr_is_multicast((const struct in6_addr *)daddr))
-		return;
+		goto out;
 	__ipv6_confirm_neigh(dev, daddr);
+out:
+	rcu_read_unlock();
 }
 
 static struct dst_ops ip6_dst_ops_template = {
-- 
2.56.1.windows.1

