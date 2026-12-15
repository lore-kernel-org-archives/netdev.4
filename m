Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365163;
	b=37PP0Po2E9souAKlNVgTXDLS+/yawW5aM9VsXOIFfu1Hw0TnQpqFGmmecz1Po38aIyWP
	 NIerrMghCugKTeVulIaabSEFUjFVATYjrVq3cl+BpQilsJnDofa5rlaUoyr8jJNxRzaBA
	 qOCd689ATMSJ2ThkDciul/YvuKu6k/EiWq4BAm0zgqXom+s4gcAj+0P+O5dNeN4OZVm85
	 eB1yWchzwChPLk06/HUbOH2DZsSmDPrgnczPBbr8dCzZF/s8776iDhvMu95y8mCQwNOiD
	 9vNkspZMK5nFazTPbkc5swR+tWFd3dyFLaca/BjxGrb2L+M6XIbhUVEp6dycK5mV1iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWRs0zqUBjJ/Jr2ElUzQgm4NSQ/215BnvKjmqVBCQJc=;
	b=3iXjXuqfZHJP8ZdP+tVwsBprgIQhmGyc63ZmZBAxFvtGm3UMRe+qo7B4TILi3sIdHgOt
	 16eJssoP5X03tyCbqNDj52S3myDwQLQwdKVsy5shMsdTomyBx0dojKkoPHOvCeonQsknN
	 4mcZs7Rl/gVKTjWl/ZqL8dBG5NM/T4k9ROYuzozg4CmJtAQK3XO3UsjeQpbtR2OASTm1b
	 2esDYd9TziJS9ZjfX7XtTh5KTqd4zUqNzkAtdLXte1dA8Ai/uwFKRhqrto13YbFwUqfT+
	 axnmf5KpwC1RAXDjBv5UUTV+nqjPi5pRX/qNY+u99AjTkYflPphj1yL5oLMGfXLAzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbWFzlR6;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF75D606A336
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF75D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbWFzlR6
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2239543eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365162; x=1797969962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWRs0zqUBjJ/Jr2ElUzQgm4NSQ/215BnvKjmqVBCQJc=;
        b=dbWFzlR67ZmX8IzdWXFZooSgVLUdD1Koac15D/KVf0F2865YmM2YFOp3wOLPZm8Tue
         ZY33qjhwaXnPIfAfNlJcMilxmDWmvk+sEMS63e7EEItBApVd6zmeJH+cOwXUT1+0oOeV
         rsIMxHKiMxf23wVmv9UIm1cnA0Qp1iat+Dm0ODJDE26Q8uDoUgr/BdZNHsSX8ytuypHW
         xpGgsnwe+cpzJUfYLIpn1YO9XFUBw0vtGtCW0GG4PJz7GZgp2XZ/e6A6EHyBtfGSPtf8
         FZ2AK7xHECbP6tNZGCPqLRcb4+EX4aE4J74EUbRJm2FXyUE17Fb0x7PvhK3uoURcTY6Z
         YB3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365162; x=1797969962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWRs0zqUBjJ/Jr2ElUzQgm4NSQ/215BnvKjmqVBCQJc=;
        b=lqNFuPT92PJk6ZFbBkfdvd0X+ZD9n0y5neWDvip929xzMcuFXPpqbc8G0C9Bht0gg2
         7l4ySQbhfhY1Q2P+Wj43ZJ1/3keRuFvcyvnfnbWVQI6kO8Y5KdK5wy1C5P/ED5V6T8Zs
         X0urxkKvDtGsrXlT1JKbLdjTtTTiXSIwybxGmIy19xjrkUET+65AxqhSw+6Eenq9sN2j
         T9mGSi0Xj6lS8IGNzAzqmCXVebUNU6gsqI9c2HQbwC+6OzrUiMQ0uRMGiUKespAe8dXt
         eIUl/YVhcLhndEAfbVs66d01Le/hnIZLVh8oudyWPGVUaRixX2GBiuaO5VDsf3JvDmNb
         21Ig==
X-Gm-Message-State: AB4q+uE7RSVa4p4tYfxJz6ijbU92c/CPo/G/tylOdXjM8HD4wkE2tV+n
	+2eBxmgm9u3gp5QEy+YPVpoKu+ZCfNkOCx3w/M5ce838j/+drDHI0+XQVZIR1g==
X-Gm-Gg: AZFdTZdlsD1/+JJftc7urmTOGSwPpeqWOPmg9xjDsoxAj3OLiM2E3iUOOppQA65aC4G
	8DW3qL+DoJHJsOXDUQeQNPMQz4hID7Tti0FWHMqk5ab84TP647/zltsuc+ynHVqtn3KXDtVzM/3
	kX0eYDu6c5dczWmm5OSYaBwiA8gXrUW4dHt+OYumLY1UwRI8Ju58i7Fw9o44OPhMHJM+ZCjlDbM
	WZPndU73oH3LA3AEc46Q40NseTOvRQrpp/PPNgW9enCUJnxlE/lkl+r6LoY6Yt0cAorvX7roV9o
	t6m4RSwWqU2auBq5IYGVEWcefGREGnLYlzf9PZleNXQaEBI1zq9o23o5etjpHFEuy7M8vI6kGdf
	Edqpn0kwAlW0G66oqU7lI86f4haG4tpw0CDvK+QQ6WDsz42RIuVNaV0H15zATbkr2uCv/wojfU5
	szBoZiNWq4VhuT2nFiwn+rgLJJ4nPGZvF0vrggTS/SgiNe1sutPO/ZxzQLwenXwVo5EPsR3h+Ky
	mrUXJtsuwPXWAZIewkt4Yt18WSc2H2ELPFi/UymogX2QojHRPmz0tgLJ92r2CqwSlOPe7tBL/Fs
	0+kKdzTXchdoPboLHibAOqg9E11xOwAeMCfVFHyvQnw34Z4D7eYIb2qpRbZn+dfM3x+ur2pypAA
	QoMolKnRUHNGhv11uBJ1W/4vth+t44B0f1ScdG5PoAy6Z+w==
X-Received: by 2002:a05:7300:1913:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a54367d13mr596172eec.32.1797365162073;
        Tue, 15 Dec 2026 12:06:02 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:01 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 3/9] tc: flower: print the whole pfcp seid in JSON
Date: Tue, 15 Dec 2026 12:05:52 -0800
Message-ID: <20261215200559.1930298-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

The JSON output of a flower filter with pfcp_opts shows only the low 32
bits of the session id:

  # tc qdisc add dev lo clsact
  # tc filter add dev lo ingress protocol ip flower \
        enc_dst_port 8805 pfcp_opts 1:123456789/ff:ffffffffff action drop
  # tc -j filter show dev lo ingress

This prints "seid":591751049 (0x23456789) and, for the mask,
"seid":4294967295. The text output is right:
pfcp_opts 01:123456789/ff:ffffffffff.

The seid is 64 bits and print_uint() takes an unsigned int. Use
print_u64().

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
A filter with no mask given shows a mask of "seid":4294967295 before
and "seid":18446744073709551615 now. A seid below 2^32 is printed as
before. The text output does not change.

 tc/f_flower.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/f_flower.c b/tc/f_flower.c
index 6fc2c6a1..81e43a70 100644
--- a/tc/f_flower.c
+++ b/tc/f_flower.c
@@ -2795,7 +2795,7 @@ static void flower_print_pfcp_opts(const char *name, struct rtattr *attr,
 	open_json_array(PRINT_JSON, name);
 	open_json_object(NULL);
 	print_uint(PRINT_JSON, "type", NULL, type);
-	print_uint(PRINT_JSON, "seid", NULL, seid);
+	print_u64(PRINT_JSON, "seid", NULL, seid);
 	close_json_object();
 	close_json_array(PRINT_JSON, name);
 
-- 
2.56.0

