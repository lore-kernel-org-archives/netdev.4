Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466396;
	b=R96GFrW+BBFvQAhQwlUiTVaxaqhDVbs6khAWHgz9V1AmKVlMmRRtNI8icJNYj0IzF5V/
	 3sfPOLNMy6epRWjiADr9v5W7Uziqfi9R21tPtVGFveO2/f+T3X5JtopUl3ZfcFVBi/Fsl
	 Mck1+uurfXge2TxVLU6FEMEQx7zdUHit1zUcC15Yt1av//ORdJuic095uux/MfmqmoerJ
	 OqvVrVcb8Yh8RsE3Xe90VnPaivcApLDn9ICZEFEoJihSuuXrfkuewmmhleYUW8EhpEZ4H
	 DEjw6/aX98izru0hCgI8P9A0omok62vF7NLG8hOLpVtJIhOqg12mShjhbfc5AToIR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oAizUtWm+qBQ9u4Z4+q/YnQoVb2FNj1/UlCUuY3H+aw=;
	b=BrTC3Xn9zwl8ZSzNjLRm1j7LLsWJBFhWw66RvzFpaQzVZiNb6Jc52t/7fpLbESfvy9oB
	 BoAHbokhW5NAFEtRfC05ib4pafQjRUmvm9zYfmylfIS45sXvc+/5rno4LPjgLgPrQ7ewe
	 4bpyR/RsrpZLCHb9oVCfI0tuL+ZrXdkGP8A+B5K0WbYoTEdaxezaxu9tvt5XhQ8j7Fjgd
	 FaWPzujZlAe7w4bk7YcthLnXOLJ1cPcKWMfxc2u4kXyPHODm2U7z9nPnpYzJ271AGODtd
	 J8NdtcdJJQFT7S4O5VERhGfqChWs6u9fGs7tT7AtM+Gc5CfL6I4USDKsZJjHk44OlhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LeBPiKE;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F2E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LeBPiKE
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2031152b3a.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466396; x=1799071196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oAizUtWm+qBQ9u4Z4+q/YnQoVb2FNj1/UlCUuY3H+aw=;
        b=0LeBPiKErg9n47T9goBgF108SM3eJNovcLfE3HXE6l1wYHWGNI+Cl0iYZ+GgaUvHKn
         hsIkpWILSjy4eRTNbmnz+hibM48os+9rzvuqUP5/libp3sDD0yq2wHd1xal3glj7f/v8
         KKsIsYSbZ2oBc+elmi79XZCWjW2Iid/tLVo45QYPqr9Uh0Px2x6BJ/DekmRDbCJuIGNz
         /nQupY1tbbRgu9HxehzSZKzA8OU6pRTxk14Ifzk4KQVo6B8iHzvlBrSwPEwpQMhYm5nV
         HDKTx0VOi0eJSGn0ljyuYKaBj+x90M90dIzgJEv4vawr9XUtBJ9/rWvlThnEU2QKn8qJ
         C9uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466396; x=1799071196;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oAizUtWm+qBQ9u4Z4+q/YnQoVb2FNj1/UlCUuY3H+aw=;
        b=vopZTMkrA5e5wqG7lhLwizae41XtbY5ma1FRgsirWHzQ9Z8AQZoPFm3UkLjq8A1P1J
         wNPDyzPNhCrBnCseSssblLi2393SXP13ZLVr+11JpOVDh52VVaQE6Hgm/U0RwAihiWf+
         fNMWiacly+IqTreYKFs9aNmQY0hLLcJXewK85CDbGoOwrdPNcl+jVLRCtmwH5cCH7M3R
         bPC+pQE3sSs2bvku/Rg8PwQjfv+nSfnevCShKqzL7JR0uTpXvav+7elGBGJL+ZZnTOi0
         nlZFEHbAhc+jh0Y44BXqK6JZtlgDvroAh2mVOGLVFfkv7RXEYsKdcWkHIpIBHmDEJZtd
         FWwA==
X-Forwarded-Encrypted: i=1; AL+hErF6K9X/lnG6DvkSva5fon5wLRbWoXb+/BnNNgJmGb2bSRRDenWMNGsJ6BcDaC88ZSWbRlzk88U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRWkMdgVP9688Kc+fpP9RxGlLLSte3lT4ZSRBE2QJ2Gy+mjfJg
	y+6VstUfY7WepJNkO/oTwlUP0cKWW9+crnddxd63p/WkmZRTJslgj7UC
X-Gm-Gg: AZFdTZdniWtUUfNOPYIVBcbytMWAKBBfbN5njkVVgV+Y6X6W+qHrE3/MjAq7B84uP+n
	Sbg04BRSsEiBvzt9MY7SjfL6i+FtLl8s7DtJLfNt4uUwuoUpO1t9BVl1wRhHFrLcjdcG3mKmX1L
	9/I+pkoNOjn3i2lA+9i9ClKpjG2nifCddzKqyvBq6NmcStMCQrMc+7RxAwMMkj+yTvG9YM4CXjz
	ON3PURqC9qqKGYIbgoP/hksE7B2Ku/Jd9xXg9muS+CdQqjVFuzrn1neZBRB6BrGr9GdqWxgfNNM
	6gDhJg9vyHfbSo94xEDFxX2sWBgE5uaV2c6Vo98SEistKC4nicCNuA3CRHgxtOlGx34yIFxritq
	t5Uj0rxxJatOWvwaMdqpgxUxlvAsd/Nn+pozazz9SJH8Lca49VBlDifv+8A4KefrpFtVoLB1KMc
	JzSyL2IHbIQDameTMJnF0dt4N27L+GowAJxRKta40oCTdjyZpinJpiBOeM0tKogOxs9gPbKBbwa
	Lwm0piAldH7R3o/oJpGFWnhJTEhQ+raPw4l5a8tGh8cR7C4YW9s0whJfNZhXkv4NYG9QNdBVuTF
	N8FREjMTFNcTBF7RWdqYeygAaGoKLcYltZaRpPwpde7dzFFF7yzljGrptYWPr0tS3g==
X-Received: by 2002:a17:902:e891:b0:2f5:47c4:7f7e with SMTP id d9443c01a7336-2f77210a4f6mr165062835ad.5.1798466395545;
        Mon, 28 Dec 2026 05:59:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm138236605ad.3.2026.12.28.05.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:59:55 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: limit the headroom passed to netdev_set_rx_headroom()
Date: Mon, 28 Dec 2026 22:59:36 +0900
Message-ID: <20261228135936.1576-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

An unprivileged user can raise needed_headroom of a veth device to about
64 KiB in a user and network namespace:

 - The needed_headroom of a VXLAN device is that of its lower device plus
   its own encapsulation.
 - A bridge passes the largest needed_headroom of its ports to
   netdev_set_rx_headroom() for all ports.
 - veth copies this value to needed_headroom of the peer.

If the VXLAN device is on top of the peer v1 of a bridge port v0, and is
itself a port of that bridge, v1 gets the headroom of the VXLAN device. A
second VXLAN device on v1 starts from there, and the first one can be
deleted. The nesting limit does not stop this, because the two ends of a
veth pair are not upper and lower devices of each other.

After 780 rounds, needed_headroom of v1 is 65520 and LL_RESERVED_SPACE() is
65536. The 16 bit header offsets of an skb with this headroom wrap around
to 0. The neighbour code then calls __skb_pull() with a negative
skb_network_offset(), which moves skb->data forward by almost 4 GiB, and
eth_header() writes there:

  BUG: unable to handle page fault for address: ...
  #PF: supervisor write access in kernel mode
  RIP: 0010:eth_header+0x40/0xd0
   neigh_resolve_output
   ip_finish_output2

With a slightly smaller headroom only the transport header wraps, and
ip_frag_next() copies memory from almost 4 GiB behind the skb into the
fragments that it sends.

IP tunnels had a similar problem, and their needed_headroom was limited to
512 for that reason, see commit 5ae1e9922bbd ("net: ip_tunnel: prevent
perpetual headroom growth"). Use the same limit for the rx headroom. It is
only a hint: a packet that needs more headroom is reallocated.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: both variants
of the reproducer run to the end without a warning, also on PREEMPT_RT, and
pings and a TCP transfer over veth, bridge and VXLAN work as before.

Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
IFLA_NETKIT_HEADROOM can still set needed_headroom of a netkit device to any
value up to 65535. A limit for it was part of "net: cap advertised device
headroom" in July, but was not merged. That needs a separate patch.

 include/linux/netdevice.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc..d2626969216 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2796,8 +2796,16 @@ static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
 	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
 }
 
+/* The rx headroom is only a hint that saves reallocations. veth and netkit use
+ * it as needed_headroom of their peer, and devices on top of the peer add to it.
+ * Limit it, so that it does not grow every time it is passed on, until the 16
+ * bit header offsets in struct sk_buff overflow.
+ */
+#define NETDEV_MAX_RX_HEADROOM	512
+
 static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)
 {
+	new_hr = min(new_hr, NETDEV_MAX_RX_HEADROOM);
 	if (dev->netdev_ops->ndo_set_rx_headroom)
 		dev->netdev_ops->ndo_set_rx_headroom(dev, new_hr);
 }
-- 
2.43.0

