Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615986;
	b=peMYvzEHTIqumMIjVsF//KzCiAJOnR+Z365h9TqYlsWBO2ROWxCzOC592uq6IfmGpEVV
	 G2/9HdGd5wFRVozAp8JWsgGd3Epn9wKDfaSzBKcyXHfACB1ONHjo/OgR2tmRSJF+Wgs6E
	 HWYwLZWENbkR3hMxgHGDSamFXiBnH/h6kxA/oZiGHwIBM2863vfhJJiMOPd5eeNd+7/v+
	 81ncRhsolMpXdMg3A5nxHbgeYbCZEe0ugKS14KitziJkfpj7k0Gg6pE5o7e4uVoHmbbAo
	 fqjfjkiydJ9fw33+Xr/wDSbzvRO5/SNmnBzlhfDhCnnHNdj3VbBR9HvRz7wFpkaKOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLmU0s4s6NBagnj7aRzg8G9iM01zr49+7YE6dsnjB24=;
	b=VZhrRal8v7+EV+KqEkTe/CTkxRMLxWKmqbhw8AlO9TXgjydGP8H5RAD2tiCdliQk8T5P
	 G/OmcwMqL1DlwSxIDNQ4UsGIbI4pG+NO+0XRCkUYTGofBqBTv5ppoR8jVoBQR0ORiF22X
	 Q/2kLtjkDxiISmLKOJI/Bbt6CUpBQ+SZMNziJzJsi/YxRuxFK5dEHUmChj4iylZ+PJA3Y
	 1fTQuxeKoMGO5mx2Ai7BKsg26TGIiS5Fb352ZnDCj9hIVPvEj9RtWiEYJTwn//w34dV7k
	 uqqeeqINa6OQAFnRU+pS6TcrOR8DYTYcitDQnHlQ2ajY1P0K0ajgPyuDqS6b743n9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BzBUuJ77;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E55F606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E55F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BzBUuJ77
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1090450a91.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615985; x=1799220785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLmU0s4s6NBagnj7aRzg8G9iM01zr49+7YE6dsnjB24=;
        b=BzBUuJ77H+l/4pdQCtJeDtINcXn1NlKzNzDvxETih70uIsT2odGxPpCMRzKmAcEuIx
         M1wseo85MItTA9+BcSYttJPrFoxcA1DqcTxHhsoNI9FsGbd1eUX3x71k6CrJYwsk7nsH
         q23A9bpbJ9zOHtNNuwIh1Q42H+B4xcJHwsGDAz05w6y5q8GlJYdDYZGwvFGkbsYGticL
         sLyO+XcZ2tpjW5CTO2Y/Nvar4NFbeEG2LnvazPq5AEzY8L/Q2avnx12drht2Sknq1aml
         jLbGjTRIOYFTFxJlR0PgnfZuk32pn+s1b5q1wfDN0pDvSguRtJUEaB39BxHhxoP7dd0W
         Z7CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615985; x=1799220785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLmU0s4s6NBagnj7aRzg8G9iM01zr49+7YE6dsnjB24=;
        b=XviSSFsvhfTzwBtSVWXJEnEC8n1ZA+CIKquQ0r+jYHD+j5jtaqawO93Qhw2Y/KQrWU
         ZhzXMcxE/asr04BoBYmjaJOq2b7XI2qD8TXrb8zF2a26CIpG1S6fdVoyBPQ0YsR8MRxT
         mcP8PS8fQ1PPM5kpzEUQq0Er85Pn0/5rNeQTYeYgc9UuyB9DrKOYK6myz3WAt/hgXwyd
         uU404jR/fzvWLwruguo/KvaRnyFNyeMSoYiffWxSCIgu5oq2EqpWVrBqdXCjhFx1HIWz
         cCP76199j8bRxt3z/erSSmmxwfLXMMGvG+9xmEn/t5Wg5ORespZpgOls4CmmL/rzeiJJ
         vnfQ==
X-Forwarded-Encrypted: i=1; AL+hErHPDKcA+ozZzz8PtVRf7CoDv7+Z7IF9sKxahjmABQwmEEYKc0TKsu9Dt1Ev359+AgfzMNyevHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeUHRByayjSay85ceTGxACEqrwz5seQGBa3J8iR6q7NXGvcVEO
	QroW0Xl42ulHSjhiXG6JPdi0N/pneaUvojDZtdHQdUDNH+xkPf22lWyT
X-Gm-Gg: AZFdTZdBnjOsFrLnR+GfdesbCYlO27s7KK4BuiPgSXiB1RBye+N2ZlPoJ5FBWzFWLEj
	gojtoO2GAdzI7MGIKrHBDgPKzJJSyBiqn3w2FRARaeiWr3qj9r94bWvtnBdH/evsRpM+YrNBihn
	uDgao7U6YQaksrtI3fVQ3mQmZAOSL1k4Zp1SDcd9C8EpMfOS5tEvSsOxfW4Uxd0xJL7gO9Da8CM
	K4dQ2zHKiMO9+9phq5uVxd5v1XPRfArN1Zzy55LNM7MiOqoVNxhpvsODImzs4iR83Z6ZiR9semj
	Pbp7nAVvLuJloJ5BSpzSZ3x6W17Af21t6xZFWlfVWtZANx/upL0VOZKX4KgErCD1g1qcec8Ih41
	j7sKyOn0Agr7YFlvU/C4BhKO2mLxttzlWHYBa3VkLKJXHkb2yfvopu75UVC8AO45HJOKggI0ROx
	RbKdtnwoFooDS0MRETYcOUD0vzLiHV44JzKuefDxNxVyqShvbpkiqyQ7Ryk+XUIqyuQJH/4Mpim
	BstKBm97DwVIPJ+LZLnvKX5sojBvUHwEwxFYPuplb0WcnHieZ/wVgbWB7QKfshJ/ERYKAkQQnQe
	2/0Himi2v5U6XEHJLlTrRayGXUjEHfCkoXlCRQmBuMPj3mEo38beX8pEni1XND7Hv4WuPyV1mRu
	iuxo1R2j/t7up7JiPoKpJRBsggDSgkZhvwcnrZOmxQqgp
X-Received: by 2002:a17:90b:3f87:b0:3bb:8751:43db with SMTP id 98e67ed59e1d1-3bbbaead3bdmr14146889a91.2.1798615985382;
        Tue, 29 Dec 2026 23:33:05 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.33.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:33:05 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 1/3] net/sched: cbs: fix 32-bit overflow in packet transmission time
Date: Wed, 30 Dec 2026 15:32:37 +0800
Message-ID: <7028fc2b3ff71847bf5d43c0cbe0de34c93f4edb.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798609869.git.zhiqizhangg@gmail.com>
References: <cover.1798609869.git.zhiqizhangg@gmail.com>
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

In cbs_dequeue_soft(), len is multiplied by NSEC_PER_SEC before being
passed to div64_s64(). Because NSEC_PER_SEC is 1000000000L, on 32-bit
kernels the product is evaluated in 32-bit arithmetic and overflows for
any packet of 3 bytes or more. For a 1500-byte frame, the dividend
wraps from 1,500,000,000,000 to 1,056,413,696, collapsing the estimated
transmission time and breaking software CBS shaping (at 10 Mbit/s or
100 Mbit/s with 50 Mbit/s slopes and -750 byte locredit, both measure
near 100 Mbit/s).

Sashiko's automated review of v3 identified this pre-existing overflow
because the new CBS notifier selftest in patch 3 relies on the packet
transmission time to distinguish stale and refreshed port rates.

Change len to unsigned int to match qdisc_pkt_len() and
credits_from_len(), and cast len to s64 before multiplying by
NSEC_PER_SEC so the multiplication uses 64-bit arithmetic on all
architectures.

Verified with ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- W=1
compilation of net/sched/sch_cbs.o (no warnings) and objdump
inspection showing cbs_dequeue_soft() now uses a 64-bit umull before
div64_s64() instead of a truncating 32-bit mul + asr. Also verified
with arm64 W=1 Image and allmodconfig sch_cbs.o builds (no warnings)
and the arm64 QEMU selftest run in patch 3. No 32-bit runtime boot
test was performed.

Fixes: 961d0e5b3294 ("net: cbs: Fix software cbs to consider packet sending time")
Link: https://lore.kernel.org/netdev/179860216610.2435140.13179778943101452279@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 net/sched/sch_cbs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa..b4da23bbc4 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -180,7 +180,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	s64 now = ktime_get_ns();
 	struct sk_buff *skb;
 	s64 credits;
-	int len;
+	unsigned int len;
 
 	/* The previous packet is still being sent */
 	if (now < q->last) {
@@ -222,7 +222,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	if (unlikely(atomic64_read(&q->port_rate) == 0))
 		q->last = now;
 	else
-		q->last = now + div64_s64(len * NSEC_PER_SEC,
+		q->last = now + div64_s64((s64)len * NSEC_PER_SEC,
 					  atomic64_read(&q->port_rate));
 
 	return skb;
-- 
2.54.0 (Apple Git-157)

