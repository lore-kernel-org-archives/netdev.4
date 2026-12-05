Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483524;
	b=wHK3+kOgmG+Iy/VT+X6UutEhmakhvTOzUNKyIfGPonaKz9TyC969kxQ7BoFzME+7jeGv
	 1TNlDu6v3kNOAEmvu3Q0grUJEOp+a2r6AqAGM323oJ5XTJQWz9Wfulvq5MTQAeYAib/YL
	 nL4OKkBy/HKNR9P6iNFNaXTnvuK6RqWacmnET4fkFRe0qR47d2E0E0QUOcgGwf2353ap0
	 Q/3b1+deUp/zlZ4JGXn/Sq08urYqzUjHXcvpqAZ9fPMeGbNDbvioHPwIrYlx3UxqyOEVP
	 /B9yhuWV3WYKKlwoltL9XVc/a88t8xnPcm6ZjZittOnxrfJwZY1yrLLcHge++Fd30PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0FeJq8xpMqvjCDorWg7evbV0qCnuyzcNP6q667tVrJc=;
	b=G2ChbIm4CAEuFcTxEbiTj/FSMRHhIMD0m5ONe928PJoMIH2tLuZLKJ8Jh9AlSucv40xj
	 xQ5AOlOS2Lj+26dlxYTeUhIEl2npP2HndF3+sscyDAiI+EqKYRJJpkJv7fEv0Ma5/7frX
	 MRaL5vG71fCZZ42x0NRYIbSMnFAFU9VQM+I7PPipjG7QXKuGC1kWi5DfqHiEJ6O0rBS0w
	 7q7MbeX0Zk6dqw2UD0PaI4LALWuZfDq8e3FhOG6EDYZw7rZYBJAztQpMAydptiRdd8pgd
	 pDUuXIreJ7X56h+wcEDJtKRlhwFi9Ird/Z9wVGwNGRcIOSev849G/KvROfXZuCBCiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=J1L7nbKZ;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AE2606A33E
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AE2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=J1L7nbKZ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2057254a12.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483522; x=1797088322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0FeJq8xpMqvjCDorWg7evbV0qCnuyzcNP6q667tVrJc=;
        b=J1L7nbKZPuGP/7dn4pB6AXtuOpLpWZO671NhOP+XykM2n7uQ8zRokAXYMNZhkVvlGE
         DV/ZsAHXnNIaYq7GO1d8kdBHpv4qM5l0WoYxSblUUwQNR/IKCfHhpvxbhjMnhuEegNp5
         Y3mU8qnzDbN/N0BMfjBdyMO2duD09hZeSchoTnHIkKMpBAs5WDYvtEK7HzfUkwM5py+v
         sMxr8RZ+7KIkZ2PUBI5+EOl4c5px2BdsjtKra5QvmjjKMY+wQO1K4+3AbtyVTWGyLlcX
         9FTktNu/pPChxh2cq9oEKJXuFWns+j0i8dIOaB61lc7Xs0vT0mxQL0cm2f/zAPzHkG+M
         w2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483522; x=1797088322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0FeJq8xpMqvjCDorWg7evbV0qCnuyzcNP6q667tVrJc=;
        b=Fq/Irwn2UCj7N8j3AmBnZtpqUNFk0xdwB9rMiB/H6qzPDawvMLgt8kLELDlhD6neFj
         jyto2RVhAc+e9S7PFeaKoEUpD9e40NWjATHNSTzq+6GssCAcuvQWL5hJ85oF/zpKKreu
         f+BtbpUkXBNnelKFvu/CsiC4RJyAzMLfuikohXeurfCKLUPuaCrVGih7TopU1fOauCUb
         2qjtRkii5juHZN3uoNGiHCfMGD+lOq1IdeU9FVNnR8r+WHChcXksc2frolLIVnR8ffqd
         ay57jbz/8GRvia03/hU4w0xnodkLKRJuxD5BZtbnn+Dx82x35jmcldFssnkp4N+P+K3b
         AG8g==
X-Gm-Message-State: AB4q+uHcqjwNKnRgOTjMrx3EZOTyEyJQye4b7B7jIO9AyCWfzs9NoOrw
	ZqK9KAanOkTKo1NK8sLZAhVao0kN2aL4SD5uYFwEYps9aJJaqRtUOn1Da26YAzEVqA==
X-Gm-Gg: AZFdTZePZP6kN2KYiiza+l3YALwAX0Yew39Z3SNJctB1hl/h6q83AUqnacGCT9WfHep
	NIzyD2aSTxYZhPlcAskFmS4EkWZWANYbLU0MGnx3NwnTI2GEpr2AsztUoLG0nqSCzMcLGuDuldq
	WChvSmeIctFF7G5bRh6FasJREwMzbSCqjOq+XwAJE2urrQsEJ78mjv8cK14hVt80mREd5wMK8GF
	Spj1CRSSQxIFS/+Jbl4s+lcOP9nD7glmkjIPLOW1fe++DyL+y43cU3utsrfg8mdTz+pb5It/ju1
	wB0Faftk2QvK+8QDUsKqMEHJsCrt94tQJWfTslesTBoyEbM6QyKUglC/8iqyF5/aLxCgVy3GMqc
	lKq2yDs/2Gg1uL5ZSA9U2TqejRj9CdnQKwpkdEgiCQh35v6dQTkLEFh+LtCQy0cd8aA65ZzhhXk
	bejoBTFYVPYrJYnvqZs6kw4J59Uy49NidengaX4BXxFjKFJ4XKzZNJQvvMape1rnc1Z7ebxjWBU
	DLQYOoHCf6L23SeXgnlx1FZurKzfBiqOlA/q5JQUuV1xzkfOvISFH83/VszDhvF0orIOeloCfWR
	D91fDp/LgiIUYKrWF89U4n+ZQQn6Zp5hESLXmrWowIWPwFRjy1TDJv+eybTyH5iULtM4VlqkIYj
	BLKMkRBHJ60cyJkp9Woghf8qEy72lmcCY2Z3GipvNPS22sZtdvC3FJSs3FK+il4lJX3TeAPfp6S
	KEjEFkrWoryw1g5sHGM5kFPwvK/oQyh1LjAzaZFbc7+GITq7mvFdOWHYsAuUJ8R0yeoQDxIci9g
	p9x4a9+66GNVfUT5clmS9kN2lKrgN1oPG6Z5+PVc5RmlxBaFEMNBW4gxnTViwvSIH1CC0t3OWhy
	ZB98U3AJwBnfnR2fO92zFJOy/NJQ8FERcXmdhcPgHw==
X-Received: by 2002:a05:6402:eaa:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6bcc164155fmr3015346a12.16.1796483522249;
        Sat, 05 Dec 2026 07:12:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc01c4c0sm1788520a12.37.2026.12.05.07.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:12:01 -0800 (PST)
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
Subject: [PATCH net 1/2] net/sched: sch_cake: count the arriving packet in the autorate window
Date: Sat,  5 Dec 2026 16:12:00 +0100
Message-ID: <20261205151201.2705110-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205151201.2705110-1-julius@bairaktaris.de>
References: <20261205151201.2705110-1-julius@bairaktaris.de>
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
 net/sched/sch_cake.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index c1652c0506e1..8448559e8fa8 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1868,7 +1868,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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

