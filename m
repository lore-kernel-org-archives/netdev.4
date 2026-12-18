Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584223;
	b=FFBj4PWZG3fyBsnXUvMTRzsxTYjo/yaykpeo2ucnyeWC6PjIS+VBHMiHBwY7V62VgBYv
	 9Z4a6fWgpDkfXBpNr0C/8LcMX1Edl34yCRZe2F8ssirqbgOGY3PQy2uhN6lOr+CyezeV8
	 P0Z3AQlCZ3uq4cski7XojFPl0+sPNc17cof20wasyCAiuFkCT3yoxTF35qQ56ln03bKHe
	 gvhidkEgi56UJPT4EOvVrBTt1J81v2xshKN7frVjRolcB9SFwY+jTgLEp9ldmFBJ0xEwV
	 0Jrs3zWUCFkjnet9wXIYHY99CP/aurxu9A6/XGdFyMmhgZVHLefHDTEeQA8v4MF88qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
	b=KOHG8G2LXkQEKOV6uqiZjz+fhbjMobo4PqEJMgazSOpkq0YrnZPM2KfjRL3gd1GOmuHB
	 J6iFes0RC4c0JfGHPvAK/66z88c0FsSKE8TyGLPDES//AupDdOnI1XVJaskeMghTnl6Mx
	 eLPBhW0hZdY2dWjugoc2A9oSLsS3JIc7qtaRoTkZv8dpnG7Q6xQoWjAbHMkN2SJc7YU45
	 MXljkUH+gqlTjxbfgotVndfhsrKXgCaZdQRikZ127nh9eoKPSOqERhc2JRehiqgtUaTVv
	 Xch/HVzwxKnkJh5XbciCKel4kLG+pKFAnAAKyRlmIpKSX8kKdo8V/U2vY0VQnoo9apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=4V+aSrqs;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6BC60A260A
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6BC60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=4V+aSrqs
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1548571a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584222; x=1798189022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
        b=4V+aSrqsw5I5eSvZQPxpfbuTno9AMjHVZhephqo44ZV9u9v+e6DBqeuWp+eNCbhdfu
         XfJ6oxF9WTWsXN9RYKkzgIkoMvO5au3xkY629oVxXgsqlMk7UVYWuNpVCqhkbzOJ2orf
         LUNRfVdLdl5P9EsveN7F6UJVHQoqTER8T+Sd/jn4OJFNiIJdISGYxHJdYrx7KtoA/567
         WWInQUtKqeQwLz2UwQqqJL0RP9uU66iGRuKKTrt1a3RLrtA+Rv3nvA2NGGYQh4bunN6v
         Rqf2yGrWM8ovcKLTu5NgKbIUkyA/MExiGtwQMwAEEk8Oz9Xj8hzzu6BuOM3oSohT8yrq
         N2sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584222; x=1798189022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
        b=CT3cYFBtJ1p8iDFuxfypxUT4pZTPXIqEIj4RAEwjwTeHxC3yI9IJtEtj0P4ZUzGbAR
         UVyhmYwa9Fvyd3lTH5JMQUKUHDksqR7f4Vmg4KC0YHnJZynWVn6f5pefVZcyp6F7dlAa
         WpNKPWvhE/W2NsrrCmH6yUqoZ5zLq0jOBqM0epvy1gYLUDAAaHGUQt7xaeGrh3KMLqhc
         eDpDfUV3O8Bs7Og9U90uCFa0Sw8KEsl8k+s5UCPBVWRGy+zHNaf1xp79i+Ub2ZmRPZPc
         fsjyFE3qcCNu+u4E/1QHzKDmlQntertQ1YOzSxIUDgYt/REVOh7+ZgdA0MBPO9DPxcig
         2yjQ==
X-Gm-Message-State: AB4q+uFVBPZpJuNog/LhHk6RTFcR61lMpw/kYlVBTv+ReKhN84xOZ8pZ
	hmSuYIRPW+UX3bHt5qqiMjvkI7XubO1fxS+ZfJxDv2BE49ivPPjGese5stOOXSmoxzQ=
X-Gm-Gg: AZFdTZfCfug/iYFK4sNDBfzdu+5ilWGrElP3Pqobmdz5qoeJDMLOuoQ0QzAUoj6fbMW
	DmSaBYkLG8ujiEntk0jDDi3cHOhwDWI5lpQxrrhzYRVW58HcDVfg75fV3Aln9t6GW6WX8GCCRl5
	YP95uo4nZoguxTHqDLqd33jFnJcW12P8rEax2RXR2fMUVEdUtTh3orY50f6xktmCXBYvKe8nvFV
	gmlZ8WfQQNtGNESsWDDKzrVFKG/n1HMZ7fR0SEwWpFq/eTEpx1s92O/1Ki0aWjtchPXDmNpxgHs
	sO6DWNO5QM0oohd6Kli5HF/Axzubqx0AO8LlQG81WsHOLfVcwgCZuUniy38mydATHgz0DW2usx0
	Dt/o/q9eMVclDzPAgN5T+J8IpRJsmcxMXiRZ7l/Qtduh7JAVQmXHzDQW41GgPT2A3MRom+K3Zdp
	J8WJQVOgVDa3ysS0z4FF6GFf3jXpoJTEkJvQ95CWYHTUxG/m4ZiKINIRlQVmU+TOkLOENvrSsX/
	brNlZIGzEblFw0ihAgkK97soqCpBhclQI3qcs1NwI7Ks9HZgkzRKGvxKtwE3DycOXSRScFWctez
	PevJBG+9faWVZ+9IGUgArFNeWIxkJaL4hiPWgX7PSgYrvA/lJEEyQ7c5jj29uzvKIjJmBwiOsPa
	uTFzCHdsGB95Lh0ttE7pRGxoILg2zrGHA3Gg=
X-Received: by 2002:a05:6a20:10e2:b0:423:693e:eeae with SMTP id adf61e73a8af0-42b459dd14amr1651434637.40.1797584222234;
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 06/13] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Fri, 18 Dec 2026 08:56:49 +0000
Message-ID: <20261218085656.3904602-7-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

