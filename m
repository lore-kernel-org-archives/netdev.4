Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748947;
	b=NzZmEC4ZKaBfkj5si2bgWdMNJPF4xn02wOeotSeJNTyqF4Z2YOuwATpvzqN3c7ZvdkQb
	 GDu6fMyEaXePqKwgYEOGF5VhO2ujhMKQkyd89g3t+FjZLayG6vuYv4OVs759isYA5fwqG
	 KSFKorZkgKytkD/8NRD85w7XkiazzAjE99mlat3TzRobfn0seDUK3VMwR0cXjRrB6WIUk
	 VFKIXZWgJRwOzw9AZ1RJ7NCGNUdBS+dui36NDFlhUTKpGqe9hAd2hKXM98FRxOXv+iKC4
	 BBbmHK1++qwEyhhuUxDbDqDpHbADyrr2ykyvoC3V2/OGqkDZIQh35dT0l9SkimJX97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
	b=h+pf8yfdoBM9rv7X86Xy37HINagLHLrjUPnXrhMhJRRTZKOtIj38xs5tRIn3DV5PsiIL
	 fYiHdXi5CsYZNx2Dag3bBnLmNKTrV1QQfXy1SnTEwL118hP+UIsWoL0GmS7wh7gFsQoZe
	 0CxetYNnL68zPOYBJCnlCJcvAC7LakwXkdvnsJJQYkXzvYNFd2u2lShW+DCCG1LHUmCQk
	 RQ1fkHFq1sENil1W2kUMWk9q/6mD3qMDiIXiORPtqM7/EVz4yzj+Wsf+hbhXitsPTm/Ob
	 xl5kxTqNDZ0z5SqtezjB59NNf18CLUxdAWaGefATTmHyOgAxJK9G413JqzIIo4Zctgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIUW3zMg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACC2606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACC2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIUW3zMg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so9890422eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748946; x=1799353746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
        b=xIUW3zMg6ee/0weASgFtqiNByoGT6GP/sgDHKEBVnC9lyxyrA+ErDwlNWc0Gp3PvKZ
         FbOS/JxYE79eI0yNTy558FokURkp62Zl7wRn0PMhWWq4K3FdaNxgUg2fFli3kNPLLS8z
         zGQD9hNgcFeuFejBY2NAy1Y71nkudrwUaufrJ35onmOKKiYn09Wm4QvIRCuPDEo7O3Qg
         yo0a5wkD5R8bwp8n5c+awLVXcdfHJdHA2oWHeARaBLaEjPb+48yZrf7mCF3GIIzzp4PN
         a7q2flVejNHqrJRb8IEHOGnl5Ii6ca0JrJZQswNGSz/iFYRr0a54gQz07uwHgkeEuFmC
         PuKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748946; x=1799353746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
        b=imtCwOjPvucGoLxtyIC56A0p8e1EKrkSAVBEeCpQCK5OtURtK5XujZ5wkp1hHEFT4J
         1GeVrh/zojfckh0tMSUP0LXEu2Dwuvqh50S3xRyci0hXYlz+doRGJWh2bUy6VkvrA8uc
         rcR88n9BSRhvEyvyAygSiiqAUpupx4PBEtsZCSDJEHDWAo/eJ98L/rh7vnL0WVvF2sKi
         X5qg9jex/w8y4lf2rMyBmuKGvlqK3TW5UqxWeqwKujv78xH2Ff5Rm0PWiHmc+52aLv2h
         r+9nLKyfZOOU5rnM81WSCg1s3/S6v295ahANUziInEMzE6RM7N5BcNkqLmvL5aMSEFGJ
         6inQ==
X-Forwarded-Encrypted: i=1; AL+hErHWBWdjS7/TsbY0AAdTm6TUWkuQABkAm84CxvWLcX6LYpJ2EO3TlxlFeiXOMtJrVZLPBUHdlUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGM27t+WEY3wM6n46hIsnz07hz0onmklQzQ2mILv3nXafeOw1M
	8zSHtRPRTmNoyxb9U1Dmds+4rFB7s76nAtDbDhOuxrRvetM56K/PUvN0fzCrZKiU/E8=
X-Gm-Gg: AZFdTZeY9zwPpF+ebjBvRhuy+7J6wjvIuoYc0ErPmxmEcPoGJgDa/luuNl/aT4mvjyl
	/Gq3I8Ame8M8DhdpHA5ar/aOsWx3a5KonpeG0BQCtyPA9ckhOvUp5NUupvvs3LFdeFucu6+An32
	nYj/PN3S6L8j5tOSy8GqGIMTQXSWaMsFxFIOLm4L7BKhxj/4IaAOe5renxqQ1wpiMMPo5R1KGYc
	65ie7wXUQRkm3s6qoV1vipQ15DTGJ5fGRDTuaIP5wXpCrY3sfDw9C+plhRtWFu4jFjv2lFBl5I8
	4OxfhSekWlB95fKarO1UMGQhGV2E26oRXD4vvD7GV9jHyujhhODry+x8V3HSDn2X97hqhYjmwE9
	oZJs3C7wO9kaZ5ZoMTjkhypRqhUWH+vdainj2Z7UpJyCf6GQMgCBY0aHS+fDL+CYc8VMYmv7RE6
	JGQ1ZfV0fmAIqrfDRc1sgpsLQKkOCzh7NnlXAleX0xjdb+YcOLdaXff8sRpq2cWDu8IrrmF3KIs
	DN22I6kgXjj56r6TNFqDZ+UuEdz1c5PRDGWJ7oJPcZq1SwvjKWzyOUSIHRSNPkmjKUMEncc7eDU
	w4MwlDmsOoGFDFbBvr00uJZwBwSQZq7Vw2c=
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr43145420eec.28.1798748946046;
        Thu, 31 Dec 2026 12:29:06 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67556246eec.26.2026.12.31.12.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:05 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] xfrm: policy: keep held skb alive across xfrm_lookup()
Date: Fri,  1 Jan 2027 04:28:59 +0800
Message-ID: <20261231202859.3225436-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

xfrm_policy_queue_process() peeks the first skb from the policy hold queue,
takes its dst and socket, drops the queue lock and passes the socket to
xfrm_lookup().  A concurrent policy deletion calls xfrm_policy_kill(),
which uses asynchronous timer_delete() and purges the hold queue, freeing
the skb and its socket before xfrm_lookup() uses the socket.

Take a reference on the held skb before dropping the queue lock and drop
it after xfrm_lookup() returns.  This keeps both dst and skb->sk alive for
the duration of the lookup.

Fixes: a0073fe18e71 ("xfrm: Add a state resolution packet queue")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/xfrm/xfrm_policy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d..fc2389f 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -2915,6 +2915,11 @@ static void xfrm_policy_queue_process(struct timer_list *t)
 		spin_unlock(&pq->hold_queue.lock);
 		goto out;
 	}
+	/* Keep the skb (and thus dst and skb->sk) alive across the unlocked
+	 * xfrm_lookup() call in case the policy is killed and its hold_queue
+	 * purged concurrently.
+	 */
+	skb_get(skb);
 	dst = skb_dst(skb);
 	sk = skb->sk;
 
@@ -2927,6 +2932,7 @@ static void xfrm_policy_queue_process(struct timer_list *t)
 
 	dst_hold(xfrm_dst_path(dst));
 	dst = xfrm_lookup(net, xfrm_dst_path(dst), &fl, sk, XFRM_LOOKUP_QUEUE);
+	kfree_skb(skb);
 	if (IS_ERR(dst))
 		goto purge_queue;
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

