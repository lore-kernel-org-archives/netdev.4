Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442761;
	b=WSI1KeLq2zY2og6ZfmzisQmDuvSan2zBeXSg0xRVt0f8i85v0Brsf/K2GxrSS7ly2ZRw
	 NyQA5TcZ21gWIsAIYOh60lwyT/z7sNohTmarfXnXLNrXqeYQ8ZMQmB3NRRUxuHENZRsSK
	 hVLI+g5E6UXMxsdJpi+79SOGNuN5lEmWGX83KJC8DpTo48hEIBLoOyggiIBQT/7hc51xQ
	 M05b9YspBaalKbW21DOuRO5bOmdsZhSGFcu0a4UGIlq/nS7Mw0pqHn9Fa9hXegNIfv+T7
	 Y6wgmS45z95KZh4tkd8Ppzlk7bNRXKh8TZSmFcsVPYs3JYpZABeMspVaqxtFQOWmQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jYzaibOHieFhezSna86lpNJLkN/ZeEUbEpKdILRQAMU=;
	b=nrG8//JkmOWa1RQOXl7kZS5GUZMsxGdStQNSHKfOLMwx/Gxj/DijSAMpJL3Gu82uvl53
	 b77gxXUZgYh72fZ6RLDGmBKGCceKoNS1Xgq6YDrSRU1URFf1oc4dNqw/ed8Gx7F0vVFOx
	 QNiXekQ5soS/OlF8ZD/9pD26cJGtxyEQjaG/dPAnoayuYBWURmJH0od4XPA8c2u6kvQ12
	 UrxT4OpVnZYjJXpvKUvAsFJ0nDNmUhBq3d0+iYDfbvdfFgQy16ocv0kJVNVgnaGJl8/xM
	 VqlyjHnw0dzhEHLOgkLMeQkvg0Uv+I0pvbxyvTjxO/z1TDGSODpSy1IXjILLEE8jptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBibZCh8;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EA4606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 03:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EA4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBibZCh8
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so1926337eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 19:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442760; x=1797047560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jYzaibOHieFhezSna86lpNJLkN/ZeEUbEpKdILRQAMU=;
        b=JBibZCh8OsyN/rYdpdEJlSsqyDXH2UItqcyZQ5WKTHWFDGJHdhuIPMG6so/z6edfoK
         ic04CVbvztN+/MA9TD7JfAa1VAXLv9RkorO356fYL+jqDIkzcz/wrlsNWWc9BzD/254K
         NskBxlXWmmRuEHKDbZ/3ADnub4Ht9SHMYibGMBNtHxZ8plKHDNxK2SWctePclsL4ogH4
         dLD5uXXVIHRjtXR9cn5SzaK+DjiQY6oa4r/lqAmpt+pLxBx5WHKeVeG3V/9a1/2SPemR
         cuJpewf2ieoPOExjj9p4KAQofXOykt9/6mpKNY+wqvAM/rbG5CpKoNSHyXtlNcHtLx1v
         aJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442760; x=1797047560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jYzaibOHieFhezSna86lpNJLkN/ZeEUbEpKdILRQAMU=;
        b=hOjo8rViIJbkdKyf9V/BTUHsWDwTXBGR9YOPSjNofo788MCK63DSHFL0VMNUXm31qf
         S4VgxR3qdAEfl7Q0LrtyR2ofDveR/xzhNxji/IoSQ2sLI99EPaSGvaVW46gFTvttd79L
         AzJlUIzycgJtx3mU8shGU6mGZmnFGllIABGfXyxiKm5mL/FhK1zbrgynEYiHrhoXZGwD
         gjBvQyZPDcc0AdSWhothaWhtQ2/Ulz+jeQD5lbO9ERWi7FIDiLMF5/HTVAMLxDya8kmw
         XvlafBhXiSwYZkUwguqUmhqP44ikogPAZ35nw4HjzgFIpoPhbhe6Itp9fIr6XDAWElK6
         THcA==
X-Forwarded-Encrypted: i=1; AL+hErEXMM9QANRjbadX2TepczTk8Q/fHE9ciqRMqv87htG2hqAVMF5q2ImiOxIu1MWYa26G05M7btc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrn2ldXQWQA2q6WP/D122rwR/6KBG4iiOBiQKS8ejQ+t6/nMQv
	e8WavhaskRXXGYz7uhH0SdOVJlssI/ITQHYpUkYSvIWrv0hdBf0vHt+8
X-Gm-Gg: AZFdTZcUx79LbohToeC4CWTX4gJeB9WUTsSwwbV3nfWXjDF6TC/UpfOIPB+OqLsNxRm
	lCT4hjMy4Y6MAurjYG7vztSExa6mpesvC2WNCfwJv76DERNDkMat2PAIxY83tvw0pT/DAKRaHWb
	5X4OX2GornsQmzAezNuVVdc/AoRv/7TBoFm2UB9W+BYuuLGujvuGGdADepL5yQrdrjxbVsPNcX0
	LMbFIoACCZaqedp1672aY4aLbfZNeMsHlZIlcsJUhMBehNNDHJHAs69dvu5VggqzbJXXj8KPb1m
	KTLGLUD6VOr8YRZuD34foUVF0uOVf1goVysEfZSIrMujyNFU4TJ2xTkMsffNV+wTLML2SbAyFZh
	JVqM2B9C+Qv/LCErSTM26LJlnL680kdNTwGm//PVFrRJfo3j1Mc10tFEHNPolyaUjEHaPmUKMrs
	J/Pc47y/nmpdNp8bM+NhBogXXn+xrHZTOXOL+oIzVpn42aBWGs2XBvH+G5yS1Mzw2Xz+agXweXq
	hLnSzy20NQ6zJiurS5en3v4umV0dZOVC3acmkajB7cGFCdmdRqQRbCTeAIwd8IZjdN3mg+7k39g
	4RvAVHGESy1XBwtQKloRwjWwV1rbt1ih6KvkcqZ28DLv8OxQaA==
X-Received: by 2002:a05:7300:fe45:b0:387:58bf:9f7f with SMTP id 5a478bee46e88-38758bfa0f9mr2327296eec.35.1796442759880;
        Fri, 04 Dec 2026 19:52:39 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm13676114eec.5.2026.12.04.19.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:52:39 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net/sched: sch_choke: fix skb leak on packet ring wrap
Date: Sat,  5 Dec 2026 12:52:31 +0900
Message-ID: <20261205035232.2243251-1-graypanda.inzag@gmail.com>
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

CHOKe represents an empty ring with q->head == q->tail. When
choke_drop_by_idx() removes a matched packet from an interior slot,
it clears q->tab[idx] and decrements sch->q.qlen without reducing
choke_len(q).

Repeated interior drops can bring choke_len(q) to q->tab_mask while
sch->q.qlen is still below q->limit. The next admitted packet moves
q->tail onto q->head while live skbs remain in q->tab.

choke_dequeue() and choke_reset() then treat the ring as empty,
stalling dequeue and leaking the queued skbs on reset or deletion.
If qlen remains below q->limit, later choke_enqueue() calls also
overwrite live q->tab pointers, leaking skbs during packet processing.

Size q->tab for at least 2 * limit + 1 slots and use choke_compress()
to pack live entries in FIFO order when choke_len(q) reaches
q->tab_mask before admission. The slack allows at least limit + 1
successful admissions between compactions, so the scan has O(1)
amortized cost per admission without premature queue-limit pdrops.
Keep the original skb retention bound in choke_change() when resizing
the ring.

An in-house LLM-based analysis tool developed by the authors
assisted in surfacing this bug candidate and drafting the initial notes.
Root-cause analysis, patch code, and reproducer results were manually
reviewed and independently verified by the authors.

Fixes: 45e144339ac5 ("sched: CHOKe flow scheduler")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
---
v2:
- Size the ring for holes and compact it before wrap, following
  Paolo Abeni's and Sashiko's feedback on premature pdrops.
- Preserve the existing skb retention limit during qdisc resize.
v1: https://lore.kernel.org/netdev/20261126141137.1261866-1-graypanda.inzag@gmail.com/

Tested on net/main in QEMU/KVM with KASAN and lockdep enabled:
  - On the unpatched base, the first matched-drop/refill cycle left
    4,095 packets queued. After further admission attempts, deleting
    the qdisc freed none of them.
  - After 15,000 matched-drop/refill cycles, qlen stayed at 4,095,
    pdrop stayed at zero, and qdisc deletion freed all 4,095 skbs.
  - After 80 such cycles in a smaller queue, all 64 packets
    arrived in FIFO order; qlen and backlog drained to zero.
  - Shrinking a live queue from limit 8 to 2 retained three packets,
    which were freed on qdisc deletion.

 net/sched/sch_choke.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/net/sched/sch_choke.c b/net/sched/sch_choke.c
index 73d3e673dc7b..1d1e2f63e3da 100644
--- a/net/sched/sch_choke.c
+++ b/net/sched/sch_choke.c
@@ -42,7 +42,7 @@
 
  */
 
-/* Upper bound on size of sk_buff table (packets) */
+/* Upper bound on configured queue length (packets) */
 #define CHOKE_MAX_QUEUE	(128*1024 - 1)
 
 struct choke_sched_data {
@@ -77,6 +77,27 @@ static unsigned int choke_len(const struct choke_sched_data *q)
 	return (q->tail - q->head) & q->tab_mask;
 }
 
+/* Remove holes from the ring without changing packet order. */
+static void choke_compress(struct choke_sched_data *q)
+{
+	unsigned int write = q->head;
+	unsigned int read = q->head;
+
+	while (read != q->tail) {
+		struct sk_buff *skb = q->tab[read];
+
+		if (skb) {
+			if (read != write) {
+				q->tab[write] = skb;
+				q->tab[read] = NULL;
+			}
+			write = (write + 1) & q->tab_mask;
+		}
+		read = (read + 1) & q->tab_mask;
+	}
+	q->tail = write;
+}
+
 /* Is ECN parameter configured */
 static int use_ecn(const struct choke_sched_data *q)
 {
@@ -269,6 +290,8 @@ static int choke_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 
 	/* Admit new packet */
 	if (sch->q.qlen < q->limit) {
+		if (choke_len(q) == q->tab_mask)
+			choke_compress(q);
 		q->tab[q->tail] = skb;
 		q->tail = (q->tail + 1) & q->tab_mask;
 		qdisc_qlen_inc(sch);
@@ -342,11 +365,12 @@ static int choke_change(struct Qdisc *sch, struct nlattr *opt,
 	struct choke_sched_data *q = qdisc_priv(sch);
 	struct nlattr *tb[TCA_CHOKE_MAX + 1];
 	const struct tc_red_qopt *ctl;
-	int err;
 	struct sk_buff **old = NULL;
+	unsigned int resize_limit;
 	unsigned int mask;
 	u32 max_P;
 	u8 *stab;
+	int err;
 
 	if (opt == NULL)
 		return -EINVAL;
@@ -370,7 +394,9 @@ static int choke_change(struct Qdisc *sch, struct nlattr *opt,
 	if (ctl->limit > CHOKE_MAX_QUEUE)
 		return -EINVAL;
 
-	mask = roundup_pow_of_two(ctl->limit + 1) - 1;
+	resize_limit = roundup_pow_of_two(ctl->limit + 1) - 1;
+	/* Leave room for holes before compressing the ring. */
+	mask = roundup_pow_of_two(2 * ctl->limit + 1) - 1;
 	if (mask != q->tab_mask) {
 		struct sk_buff **ntab;
 
@@ -390,7 +416,7 @@ static int choke_change(struct Qdisc *sch, struct nlattr *opt,
 				q->head = (q->head + 1) & q->tab_mask;
 				if (!skb)
 					continue;
-				if (tail < mask) {
+				if (tail < resize_limit) {
 					ntab[tail++] = skb;
 					continue;
 				}

base-commit: 3c8881ee98069d3c8a1a0ad1fd6efd726e466297
-- 
2.43.0

