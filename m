Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810301;
	b=l4P3WH2H6PPLbv3N3RqNwo/a6Q7oserBpG6qCmXWR1U5uIwJ++j6WdJf1LuCJLL9W7Pj
	 N0ij6CcfEzRsP/AvJ/U1HRZ3Zb2uZH/DQ1NdemxzIOSUKgTmhd2NoX9ZOXTVBKGZsuRUr
	 Xd5EZNPfVxSmzhtXYzuPY1K9rB69TWnOyL+hXvBYqWgXnwGOLmfCmq50bAVfSEVAGDZ01
	 Np9JXGnKvynME1PUNXsjmNy6lCLXKPn8zISctlNgiZ1XS8fZqnThzsT9RZYNe/YZ7uOcL
	 7hxGvoU2mTdYyWCqQwEmsQSf8Gz/y43VsTEMnxvZmh1qr7iFg2BmZmxHiPTIfSKKPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=42qxXYkbDxFg2qsv5TR7fRua40o6Fltqmx03Xh/5l9s=;
	b=ByqLpe3o29iotpXnk1W0R+Aq8Uac8vWTXETe18nzL01XlN1xrw/aqGnWAmsQ6DpRGEu4
	 YRsnd59qzv4xYda8TSifZstzrT9/FAVNAq+oQ94xVXctlLrwgVu1H2OSDiEsTWwqEvwQi
	 DmuNeafm4PNSv34l2FlyjRl5OHqEPi/HhflnaO76p9ghNDKwJliqINUCY8p6OSmK89wDC
	 jkC30DqQZpLXvbyWLrvg5WEa+oumoKr/8ck3IPhprBccMK2a3oTKCX/Kbz/Nk0ElZWCKx
	 43RYzy3jx8rdmkuTBa/lSTfMKXyqFqekvdq/GlF4wF8JHmn1Mg7Pnz/bm3AlNkP7d9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtYK4cBv;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39639606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtYK4cBv
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0634667aaso10172275ad.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810300; x=1797415100; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42qxXYkbDxFg2qsv5TR7fRua40o6Fltqmx03Xh/5l9s=;
        b=BtYK4cBvGZJAwuglnCWh2G+JH71hkeKCIonVWbER2puJPjpDtxI3aIAJ01ugVW/A96
         1a+Sd0L/WKgZtnaskc+F3cG8Bv1ILM2GJZVuonWQeFyors4zuwMOC7If0anQvo96jMbk
         GksnGX7AuARvio2s5c7EgW+nKibWNO5sDLPlIVcKQZ8vz1P0br4hyhhT04ty+QRctYy8
         OU05Ws8uDDk4mHy4ag1bQPZthGukrRZlv9CUlwn36zBVHZT4tv3O+U35MTx1U7DmYBnh
         xzh0d/GEH0vghPnF8H+SiPbYbiF4ppv2USpzTzUfsQdkwSSY6fmXMdBOyJQoxZl/xLZq
         /4og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810300; x=1797415100;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42qxXYkbDxFg2qsv5TR7fRua40o6Fltqmx03Xh/5l9s=;
        b=uKhliYGzgoxyphs5RsEVP9GgSOjgW1zgEqOztxaFXKMnL3YPnr4XW/2M/g0inv9TYU
         qjVI4MsaM04+I+l8Rk6/I3rJyGOogNRt3cPVv6rxH6vdPM5txtt64ezZpZUc1hcBjqMs
         GbFPmeNPYBYbWsBgCuzXBzwp7RUNHefJ2Z0++v+6mAOT2iuJ4B4XcSfKpNsEa8scF+8C
         pNah7SfGR4BAA+YSwcx+IN38VYCzULj1uD2Gz+HGpDBDdx4Pwv2mutYOkFNRmlG/BzXj
         e9xx25ALwkJzJJrRvq8e51fBVqDD0FfKAKcCTEKc1OkyMz529Zn/pzZ/cfykQ6GA6zmX
         WasQ==
X-Forwarded-Encrypted: i=1; AL+hErGgUcNbZTjfou+wP5KUCjNaeQWmPQX2mB/YKel16TN55BTykXn6whXyiVYXituqUdPDFZsXYZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5sy2nmXZMpYCTZtSlIOL9/5S3j4D1iFRXwDHSa00u6KR7zPyS
	dErro+21fikCqbQhQFgHT5OR+7DIEAKKGvbwU1XkrNiTp52fXiLfsGjv
X-Gm-Gg: AZFdTZfrizu5Gkk9ErSsMDQ3DOJlyp/B+vuvnxVvedJHvEDuqxY2DPWY8jHr3QuK5kU
	/4u62rHfOMmlDHH2TYBl3onI2vBZTKDCbCtqywbPbEA5Awikt7itQs04HY6HvVPm9w7wGmVkn2d
	IEN2lNwTxN5YNMFRmWRDbRXjQ3IAfYB1FaZwFNj3eu/chTLyJ3TA4lRclPO/pOlr4Qs50wBeqAw
	hNqpOL98jNxlMNExlQAWd9nUxITZb/oUCfLaQ7VMjS7Yn6jEvsimlSkThPPWxgCmHJObhqv5AkL
	WVZun9jVjBSiK8kGDoa/B+3TiB9oHkC8PoTm/iNhPfYG7Xdvc1URl+m2FJ41c09Ob3RsYzH7nug
	4s6SxctfmYrzw0eEUxWwkeKmPyFlp7xcIiLR0QTjwU4R359JsKUkbW37BCfr17Ik4TPDOmhT0zi
	efgAQSWB9HN110QXwyA+zpXS08w6LHnvNxm550qIGui1B8ICUlDB2fEDbFkOwYXAWzp7bWW39hx
	q9JM0bSou1L3OF6IYdj0R5oVd2Ol6nXAYBZS8WSRPl8q22jDLnNpO5sa8jU36EgtNdzQ+Z7W6I1
	g9dc3l3WIWmUd9Zx0l4a4h/P4KTDBWzAas0iHFqIAAg6ZsUOVWF3dnj08PQnjokXXr3CSMBshRo
	4mQ==
X-Received: by 2002:a17:903:2f8b:b0:2ed:fb0:bfd6 with SMTP id d9443c01a7336-2f3fe7ac914mr43873445ad.11.1796810300166;
        Wed, 09 Dec 2026 01:58:20 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm12986645ad.53.2026.12.09.01.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:58:19 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: willemb@google.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: [PATCH net v2] net: ipv4: reject invalid fragment ranges
Date: Wed, 09 Dec 2026 09:57:40 +0000
Message-ID: <a418afbc8b6a4cf38a39297bd2bec529@kernelpatch.local>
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

Please see the source-side length validation and change log in this version.

From fc7e5b355339d129b6a61d7765cb32bd43088c14 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Wed, 9 Dec 2026 17:45:17 +0800
Subject: [PATCH net v2] net: ipv4: reject invalid fragment ranges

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
Changes in v2:
- Validate the payload-derived fragment range at the source.
- Reject an skb whose remaining length is shorter than the claimed range.
- Keep the shared interval check as defensive hardening.
- This addresses the zero-length fragment case reported by Willem de Bruijn.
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
