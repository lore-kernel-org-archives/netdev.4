Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843692;
	b=GjH9vdpKyEqKqyHZ9AWUfZ4mxJjkvxJ/SLThOvK10V3p8S/1oJhWV9I8Evytlp09p0HR
	 nlpfGfMANikOmO+tNI0SPoC5weE3nwa3FqolmGOhLORkEYyg249Afr/FWQXcNKhbkeThg
	 vWDFYQXibH6LzvkHcK14QvwDjwjyDPFP7qa9FTn4udn2z9+6/3EsvdnmzG0YXLJXQVvQW
	 RJzJmGGTZA2tfnsbmI9BJTrT3dfoQdJQ5dUBio2M5juVU9M5/t4/jNmplVFXTanV8FknL
	 dURH17SEoVUIT9F2fo2jwoNP7z2cw7SPePXdnTlcHx1/+fVTJHQJLfoVJBoLnT9TtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
	b=i7ZWoD0FrO6J+uUWs+47ki/ZQsCFn3SLzFiG3XSDN5EGbzHW09z7Qq3fgvUg39bKX2B9
	 vTB1VuzrdOo6QUmmKynRg3PClbX7Pj0Ag3y2dIq/1rYuJmE/d3A8PQcz+tdSXdA/jcQUH
	 W/EKfrE0kXxxC0Dl4TsvicDpJABktDbCS6ukdY2lBarx3tH+vXULfNS2fEu+Hzpaj+sCH
	 m2HZEspXWF5trZa/nGNiWLtnq6ACCIUsscKvHhh6HDa50whRnfmN+DOmzzmnNHm+rm+zY
	 mOjsg1tzxToGxFCzfR0zRq6CxSuYzaDIqJTV28EvC0Q2bAZDoyqKZwfcUQI7KMa2H+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2FyriM;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2950C606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2950C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2FyriM
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1882412b3a.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843691; x=1798448491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
        b=vG2FyriM+CryYP/KpdKf/gOS33bJSe18+A3kMwZ6R/p9b73JjIttPFYVvfiRFCLDR/
         nvvCq/PWR+IcPDxiZ71MI3NScijNqZKTMFJ8Sg5wV8Cqn4GiTPj9ZBeirW2Vi+OIyykD
         ofCvbdrohIdlBFvKsuFFo7qVpaov0TLQYP9FFCBHNqOgVC7vQHQ4/2amUPh+yPOz8i8E
         NWW6ua35Aj5Lk60Ss8rHyzQNsoJCQfQhu/2XL4EIV42qXOOj+2V75OCUEOWNRgSA+xJ4
         nIkgdjmq6YG3vO7Gr0OqNMme2j4HMopmYmdzfM5fD6KXg7D6XONPj9f9dB1hcSBeXUUg
         rGJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843691; x=1798448491;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
        b=0xyhxrBYqt4ZbvlPUySWlYLIpSyjxNtCtDARxQsHAb0wBUcCHl+UopA/5GNqTUpLW1
         +Ipx2PU6IH5FMsyvtuZ+DZlpm2kO+oYnSBDu392WBaHk6BOwK64Qq0S8O+/yCrgEQycZ
         HrFLB7o3rRC6g7tCZB+3UX8lxT/9/DxFpvF4JLOuaZ5usP5yspFlk/46HVYUiLIb1Wlm
         Td9Smxt54rqtRkhuv+ddu5aQgxpeC0Zc8wxcsjy9pG35FWv4SqD6tYpIjYW7Z3XuY0Mr
         hb6OhFjPUOuZ7hh8iIDJwrFuHs8m+uDA4HqakEEzviAvN4U9vE2S6FYb7t7yWkeu3QzM
         AyDQ==
X-Gm-Message-State: AB4q+uEeBnNREhGhIpGj5pGctnYP0KGJ9KGjM2MVVh78EAEfMPUN1D2R
	UZeEZG4q7d5nWYOAOSTd5qtQE+hmQrL7/JsOsOvHJ2f8l32177OE/Oqz9xlAQo5G/vs=
X-Gm-Gg: AZFdTZfQzCrRH4iB0VRri/mcQEzsuHt0Ljk7LQnY7JPY9utCpn1T4SnFGlJe1aGOf8F
	E2zWsP8KTwPS3+5ZHoSqGoWcJgqcyyZ7cbzCO5wMHVSzjnQw5NnreM5ZeLhVD1u7C8/dhanSFuE
	afCc6fqr+pzwlbkSLDE7eP7lw5Nbhvd62uPz5c0ht3oKiIqH7aIb2oids+AMkfqUKmepxluxBL1
	du3yCUAryv8LaXiUInvnLjseSSQr+4BPwbiFJ+NDKCa75/vYsaQGkFks8lCTthLjmgToQErM1OT
	kHAljnCHDpGtxDDgAcEQCEBCEHRYqwyYIVTE67dQgvND7PrDmvtOILkHpUdesPDh8N/qf7OIorM
	fHNCUVG56eqCLoFm5JhmnwahgPCK8FW4t/Vw1Zt5wh2QDaWWKjcmF92aVtmuaoF30f6eKwYA2dK
	0zsqv3f1nkkCK7qmttdkMW+JLy7K2dg32cE4+nQgqBzO8MKY2zoX/BeaaCYXTx/xpJ91LVFKSQ+
	9EEqeeFNuo7lWQdL3MCQHRsFPLbFSFji+Y9Srdclf4lRK6lSAB4RXVDjqw5w4ljsgoGLgScdeUY
	bQhJK6yqnCOQNyE6oJ3/cDY3ZDmEyHmGSXTVK37Gm93F9C0sod3Y
X-Received: by 2002:a05:6a00:348b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f246d27349mr4487795b3a.13.1797843691314;
        Mon, 21 Dec 2026 01:01:31 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm4878450b3a.40.2026.12.21.01.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:31 -0800 (PST)
Message-ID: <3d7ab3d4-8ca3-4c9b-9187-9e9c6e368731@gmail.com>
Date: Mon, 21 Dec 2026 18:01:23 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 3/4] vxlan: vnifilter: reject IPv6 group when
 CONFIG_IPV6 is disabled
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

When CONFIG_IPV6 is disabled, vxlan_process_vni_filter() accepts
VXLAN_VNIFILTER_ENTRY_GROUP6 without checking CONFIG_IPV6 and writes
only to group.sin6.sin6_addr, leaving group.sin.sin_addr.s_addr
uninitialized on the stack. Downstream helpers such as
vxlan_addr_multicast() and vxlan_nla_put_addr() then read those
uninitialized bytes as an IPv4 address.

Zero-initialize group unconditionally and reject
VXLAN_VNIFILTER_ENTRY_GROUP6 with -EPFNOSUPPORT when CONFIG_IPV6 is
disabled, matching vxlan_nl2conf().

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_vnifilter.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
index 124ba47758e9..7414947a641d 100644
--- a/drivers/net/vxlan/vxlan_vnifilter.c
+++ b/drivers/net/vxlan/vxlan_vnifilter.c
@@ -970,16 +970,21 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
 		return -EINVAL;
 	}

+	memset(&group, 0, sizeof(group));
 	if (vattrs[VXLAN_VNIFILTER_ENTRY_GROUP]) {
 		group.sin.sin_addr.s_addr =
 			nla_get_in_addr(vattrs[VXLAN_VNIFILTER_ENTRY_GROUP]);
 		group.sa.sa_family = AF_INET;
 	} else if (vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6]) {
+		if (!IS_ENABLED(CONFIG_IPV6)) {
+			NL_SET_ERR_MSG_ATTR(extack,
+					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
+					    "IPv6 support not enabled in the kernel");
+			return -EPFNOSUPPORT;
+		}
 		group.sin6.sin6_addr =
 			nla_get_in6_addr(vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6]);
 		group.sa.sa_family = AF_INET6;
-	} else {
-		memset(&group, 0, sizeof(group));
 	}

 	cfg = rtnl_dereference(vxlan->cfg);
