Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095215;
	b=QAvNIIqOcVZO5Ot9+U0RkXuTdW23BTC03CE1+z88MMSBPFa39ctng/pDhxGllvPy0zbM
	 iNRtdBwXRS+KjJVdDpA6RAjiJ2fuxryNsLcOHDZ/458HNqAZ6LjlGJ0EcBE9iuuDQF4ak
	 LXaTckkha1h1VDT1S5FLYc+kkHoe6QR/UHCEmGVL3HLObiHTktUQ5c+FtQPfzHK02kmYC
	 2kJawgz3g/cAND+gZv6vNu/EHxiySGQUgEsLOeUXBzyXqGtLZszmKx5LYpYvXXxNNOARl
	 Yfrh0KRyB5eQ714RNacC/HCoEMxELRsLUdaxFfn4Ri0XM+S/sFjvcvtboPQSVMu9xbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AITwFM9pDuGij4mthrp+NuAkR9A/iOd+VCwlQvEs8cY=;
	b=5o/z30OWwZs7wXz9A+2z07szllF4muFVm6dAKUvueQ4vCeVgZlvZ0VJaO1+R5K0Mdn1B
	 K1Ja0sXlO8ESHG2o91C9DR2PW5/2MKdNBRhuCT3zzSwHSG9dlGMZvDUYcJLC+w/fBQuFE
	 Ng70/tSBm4tn1WZd3TWxmcWFXU75OUsOEw4WoxC6ChBCABEqp+GVZ+5uvx5gK2Z+Yv4v6
	 hhIt/++V+40rFe3EEmLHsCKuGrqO3F/2Tk1d6+eSXnHwcAJc86dl/QJTCAoWdYson+1au
	 bPZiI77b1QFzdI1PSN8j/EE7Cw2djoP0NLR6SmjwwlXFcNxBJUEQdFsPmUG7UMPVEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCwQ48di;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA6606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCwQ48di
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1369894a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095214; x=1796700014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AITwFM9pDuGij4mthrp+NuAkR9A/iOd+VCwlQvEs8cY=;
        b=uCwQ48dikzp2LaVcCj16YjNvRZ9wWCrRZtyEYTpqZxXHPDEVdF0FN7Tcab7IJ6qYpv
         UbcRIm8PrtCItdYpEO1TfYisbGPFx4ZeqYLB23lth0ahdZIgEK+YmpehxRCdP7zzxy1N
         eYfBDBNu5IV2tVFa2JsGzZPv1i7gwPvnpNx3CQRhaA0/xp8xnVJ1nJ7jbDtiIgGeFw5E
         qwqAwVYRTcJuLBHuIWx1XJZPmPpwIG6Ljb3GiBTNK+gJVX5BGNyzYGHY3rT5VoqwEBR1
         ALghv4N4k66JqDoD0ag7hc89XeUc64HmJGQhxRxrfFgwlWFRjwwcNIzy8455cGrNIYIw
         tmAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095214; x=1796700014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AITwFM9pDuGij4mthrp+NuAkR9A/iOd+VCwlQvEs8cY=;
        b=NPy0NrWsticb27RYOWeWP6++FOiRl5B04mSt+VW/C1ivn5/rMGMLXMoYI3QLXl/MOG
         mm7XpIrGrFkAc34ivh2sZppHM4dQMlYR+Xcd5+/0VCROTscIq6q3+7ny3oceBqdyOcwZ
         UQVU10OnkfCgUIHX0RYnPmtxroOldOh34klhNnfwnhvfM8WIzvrQCGX4uOVfKhPH9A4C
         qnntrA9jg4RQDaHplPbSiTMIBxDFtfi2X8Rzcg8h2jwpMitBMk0rd6SuVZHqRib5BouZ
         kEd0CieGh52x/voLQ8TA85oXJG0ZTf/794j4/xgw2SqxAph0EKTe2dPp6IJnkJ5Vpk/l
         UkPA==
X-Gm-Message-State: APuU4Z/KGMltjbEEH4wHvgsXieFVrJuGR0E1m5zVWde6cheLhVURJ2DX
	30bGcmRJ5Cihf/mqmfHcDk86cEUnCmH3GO5ATuZVWRF1LDD/JMHgUOrO
X-Gm-Gg: AZFdTZdLofogcoOPQZS+NpMZGZPnyAwQU5MfQJpMIFHUurHMQRjtfQTDTqzlrGNpgyt
	WVtZGcbWTXwQutMrDfCBup3LTP/TRkdmkipURvhKIt35HlJ/43CJ5yEhHWQiecJvB4IZxNa0TDQ
	C6jOwp9O+y3+9SujhMbHTK5Dr1PkgMtWGop++WxDS8/6xABq8V355Iz8MUFNTk3gEoY3+tFtps8
	6EmPksdQbG6XPvpDRa9/xTKjnwR6AZs1CIMg+URT8FXnWBdOVK9ZU0y5ZNhZkS3FTHXPwpwrmip
	AdUiq9WrxFaysZnAHAHS9wZWWqlzS4pYyB2soT4dybtjR3gEUo/NPxehy3+QEB17P0WOQCUnTLS
	Y6GDXKjAwA+Qe/G7tcbbukVwkcu2QZo7xrX6z+3/IjlW1vHXcSavmEjGGBIySF1Vkxz0anDsm29
	wREnlXe6k7WwbRYv40wsgjMqKTn+++92P7jXP29E3oCZyXXsrY54woCNlYqMNyuwlyTbHSsB/Oq
	lFqXN+08PBdiljhiMwccdb6KBTjOcar0bpn3tLQihlrMKxo+sQ4fRx7RulHFG2rCkXB0xIuq174
	A3NXPIj+DHBD6t/5siw/aIiQnWJBFvLu5/uw3255B7O6+gdLv03B
X-Received: by 2002:a17:90b:2d8a:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b41c953639mr35292955a91.48.1796095213661;
        Mon, 30 Nov 2026 19:20:13 -0800 (PST)
Received: from [127.0.0.1] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm36033786a91.17.2026.11.30.19.20.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:20:13 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net] net: ipv4: reject invalid fragment ranges
Date: Tue,  1 Dec 2026 11:11:46 +0800
Message-ID: <20261201031146.56825-1-alex000young@gmail.com>
X-Mailer: git-send-email 2.56.0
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

inet_frag_queue_insert() assumes offset is smaller than end when it
inserts a fragment into the interval tree. nf_ct_frag6_queue() can
violate that assumption for an unclipped IPv6 skb: payload_len minus
the extension header length underflows, leaving end smaller than
offset.

The invalid range then enters the left subtree and breaks the rbtree
ordering. Reassembly can select a non-first fragment as the head,
triggering inet_frag_reasm_prepare()'s WARN_ON(). On current mainline,
the misplaced head also reaches the conditional one-byte out-of-bounds
write in nf_ct_frag6_reasm().

Reject end <= offset in the shared insertion helper before inserting
the range.

Fixes: c23f35d19db3 ("net: IP defrag: encapsulate rbtree defrag code into callable functions")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---

Vulnerability report

Affected versions: Linux 7.4.0-rc5 at
  fe6ff8d5d675c01793b9f051d16055dd4aa75244; the rbtree form dates to
  v5.1.
Trigger conditions: CONFIG_USER_NS and CONFIG_NET_ACT_CT. A local user
  can create a user and network namespace, configure tc ingress ct
  processing, and send the malformed IPv6 fragments. The same path is
  reachable from network traffic when such pre-L3 conntrack
  defragmentation is deployed.
Reproducer status: A QEMU/KASAN reproduction on 7.4.0-rc5 reaches
  inet_frag_queue_insert(offset=8, end=0), triggers the
  inet_frag_reasm_prepare() WARN_ON(), and reports a one-byte KASAN
  write in nf_ct_frag6_gather(). The fixed kernel completes the same
  test without the warning or KASAN report. Reproducer material is
  available to maintainers on request.
Reproducer material is intentionally withheld from this public message.

AI assistance: DeepSeek identified the issue and drafted the patch.
The submitter reviewed the code and certified the Developer Certificate
of Origin.

 net/ipv4/inet_fragment.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a39823..9f3b632f5753 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -444,6 +444,9 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 {
 	struct sk_buff *last = q->fragments_tail;
 
+	if (end <= offset)
+		return IPFRAG_OVERLAP;
+
 	/* The reassembled skb keeps the first fragment's secpath. */
 	if (last && !secpath_equal(last, skb))
 		return IPFRAG_MIXED_SECPATH;
-- 
2.56.0

