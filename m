Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960781;
	b=3sBWtn8mhxKflh2prUIk12O/KhuktmsaDEjJxo7VG1cTT+043VHzGVUjD2DbXPr35o1i
	 9YuOMhf01ASLwUJuS//iIRwUN8MTIPKcYTl46vCbi+iMN87LpTJE9C/xr0y7CaDD+Sc9c
	 rcWu4LaIYhRuFe1jkCAe5zzS9BH+5nM6zYs7/efumtEqTwjlWdd63t48T2sRkR9WJ5+Kd
	 hJ5UEncVHtHtEOdrceOS2hFL87eTGK1j9U4eLW6YbH9+kJIb2hJCjDUCCymMO2eDmCI2e
	 6OIVV5KtjomXLoSRhjVgAhRca7M41fHm6slE8U/BbxYrUj1hmdfgmgVx1vqq+6ydT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dj+7K+eupDiTx3QfTlzdAUdDLLKLhB4WU7GwCiaRNTs=;
	b=fjpvKCEJwcgJIBZe55v7MQs4Fxe7t2o/oNnM9O5avPRkkrHdDfNJK/wS7MiKfT02qsSQ
	 ilrpuNwjwJKs0bUaHgCxDfOUwiupjAs/zSjE1OFgd+tTB7uCmjZmv8zi/JiyATaHg0Odu
	 VDC97aVyG0AgH/Lg9mH6v+QP3gscHkKDDLCNtxKGhMARAGnjHt5Y6YqtQUj82DugLuAwL
	 dC1jf4L6jiI6Xd11SMl/ATJty11orIclPHvUB4mck8kn4ThUKnbiuCgBScirUdAzB6Jca
	 0ucou5c5+cwkljH3QHHzCffcXHnw+bNSF/rR4rO2pTYdxBs/fOEYgmf5RuIDAYnIPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=caA44q3+;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB18E606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB18E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=caA44q3+
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso999918eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796960780; x=1797565580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj+7K+eupDiTx3QfTlzdAUdDLLKLhB4WU7GwCiaRNTs=;
        b=caA44q3+WSjI1mMYXtEmoLw2ECgDjWh4tDgBvmvPmaWrNNqF+tCYI7KcVEo8ztMUQa
         bSgNaguRmEYyTNed1f7cydARRpw6pNO2zLkroornYHl6W1n4krly4KYlKFo4K9gtj9E+
         HNGm2xmhotqVdrwD6x4MiKKaxQoe668EXVTF8kJwHUuLHdbM3n0ZR5jF474ADwqpCw49
         RFsKdQwlWKtG6+A0jwEbJ61MxBojSdLvhh1XIdKGO7bthcdrsUDly/KsgnzKb+8WdHa6
         Z/z7mVLfoKpsK6rjqtpbrMwLG4qE8R6ZQqwUov2CUOC9HdP9w92K6CaoiAeHy1CU1td5
         T0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960780; x=1797565580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj+7K+eupDiTx3QfTlzdAUdDLLKLhB4WU7GwCiaRNTs=;
        b=SF22cozF+YAkuajym3rXr5rzajnmCkqEl0tJOqOj9sjnfhmsB4pZ40kPDQGKi+fhED
         Hl59SGLcjwu0y2wrUbtwfcmdMriOdzjzPzKqB/AKU4tCngLSyl4x8hohvwBJngHlbU/R
         HCvLmo2GgKob9y+mJnezVVRQv6ssilcaTHgIPC5dzwTswd4/j3lenw6HgDp+jWwPerj+
         8eTu+s31JCBpHWyc8sum2xl9a2BjTLC+wYQe/KLbvSWSTlbFsyr/D6MfXLB4MZJ6AYGe
         aJAQLxAdRIXy0G5EUYc3oibVhSsF/vFxgFfyxUlfqMkRV3HWgfo0hb2JRNu/s/MakqJW
         OOlA==
X-Gm-Message-State: AB4q+uEeiDuSOkCMIXgwxr8vR8VqT+z/cX6Bc0fdaIgHyU0ONTzenz5/
	oyPFtWtsa6iCz0G7R0qB6B2zqXVbOijenbL/OSnKE1vIcyxnH/mevFhFBQ8iV7UhpCib2vTYjLp
	IFJZF9A==
X-Gm-Gg: AZFdTZfpE9rUKf0AGnV62/f/GL5ikligL1zAGYhQbgvHUK0qNNZFmUkKopC3cw+kjnW
	eipWbVTf0qb33rq7U1LuwDu3odU9TrENM1VrEDMX091lAKBcuXJgWNB+2WdL+SsFiofqc3BakG3
	Xv3+pylTyDeHk68wxcsbzNrkF6NUTDyOj0hwGniK7ZCmgLifHvNuQiPdnARq9KK2dcC0ugkGmrw
	5Pr6GkSWqebQiIfO8/Q54kFO4GGh9QTg427Ztxh59olrgCJAmi+9Pn6F1yL7r/O2Wei2XpQUi93
	ObNP7RYbMQDYGWiFfa7g5oswYYxJ3d2iQlDwIvBgJTwSUg6kET61AfLM5qIpGYGL1WXvN4L5VZu
	T5crVeR6+l35pou0XwuJGdILveODs90uZ/W+YZtw2mJMMC0S5KaByl1zbqMPCWx1VTStq7FeJvJ
	fyU6jUWQ/5mXeLf4GCY5wwpQRVI2GRaAlmkjeS2LEvRjj9fauRMMfWSNRJD4x5X7xJAh36nfCoz
	wmLqBZmlQzmFmdOOrJhMWf2TZ9CnGqRfYeJEp5ZU/EyiVHSGX3g+rfG9L/Xab3H7eWAkp510yYI
	pQisUVx01iNECvCXMled7QPUqUdV0OxAB15KdXYcXLwXojXaLxNDhTWc8ETR
X-Received: by 2002:a05:7301:d1a:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389e3636da6mr1490269eec.29.1796960779476;
        Thu, 10 Dec 2026 19:46:19 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([174.136.206.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm1302009c88.1.2026.12.10.19.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:46:19 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vega@nebusec.ai,
	x24n8t@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net 1/1] ipv6: validate prefix lengths in rtm_to_fib6_config()
Date: Fri, 11 Dec 2026 11:46:10 +0800
Message-ID: <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796818005.git.x24n8t@gmail.com>
References: <cover.1796818005.git.x24n8t@gmail.com>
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

From: Zixuan Wang <x24n8t@gmail.com>

rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
(rtm->rtm_src_len + 7) >> 3 before validating prefix lengths. Because
rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, an attacker-controlled
prefix length > 128 causes nla_memcpy() into the 16-byte struct
in6_addr fields (fc_dst and fc_src) to copy up to 32 bytes, triggering
a stack out-of-bounds write into adjacent fields of struct fib6_config.
In particular, rtm_src_len > 128 overwrites from fc_src into fc_prefsrc
regardless of whether CONFIG_IPV6_SUBTREES is enabled.

In addition, inet6_rtm_delroute() does not invoke
fib6_config_validate() at all. Reject rtm_dst_len > 128 and
rtm_src_len > 128 in rtm_to_fib6_config() before copying RTA_DST and
RTA_SRC. With this check in place, RTM_DELROUTE with a prefix length
over 128 returns -EINVAL early instead of -ESRCH, matching IPv4
rtm_to_fib_config().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zixuan Wang <x24n8t@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/ipv6/route.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73ef4525..33c02519e77f 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -5233,6 +5233,16 @@ static int rtm_to_fib6_config(struct sk_buff *skb, struct nlmsghdr *nlh,
 		goto errout;
 	}
 
+	if (rtm->rtm_dst_len > 128) {
+		NL_SET_ERR_MSG(extack, "Invalid prefix length");
+		goto errout;
+	}
+
+	if (rtm->rtm_src_len > 128) {
+		NL_SET_ERR_MSG(extack, "Invalid source address length");
+		goto errout;
+	}
+
 	*cfg = (struct fib6_config){
 		.fc_table = rtm->rtm_table,
 		.fc_dst_len = rtm->rtm_dst_len,
-- 
2.56.1

