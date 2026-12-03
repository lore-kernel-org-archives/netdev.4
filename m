Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280021;
	b=Ex+n5W9l4vhjzhTCsGtrs1ydbifp37315r5Oa2fFLZLQcatkXOObs78pDz9k62zeRpFE
	 91S5SYYyn1FVn/b078x/XL/CFcdyoRzglD737w7SOKcgR28180vk7FKbON2ccFFZr4Agf
	 KLpUVK+8lIAXeGFXxRDo7RI+hnLCx0JQgGbeZNdAGHIZ0ajDf9oKVhvdHWsYe8Gs1wW6q
	 LhPahDBydKyqABfclEKtQO9OI7dx01tBsYlJnVq415eiXWxpGKDFFgNozXWr9lgT0dtnL
	 X9pCvjzIEr7nA487zHRr3roBBB0JhHHrJDiSUYnPcwSjFJx3GUzRi0uVohb/28H+MUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=46Y+Pvh+4Hi+heeDdovMy+RdIsbCYMwho2S5VqSjlPM=;
	b=395qDoi9mUa1KgkoHF7C2/IPstOZAkkdGMrQ32BkrDbqFBJIrh+/ZXZReivkPgwNVq0l
	 Zqj6ev52Lo1vCQ1UyGS42lnehW+F+8JbSXYLGYwg+EPPm8vhEDwnVwcApx3dWK4G79yjG
	 6hWyPpR4zk6DftFrAoxNltQz7xmET0Mas0jvIPPBQJMLS9B1hF92H+yNfbEt9nzmiZOEJ
	 JxK9zkeg/s3qpko5LH/b9i4O1LbYNetkRV2w4TnsrLs18dqh4I7PDdcSdDpB274HYbxR+
	 L36MKSfXyGY+gTlVbRTqMTanDgqTItaqwxy34yGw/V5uarLa3Gyw2P34eAoNdXHACwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgw39A2x;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C46606A33C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C46606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgw39A2x
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so9669283eec.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280021; x=1796884821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=46Y+Pvh+4Hi+heeDdovMy+RdIsbCYMwho2S5VqSjlPM=;
        b=Lgw39A2xj+F6lmuHoNB4dD7Qz1JbUtkSn+q00KuBF92tkTNZFVWykq5tEVo3Yd4d7K
         nXduiHeVjs/3ZmgcbmI1n6kIvDCQUj+2ZKTSQWwGYl8Dti2gmEM4nrWbGzgFwMMsd2J+
         PFBo9/P0NzUi0xYU32OSUkY+vrP4QaLJWrvxqvI87oNVHYOoDpYndKUYNSQuq8h6uYw8
         3xTo8KJW0hl33XEOLfY446Zhx2YU7eauM+L1ym7r8IBUAakINZwlTyvlV19P3qfSPPmm
         cyHEYptVTW6EH67zLMCLyL17w0xXYuhwA4oIbtF/HMv2SchGjsLO09qLUyfUn7GnlnqL
         BQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280021; x=1796884821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=46Y+Pvh+4Hi+heeDdovMy+RdIsbCYMwho2S5VqSjlPM=;
        b=N5G3nrlw7nktpbQ88bM6GZw3u1+dsy/hSYfJLdTITHMX+AjPhXWFKLv+V6u9bxCNjW
         IHvAPkRDUxhNY6t7sJlsy7uaJ9rw4RJOMEgsvMDpmk67OYVyFZqBPn7qWSZ/dJHJ2puc
         7nVTBMfIBTvaIaDmCXMLjz9YiFULzSRcUFzN7HqPJ5wMzdUFW8wHn2csgBng+gghIeTV
         VS+W/GrEeRGicweQSFjVywOPU/m8TGhNDC4DGsG7/39oaY+QlljzbyPmwYNKfLXHkc6G
         Gm5qQT3ESfIDXJ4hjELdyvpQ6KRh4kAzKNctmEv6JYraxq4bIUEcLJeXjp+yoYBGt/2I
         PDAg==
X-Gm-Message-State: APuU4Z/sdYPsrJjtv+r4sVmfCbim4QTksPTSjdUhlZ4IUD04M6XIqQhu
	5lZ2IKl2BAqPvT1dbZJdiS5fPTN1AuGwvPEhpszQGl/4E9ktnS6GgDPg58FLWA==
X-Gm-Gg: AZFdTZd86gUVXGG/mQnzXTxWZI+SqnT19jL2m2CqLl3lfDJ7pVrzUXgIeMoICq/DW/a
	OxIX9SiXzYQqzN8akbeil56Zk3J7Dt7TV/cnhs+nlZJIqpqDDrInMSZaTV+/SECz5uFXvI+ZKht
	iJJz5tspsfy3hnC09ZWv8qZcB97AY3bGsZqziA9WJA1H3MWTUSetQAm5IZMIMs/LJE4aLkNye9H
	g1NmsZ2gvIw1ui+vxi35QmYokOZE5BxbgM/FZSTr9ghz2QFC6GjOAH518+MBLJ7HxhAKuglituN
	ehpToiIpWfivwS3x9pachf6uZwgrScCjlhQokcjoPeghkSi8wCSgnXB3ynrrbdeAYx/+t2ZMvvp
	FadrS6aUgemP9tiuckl+916V5ZcYDgjwu+F0xVg7c2n6wp/7/5yjqDmeT6lxrBNYbbuXQe5iaoB
	oSnIP8kLuydmeZDi6K6ugi1XLICyh7oKzZp7MSmOAqnkA42NsaNk2v7LLED3ktEUzhUGcl6RxwX
	K8VPzLuC5qRjP8sMPZZcpCTPO1epSN+50oSD5fTNC/1F2uyd6jwUykiOqXdquSEOMr6/wX1JDzT
	fSC7EJBpOpJ+rnIfJdOzzTLDm7m7r3sm0nPrIgxn+FuADKvf0ASROz2hzNqhYd47Gsqy/Yi1c0M
	YWlMv2G2JgVcjZrzjfXuzA1hxNkIB75crf6A7VoiOBAk2
X-Received: by 2002:a05:7300:f68e:b0:369:f291:49da with SMTP id 5a478bee46e88-38571814b1dmr42089265eec.40.1796280020819;
        Wed, 02 Dec 2026 22:40:20 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:96f2:cc7b:ccf:89d0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm154823913eec.10.2026.12.02.22.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:40:20 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 5/5] ip route: reject an rtt or rttvar that overflows when scaled
Date: Wed,  2 Dec 2026 22:40:14 -0800
Message-ID: <20261203064014.2272012-6-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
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

Check that rtt and rttvar still fit in 32 bits after they are scaled by
8 and 4. Today

  # ip route add 198.51.100.0/24 dev lo rtt 1000000s

installs "rtt 463129s".

Fixes: 54e0b2e71d72 ("rto support for ip command")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 ip/iproute.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/ip/iproute.c b/ip/iproute.c
index 067569c2..46571461 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -1332,7 +1332,8 @@ static int iproute_modify(int cmd, unsigned int flags, int argc, char **argv)
 				mxlock |= (1<<RTAX_RTT);
 				NEXT_ARG();
 			}
-			if (get_time_rtt(&rtt, *argv, &raw))
+			if (get_time_rtt(&rtt, *argv, &raw) ||
+			    (!raw && rtt > UINT_MAX / 8))
 				invarg("\"rtt\" value is invalid\n", *argv);
 			rta_addattr32(mxrta, sizeof(mxbuf), RTAX_RTT,
 				(raw) ? rtt : rtt * 8);
@@ -1432,7 +1433,8 @@ static int iproute_modify(int cmd, unsigned int flags, int argc, char **argv)
 				mxlock |= (1<<RTAX_RTTVAR);
 				NEXT_ARG();
 			}
-			if (get_time_rtt(&win, *argv, &raw))
+			if (get_time_rtt(&win, *argv, &raw) ||
+			    (!raw && win > UINT_MAX / 4))
 				invarg("\"rttvar\" value is invalid\n", *argv);
 			rta_addattr32(mxrta, sizeof(mxbuf), RTAX_RTTVAR,
 				(raw) ? win : win * 4);
-- 
2.56.0

