Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114435;
	b=VXSY4ErxCF3tU8OVVRperu5gPTj4BwrikadBYp65CUMRY+D0o3y7gMO7U+E/Kqu92Pvx
	 I7BS4GkEQId87xVk9Dp9JJoKw0m6mVgaQRS4GF7LT2QF8UYB4cKDX6V6WFHAqauwroiBH
	 o5OfBx83+cb81/zPNJFaayiwnCg6jqltD8U+nXTyVZe0F2LuR7J0hsTd8rdJVCOBk+yZA
	 asHk0xrm6+WtCxir7RuvMTSka+Qp90uZX37shBLTYygoY9Pke5Ka0yngb3HdzAIYgfz6N
	 Uf8PqfJCmZR3Wr/YJDBuAwBZ9GPU5iFQE38yfe/+y9aS08TRvPn7kVEP5QfXZjDhgJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114435;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=DWRHb3W+UDA4rBKzvMnzRiVoijrg3BRSvvLY6Av5Rqw=;
	b=HY+69iNCD7S9SezmwyFxww4rgkp13RmkhwcDNztCjZLge/JGCOof3I/sM3v1V+YLKV64
	 Kj3dAOt0skmrrGwpSisCiAjlz3CB2cyyM/DuA8jE0reIa5SuGMvK/8CAFA50BMMiRvXft
	 jOdEselJ4GCZh4x8ZinEHVy+g9aq+pq5ty5wOYqHkjwqcGCMhh99C5M+WFMms9217NSgh
	 gDlRRgOKNB0zPxI2g7S0wzF8liJug5wSggyROe0JOwN3wBs+BfWn/I/Ly+wnTEwTPRsYV
	 Bc2xwC1/pjf+qHG3qQ92svsjz8pPo9mhiczcruAEyb87aOKmUH+l4rn7hIhv5YryeHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=3zoaStus;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA922606A327
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA922606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=3zoaStus
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=DWRHb3W+UDA4rBKzvMnzRiVoijrg3BRSvvLY6Av5Rqw=;
	b=3zoaStusppPTvHfNOmQ1VmR4bwLXNPE/W/I2HKFm7NEYU49wX4FtPCVBSyArkL/z1mCPTn/Gi
	whtxn6WWnF+NOG0weQ9aH0j7ohoPemDg5iK1I6gMKJDxVOaEwTp7FMvelzVhxolQEEQF52VbvcL
	UknRrBquLGhj2rydDsuNhFs=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jw75Y3q5Jz1cyQW;
	Thu, 24 Dec 2026 20:12:01 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 4EE0340578;
	Thu, 24 Dec 2026 20:13:45 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:13:44 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>
CC: <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>, <yuehaibing@huawei.com>
Subject: [PATCH net 1/3] esp6: fix uninitialized esp header pointer in crypto offload
Date: Thu, 24 Dec 2026 20:37:55 +0800
Message-ID: <20261224123757.3782888-2-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224123757.3782888-1-yuehaibing@huawei.com>
References: <20261224123757.3782888-1-yuehaibing@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

esp6_xmit() calls esp6_output_head() before initializing esp.esph.
With x->encap set, esp6_output_head() -> esp6_output_encap() writes
the UDP/TCP header through uninitialized esp->esph; the non-encap cow
path also reads esp->esph.  Later esp6_xmit() overwrote esp.esph with
ip_esp_hdr(skb), discarding the pointer advanced by esp6_output_head().

Initialize esp.esph before esp6_output_head() and keep the returned
pointer, as IPv4 esp_xmit() already does.

Found by static review.  Faulting call trace (decoded):
  BUG: kernel NULL pointer dereference, address: 0000000000000004
  RIP: esp6_output_head+0xdf/0x520 [inline esp6_output_udp_encap]
  Call Trace:
   <TASK>
   esp6_output_head (net/ipv6/esp6.c:360)
   esp6_xmit (net/ipv6/esp6_offload.c:344)
   validate_xmit_xfrm (net/xfrm/xfrm_device.c:182)
   validate_xmit_skb_list (net/core/dev.c:4302)
   sch_direct_xmit (net/sched/sch_generic.c:396)
   __dev_queue_xmit (net/core/dev.c:4500)
   ip6_output (net/ipv6/ip6_output.c:248)
   ip6_send_skb (net/ipv6/ip6_output.c:2036)
   ping_v6_sendmsg (net/ipv6/ping.c:183)

Reproducer (CONFIG_NETDEVSIM=y, CONFIG_INET6_ESP_OFFLOAD=y):
  echo "19 1" > /sys/bus/netdevsim/new_device
  dev=$(ls /sys/bus/netdevsim/devices/netdevsim19/net/)
  ip -6 addr add 2001:db8:19::1/64 dev $dev nodad; ip link set $dev up
  ip -6 neigh add 2001:db8:19::2 dev $dev lladdr 00:11:22:33:44:55 \
    nud permanent
  ip -6 xfrm policy add dir out src 2001:db8:19::1/128 \
    dst 2001:db8:19::2/128 tmpl proto esp src 2001:db8:19::1 \
    dst 2001:db8:19::2 spi 9 mode transport reqid 42
  ip -6 xfrm state add proto esp src 2001:db8:19::1 dst 2001:db8:19::2 \
    spi 9 mode transport reqid 42 aead 'rfc4106(gcm(aes))' \
    0x3132333435363738393031323334353664636261 128 \
    sel src 2001:db8:19::1/128 dst 2001:db8:19::2/128 \
    encap espinudp 4500 4500 0.0.0.0 offload dev $dev dir out
  ping -6 -I $dev -c 1 -W 1 2001:db8:19::2

Fixes: 0146dca70b87 ("xfrm: add support for UDPv6 encapsulation of ESP")
Cc: stable@vger.kernel.org
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/esp6_offload.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
index ca947cb94fb7..d70895aea4ce 100644
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -308,6 +308,7 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
 	int alen;
 	int blksize;
 	struct xfrm_offload *xo;
+	struct ip_esp_hdr *esph;
 	struct crypto_aead *aead;
 	struct esp_info esp;
 	bool hw_offload = true;
@@ -340,6 +341,8 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
 	esp.plen = esp.clen - skb->len - esp.tfclen;
 	esp.tailen = esp.tfclen + esp.plen + alen;
 
+	esp.esph = ip_esp_hdr(skb);
+
 	if (!hw_offload || !skb_is_gso(skb)) {
 		esp.nfrags = esp6_output_head(x, skb, &esp);
 		if (esp.nfrags < 0)
@@ -348,13 +351,13 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
 
 	seq = xo->seq.low;
 
-	esp.esph = ip_esp_hdr(skb);
-	esp.esph->spi = x->id.spi;
+	esph = esp.esph;
+	esph->spi = x->id.spi;
 
 	skb_push(skb, -skb_network_offset(skb));
 
 	if (xo->flags & XFRM_GSO_SEGMENT) {
-		esp.esph->seq_no = htonl(seq);
+		esph->seq_no = htonl(seq);
 
 		if (!skb_is_gso(skb))
 			xo->seq.low++;
-- 
2.43.0

