Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891404;
	b=whWDsHxDqyjpgKxMdZiw8vDqUXrm0NBCVNevbvkIB4KLWgDw1BEy5VwSVS1p/TSjljq2
	 Z79+WFmXHy0tCh6H3/tTmEFmBpZ+EIt6vox/v23i/o8HWpm1PvH0Cek7+ujLDpAygG4Pt
	 cqn7G+r/nMdg64RUPz5tr4vfDZ5JbYEQDO2DQqglpD3E2FRUAMlyrD/M9Hk2/u2lO+H4a
	 0uTRxydhgZPo9vbB/kZ/QCpP9Hfrf8vptEnuxMysup8B9OZvZeAo89v8CBRRq+9vbwz4B
	 AtUOvIi3ZL4jIsvISPEf0ELCm04hqjDpaMkIk29thrLYDBu7dJ2BZjTMQoy7I6lWUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IooHCqQO0JX0TU8ltFXUiGH4nUV4TnAkT0YiS2486cE=;
	b=OXNKAOlmOYT5Fb0D4fo2ATGf2+z3Ysdvon9C2EAeJiBb0WvQ1pitWmmaMcCW7Ggv9m//
	 QQmKXwYNHm1K5sVxXBaP/DYs9tY8AUlfU6gUwxXQ7ynTNDxdvQEJP6Qj59HwNojOPfDiL
	 7kuvLLNuJPRgjgd7Yu9T9n+TUqRWBvtSqUOfaebHJfgeZWVqCnWKHn1itJJblg6d4Q+Ls
	 4Uwxl7HuLeo/Ae/ZOyB5R7hZElD3k4Og+lT93JIT+LIPz99U7VfEoMX8ySreo2lKHziKQ
	 nLGgkul+XFq7ATKaqhWRWKepUNL8zyrRZUXyOhoFbiyofb0HE0t5oFOK8p6l6M2aljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwJ4Ihe4;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C39606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C39606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwJ4Ihe4
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so678127a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891404; x=1797496204; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IooHCqQO0JX0TU8ltFXUiGH4nUV4TnAkT0YiS2486cE=;
        b=WwJ4Ihe42tu10UURclwDJE5uWLeAAam7rB5jm/8i3AmWOVWtRJ0obonuWF9gKQyuFy
         QU1cIBWqa3Z8R3e+HS5xzWC2Tl/0T3+YnhFHV7TeTNZS6ETiNbtPnY4qYcsbAp5XmP0P
         Y7OoTsiqpg1nW8kszUz8x8zQHtSvBKahk0YYppFqL/noT91LJyQoIXkcTVomii6p1+gu
         jNkefnc2gRSFOOX1wmawdef8zmRh+05d9Jbyckb73GKGWkZj0hV88DXWZee8R5JigmSE
         83yc0NqGHAR0JfWuHHRw1YEKnKcfH7RBI63ay6aGF/0FhGjTrcNJH9IwZiRXtnJf9P8A
         mAog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891404; x=1797496204;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IooHCqQO0JX0TU8ltFXUiGH4nUV4TnAkT0YiS2486cE=;
        b=Lbg0HYgXGCWZ6cjtKqeHzWlecMM+ouOiKYtFUNwfR2Z+3pIn6tj6ueOZjf8jmS3wyQ
         coFkIYo3oidqKTSq3yqQoPldO3gGizBeRCCG+ZhHjiRY5xTFqO3YQTXjGXeDUBnr47Dx
         ZkHeVr6/N1GbT+I+B4N7NmBWj1LSt4N39xRCTSl6hzYGcoli3hR3C4uryU6q20rVNybW
         mZOfLP9InHVmY+8i5X5M4R5Wts56uB+Lx/VzcEM9EOpbpjPv8lPB0mzsEafAQesXXkSL
         uFDnRRPyBjtEISK4dvy5M+0GTQ3SPtLViBOOQCxV3W2bk1uS07AYFrtIuPbKmujHBl/P
         GFSw==
X-Forwarded-Encrypted: i=1; AL+hErGbrCxoIhDYaGRehnKNa6Ul6Iv7Vy8YQxlkl/y0G5HoSQErca3I04EUPKiV6gAKf1q63ByxPhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7EP0ZrY7NBX/CLjcR16/tougGAVoIPJJAtZqxjJ3k6nDIpMOi
	fVa4IIKYzigG4jTVkV6clWMmkuwdaFZkoZM3Tb7juflGwu+JY8W/alsu
X-Gm-Gg: AZFdTZeUeb5hXedgnW9kaLdvkpa8LWLFgoQGFJ0BM26BcDdYO/vIiy695zmi5WrHwfh
	J1poMH6Ruiyk4n8giBROJnnnJbj+C/TRtTLluPCixqlqxhgdpyeMXaDvzaS3gHaqfLhPFLR57qo
	R+rpLN7crLIyMqZ+zqlqquJBhAhtHXyDG5vNmJ437XzksemFiu8X9bgGumezGMmQT44ksRFJWG2
	sRP4zlwkPKMRRA2IK1MPSq0PpRX3hkQXWvFKS4tTS7f+SWH9P6sxg88bQG3sSlZbEibwrrldxQ7
	Wsa0B1+kgrRx9WZ5eJTMkNbmgxN96hG2fFu1QoZHO1vrxNGJWJq+DgScBIDz+Eqyb7t2psaZUjS
	eGSHhtV+adZQBEu3qmVjlIwEr2/eEW4mAlvkhNz7vfZRSDInSnzaU9ffk3yl/wD+3bxSfz5irq5
	KoGRqPo0wNxzPkAwb8qIyoUsNiv59Xfl8eBad543H5MflnhxQ2nQjUi6dJuFq+7b3qUNVGsc6h2
	M8bPA2D1vF4qL95URaXk90us19TgbE9YnRRgYQpsU0rRaAhJ4aEjGs6rVq1PgRs6QQMAOp5S46Q
	OgBGyuQqYi0ejLVbWLvUzDlH1k/kdgLsiiyq//Bu0QCu+ZmVr7K0aA4=
X-Received: by 2002:a17:90a:ac9:b0:3b5:a3:4423 with SMTP id 98e67ed59e1d1-3b86f6db0f8mr3738788a91.28.1796891403360;
        Thu, 10 Dec 2026 00:30:03 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0200cb6sm2353592a91.1.2026.12.10.00.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:30:03 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: willemb@google.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: [PATCH net v3] net: ipv4: reject invalid fragment ranges
Date: Thu, 10 Dec 2026 08:29:08 +0000
Message-ID: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From e4e7d000e505b69fb3da4aa69bdd54fc579793b9 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Thu, 10 Dec 2026 15:55:58 +0800
Subject: [PATCH net v3] net: ipv4: reject invalid fragment ranges

inet_frag_queue_insert() assumes offset is smaller than end when it
inserts a fragment into the interval tree. nf_ct_frag6_queue() can
violate that assumption for an unclipped IPv6 skb.

The shared helper now rejects end <=3D offset before insertion. However,
pskb_trim_rcsum() does not fail when an skb holds less data than the
claimed fragment range, so a short skb can still be queued while its
metadata describes bytes that are not present.

Validate the fragment range and the length remaining after pulling the
fragment header before adding the skb to the defrag queue.

Fixes: c23f35d19db3 ("net: IP defrag: encapsulate rbtree defrag code into cal=
lable functions")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v3:
- Rebase onto the current net branch at f19082084d60.
- No functional change from v2.
- Link to v2: https://lore.kernel.org/all/a418afbc8b6a4cf38a39297bd2bec529@ke=
rnelpatch.local/
- Link to v1: https://lore.kernel.org/all/20261201031146.56825-1-alex000young=
@gmail.com/

 net/ipv4/inet_fragment.c                | 3 +++
 net/ipv6/netfilter/nf_conntrack_reasm.c | 9 +++++++++
 2 files changed, 12 insertions(+)

diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a39823..9f3b632f5753 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -444,6 +444,9 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, str=
uct sk_buff *skb,
 {
 	struct sk_buff *last =3D q->fragments_tail;
=20
+	if (end <=3D offset)
+		return IPFRAG_OVERLAP;
+
 	/* The reassembled skb keeps the first fragment's secpath. */
 	if (last && !secpath_equal(last, skb))
 		return IPFRAG_MIXED_SECPATH;
diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_=
conntrack_reasm.c
index f25ff2a12a82..cc8680154900 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -188,6 +188,11 @@ static int nf_ct_frag6_queue(struct frag_queue *fq, stru=
ct sk_buff *skb,
 	end =3D offset + (payload_len -
 			((u8 *)(fhdr + 1) - (u8 *)(ipv6_hdr(skb) + 1)));
=20
+	if (end <=3D offset) {
+		pr_debug("invalid fragment range.\n");
+		return -EINVAL;
+	}
+
 	if ((unsigned int)end > IPV6_MAXPLEN) {
 		pr_debug("offset is too large.\n");
 		return -EINVAL;
@@ -244,6 +249,10 @@ static int nf_ct_frag6_queue(struct frag_queue *fq, stru=
ct sk_buff *skb,
 		pr_debug("queue: message is too short.\n");
 		goto err;
 	}
+	if (skb->len < end - offset) {
+		pr_debug("queue: fragment data is too short.\n");
+		goto err;
+	}
 	if (pskb_trim_rcsum(skb, end - offset)) {
 		pr_debug("Can't trim\n");
 		goto err;
--=20
2.56.0

