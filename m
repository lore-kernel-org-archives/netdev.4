Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529281;
	b=ukdcC1hLbEJyRyYTk/AJNlaI6IXlM63rgWHCpIv47ly515LEsBeZ/U+WdI2T9ODp19H8
	 WeP6rQs4kNT3jSB6Hz9yBDp63uXh0UKrWcZovYpHG03kp8FmqHSQwsDVZAd7Pab7EWFDz
	 gL6GXaySletgFtD8xLtPd6eZB4uBFaVPHnUJZNjw7VeftIA41tQrsWDZY3TPYDaCS4JKV
	 mcktZMqIZYs3vg1RStjoIuRU+iW8e+8e+oQtS75w/zaci4AsoDy+jzkr52QoQ8e1oWO3H
	 yTVEzzRi05g1hTf/Q+n5H404hKhjPE32RRJag91fcBgRYCcXTOwou/PB/69DqDHyfGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4lRv7VyVZvWo269TiQ2VqnBbTDWDPHw1YCS6Zl3RUPM=;
	b=t5Pd+WDGiDwCqFyu86wUCmfyctOl0uxwhJnxpT1SSO2KbbpZ8nf/qYN8jJ0pPDFQHhUN
	 PmorVNnj/bRJ6a1zRMAz3rwVnR8QvRUmQt15IphQOGMzovam5qSU7Oc6NVU9phObg3Y7Q
	 6G4kIJAFziBmgd5mIB8FoIk7Z0Ga9l9wLyILkeNFlCHRL1Zz604kmjsDvp2ob8iKCssr4
	 s05XM41DmX8a59yEvjD2O0dEbcZFBRZatGrrUioQdPN7DEtfYip9ztZxaiE0I/IIE1FMR
	 ab3TxYcu/tnGZFlCre5qb+fjPvaFJcca2C5dS6cPhYTnu8dc5KNX9tVjnJ4VA9bgFjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bjvV1oWS;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2508606A6A3
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2508606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bjvV1oWS
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so828504a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797529280; x=1798134080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lRv7VyVZvWo269TiQ2VqnBbTDWDPHw1YCS6Zl3RUPM=;
        b=bjvV1oWSvOG4xRdbJ3B0t+KPohbWY6BP09yPyZl/wo7VObDpPIFGPUvHbPvAMzOcV6
         +vINya+kk//ymWr/U3EdMhuL3qeJQIAiJQXy3XMdNarCoac4CxXtXILZVQKUN0sMiM2Z
         0O4h7FS08VUkM1y7fvFc0kM09qufU9a9f/p74nsZJaa0Uv7dgPLluKaPaLUCqNfZnOnD
         3XFFggtD+5B0HH1QFSAUy9Bo5GeX1gawHBUrHQTU6w+yGAJG99G/ANa5VureWnu8YKtz
         Z2VB9/4swWAvy1NPOWeVOiAkHbeFw1HLgN6eec2/KN3+A8q6sXblgHfMJIcskfoUVjbC
         aapg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529280; x=1798134080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lRv7VyVZvWo269TiQ2VqnBbTDWDPHw1YCS6Zl3RUPM=;
        b=gnAzSybPN8o6o/WeI37qh1wHTOFDvfVmZYxl4ZOduTa4+qeHCxAvb2J4dwKul+gVvc
         E5s853rXfcT2Xk5W75JiAL2kDXMdWvNtUMJkBp+kJM6BcXCtsFN1YFWA+2+Ui0ZaaBJ1
         jXb0fzjpip3gq/ILMWxGF3GLW6cN3av1Sxwd7L8yUAwIcYgVhu41H0nv+iaW6Awvak1z
         9paFypkZRTaPVOs6ka2D7EyKM2qj2rmgfE/XiB2OyknkeWWivIkJx+l/8R1+XHCoT+xI
         SAVHxg11K/dC9tF9kvWRlLHVqhKW1NeXJF3qRRA2RT6fo7ISFXHwUKHm3g8EHUWKFBnZ
         txOA==
X-Gm-Message-State: AB4q+uFykfcwGvBGjBwK9sKWPqKR8D/rhbTtG2cTBzee1LbjwRA0kTPq
	q89j2mzkU7Q8Uh0O+2DPDvTzbnaC5ks4qMviwWe4BcfWapSFS7sSdU+8LB5FHr/KFUVEIvKgDk/
	1HCOyZOg=
X-Gm-Gg: AZFdTZckVtOuLcDWw8TDcMKcmE9fr5lml20KpyMC+2s2Nzy6gZc8MeYtxUxbvpeYuIz
	G8qgx1ElLGvjkRHY/1edsjuAq77qkfAk4/2SNVI25pYuC3kp8ImXtDiW4F77tnOW28ARuFxeb93
	v4qQMBhrtpc9GxWexjtMMer74aDsDmeFvi2aWs78gCzJZ5gojhvJ8xM+S1EJreyAt94Qnt1vGng
	N6we+CKiEY0an5hhIjiZHzbQqQOjxUv2NaS6sHzMExIZfhuDszj2ZBvY85GK0WzwDSX2FvpclcI
	uYS7npiGfkftNTt3ifZMPFGt4BZRUt0KLI+tq0LIcNlaLvUNZxkh57ttiNHqeRt6BHZ0s8D80+K
	j7+UTlV0vSdB69Ij9//m/8+AW05dKBa48KLu3Qy349HwH/tEwh2UDWJgHhC80mFZndAa43my6yk
	Ks9h6bONfrikyDM5Fx4iwgVFVoJ+naZAneed2LIJX9e9hLD+/KfIWdzir/vg5Lff5/z46UIHmXt
	MXE/El3Fdhubj7ssqCCz2XH7bYcbrqltVlolWzDdch2IpJB5Offxc2rZ/hHHY2Y91K9Wsgt2bSI
	5grHd6YCPwDkf2xAIo2TVFZZRSkoamuyJjiksMSe74MPg3GD7pjkHFWIJ1AAER5BvdDo5gt5H6W
	c/WLOHTRfld8ZoQ==
X-Received: by 2002:a17:90b:4406:b0:3a7:9ec3:ea0e with SMTP id 98e67ed59e1d1-3b97013de88mr1752195a91.22.1797529280098;
        Thu, 17 Dec 2026 09:41:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm17318946a91.8.2026.12.17.09.41.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	david.lebrun@uclouvain.be,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ip: lwtunnel: check for the seg6 HMAC TLV before reading it
Date: Thu, 17 Dec 2026 09:41:01 -0800
Message-ID: <20261217174111.160273-1-stephen@networkplumber.org>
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

Printing of SR6 HMAC will crash with a bogus route created
with raw netlink. The function print_srh() takes SR6_FLAG1_HMAC
to mean the last 40 bytes of the header are an HMAC TLV but
was missing checks that data was valid.

A tenant with CAP_NET_ADMIN in its own namespace can add such a route
over raw netlink, which kills ip route show, ip nexthop show and
ip monitor in the root namespace for as long as the route exists.

Fixes: e8493916a8ed ("iproute: add support for SR-IPv6 lwtunnel encapsulation")
Reported-by: Anthropic OSS scanner (ANT-2026-R332ALXO)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/iproute_lwtunnel.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/ip/iproute_lwtunnel.c b/ip/iproute_lwtunnel.c
index 91cc772e..bf15de4b 100644
--- a/ip/iproute_lwtunnel.c
+++ b/ip/iproute_lwtunnel.c
@@ -120,13 +120,15 @@ static void print_srh(FILE *fp, struct ipv6_sr_hdr *srh)
 	else
 		fprintf(fp, "] ");

-	if (sr_has_hmac(srh)) {
+	if (sr_has_hmac(srh) &&
+	    srh->hdrlen >= (srh->first_segment + 1) * 2 + 5) {
 		unsigned int offset = ((srh->hdrlen + 1) << 3) - 40;
-		struct sr6_tlv_hmac *tlv;
+		const struct sr6_tlv_hmac *tlv
+			= (struct sr6_tlv_hmac *)((char *)srh + offset);

-		tlv = (struct sr6_tlv_hmac *)((char *)srh + offset);
-		print_0xhex(PRINT_ANY, "hmac",
-			    "hmac %llX ", ntohl(tlv->hmackeyid));
+		if (tlv->tlvhdr.type == SR6_TLV_HMAC && tlv->tlvhdr.len == 38)
+			print_0xhex(PRINT_ANY, "hmac",
+				    "hmac %llX ", ntohl(tlv->hmackeyid));
 	}
 }

--
2.53.0

