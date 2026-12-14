Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291311;
	b=qTADKO2MhhGzN1QaN5ONojwwn6/i/ce1IfYFAi7eWDzu9P6p5KWpxHCt13l7JlbCDRdG
	 feqmztXIPp4nRzVs99CeP4ksDeW2ZPKitC20oKpZ1C9Np3Bodo0ZnN4bHxJsh4elRsPx8
	 EwCFLam/zY5eKwROnn/2z83GrNd/NV8dqQlpFsqyq68sTowMzM2SkfRMbxvE0ETa+3vjx
	 4yCIv+UNF8k8CyxPweVxZt5uId68E18/It6q09ohApIsgv3lGWdY4ibTpmYeNWOLrzuPk
	 YeBfjeU+s30/7A6z5SREhqNgLSDUdIjft9eMZRTSyHRV1d1pYojxaA1TeWO7EeUpCZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
	b=lGpOP6XZA/gCilD/mwehSr3OHLlmoII4J78MW71ADSxq50pIFvuUyXIwi2nmB9FbVSPU
	 5GrL65hNU3e/hZDufQ7imt6q59rh+y8unv0zF8JoHX23jnOs1gQgxtCIzmZWMMea9WTZR
	 t/joD/1AUclbsoCMV1dwxQ6/kNh1MbOJiRWXzLrpXrqewnYe6/qkm/m7ejSbg9aR0XRPV
	 7/YsGAzPdfn7ijtYDKiY7xjJXNs3iHE0BUhRoOE9w2Ka1+kwbCvVpWsUB1Pq24p8pGJEC
	 pvaUoofl2sCvZmuz3N6S555kcuhdNAtkSIqMWcTWGTVrr81mPYZkE28WJt1bLRSOFPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=K407V2vP;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3BE60A2601
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3BE60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=K407V2vP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso136290eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291310; x=1797896110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
        b=K407V2vPx+lk2nJsfnwQQBAn/AavXl4etqmeKpAgrSqUUYcdnP9pgdhG7KcHOvPZu5
         Y1XCtcQ5PAi4dwIiOvHueja5+pRmvDHV03Zrxg3WL9ZOtdbajtk2fEU3KS2CdbJTCvoR
         b1b91K/HNgxyWlZpwrYyRqhlIBMmtDEFkfbV/MWRfjrppRh/RWAMU3xicKsbWfhBwrIZ
         ZhGB3/1egN0L0JJDOJ0ChvReW+J/5qcOzzbRhfXqFH6cwiBQIf0FQrOL98M8hRIylCUL
         U//yv5STzceIbxxybPpSP6xsj0r5CzBJVpeqZC/gZfUpXa7gQms4VAPXgtTVPSDFJNHr
         z6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291310; x=1797896110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
        b=hSSABrHZbYZN9tuB0IfRDn1VKNN0g8t03ffYQcMoRjd1oHXq4hS8mUJKgW1Yex+cCP
         dtdVjuWE2JaVNT9RwrbHbWli8sjz0xRRPfzQQfHUmYQBAAXycCHtt2Bk/KzmXappUEPp
         pQw3xOplWJxBbXevq6UmrvqMHOflitJPAZYDXHK7OapLgG3oOFZuWCDnufEsDUWI2Eh7
         vD8HP7NVoz8F2LsajBP3eQ9iCsrXbRFYaKOgK1HNa4Okwt6g0ez/Ta9ILXklkMUIrlZJ
         eAOnUKd26WMXk4o4PaFAH7DZo3Z+DCo2HtX2jAv8JvIR5RGLfSvaR4o2Nq2rsFAV55zU
         ZiNA==
X-Forwarded-Encrypted: i=1; AL+hErGMNvgcWDX38vb83CbqlMW0x0DzqyWHlh0kYkVcg5lCyF23nAYNC7glRqyeXO5Y1PHm0P9UNyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpFs/nRwVOV+dgLB0B1Z+9Wt4Z5AlNYNdrwNR0DnmzsdCr6ObF
	+eI1Uylo7nRZe+A04bbXasAQ32PijyS0X5SOtt1WwDjjOAcNjtyz7tv8t1Oj8u3yK0f89uK4LA0
	vgOpxIk+HKg==
X-Gm-Gg: AZFdTZc1iWlU34jKhWeVLFSz01Dun5HINeh8M6nyo5U5W3czm/SFGJH7BPEtosJP+eO
	zaG3QUlrtlyyic1tl7lbLD2MnBASTdXk/UWd6TpNSSa8RpYgnHmCO9um4W/kTy8UfigXd9iRNle
	HpAQhf8agln5tDzzKL+cUpfg+tNEPGKTI8gRMdyZoNopXERSnDLi1gpbR/2YyZi1X6PXLQd4TK2
	suhoKT2Mz8N4BQ3fJOJ27O6sJhd0ARAWPP7f8HNJl0WY6tqI6Tg0ijOgja5WV/XlF+nJ1qqbgYo
	jWIZDCRqDqIhOBg37z0XJClzE7e5L7R1zMQwHnTOcJFdZ47d5Bo0vMZSumNpKzaWKxxnXFwbibF
	rXJlNN9f3men5TuQzCf5UhROV0EO1KPJL90o5wI+bhz4TEDUhVWX1N+lqQ6g25x6T2v8i9u6X7X
	kEy+819j6MjXZjgKpf7rQV9IlaL3FnZHPIOQVp2L3cDJRR7kH2MekWYDtvzEYukKPuZMn3iTmp4
	Eaa8POaF5+OhOmrvpwC/5f+e8dgslfRwX0ofX1C3ZOjTLpUL+Ly0SwyqZpGltV0vU2RsueHTVrb
	XeBEuSsrR92iJAvJ3T7PkLMVvkyOS5jJHnDRoq2BkyW8Zk/fesfiSosKE3cHqAK/2oMEJ7VsPQd
	yXRvabxVC6zQUWzJb9t6mwupmXU8=
X-Received: by 2002:a05:693c:69c5:b0:38a:3d57:ad7 with SMTP id 5a478bee46e88-38a3d571388mr679785eec.0.1797291309926;
        Mon, 14 Dec 2026 15:35:09 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:09 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 06/12] amt: size the encapsulation headroom by the outer IP version
Date: Mon, 14 Dec 2026 23:34:48 +0000
Message-ID: <20261214233455.666983-7-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

AMT_RELAY_HLEN and AMT_GW_HLEN, which size the device's headroom and its
MTU below the stream device's, assume a 20-byte IPv4 outer header, 20
bytes short of an IPv6 one. A payload near the device MTU would then
exceed the tunnel MTU that amt_send_multicast_data() computes from the
route and be dropped there.

Add AMT_RELAY_HLEN6 and AMT_GW_HLEN6, pick between them in amt_hlen(),
and use amt_hlen() at newlink and on NETDEV_CHANGEMTU of the stream
device, so that the stack refuses such a payload first.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 25 ++++++++++++++-----------
 include/net/amt.h |  6 ++++++
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 87d89420f..aeb768ce0 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -101,6 +101,13 @@ static unsigned int amt_ip_hlen(const struct amt_dev *amt)
 	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
 }
 
+static unsigned int amt_hlen(const struct amt_dev *amt)
+{
+	if (amt->mode == AMT_MODE_RELAY)
+		return amt_v6(amt) ? AMT_RELAY_HLEN6 : AMT_RELAY_HLEN;
+	return amt_v6(amt) ? AMT_GW_HLEN6 : AMT_GW_HLEN;
+}
+
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
 {
@@ -3993,10 +4000,10 @@ static int amt_newlink(struct net_device *dev,
 		amt->qrv = READ_ONCE(amt->net->ipv4.sysctl_igmp_qrv);
 		amt->qri = 10;
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
-				       AMT_RELAY_HLEN;
-		dev->mtu = amt->stream_dev->mtu - AMT_RELAY_HLEN;
+				       amt_hlen(amt);
+		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
 		dev->max_mtu = dev->mtu;
-		dev->min_mtu = ETH_MIN_MTU + AMT_RELAY_HLEN;
+		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	} else {
 		if (!data[IFLA_AMT_DISCOVERY_IP]) {
 			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
@@ -4019,10 +4026,10 @@ static int amt_newlink(struct net_device *dev,
 		}
 
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
-				       AMT_GW_HLEN;
-		dev->mtu = amt->stream_dev->mtu - AMT_GW_HLEN;
+				       amt_hlen(amt);
+		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
 		dev->max_mtu = dev->mtu;
-		dev->min_mtu = ETH_MIN_MTU + AMT_GW_HLEN;
+		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	}
 	amt->qi = AMT_INIT_QUERY_INTERVAL;
 
@@ -4143,11 +4150,7 @@ static int amt_device_event(struct notifier_block *unused,
 			amt_dellink(amt->dev, &list);
 			break;
 		case NETDEV_CHANGEMTU:
-			if (amt->mode == AMT_MODE_RELAY)
-				new_mtu = dev->mtu - AMT_RELAY_HLEN;
-			else
-				new_mtu = dev->mtu - AMT_GW_HLEN;
-
+			new_mtu = dev->mtu - amt_hlen(amt);
 			dev_set_mtu(amt->dev, new_mtu);
 			break;
 		}
diff --git a/include/net/amt.h b/include/net/amt.h
index 82ab63876..726026259 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -429,9 +429,15 @@ struct amt_dev {
 #define AMT_GW_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_gw_headers))
+#define AMT_GW_HLEN6 (sizeof(struct ipv6hdr) + \
+		      sizeof(struct udphdr) + \
+		      sizeof(struct amt_gw_headers))
 #define AMT_RELAY_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_relay_headers))
+#define AMT_RELAY_HLEN6 (sizeof(struct ipv6hdr) + \
+			 sizeof(struct udphdr) + \
+			 sizeof(struct amt_relay_headers))
 
 static inline bool netif_is_amt(const struct net_device *dev)
 {
