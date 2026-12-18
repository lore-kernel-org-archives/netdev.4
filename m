Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576224;
	b=H+xdUYJ4RnPFbgs4bD/Yd5t4YsIPhWXdS5n2Lp9sXv4uEgDPzW4MMTf2aETG+sO2dPZk
	 XTPmZGgAB6mZIKWxhXqYlseqQsbC77Gko1NHRynuzYKph2FsRydrazLX7ZP0XdvWK3eb9
	 cbt+GWr8AmigavIfoXOMvOcRh9XX4720wjV3v+HbDaklNxJ1sjavtD3YG2rQiI7u18Ppp
	 66I/f2wbmJzp7O+Nggak3kiExmOTlWksOpHHkf+pk57md+GhgYWDfaX9tWUut+hyLQHiy
	 vgDrZu1rM9AsIZbUyOmMXgfaV7xQKfyMKKJEPSp9S3ePSaM4YMbo//UEm/FG91GydOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
	b=nzMSouFj3+7Tb8rCf1qxBtWNBHmACLUgDHUMseMHv2PozyqDSO68Yscz26xfUhvoZCgC
	 6cnZyDnzCA+vxI9Zco793V7G8G2Rf9mVUV0j5JrkvoamP+mNoUIDtDAgVhj93+Yb/N05F
	 vkHgBxB2Fh5KXCwNwnyaw3BRuoRs25u0i6gyxfd9yYdSvRvJW7gr6yie7GcaL2pEET8F/
	 ZLy07qwWRa1Lk16k8XphOvbQs7UqSAMSJwWQKeiurba84cM5Sn64sg9gIebi1Dugj8nlM
	 TEkmzN9OEgwJlbtk5pSHC7l+Za7ZhVWyuZX5mjFk2he+dh5d7C8B+tTdxHZM+dE5ZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=ILJsi4Au;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25641606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25641606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=ILJsi4Au
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so1892597eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797576222; x=1798181022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
        b=ILJsi4AuZrHLmiwt72LA9DxCu935zoNpqwq+mW+sChhDuU4jm5N+Kx3Ykd9BSKr5XY
         UuqraA9cchHenW88ENpiPgCLlsJlKTgpAauT7qTR+l4bub18F0YTKOaiYWGEVvRud1Jh
         oWSVXgX0fMP8A862JwIIdj6PuVid+HjCENaru3QR9+NkkNGHMOa2q3nHcFaBgkEtcFIV
         IVpowZKPPTfz86WetKvq6H0UwnEmPCXHcZwapvceNUkYnomklgSD9o2NQ95Z3PS5S/G3
         DuFgs/xCwxDzDYERXV6k4MaqQbK1J6pIAOBCiqXYaBp/kEdCSEe/cdAQh5WJfwiVUkOC
         o1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576222; x=1798181022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
        b=nJHS4KI+xo2w/c38N1ZaKgYSvhhXXoDRX966YeRho7esydrnFDb+NCaK6iTdrAEnpI
         VNSkQyqQYtsr2IKV3BNGyGkRE+uECH/w99Ut1kzYSd4F88mG3okBj91S5+jyb9bqfG91
         SXIxnhbbPeSl1bh7vDOU4VictEObIi2dyxrbrtAOIIetIceAAn8hBQT1zq4YxPnPalin
         aCKXxhUrT3mtsbC8s03jhpKwJxLNXtMLhcfg0XoxINnMHol/Tc0djqpJsHP1FtQ7o5s5
         U12tYgliIsO7oXKijz3YpZ4QEZb3A01tiTGDmSRMBZpbx83VOY324dE/nzyr7/UooLm/
         Wzbg==
X-Gm-Message-State: AB4q+uEvhV/gv8GX8oXy5JA4XHbuwRdjURq5UpXTG/oTW9Mr2+JcMQGF
	TMcaPm5brXFTZWO2VjDtdCy6dc+dyvjeG8OPGSug5A1TDUYsFt/UakwWGrZn4WafWQ==
X-Gm-Gg: AZFdTZfZvyo9r+mCm0metXKDyGXKqPfvVDvLHkLxTW0xkp5h7OOdsTLMyqbe4Ryj/E4
	73dSP7kMl3fPW8WxvtD+VJJ8eulGHaw+iBpM3SbW2DJ7Gekp18ZZHTOHNUpM5UF+hSyHqnQ8BXf
	1iy8Q+wOgo1PET/aWc1hqthNbNn1qI5Bvt+U0mRbxkSXrULMGRKnkxi88Nb5kTwVKyw0mhUjLNa
	c+pBdICPznBlhyXtyV/TgibNmnpIOSwezqM+0+a8BziduNKKpK1VO0VXxzbaReaJcW/YG7GVIT8
	IL21QkjfUl7sTeCgabW0Q8BONMTRUYUrpdkv4ymg8QplXaVsQUWtlSkYvqX6tmitC7+qH2eVlzN
	sRcF+iRrIxvgrfJ9ZmzzUX1qBzJ0NDPbzvOQLZ4SZbFPn/xPriDAkhsS+wDwAH3kZiLAr2lKOyb
	IIGtr0Wf6DXatKVS1v3JYCt1Q8KAHw1gc0btMlTw3ZpuNI6ogLODxG0jtsQ0hWNYdB1DQRKA01T
	4KIpdbUnb51AYPfjvE8QSKJwsK0DL691GdPy7Yc169ExvPacWSUslVifSEF/Di9e8Xl4hrGlnEZ
	gIqPWKWxV70k03UMl9GNOXfkjCZFP0aYEfVfmt3JaA9iq0iKkfy90ynlNfE0/fgWRtQTOYxlo6B
	40CuHdWXmh3gAB2z7WAavUqPjUxzvLyOb
X-Received: by 2002:a05:7301:37c4:b0:387:312c:1d5f with SMTP id 5a478bee46e88-38a84dab495mr1417529eec.21.1797576222092;
        Thu, 17 Dec 2026 22:43:42 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm7862022eec.29.2026.12.17.22.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:43:41 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	co+8aaecb7730dc51f3@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: openvswitch: use skb_set_transport_header_careful() in check_iphdr()
Date: Thu, 17 Dec 2026 23:43:38 -0700
Message-ID: <20261218064338.469489-1-xmei5@asu.edu>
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

check_iphdr() computes its checks in unsigned int, so it cannot see
skb_set_transport_header() truncate the 16-bit offset.
Commit b9b77e243003 ("net: openvswitch: use
skb_set_transport_header_careful() in parse_ipv6hdr()") converted the IPv6
call site; this is the IPv4 one.

OVS_PACKET_CMD_EXECUTE builds a linear skb big enough to push
skb->data - skb->head past U16_MAX, reached with a chain of
OVS_ACTION_ATTR_POP_NSH plus OVS_ACTION_ATTR_RECIRC. The truncated offset
points back into the skb's own headroom, and ovs_nat_update_key() reads
udp_hdr(skb) there without re-validating, so OVS_KEY_ATTR_UDP returns
uninitialised heap. The ovs genl ops are GENL_UNS_ADMIN_PERM, so an
unprivileged user in its own netns can do this:

    head[08..0f] = 0xffff888016d5bd00
    head[10..17] = 0xffff888016d5bd00
    head[18..1f] = 0xffff888022151b00
    head[20..27] = 0xffff88802219fa00
    head[28..2f] = 0xffff888022d48700

Use skb_set_transport_header_careful() and return -EPROTO, as
parse_ipv6hdr() does. key_extract_l3l4() clears key->ip and key->ipv4
before it inspects the error.

Cc: stable@vger.kernel.org
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Reported-by: co+8aaecb7730dc51f3@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/openvswitch/flow.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5fbeb0cca9dc..46c26a693b95 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -201,7 +201,9 @@ static int check_iphdr(struct sk_buff *skb)
 		     skb->len < nh_ofs + ip_len))
 		return -EINVAL;
 
-	skb_set_transport_header(skb, nh_ofs + ip_len);
+	if (unlikely(!skb_set_transport_header_careful(skb, nh_ofs + ip_len)))
+		return -EPROTO;
+
 	return 0;
 }
 
-- 
2.43.0

