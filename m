Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584400;
	b=gjkXiojjjZ/jz6QtMnFebh/qs4ix5vG7CARnx09jSJNxWLD46Hm/q9WRlf8zY064VWch
	 K7PoMx9HEmCgcAki8GRdYCkX/MW1amwJy7AMcNQG46DeRWY2j3sR35eiHIFvb0G/uf0gP
	 cnn4cPDbZuTIEIdBS5kwNwyVfT7AD7xoOfEVDqgnq/E+WFdYAzUF326fhJjcAqqG+EgRz
	 54Re20eSBJ8mRkD5spBqv81P62jxISWBU/etq9NFqohy4ngoiPtZQzCXkEQKqAval/Gq2
	 EAcN67CB73bgVC9xTgMj2JQAftuOz8kPT5T/sXpDCDOe+du5xYM11ogT2CuQiDULTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7aUCgWtJpp0ueyagI6uQ78clzM3h3g8Y1vR2tEncvsY=;
	b=XJT4AWzAQqwUg2tU8bSa0VD2YUOgoRF/MmQv+tBAd9BFmHyXYU/utrbFkCKE5oTLYdQL
	 Q1IxU/F79YJevZS6WfMAiVBcUJoWnGvOlUP/9/1d4KeNeKtrypmlb3MVrSo06aPqX/8ED
	 y53uHy0kKlAYYf8V/k7XNUR0PCT2iagAMe8/AWLZ63ykUBuvWeaSEd8i3St2MdeOlY6mn
	 Ifk/l+xwnMVC7sNWWQdZl4Ha4+MAAB7mDtQ59otY65fstMdOsqi9NOUpxk+zUQ3IFroKW
	 WtDqwXLfK+d2jbv62jqU2Ze0/G5fKHCtlB3+Zijr3AccYazein+llvKipb8Ljt2CHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tKIcDGmL;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C963C606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C963C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tKIcDGmL
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1854090a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797584398; x=1798189198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aUCgWtJpp0ueyagI6uQ78clzM3h3g8Y1vR2tEncvsY=;
        b=tKIcDGmLxAbJlZ0YGG8FQy+kzWTT7kBveRds7ZqIYRmbWf6B1QdHz0e7WAJ+j42ZH9
         Jwjm8g+6u9HJMlWjEYSdYw9CN1hQkOF9oQZS4och9uJFc/oc5tqY5z4Jy+0b8anQnrPu
         WkKVRkpz1QjptFREEo54pxS2Du12Sw0GHuaBotbloVPIKefNvifn6pdsG0I/oFxyv2No
         qQ4TFHaXQSnRbXfpBVClA2idSEfy2xePv3kWCUBKYvp14ZDVx1qwcwBL3g2GuC8JRtao
         nrp8eeQLl2yKzfj8Ib24DnkFpvou/tnk8WathLe4gF5nCHQ1aR6wEduGAb9pE6fU9oR+
         ze7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584398; x=1798189198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7aUCgWtJpp0ueyagI6uQ78clzM3h3g8Y1vR2tEncvsY=;
        b=V0ddAa1iuwCd5eaN7xMUKdKk9qmKH+24OKHUMA7aU7tVrMiKqAYQLY1Vesyg6tojEg
         WDwt53WlXx5uW6khRpfcqBSgpcQZiSUDFVkK8i2KAAAbX05by2TdMGRYkMglAqK44g4x
         LpX95cJYPow3ITDpAcp9wwx0heyvoPBTzZCf8oWZjE5rwgxVfPzXV+OBKmc17DAw7To7
         xlZXSQ77AWFTdbbLY2C2lx6Aeggi5a12ZaLAXJvOGFPf9UkRZvkwQ0zZMGBaf2eZTyy+
         B/KvOSPWJNEn8vkoW3SlEioNMVA1kp8LM8MFBG/M81eIW1wEIkC6cndbu2ro3cJ6Kp37
         O0IA==
X-Gm-Message-State: AB4q+uHe6kYoXiPoEI1v6l7bbkzA4t2ozpk6iB64zPj8/A7V43NxySVP
	NDOLMXqoRxUrbyXEcBUanOSs7XHQ08AP98K+2Sq+f1czhllOE/a9FSvqeuQus5WIAQ==
X-Gm-Gg: AZFdTZdv79Seor+bJLapUlTVBGsBEnbeLfAwjQUY5wdVK4r1abFrGAu8ujQiAbzmATI
	bayqH2fOFYyJg8xMY0ZqWNE6CYPXZLmV85GMTjwV/oKGJzI2UNM7HLajG4+4hXpWVku7N0rcvdX
	V3VCoVsxK5fFESOpFkPjIiXNe70pMfDIdGle3kK+Mv4ijnkXRVcNp2SRGg29Vpg41GVo/99WIKh
	WyJSJg4sWD4DaBl5gjAbbRup4/Hnl7akQstKGIg4pg8dht9XveFCpKRHHhjuOiPw/wvp94GDx17
	l6xB+/avLS3rxirLOBWZ61gkA6eAKnYkH2AOFBrryEbdATOlg2szcI2PZfXleXZOS2Z8KP93IDj
	26p81hiBcPWHHSGbg/sNwzWmidHc2cRsfrojrQiVs/BAy4YzqYe/OQeYr54JK5o9wzwJXTj/KrC
	oSgmbFVlNOsNNcBAauPSiv0J0rAxs0pCJNbbEOY0kMRmXRZnB6f9mfkfFsRdsYrvurhjD91Bznx
	Fh5ArDruL7rcUMxSd5zF7rvSAqfsseGIzjh8uSAvDQfQFqbkHPD76IT4IJo7KCSIRayNTFxZQTu
	5V4GU6lGXzSx1vkTYRUp3VwtFMUk2jXP6cL/El0gKXSFRo3PWRoLXKwz92N4qvGhf4xL9Mr57Eg
	OkE/9V9xE6Z7ocaDOr/NwLS6OKB0hwvAlYbHHiQSkv5H/9nT17gP7eXwFs4WSGAAuLG4b9bwkpH
	lqAH6f2GM824i2A+/DWckwG4+bNTAtGaKNlWuViG4H8cqBv+J+l6A/c2cBA7j+jfd/FUSoB/fy2
	oTI7Qy0hpDGOMukt7IcnxAUO0WKharn2aTrCG/Awi44NhJ8pTFSNfAYD7zMJnfIyYCd/kkzDj1a
	wZ7fvtOuWncaqkPpOdRDRk0DE8gtUzBcJCI2AKVfW9nhjiY92Yp1W9F8ILV+fNLC8NockarUP05
	aNSfHC60Rjew=
X-Received: by 2002:a05:6402:42ca:b0:6c2:3411:bd67 with SMTP id 4fb4d7f45d1cf-6cb35d41ae7mr3013213a12.41.1797584398096;
        Fri, 18 Dec 2026 00:59:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3836972a12.29.2026.12.18.00.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v2 1/2] net/sched: sch_cake: count the arriving packet in the autorate window
Date: Fri, 18 Dec 2026 09:59:51 +0100
Message-ID: <20261218085957.1308631-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
References: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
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

With autorate-ingress, cake_enqueue() adds the length of each arriving
packet to avg_window_bytes, the byte count of the current estimation
window, which it resets to 0 when it closes a window. When the ACK
filter drops a queued ACK for the new packet, it adds the new length
minus that of the dropped ACK. The filter can drop an ACK that is
longer than the new one: an older ACK whose SACK blocks the new one
covers, for example two blocks merged into one, which is 8 bytes
shorter. Right after a window close the u64 count then wraps to nearly
2^64, and when this packet closes the window as well, the sample taken
from it sets avg_peak_bandwidth and, through cake_reconfigure(), the
shaper rate to tens of Gbit/s.

The dropped ACK was counted in the window it arrived in. Count what
arrives: the window measures the arrival rate, not the queue.

Fixes: 8b7138814f29 ("sch_cake: Add optional ACK filter")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- None; rebased onto net-next d3b2e59b37b1 and sent to net-next
  instead of net (Willem de Bruijn).

 net/sched/sch_cake.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d820053962..5a0199486f6b1 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1870,7 +1870,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		/* stats */
 		WRITE_ONCE(b->packets, b->packets + 1);
 		qstats_backlog_add(sch, len - ack_pkt_len);
-		q->avg_window_bytes += len - ack_pkt_len;
+		q->avg_window_bytes += len;
 		WRITE_ONCE(b->bytes, b->bytes + len - ack_pkt_len);
 		WRITE_ONCE(b->tin_backlog, b->tin_backlog + len - ack_pkt_len);
 		WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + len - ack_pkt_len);
-- 
2.53.0

