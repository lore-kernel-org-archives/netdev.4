Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562469;
	b=Lb+dtfp5LwCS/1UpnD+nWwq/A6K0uOOMhenO0nrXy7sryJ3ABDgI1tFD45AwKHCKHvNP
	 IpSdGg/D60dvjJrZB5i7tm69hTeo13CP+S6jZfsaxo3I9uexVxe53hQJIphZChLmh/DCM
	 zFAzplCDs1BbtwZXNGJDVlcBgSZwS9vH0wl/uSo+Fbk34s2yBesPYSs4ydfXPM8Ccsu67
	 h97OYFmm6ens4RTjgDmlf2JCEfXemsuvwbLI2tUbTmiOGfAE00N5vNLIvfmDcnipak5z3
	 JCG/4CLW1Yj2LTMzKtST0EXFQ6AXxWGXRl7mv2F51D+yZgdw2mA1pcNilr909Bo4Aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eH2HHa+ifR11WKiLHndvsk2GHh1+81p3LDq4/JllQp4=;
	b=oY6rrzuZdJY7KI7F+2N1SolXwJUeEFw/Wq7jUwSPuSzAyGSgXpnytviYfYyASGpFHYWL
	 fmyrBPPIVhS1VS4akWiEJRrjc3tTbw0NWKAZvgrPBB1tAGou6dIkWiA3AeWv6UzqzlJCF
	 lGMGrsluVOusg8INoPNvw+Seb51eNtgYuWcyqd34g5nUfwXippkFYxs5ReOVLIfsRIE6k
	 u8xrGGHwZN2zfzMuBWSxFJRWOV1EXYMOTs97ApvLgZ1QJl7lVVgG/4uW1/39GifZ9pZSE
	 gnvmS5v1c/UVqR4Gv1TlLUEy/hiHy4S2Ao2jakUVEc6kClVYgDDRL4uwR4vv3uc8mKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gq/hpFwB";
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCD7606A692
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCD7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gq/hpFwB
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eae7c48b3so93753391cf.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798562468; x=1799167268; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eH2HHa+ifR11WKiLHndvsk2GHh1+81p3LDq4/JllQp4=;
        b=gq/hpFwBP2z2mb+GzrGL+/jcqtKMazUQti6LGA8POI+CyXghXNCAz75AaBKjcJ5eGZ
         9oPq6GwFNiuwit8g67DGqwtIK7odFzO1GudbTb/6RjANrpn2INz9LLqmFr0HPRs8exkq
         rmJ8nj5ev+eb7MlMjWIeVTmTQcoVtHuGRLsUrs93o+NhwAtbMpY9Ex0dU0Lkta7d5Im6
         9f8zW0o8ZYczkvWmf1YPSaWAbg7xyAAeDtqojtOiLs4ap0AZHlWGKxjG+SYJNkJf4FOs
         TIL4ArlkHKSUukfjC4sGgy0zMc9K7J+/8Sr6WHtMBpkg5Z580GUY39S1KIOs8V/6XkQn
         I/8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562468; x=1799167268;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eH2HHa+ifR11WKiLHndvsk2GHh1+81p3LDq4/JllQp4=;
        b=NXkhNu9zwPM6VXKuMznfAgeaNpGmJFcvzKpBFEar+0Lf78p/DUHCb2IAaitOKcVV+t
         tFlVGOz3QQdT3i611PaAQeahddw8uOAgzMY9RHVhQlUcFwbv8gXsQMKqX4uvmeW1q4qP
         Quu0GNhc7L6j+CeU4TNvOflgFhZeoAIK3rhz3Z6lvDhICThkGokglFNgkvgYuXawfNDu
         RrxfqBt5U0CS7V/I4OJ95mK0VJA5Z+2jFmYab+STCJeIG611U8vYzs5W69GyVWtPsECq
         OUTyuXEscRxF5GEnR0yA4tAWIBQQR4CzhJVbokOWyU0NpXvEbC60ch8ilc5D09rzE1xc
         ebvw==
X-Gm-Message-State: AB4q+uF7f3uIfDgCbbDJqnKgUXYp7Wj87ubb1+csM24ScLFunRuautgP
	oII03WZ/n77cYrKonu4r0c3ZoDBZrq9Mkdv6S/Frg8sbaZbiDs8YDk6RfvF9S9w+0puXrNhOJNu
	LfT2SsLnGeU8caYg5IVqKKJSyhyGJxBBhVPzQP55mkoVToBVX5oFuz2kpYE7O39L2jkD9ksjDZA
	16I8yYPoMtxf5jGiKqvbbpkP+1XBNgalsKhHz3KvDSEg==
X-Received: from qtpd1.prod.google.com ([2002:ac8:6681:0:b0:538:3ce0:ecd2])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a41:0:b0:560:70d0:99a5
 with SMTP id d75a77b69052e-5608f42f253mr391557681cf.5.1798562467609; Tue, 29
 Dec 2026 08:41:07 -0800 (PST)
Date: Tue, 29 Dec 2026 11:36:38 -0500
In-Reply-To: <20261229164035.659440-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229164035.659440-1-willemb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229164035.659440-3-willemb@google.com>
Subject: [PATCH net 2/3] packet: validate TX header length against snapshotted hard_header_len
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"

The af_packet TX paths lay out skbs using a snapshotted hard_header_len,
but dev_validate_header() re-reads dev->hard_header_len. On concurrent
updates (e.g., GRE key changes), this can leak uninitialized linear bytes
in tpacket_fill_skb() or leave network_header past tail in packet_snd().

With AX.25 and CAP_SYS_RAWIO zero-padding gone, compare directly against
hard_header_len instead, paving the way to remove dev_validate_header().

Found by Sashiko AI review; reproduced with GRE/netem/userfaultfd and
tested with af_packet selftests.

Fixes: 21b5953e7494 ("packet: use consistent hard_header_len in TX_RING send path")
Fixes: 03390aa32e66 ("packet: use consistent hard_header_len in non-ring send paths")
Cc: <stable+noautosel@kernel.org> # drops dev_validate_header(); older LTS trees still have AX.25
Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 net/packet/af_packet.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 019e4d11db70..22e644798070 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2074,7 +2074,7 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 	if (err)
 		goto out_free;
 
-	if (!dev_validate_header(dev, skb->data, len) || !skb->len) {
+	if (len < hard_header_len || !skb->len) {
 		err = -EINVAL;
 		goto out_free;
 	}
@@ -2658,7 +2658,7 @@ static int tpacket_fill_skb(struct packet_sock *po, struct sk_buff *skb,
 		err = skb_store_bits(skb, 0, data, hdrlen);
 		if (unlikely(err))
 			return err;
-		if (!dev_validate_header(dev, skb->data, hdrlen))
+		if (hdrlen < hard_header_len)
 			return -EINVAL;
 
 		data += hdrlen;
@@ -3132,8 +3132,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 	if (err)
 		goto out_free;
 
-	if ((sock->type == SOCK_RAW &&
-	     !dev_validate_header(dev, skb->data, len)) || !skb->len) {
+	if ((sock->type == SOCK_RAW && len < hard_header_len) || !skb->len) {
 		err = -EINVAL;
 		goto out_free;
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

