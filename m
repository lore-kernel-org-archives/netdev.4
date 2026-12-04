Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374575;
	b=0ovb53ZcWjzCpu1h1cB12q8KqlCyTfh26GXc0tW3osErROXLaA+EvRav8HqlkW/+Oksy
	 ikRtL3APAMxF41tfx2VFLHNNdGxVKpOU7FPvx7+ufmnY82qp4oKRwbJTvW66DNzTOLe0x
	 2YCyGMgrYn1APqSxUamXr08rIeKKT8xU1uPsU0Nede3cf7IX9mTa6ShKuh70IPrLLyLnf
	 00RbGje1NRMzuKxvc9btk/3/E317u6dyHBl1b4TT8wySjJp45e+sbVGmFwMqxLt1D0JPt
	 FfsUkKBEoxFVE3B6dNyk5HDnNLhmFo8x9nvl82uIO08ZxMuMfo/VavrwI8Gid6kpa1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bnSkCz6elcfVuwXCFqU9y5+eB8i1z0p/sSk4cmJX3Vo=;
	b=xeiIwJPb8z+b5DfEUp5K6IStxfE4RCGRQBM3UWUWI7UpsVl/GvsENa5B5DscRE0C9l7u
	 Oepfu2CmS3sweTNGX2RkOnDnAnaNHOefAPYv5aiLdcV2dlLUZ4BuWBL+iKdWI54zxvCcD
	 Eo+mAhZb/z4BmKMb6SHc0VdU9le/s52nP+IBSHD/Nh9EnnmDFKGcZdA2MXIstREQVI7kk
	 givpsyr6F5AhUOYPpJ6i2BHFkvl0kIdtllS2mRCMozTrgZd65ScApMhTVZzFEMNdKrslu
	 vz62TrBy7tYY+MsD6i4xNAavvT1cxeQf35d0bOss2QdPNQo8An/k3idMErVnljP9NLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AviKzEJy;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71669606A688
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71669606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AviKzEJy
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso7380615ad.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 00:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796374575; x=1796979375; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnSkCz6elcfVuwXCFqU9y5+eB8i1z0p/sSk4cmJX3Vo=;
        b=AviKzEJy8E09+Y9zsCkClow3FKdf2TwaIk4DNws7ua03dUKKfzrO7mMb/jVy3/aVno
         ljlCQbwzh3g7itzfFPTsWPlZSb5Aw6rboiIwqiME9v9Kt9Bu6f8PiRu77Rf8cDnt+oCU
         tV2WYCmm3yqBZ1JUjyR4L18bG+8vSYeintL74pyRLq4KnkcUsxm/g+Mpw00oBGhXqAK/
         85K0WXBfVi74mKIBxOoLFVguOviEnx1WGmZ52f8Nf5RWvOMsMo4HYM1/4pI7gCnZMzzD
         uZVujTDBcmzD5juQ+KWrDQ1GKJ7SdmDEzTLi2ohW5BFMSlXVhJ0bfeI81XYpP9SutWub
         nzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374575; x=1796979375;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnSkCz6elcfVuwXCFqU9y5+eB8i1z0p/sSk4cmJX3Vo=;
        b=Be2ZSSQxr6M7lBMTLkGcpyqcdMbMPmAI00UeO3GTtoOUjeRWLRXM3ZfzKFSq6SdlP/
         Rzuzi+osfbsm2EJ/skJHgjccpb5g37WJKRM5UMhgYMz59ndp+2YjfhTQ9QQedcoty8Jx
         EOudR7W+jb5R9VOUUmqIW0mTWknpcnvG4w2f57xXzI5zr3WJ77LQmfKVXSskIw+So72y
         OsWx5Q31AYu6N1h7HB8vp90+BdwoAdJkLJ53it6meUJwhPm8cnMMKFmc3NR5I7oiZBfm
         sYt3Tu7rgasT5S4eR1StFO1gCQipCQGa0fUCn6EGYZZHfkisBB6TTNZEdEhnCmVRapQ9
         rqZw==
X-Forwarded-Encrypted: i=1; AL+hErGU4mJsPebDGXccyu1VIXtZZ8Cj4kazRt6tIy7brj4H+qEICtYU4Jw6bJAP5GADW55irHSsG0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zUTStAfZhJe7mG5Q5qNVC2N1hVip/AWiVsfhoJnaJetyzYD53
	ZrbkLO4W+Pcqm/KRfT7qGmXK0gBMdN4UQnnAzIvGzjBV0S0Fh/4dfvH1DOAx7Sf/NER8xnFhxwN
	/+UHKZw==
X-Received: from plpw21.prod.google.com ([2002:a17:902:9a95:b0:2f0:4522:d39d])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:22c2:b0:2ef:e864:e102
 with SMTP id d9443c01a7336-2f1b9ec75dfmr13256635ad.6.1796374574431; Fri, 04
 Dec 2026 00:56:14 -0800 (PST)
Date: Fri,  4 Dec 2026 17:54:40 +0900
In-Reply-To: <20261204085551.1518105-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204085551.1518105-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204085551.1518105-11-kuniyu@google.com>
Subject: [PATCH v1 net-next 10/10] selftest: net: Disable Generic PLB in ecmp_rehash.sh.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ecmp_rehash.sh uses unpaced socat over veth, where packet drops
or SMP reordering can trigger >= 5 Fast Recoveries.

With Generic PLB enabled by default, tcp_plb_check_rehash_loss()
can rehash the client socket, and the resulting IPv6 flow label
change can also trigger tcp_rcv_spurious_retrans() on the server
side.

This makes test_ecmp_dst_rebuild_consistency() and
test_ecmp_syncookie_path_consistency() flaky.

Let's disable Generic PLB in setup().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 tools/testing/selftests/net/ecmp_rehash.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/net/ecmp_rehash.sh b/tools/testing/selftests/net/ecmp_rehash.sh
index f05a6c8edd2a..a2b732cf2418 100755
--- a/tools/testing/selftests/net/ecmp_rehash.sh
+++ b/tools/testing/selftests/net/ecmp_rehash.sh
@@ -186,6 +186,7 @@ setup()
 		ip netns exec "$ns" sysctl -qw net.ipv6.conf.default.accept_dad=0
 		ip netns exec "$ns" sysctl -qw net.ipv6.conf.all.forwarding=1
 		ip netns exec "$ns" sysctl -qw net.core.txrehash=1
+		ip netns exec "$ns" sysctl -qw net.ipv4.tcp_plb_loss_rehash_prob=0
 	done
 
 	local i sub
-- 
2.56.1.915.g69d5ec7298-goog

