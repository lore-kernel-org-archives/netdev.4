Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798923033;
	b=IuhdqZ+WyM110clBFRU23tbvp1EMuPZcU8vqXWh7MoXeQUBxz5NDkl+qyhydbUZhEV4d
	 j5skou/iRng5Lyb3n+PJ/niRlQQzI/OdRmF5Q+onmS31bpQmXYByEVD1aXIbEiH9l8pVq
	 F9Ye8lWgfdRvOmGAhYrD/J7f8YViISRKRZNlZ4krHKzstbvc/kydCSfk2zJfRZGUCOMJQ
	 yB2rsf6QfHihBU3Uq9etlp6ZhtyUB1IwXy3la68LxbQmbb64CSCOfnA02PmRqkX13QGVh
	 Sgq1YcOkh40zFAt9vM7yWR67v5vDeXrmhxLw4zdOVhs1Vk6TpQYnDQ7eW/mtLg6Ircw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798923033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=utXwcOv09ztRxflg13xqkXQ3Kwvh8dvJynPsztQcObA=;
	b=vkxckLp3dxFrkGaGUDRlHoumMnT3yQKwQkZakGkzFavQJHSBA+ERkEg5sInY9VRU8v7j
	 PJ14Z7RfhvqvIPxlQhMGpVCTwi5aQOoVILlCT5l2Zaklds/nsqyVEqnNp8Faud8LORhKj
	 FYqSgctgKzV2DfiNY8eLtxM6UPYYtT9AcdR3sBuOMFfW9YQawFu/Nb6aSOiDXZhpi8vOH
	 XD2E9Atm46sxwOfmnz7vRbxCEIOAQNFAOFX/TXEdYslqkZ/Hc1/Ixkrwsbd4Xr5th30fR
	 sUNl3h796CpmVyRQT5GV775wbj7TWRtut0rQkCR7UX6ewIzQdOGEe/C9nVvRBJblrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBvCyeiR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AB7606A685
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 20:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AB7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBvCyeiR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so78755325e9.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 12:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798923031; x=1799527831; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=utXwcOv09ztRxflg13xqkXQ3Kwvh8dvJynPsztQcObA=;
        b=cBvCyeiRSsUL1WupGoGsMFA2lVdcZsgSO/yvU/9uJCK7p01R+c4PcGptFeqk8vsKiw
         am+oQ0U9HLFNS7dcFDU3Fwk7RDXiTTebPJWM2gtXZsEBuRMt4fPi8yepIkyMO6YOeMMk
         ZjxGspMxlY7bEp8QV/eIKaxuu8++tRR/0GNyBczA9HRPtZzdS+4vC/gT2+QXA/j0eUDz
         u1jHjyRl1YDbibkqv6NzMM2pQyWuDEFU3uA67S2kkNIkQNnTbP5Gu6El/VXDxNbltX+q
         uzhw/1j4q06loq/GAQERI1g7SDQovpflzdFyPaSojKR1iuc8ch9oVnpVDZ1HOv0tKfMQ
         r1bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798923031; x=1799527831;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=utXwcOv09ztRxflg13xqkXQ3Kwvh8dvJynPsztQcObA=;
        b=vsfOsFNYuEjEgMHNsQOLoOw5lFb+6kSZ++Sv0KIhmwlzHkxTXhPtYGQ/Ewirk1rwEP
         5UVfqw2gDnB0+imibzjAMZtXeCSXuItA0rFbz6/J1u2E+RgIdnC8b2ntmWBcuHurLHgN
         PvOtZ2bRKWQss2uMdNQY98ivpxAB9ie1VwMBMqVaQZXchzLmS/bWRS6N2/WY84Ny0Tb0
         Fw7VjW3K84HsSzKMYNNL0xjViYu52cH+Ii9CilbbFJWsKUqqXazxqYjhuxBUEtUxNti6
         jr+Kw731vAsIJb5VIkNBF3Ff8EmgdYhLtjE+jbSKr7lI//H8gN7R8FaIXn+UBDAST0qj
         XJQg==
X-Forwarded-Encrypted: i=1; AL+hErHuVQgsPoAuBv0TFpgtSMBq9ppB7Wnyyn7Qw7Fr1H7PRKJQr92ozfYBToWz0rhZuaw4ItgiTeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuxuXM+cUiEauwT+uGgrdwI5/Hl/eb0MLAKMtgNZwKZRqeHHNm
	H3M9Y5RxVRhBNWpMIIiAkPHYrxzKL06TNjKiIhIp+RpSt2vt+batdVnp
X-Gm-Gg: AZFdTZdU2b0hqYJsKw9I0fNlpNu2y0V86soZFO4zTfHQFZNojA3DHM9ysMd8TrLzkLV
	FVFzPVvZxSNuwvXudYuqt3777+ZEIn64QmA9+A/vtPP2r3jn7oBgQHuPmQ5D3n+U7h7L1mdM8UB
	FJB5lR24daKjChVlwpUHew0fYj2OlfLeOpoTsKB2L28tkO0OboAarpkQMVPodGvzvWlQajrf6iX
	x7BCZEXMrlUfTqQ8UUt/i5b1BvBGgvFyRZzOIMEU3xDTSDKSplQG9tIWdf48xffC4PScCEeKTfz
	pTy6Ld9wQw4zcZ4npKLmn2NTJMs91xBEFblzeOA0yFEIOYbxZfzFl84SJNYWGNCuRZxLxKVa8Mt
	j9i/x4Ecx5fFp+rg6wz7MldvDagUVXnTW5SsoKeeMyKgZu+/kmuB3aet3mWiKl/t68FWyrB2BDc
	tvysGA8s1cvMKlybQCMaj0iQA+VMgmYPge9u69p8ixtLch51jJ/z2zbXv+q5oN+tATcth6fshuB
	3RIc8/0+0PQWgMCA9ZCoh48tyJ9Gn43pJP0rXDU0HWQVAFAKaXqThKNpQe2enbyGTL4SzuDSJSk
	/8Eyb5cpU8nwgQ8+ALmzT/TppxtchH04SaLZgsVt2vakTq5Qw3AkURJTjkGLhjrjL98sdGSrU6w
	tWIuUQw/T2uxW27GJoA==
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr607880995e9.17.1798923031354;
        Sat, 02 Jan 2027 12:50:31 -0800 (PST)
Received: from Kvothe.localdomain ([213.94.55.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm1029556715e9.1.2027.01.02.12.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 12:50:31 -0800 (PST)
From: Sergio Atienza Pastor <sergio.atienza.pastor@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: [PATCH net] net/sched: taprio: update qlen and backlog only on
 successful enqueue
Date: Sat, 02 Jan 2027 21:50:24 +0100
Message-ID: <179892302439.1415437.17730958001271279163@gmail.com>
X-Mailer: git-format-patch-smtp
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

taprio_enqueue_one() increments sch->qstats.backlog and sch->q.qlen
before calling qdisc_enqueue(skb, child, to_free) and returns the child
result without rolling back when the child does not return
NET_XMIT_SUCCESS.

When a child qdisc drops a packet (e.g. pfifo at limit returning
NET_XMIT_DROP), the child's qdisc_drop() does not reduce the parent's
counters, permanently leaking sch->q.qlen and sch->qstats.backlog on
the root taprio qdisc. Likewise, if a child returns NET_XMIT_CN after
dropping an older packet (such as pfifo_tail_enqueue()), the parent
must not increment qlen again.

Save qdisc_pkt_len(skb) beforehand and update sch->qstats.backlog and
sch->q.qlen only when qdisc_enqueue() returns NET_XMIT_SUCCESS,
matching other classful qdiscs such as sch_prio, sch_htb, and sch_ets.

Found during static and dynamic analysis with DarwinFuzz, a tool
developed as part of my PhD thesis. Verified dynamically with a KUnit
test on UML (before fix: after a child pfifo limit=1 drop, child.qlen=1
while sch.qlen=2 and sch.backlog=300; after fix: sch.qlen=1 and
sch.backlog=100) and compiled cleanly with W=1.

Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
Signed-off-by: Sergio Atienza Pastor <sergio.atienza.pastor@gmail.com>
---
 net/sched/sch_taprio.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 9902a87c2..1c5308768 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -590,6 +590,8 @@ static int taprio_enqueue_one(struct sk_buff *skb, struct Qdisc *sch,
 			      struct Qdisc *child, struct sk_buff **to_free)
 {
 	struct taprio_sched *q = qdisc_priv(sch);
+	unsigned int len = qdisc_pkt_len(skb);
+	int ret;
 
 	/* sk_flags are only safe to use on full sockets. */
 	if (skb->sk && sk_fullsock(skb->sk) && sock_flag(skb->sk, SOCK_TXTIME)) {
@@ -601,10 +603,14 @@ static int taprio_enqueue_one(struct sk_buff *skb, struct Qdisc *sch,
 			return qdisc_drop(skb, sch, to_free);
 	}
 
-	qdisc_qstats_backlog_inc(sch, skb);
+	ret = qdisc_enqueue(skb, child, to_free);
+	if (unlikely(ret != NET_XMIT_SUCCESS))
+		return ret;
+
+	qstats_backlog_add(sch, len);
 	qdisc_qlen_inc(sch);
 
-	return qdisc_enqueue(skb, child, to_free);
+	return NET_XMIT_SUCCESS;
 }
 
 static int taprio_enqueue_segmented(struct sk_buff *skb, struct Qdisc *sch,
-- 
2.50.1

