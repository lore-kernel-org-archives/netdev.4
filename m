Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489039;
	b=dzuGvo7nuPZqXSuBmjX2Hk+1F6lQe+hlGsI/hwxd1UbEsdqyDr06o82EFjhm5rxOt7/P
	 AkqHtGOLp9uQ318VyaoSNX0a8XbhLIMQIF5bZ1R+YRO73mGj+oq91SWDedlkxIdsu5Clq
	 BhvkHhsgdxgyofHTfQu4/5ZFHfiDHmIn7MkRUxPYlvu5vK0PWCWCN2DilFN1evVaVEAkY
	 MWo3mW1I85Q7styiFFWKif9p6KFtqZZQkbgmiBhbnL85Z/tlkdYgIjiWsLID+9nhcjXM0
	 jWiVMPxUCBVKH7Q6ltZczId3Hre058l3hqSrmN9OqYSMnomJSnFNIqBrea/jxmrlU6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ceMOJpnJicSaJtGrsIzK4iMYDjMaTzUpyse3VeBjHGU=;
	b=Qnu7kmUgfofu3V9biX4zhVdirxh/ZSVDCcO75NsNXnsoeXVx4QHaVeyRP0dD8Rf7nTMj
	 CvOMvGHUXZZ2N86Q8/v1cuF/J+1aWZx2xfuoI93eaKOEALP+PGRx80OaRGzEfi9XgXkgt
	 jzKJMHpbNnRtXoAAlXpEl9gQ5jAaCOsQlz/dWnBFahCyzKVNm72L8eU1ZR5SJE046AZHC
	 oHOrVDWlxqXk33m3GT5IZ2+aE2j1+q4ANfzMLKQQVeZAQtQgHu13kAjiBzRb2RaQtdGQy
	 aZEEyUseeNJFHlwoYlv4UxAB+B1K0BQt7/N9zv0fNQOZ+96fvinqz9gjtB0r7YMU5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=rJiMiM4f;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E230606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E230606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=rJiMiM4f
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso333999b3a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797489038; x=1798093838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ceMOJpnJicSaJtGrsIzK4iMYDjMaTzUpyse3VeBjHGU=;
        b=rJiMiM4fv0Ey1DjFrn0aaAqy3KszhVDAZeUr6PfWBCYexrt29Y24E7uZf7th02P0E2
         V9DgHMUZ8jkVU4lwkmnlxxqzMfxpBtfvG7KS98e3EQRDbzvmLM7J7KtnRt+TAF8tSdWt
         VoZmzDE2e/iRX7ebi//MhXNFDDYRWcCQe1HNKiQCuzkabR4V7BHwimEbfvY7yMxEjpFj
         owWkZ+XjV4yzOvSONEMuJLQ0IFzU/PoWAWG8yZMgKnXaUtiqKbxPRLlkFlYL1r+W/b1K
         DR5NmHyTBwTktWAn4xF3b/bHjvtEhaiasYm2dZDrh9o22rKrNrB93nDJhbWIm+lQYYT9
         6YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489038; x=1798093838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceMOJpnJicSaJtGrsIzK4iMYDjMaTzUpyse3VeBjHGU=;
        b=lbT16t+8z2rYGbbP68MdCufEVAfggWjfxT9HPRKDBgx2PL8U6J0E3OKAM1S72JKZ6s
         D6t7azoPNGTR/tm60nIOvzXav05JU2BWfjvFcpUqqAH7nQDrhwtX6jOlZGffPfpmpY4h
         OQynmwYx5XEaBNoJDSTXlsOot8TDG7PADDpIZhEHHuGhjTxxQUzMQ4qeDp2HsFaFlCni
         JsVALtLZUIJ5HDKBXk01sPC2az3C4FR6nMSUyvatIck5TxtxAznygnt0p76H1rcB6kYt
         ZbHqp8f3FyDUO9gF0BtuNWabVAvccSTbhr8Ntj2l2S2R958PXRFZYkLlRo8y5h00Yo/N
         QJDw==
X-Forwarded-Encrypted: i=1; AL+hErFW9dYkM68lXDCbiRkFCKN8krf9KCMwRnS+ym2OJNzbCB77fpaoOfmFOhH5SZDbKOzmO5c301w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKxmReibA+0f3IEBeme7PwJbr8m9X5NTjGLnZ3HnF+b0C/EbYe
	LuKq2dV3rFZW8N3wri1ul6tbE4/shS5AX6hVnVM5R4m/Z+/mAjUKpj5hmcfdjOakQXLy
X-Gm-Gg: AZFdTZcxQItL4SnAHDG7HVCS/yvOimqGUY5JI6EmfMuhDp0kLQQp0dAUgKSXs4Gg9AS
	Oett5UzjyUPJtLujF5Fu6F1B9V5G3Ia7j6xrC+B0tTsp6qQpbEROX/Eqi5aWn5ef9M0B6Jer0AH
	uB51bkIhyg2MoJTYl4L6YBHDwp3nkLIC3BOFvwV1807DjHPaPulB47IG7DowCEoHBRO8kfXYt6q
	yYlgCbcWwErJ5dco2kAk49nVtE9BcUVBpN0ZK+Ia4TWWKwZOwdoa1gC9iB4SC6tSG7gyD3O3AiG
	mfKpYcU7E+GsPdrtboT4vGbe8wchvZzlgNYJh5JIjPR2Q0DYozTokOXI0NGBWiLyAnp1T7ZxcTY
	wD2Y1Hrly1WNxf7FFGKw9GlDMpvfyUvbHWOJ1rnO+FqVjVI3V9JB/QjNC79lUSt/v3L51t2YLzY
	SJ3onOa+6DmYblc/byf9hW4NskilfbA6HCkLn0sEukBKAHigo/1ZYvdENP4Ut50EX8W6ySFr8MY
	A4pSzNSJxed1URnfMRXWjdpqAbDmRei3fYFAdP1KVV7lR2BIrITy+LbwtCO9o/U7EyXcMh1XAY0
	mBfMlhS1J1iC9UVgcwIonmf0+UgLuKMet8fsfz1EiSLftg==
X-Received: by 2002:a17:90a:e7cc:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b9701cc361mr676248a91.10.1797489038268;
        Wed, 16 Dec 2026 22:30:38 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm16978109a91.9.2026.12.16.22.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:30:37 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN use-after-free read of a saved skb's device
Date: Thu, 17 Dec 2026 06:28:33 +0000
Message-ID: <20261217062833.3978601-1-piyus@presceralabs.ai>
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

With a reorder window, iptfs_input() keeps an out-of-order packet in
xtfs->w_saved until the packets before it arrive or the drop timer
fires.  The saved skb keeps skb->dev without a reference.  If the
device is unregistered in the meantime, iptfs_drop_timer() later hands
the skb to iptfs_input_ordered(), and xfrm_input() reads dev_net() of
the freed device:

  BUG: KASAN: use-after-free in xfrm_input+0xb4/0x4090
  Read of size 8 at addr ff11000023150108 by task swapper/0/0
   xfrm_input (net/xfrm/xfrm_input.c:469)
   __input_process_payload (net/xfrm/xfrm_iptfs.c:1222)
   iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1321)
   iptfs_drop_timer (net/xfrm/xfrm_iptfs.c:1729)
  page last free pid 9434 tgid 9434 ts 58132791230 stack trace:
   device_release+0x7a/0x130
   netdev_run_todo+0x77a/0xe70
   tun_chr_close+0xa1/0x1c0

Nothing stops the timer first: each saved skb holds the state through
its secpath, so iptfs_destroy_state() does not run while packets wait.

A user in a user namespace can trigger this with a tap device and an
IP-TFS SA with a reorder window.  Once the freed page is reused,
xfrm_input() goes on with a bogus struct net; we have seen it fault in
XFRM_INC_STATS().

Hold the device from the time iptfs_input() passes a packet to the
reorder window until the packet is processed or freed, as xfrm_input()
does across asynchronous crypto.  Unregistering the device then waits
for the saved packets, at most the drop time (one second by default).

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested on ipsec/master bc8667776337 with KASAN.  Our fuzzer's program
(window 5, drop time 3 s, fed from a tap it then closes) reported in 9
of 9 runs before the fix, 2 of them as uid 65534, and in none of 14
after; with a 2 ms drop time it is quiet on both kernels.  ra_newskb
also keeps skb->dev without a reference; this patch leaves it alone.
Reproducer available on request.

 net/xfrm/xfrm_iptfs.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index b5957d013ebd..ec29fe9bb720 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1701,6 +1701,7 @@ static enum hrtimer_restart iptfs_drop_timer(struct hrtimer *me)
 	struct sk_buff *skb, *next;
 	struct list_head list;
 	struct xfrm_iptfs_data *xtfs;
+	struct net_device *dev;
 	struct xfrm_state *x;
 	u32 count;
 
@@ -1727,8 +1728,10 @@ static enum hrtimer_restart iptfs_drop_timer(struct hrtimer *me)
 
 	if (count) {
 		list_for_each_entry_safe(skb, next, &list, list) {
+			dev = skb->dev;
 			skb_list_del_init(skb);
 			iptfs_input_ordered(x, skb);
+			dev_put(dev);
 		}
 	}
 
@@ -1749,6 +1752,7 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 {
 	struct list_head freelist, list;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct net_device *dev;
 	struct sk_buff *next;
 
 	/* Fast path for no reorder window. */
@@ -1763,18 +1767,28 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 	INIT_LIST_HEAD(&list);
 	INIT_LIST_HEAD(&freelist);
 
+	/* A packet saved in the window can be processed after its device is
+	 * unregistered, so hold the device until the packet is processed or
+	 * freed.
+	 */
+	dev_hold(skb->dev);
+
 	spin_lock(&xtfs->drop_lock);
 	iptfs_input_reorder(xtfs, skb, &list, &freelist);
 	spin_unlock(&xtfs->drop_lock);
 
 	list_for_each_entry_safe(skb, next, &list, list) {
+		dev = skb->dev;
 		skb_list_del_init(skb);
 		iptfs_input_ordered(x, skb);
+		dev_put(dev);
 	}
 
 	list_for_each_entry_safe(skb, next, &freelist, list) {
+		dev = skb->dev;
 		skb_list_del_init(skb);
 		kfree_skb(skb);
+		dev_put(dev);
 	}
 done:
 	/* We always have dealt with the input SKB, either we are re-using it,
@@ -2758,6 +2772,7 @@ static void iptfs_destroy_state(struct xfrm_state *x)
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
 	struct sk_buff_head list;
 	struct skb_wseq *s, *se;
+	struct net_device *dev;
 	struct sk_buff *skb;
 
 	if (!xtfs)
@@ -2779,8 +2794,11 @@ static void iptfs_destroy_state(struct xfrm_state *x)
 		kfree_skb(xtfs->ra_newskb);
 
 	for (s = xtfs->w_saved, se = s + xtfs->w_savedlen; s < se; s++) {
-		if (s->skb)
+		if (s->skb) {
+			dev = s->skb->dev;
 			kfree_skb(s->skb);
+			dev_put(dev);
+		}
 	}
 
 	kfree_sensitive(xtfs->w_saved);
-- 
2.53.0

