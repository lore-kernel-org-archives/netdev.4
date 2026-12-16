Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429046;
	b=Ym7VJ60m0Qp5o5MUaU6H+Bw9F7aST+kUO9qmV9n3AVm3c5KIhIeC+5RaTduQ41toKWAi
	 soAmZJ1bUyyyCioqXX7cGAHy0R0C9qsaOFbr1Ju0u/kUaPjYseLhlW6nUFVwG0xV6M2FS
	 whlGi8gFQUEnd7CkbPIOI2VKMFqj3uO/vtdlFOM8vi0k0SXOqIsj0IEO2X6Dg0qrHs4AQ
	 MRaXe/fa8ki5SVdHN9MICW06r/+qu0z8BSypwe0k0O4Z0xGfdpFxB1mfoV31efbD8rzpQ
	 SZu0ksY1MqHDSnCD6KJSDuFWx+lkoWo3sURkvxWP06UZulRf7stqn1gqQ6CgNyQnI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iXAYo0U/WLzQZlW6eL8ga3GLI3OTWS7PUhjP/TnPY6M=;
	b=ZU1JbjqSsOLGLZywPBLKQxfg8n1vGQaDPtoU9kfnZ6isSxqWRNPYEFHGOdIIRm/r2tCz
	 0swOAkYdFQT1uiGlmMi/7eHNzzZd+nWZTo7oV6+nQqN27wMoPFgaylTGsfgnzzQN9yOdR
	 noocR1Cz9myU0dEu/SECj769TnZLfkEhbZ4kzamgZX2hoF2KIed6E9nHidFZ+2wbatf0a
	 NIZ5I3ZFOTGsu7loRyiO/2vGWxOFbcyElHq6faHM6Kt5do7ly/W6dT3uoNKVq1VrCa/oB
	 E4+Hr5/wxZGrS3Xdq9AF6HBRlnEXCg49wcLHpgTURkyh94xz6OyaZOCsP3KNLehyk7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1c0wBpi;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1332606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1332606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1c0wBpi
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38748027e51so595314eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429045; x=1798033845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXAYo0U/WLzQZlW6eL8ga3GLI3OTWS7PUhjP/TnPY6M=;
        b=p1c0wBpih3cgzJZfj//rG2AKILiwQY3+/vQF7hnKXmiYhH2bxVeZBFwJvp3WpI6101
         2jjGua0AcQBS9YoRBF1pb98nj/JcGL1B00J8sqf8MhHsxvg7XW/PTpuO4SN/U97DBeQ9
         b1lrs9IYP3DdOtfyJNmOVO3j4TO/lFu3UMXNeNDdg3qKqPIHNzesERweKfVPeSMU/FM/
         EuB1l16uBmeKncdaedaU4l4ItMd/1+Hb7Gd+XyGufGmXflucY330PP66QE+tAY58mVv5
         XNM/vl9mKzyplCbckfSdNbAOsBv+vLOZDhX8NpA3VqrzLP8DcJC9B+b+rqagOOs0KU4P
         xpDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429045; x=1798033845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXAYo0U/WLzQZlW6eL8ga3GLI3OTWS7PUhjP/TnPY6M=;
        b=bdEOR/AZhESVlQejHjvuFzxeUgw0RGyuS/k2Rw6e33yf6zVZ0l5/LKCd6zw4JffXxr
         /6R6Mvli0s5Ei7XTdsUHUDxnVNiyCOd0qenjrzN7WTroHl7mkoIy4y+O3cmMn3pDaJZb
         zOHW7aKuHJPPe7VDb8AhxZkeh6Lq3Cn6OBCKCY5W+YZU5iktfgd5Yn60+GuYwNga0NyE
         O5MA1vLz/WGvS6iZ+qPMr1XYVR1RTodk46cCmyJqWOF9zvVnte9xm8nG9b8vjJdy8xhE
         sQTH7/5T2v68XaL1FkXrPE54k0SKdag7ZwxXKM61UtmWBAz2YWXRKRgCxju7l3NKhju9
         Rchg==
X-Gm-Message-State: AB4q+uFSjvol0HLJzUq2qptx3MnbIpK/U6QWmnW2R5VKY7HLjfn0V2FE
	vSUwJEMm5rzZCVcivwTfHQ633K9nZpkEiKJ2LIzBh4asEvR6iUfwU4qu1NcaiDSq4kw=
X-Gm-Gg: AZFdTZcFBvI7DbGyr4Y/Gc1CLqHM69u5zPLwh3/CNIe2gtFveP/Jml898oF3yeW+8nA
	yPYg4nqVm443IYdlvbN38UEciPZ4SEQnRB03l+ytaL7ExviKo2iyud2koRcu+FGp7QxfuJsrBCS
	sn0WBs7ta9KyPYTy2xQL6MZirBczBVDGOdu2R5ISpR2OMBU4EgKrTURo2UGLcuLwXPJa9hNbAk/
	Vz68WbgzzoTkEcxsxMAqgIU55HhQZIyAYR+thdEnmrqVBLJrv/A0SzHE8H/rBQKAyRv/5MDNnnc
	qtHWwkbdaKZL9RFJDW5WW4dPiyeUyk5Jh69gxymIvUvnLw7yBtKC7UasnLpwg+aZq30K+yMsCjG
	nVzLbekiGdPSUe8Rmy+0JmqI/19U0XV6WAU8Hft+T+/EHpGCEvB8RjmPIRrbHUpM9HhjBLWqYdt
	7BJA1E0bHquSVjI3xjkKLBNaSkCOZInbD8+//nESQWdxXssvNOItixRCe2mNThG9P3v8hzusUvV
	Pfq6s281d958QxmhMBWuwjcHl9Ys6u87qmfEQFU3XUcnvKZEl/kE/rlqrFn+JIsnbZ4rnrikLtV
	kvo7KtLFCWKvYEn8SVz5SyxaYxbWuABCiHO38juim4Y9zhYiwzil8WE=
X-Received: by 2002:a05:7300:a189:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a546f2e08mr4208626eec.29.1797429044765;
        Wed, 16 Dec 2026 05:50:44 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:44 -0800 (PST)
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
Subject: [PATCH net v3 5/5] xfrm: use RCU when reading the original dst device
Date: Wed, 16 Dec 2026 21:50:17 +0800
Message-ID: <20261216135017.742-6-n0ps1edzz@gmail.com>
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

xfrm_lookup_with_ifid() dereferences dst_orig->dev in the no-policy path.
Route teardown can replace the pointer and release the old net_device at
the same time.  Read the pointer through dst_dev_rcu() and compute the
policy decision while the RCU read-side critical section is held.

OpenAI Codex analyzed the public follow-up review and helped prepare this
v3 revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Link: https://kernelthread.org/t/cover.1795769101.git.n0ps1edzz@gmail.com
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/xfrm/xfrm_policy.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d..b552e38 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3184,10 +3184,12 @@ struct dst_entry *xfrm_lookup_with_ifid(struct net *net,
 					int flags, u32 if_id)
 {
 	struct xfrm_policy *pols[XFRM_POLICY_TYPE_MAX];
+	struct net_device *dev;
 	struct xfrm_dst *xdst;
 	struct dst_entry *dst, *route;
 	u16 family = dst_orig->ops->family;
 	u8 dir = XFRM_POLICY_OUT;
+	bool policy_block;
 	int i, err, num_pols, num_xfrms = 0, drop_pols = 0;
 
 	dst = NULL;
@@ -3312,8 +3314,13 @@ ok:
 	return dst;
 
 nopol:
-	if ((!dst_orig->dev || !(dst_orig->dev->flags & IFF_LOOPBACK)) &&
-	    READ_ONCE(net->xfrm.policy_default[dir]) == XFRM_USERPOLICY_BLOCK) {
+	rcu_read_lock();
+	dev = dst_dev_rcu(dst_orig);
+	policy_block = (!dev || !(dev->flags & IFF_LOOPBACK)) &&
+		READ_ONCE(net->xfrm.policy_default[dir]) == XFRM_USERPOLICY_BLOCK;
+	rcu_read_unlock();
+
+	if (policy_block) {
 		err = -EPERM;
 		goto error;
 	}
-- 
2.56.1.windows.1

