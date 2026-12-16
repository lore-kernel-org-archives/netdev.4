Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429034;
	b=lsb8CVWK6AIzBr5cVe/X0ogml20+aCLJFAhEzjAcxJXXp6//osjfbx/B366W5UFiCYrL
	 Z3v4vgZ48nCCq57pe5vzxGwO5ITeIEMkJzLwLLgFQbchgEUxI7zBeFnf7r9Kvi4UMAVNk
	 WpemY7egKp2bVEwWf2vDc62homRI8KvvxwN39lAUMYvaNbgw/ZkVYGSOeH9q+wDBvPdqf
	 vwTa+EDaEAwysVwqkX3Y2HDYgb/quG4iSY29A9PAitGbwJ5OfzFf7lpu/k5rMUPksQNqr
	 fKQPOV0a2ZSBDgb3tFrqraTBdMGi93LexQggof2Lp5BYrppy0H4L+QoyL1iPELRPZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QXQtbyG3g54am+SQcQzHA8dSWIYlKfZMIRWbYy7uBZg=;
	b=EFIdUl+oUgK6x45In7Ym3BF/PkiL3rA4CTU2Nxv2AU2TAPuEGcb2BqMR+BpREhVfUohm
	 mWnFesKcui46Lg8mbC9NlPr9nARGvDF0pvvEQtbpAw2WBADT/8Z/gSBTQ4SRcgo9wS6K6
	 PpIkHcRcV4f9IxUNEHGia+nP8zjMck1bxeUlgcIi6afV36XSUcfTvcJaOap+kVAPZqmBc
	 hXLYiob5QoJwbx3JVafOco361Ax4ocKR45xDp5L/CQJDloZEzW0Ho3vLU66JrHGzVgNJi
	 xILGxkgrgQv3GEw6OponDNbOz3FbqzBV3DPNWyAVs20SDiTdMz0XBALIQP8FtG27p/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXXSycoP;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD16606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD16606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXXSycoP
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-38754910f39so180005eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429033; x=1798033833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXQtbyG3g54am+SQcQzHA8dSWIYlKfZMIRWbYy7uBZg=;
        b=bXXSycoPwkFRWTP4PCmL+P3HYfXJBbgyLr+t26oaf6f6DeI5ymsi3vER884eCpPuSp
         YIDA1FLJDHVUU7D7yYoBOckT0DGqRiBnkDT8yKKQsKb0sTqV4kIgJR55K5rh39Y9tqKo
         gXNRUE2J20dMEeZBW8VihiaYxET4DdxpmKWGvk+qep9Au7VxHcwtuEk8X9leVxyRfxBo
         nTRVQ/GT1glDUzAsL+kuA8SUOeoD2isl/aObQSQFu+8LxKln2O7ARzc4VXeIgX+Eoqeq
         L/K3ver2oMe+zowxzlo9QxM5ZYh+JwJIAWGrGOi9lxWhq6qlcUtpiCLoYvQx0LEE/UR+
         YhzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429033; x=1798033833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QXQtbyG3g54am+SQcQzHA8dSWIYlKfZMIRWbYy7uBZg=;
        b=fSg0tJIb4aQ6GkQPUli11MyfM3H9sDWa/9YS5Dg5uifi1fA6HD+4gCofb7BjXhRGCU
         5EDJ00G0YsGOfAjfQ5UYTFqpxcYWV18mAsPxu//F/Po+lcSko5L6xE5Hnup1gQQodyix
         yVmWrt8QqQJViw/Xi4NhZE1+/O5b6kO7fsUUCKMWW2J2ypyi+YkpJeQOHrhKeQ6f4cHF
         ZTYe/UDlekew5RKOpiuw/0/QL6kUORdl6/wUcgxNm3EYeafvPIRhBLMBomkjAXYdn7Li
         katvlyFHGjM0uERl+a9hAa9QiME107Hs56JmOiZWCY4rW79zS5f7+PjaK+n6o6eeqDxr
         SuKA==
X-Gm-Message-State: AB4q+uHhTmV+gDO9nfFH5UJkaYF9ATM2H5SIOMabpS/euoJIXqGZlnI4
	AbXYAS45B0V6nU+Z0m1FeLrrrTKQEuPDb9w18YMtsoHrU504hiPLDJEZpvzNgCFJfWk=
X-Gm-Gg: AZFdTZcpn7tZgNnBqOTLx2L1c57TeWp8yV+0kJLZANxDjHd7Kpn3Lmhd0ORSnoBQPH1
	q3Y4Jp4RQDxTyO7OTtLZVkBOU2RrVYjO8lPQr41+BhDb/iaiWa7dbG1+Qa+XUoo/8gw9+eCVHdE
	oK1HzDBf9ZdjuokXq3LxuqxJ8wT8GG+LtOFT0cwhwkVBfEKfaRWhn7L/nbK96aH/Ha3DzqiL3WZ
	N7MKcuD8+kbn/vpXN7c9brAZKsr5QC9tkzKwxooTBwIn8yBLoBJQH/n9ccjLVJPW7+bRMUHMta+
	Lzcl5blr+rVNy1bOUA82vKWDVIasuhE4kaDLCjrxfIEfwiYHXgFAYBDTcY8zG3WsSPWO4iIh0Z+
	0VmRCct9bHoC1BOGwJNYI1e2KNg8x7vaxjq6cTsL1thFo4D1je/M5OaVCzFJcAVBYmeiU/KhVmw
	Ig54dEnVx15L/Fv00Poc5Fqb0tcN7eimCA8RZswQ2gXBVDJMOU+PlLReLsEqs8uEeYo/AJVCYEW
	btRyHKs7adeiqzXx/Sy3///KNDyQE7rLYE3EMitkL7d8SQG1NNC3G4hrvJLysSD+x5HD4OjiKl7
	U40LLah1HV51WNOGFtB11WUs6PXB7rGzqLmnvZgdO3nEfrXzvYqB8Q==
X-Received: by 2002:a05:693c:2296:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38a57661c32mr2906481eec.15.1797429032399;
        Wed, 16 Dec 2026 05:50:32 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:31 -0800 (PST)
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
Subject: [PATCH net v3 2/5] ipv4: route: protect confirm_neigh device access
Date: Wed, 16 Dec 2026 21:50:14 +0800
Message-ID: <20261216135017.742-3-n0ps1edzz@gmail.com>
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
ipv4_confirm_neigh() is using it.  Read the device through dst_dev_rcu()
and keep the RCU read-side critical section across all uses.

This pairs the reader with the late grace period in netdev_run_todo().

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/179584815806.3135.2658352587378278244@kernel.org/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv4/route.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index cd69242..5ceea01 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -441,19 +441,25 @@ static struct neighbour *ipv4_dst_neigh_lookup(const struct dst_entry *dst,
 static void ipv4_confirm_neigh(const struct dst_entry *dst, const void *daddr)
 {
 	const struct rtable *rt = container_of(dst, struct rtable, dst);
-	struct net_device *dev = dst_dev(dst);
+	struct net_device *dev;
 	const __be32 *pkey = daddr;
 
+	rcu_read_lock();
+	dev = dst_dev_rcu(dst);
+
 	if (rt->rt_gw_family == AF_INET) {
 		pkey = (const __be32 *)&rt->rt_gw4;
 	} else if (IS_ENABLED(CONFIG_IPV6) && rt->rt_gw_family == AF_INET6) {
-		return __ipv6_confirm_neigh(dev, &rt->rt_gw6);
+		__ipv6_confirm_neigh(dev, &rt->rt_gw6);
+		goto out;
 	} else if (!daddr ||
 		 (rt->rt_flags &
 		  (RTCF_MULTICAST | RTCF_BROADCAST | RTCF_LOCAL))) {
-		return;
+		goto out;
 	}
 	__ipv4_confirm_neigh(dev, *(__force u32 *)pkey);
+out:
+	rcu_read_unlock();
 }
 
 /* Hash tables of size 2048..262144 depending on RAM size.
-- 
2.56.1.windows.1

