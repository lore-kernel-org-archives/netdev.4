Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589371;
	b=huc3JebfH0hoaI/hTdScA83hKUHlfIwhYwyQJvQBnbSa/wg9+yC6YOfhJAH7SwLDUxvX
	 ZoQ5jcTdKviSDpevgXS9K1XWXhxqoxcGID0V3d5xNe6s2Kxn/Q4x+s8pFKzE9JK0D1tc5
	 wGF8MKBGnmkJhuoq74FtQGps9A592nWATGbT5HcbtfuAzM359cTydt9In1Wfw+CIePWMZ
	 mWsIxAgr8EE+uX+pH6A/JuzZyUJS+9FDaIDGWzVerC89YO6h+sEKEfv/Um4OFhtJcyFR+
	 1xAtdbCyPRFaz1crhxRNISMXTAsL6wgyMiSKGPv8eZhUSgA+4q7lTUWHp+GwWormorQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=++zm/PuEhxy2Y7FIIbKylwRl+POHBq65CSVgxi1gCto=;
	b=QudMpwKq3njT6KtCpsC4xXTuU2Q1FQyttajloGX2aic+YO0p/007OTiJKH6BMlTqTA1l
	 9NvQliVXiZ1jDCMk/3MF/AOjciyoNn3TkoP7irq125/fCtlPd3oKzTneynk5L1pf1k6Bk
	 BUJZ7VCPABKkKXZuvMNQUBEEL6B3S4pQj1A9ucdApM9AQ/zvS1lJf8lHn2pveq4KdaPzJ
	 fcOEFBDUrWBrrTHCOXmfjJBvJojHWeheeTqH6qEG2ovzyZ9e2QZVIjTVfdUF371GIl6fx
	 TaplE4hPDCp6TniVO/iTHddWdwz/B/AJOW+RnNMe+3/KjTBXvVVzg58chYDWLWosnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E57nm4GP;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EC1606A696
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EC1606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E57nm4GP
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a4f95370bso233991eec.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589371; x=1798194171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++zm/PuEhxy2Y7FIIbKylwRl+POHBq65CSVgxi1gCto=;
        b=E57nm4GPOK6xYR+rMtDMOYd3cTSaw0DoeT4SouKcfTylAkK0RRxz5VyhpBXJq5ail1
         e3av+zLWDOfASCiwoCbjePG4os9JI6EaEq8KdC/kz4zuWy1HezIKQU/y3M1eisIUzdI+
         Xf4+8JBb/8bkcKSuRtj8tEJR5doiqv1PvczbDMupEvI3Lg7sl4TvQXZqnUPKW5oHf4XS
         /Z6NLvXTIbbPG/3SRLUVVirmJjxiV3lS0f+OIjq/Z6AmRovsJRr5r4s7sEOBpZdnnbXV
         EhoJQwkx36c9j71U+O72UPhbThIijkt+iLxjK/ggMysa86vj0AbsOlM7tmEQT9mBkTqS
         1vFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589371; x=1798194171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=++zm/PuEhxy2Y7FIIbKylwRl+POHBq65CSVgxi1gCto=;
        b=H3vhV5teiu0b8b0CrmJIblcdUHnOqQvq9sUTbh4vPuhKPvFbCF01mks9c0IS2iz3BT
         H5mRT2YmraIGVMwPTFuFkpA0IWj107Tg3efa8RX7xUJ++kJYWT/3xvskVFBRJp7IPnKh
         MdsAAK/CdKtyQrKJys1+FBmiuzUvYB7RzoV5iE8Mtrko6JvZ/awz/+IO54FxPA8Zs5Qt
         05cOEPGAfNZDT9Ct68QIUdrrg7n7CwH7IbuZeuFVwIxR/eVQzlfHBachSnwf0+tlIC7A
         8IFm9vYhr8wri1r5n60imCfVVtg8Px4orI8ZJ0eW4uFXwek/KrB9svzFt6gNA+dag3/S
         CqVg==
X-Gm-Message-State: AB4q+uEicShDyFTO7gjYnU7g1t+Q+I1O/QGAyCjJz5QyKCjkNuJ3LQ4R
	LdEcbwHq34T3NRqvGp5XSbIrFaJudZAuMMYYwwSBAawNpN75shXGR6+4
X-Gm-Gg: AZFdTZc15l6VFAIRPnpBpPSHd7rTAGLrAPxKSqk/yr9UHw9t2M03Z14LuD72VrjSZLa
	Y1bNZXrW6QhHkxGRLkdrYZREL1z1wRCBn/IT/pV5y6hqXrz/ow1c3Ib/mjb/rNfr5ThrRhFvOoZ
	55AoyW1FjCBCOUdkcrvG66PTDlu8zIVGhB8gRlin+DqgqjgVQQcT+KFSwyX+u6kiS9dbjxzGK2R
	iPDMZbwG7IsOJJv6DRTyM8uG69C+kDKzSi8fXUJrfJX4AMRcl4v61qIbIs619QOYX60tpL4ef7d
	FUrzD5dB+G/E5zLgxLc5YTjtqnHPzGUMYcz7+U8BnzB3W8ds9Wgl4KL8weOcdIYdHOfR/kZEUiY
	FjrV7dETXqVAXb5Y6JAZSHwwkQIQa4/SJvn+oLql3z9XDHcp4z8IKvvLqfVzTw7XrJcHG96ybiL
	d05I71EgX6azJC4UgceySM7ywsfnNCt6GpzUy7gtRLMRRKFqjBXmRjY4dmN9rbow+miLKm/ZXW6
	YE72ZO/Z8mkQ3qBj1BGKfgYr0T7LdJ6rG1n5FJZgQFEeQlAx1RSHE6zX2q+jBveeuxf/hJmYM3Y
	5ReNot1F51UD2CWv8RoirfJEFNUiwZ3DqqcW2w0vzsmrIbMbQU4MBCIDAXyR1AiMPlbrDoa0VYk
	JhajF+KkWgyifekCaLuVyWVGYpMXMnFbL3JIJNKYE0WsuBSOgetltQxs6SQ==
X-Received: by 2002:a05:693c:8808:10b0:381:6297:8f99 with SMTP id 5a478bee46e88-38a725d0680mr5735271eec.2.1797589370539;
        Fri, 18 Dec 2026 02:22:50 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm25202610eec.2.2026.12.18.02.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:50 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@mellanox.com>,
	Yossi Kuperman <yossiku@mellanox.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v2 2/3] net/sched: act_ct: recompute network offset after defragmentation
Date: Fri, 18 Dec 2026 19:22:24 +0900
Message-ID: <20261218102225.148646-3-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261218102225.148646-1-z2ad0nam@gmail.com>
References: <20261218102225.148646-1-z2ad0nam@gmail.com>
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

On a hook where the skb data starts at the link-layer header, i.e.
clsact egress, tcf_ct_act() pulls skb_network_offset() bytes before
handing the skb to conntrack and pushes the same number of bytes back
at the end. When the skb completes a fragmented datagram,
inet_frag_reasm_prepare() turns it into the head of the queue, so it
comes back with the head, headroom and link-layer header of the first
fragment. The saved offset belongs to the fragment that completed the
datagram and can be wrong for that buffer.

If the first fragment had a shorter link-layer header, for instance
because only the last fragment carried VLAN tags in the payload, the
push moves skb->data in front of the first fragment's MAC header. The
frame then goes out with bytes from the headroom in front of it, or, if
the headroom is too small, skb_push() hits skb_under_panic(). If the
first fragment was queued on a device without a link-layer header, such
as a tun device, there is no MAC header to go back to and the frame
goes out with headroom bytes in place of one.

After defragmentation on a hook that pulled a link-layer header, push
back the link-layer header the reassembled skb actually has, and drop
the packet when it has none. The openvswitch conntrack action has the
same problem and gets the same treatment in the next patch. Nothing
changes when no link-layer header was pulled (clsact ingress, or egress
on a device without one); the skb stays at its network header as
before.

The change is based on a patch from Jamal. The adjustments to it and
this changelog were written with the help of an AI coding assistant.
I tested it in QEMU on KASAN kernels with packets crafted to hit each
case above: the panic, the headroom bytes and the frame without a
link-layer header are gone, and the existing tc-testing tests in
actions/ct.json pass.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sched/act_ct.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index 96df055d80..4f740be39e 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -1039,6 +1039,19 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
 		goto out_frag;
 	}
 
+	/* Reassembly leaves the skb with the head, headroom and link-layer
+	 * header of the first fragment, which may have been queued on another
+	 * hook or device. If we pulled a link-layer header, push back the one
+	 * the reassembled skb has; if it has none, there is nothing to send
+	 * it with.
+	 */
+	if (defrag && nh_ofs) {
+		nh_ofs = skb_mac_header_was_set(skb) ?
+			 skb->data - skb_mac_header(skb) : 0;
+		if (nh_ofs <= 0)
+			goto drop;
+	}
+
 	err = nf_ct_skb_network_trim(skb, family);
 	if (err)
 		goto drop;
-- 
2.47.3

