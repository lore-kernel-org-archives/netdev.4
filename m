Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530976;
	b=lZog3ZROjHkauCD81+tss2UcczCYn9IIpdKHTyCsOzM3brfXiTxKnFp3G9HIiYq0wlIZ
	 qPbPGrwGLUZPEsfCsDdBu8mxxEaCjeSCeKuxpNuXF0dvPQvbVG9mvUQkEcHfYNjg3rXoV
	 r2a3izsF0KszoKwpbM2IhRMh9RwZMuD1uC1h14GBhqmibwsl4t2i8Cf8gGgVCHcqqavWl
	 IDGEjTmuSsOWsYFRsfr7RLjkSHVKzNKfP72hM1Ffg5nXsbI2MQwXgskmI99nF35t4yU86
	 STd1djqhAhDOYVm2tTJVCX7mWNZEZV6idFQABx9vvKfwTBFYtc2N3oxG88Y6q2hxhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D2wZI+KflMY5U8WSvw086/mi9dZhDall3jr59lQAnns=;
	b=rZMAHf2s0JGM7+aSneXde/J0/e0kNS4LxmzWOr5vk+JnD4PejFyJiBqToPG6JZJYWcZp
	 QHsgXzzxzqAV8BlWxg//PAZ/yA2yhuIaoZsrQ+8hZ+1CKc+gdowEvVC9noExN4BFYsa++
	 Hv5CcESl5BdjE9SoqBOS8DIXwGqb7Rrh3VHYJsAb7wcIScoqC+NyIZxWbOU9+U5oK7ZFo
	 ojOb09T1Y30WUle1/YI6pjv6mjy7SlsxQUMRIncxRSKoEdEiLIvlfQPsArZQrBboVHN3c
	 RkcnqRYJH7JQ64ZL5t/fAxYmG7dj/piUn85D56sbuK2kd48dj78+KTtjnxTRX4ZyOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vz9n/Ouo";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83621606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83621606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz9n/Ouo
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1032220a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530976; x=1798135776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2wZI+KflMY5U8WSvw086/mi9dZhDall3jr59lQAnns=;
        b=Vz9n/OuoZlF+ZDA3H8BSbDlKVLT03wkW3gv+BEJfNRi1mSXhsiLCr04gZVNk9U+wnm
         gBBRJSi+zWMGRext1euHxcFSaN/0E+R1WbBsQYUHyRcymfqPk4EvmhvUIKRq4TKJPJUm
         2DmAfr2Xz0lSQ9dRDXp/g5z2ddJe+XivX7Njg+WA2w+1opHfDEOdsgQtk9oGRu8KM6f4
         iy5WJ+k6x9/KnyYHbx7wmZ5aAghJg86ovsfszzbfsGMzjJe+bxCVCNIcmja0qy0UEKV4
         yGCt8UzmjpvtPohqg4HH5KcKx7AJIw/KDXG6R6xe5dc3nJLriXmOkrYIpMWbjpROsmL7
         dK4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530976; x=1798135776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2wZI+KflMY5U8WSvw086/mi9dZhDall3jr59lQAnns=;
        b=Z6Mw9e+mwI2zfoeyxPRGKsFdGbIdlDkNzEWGDoyLEpPBIKuLg2khmPZBosgkDNZakV
         TX6eTzAet0mXuad8Nl6MhxJJPpbezn6GSS62eOE1b8UFN2vwAkgUfpffMQ1DAVyQ+vrz
         ICaEQhrSoS8wVN4dO3NAElwBB8FMc6+JBMetPC8Q5AsF5QNlm+utOosuNfUHDkuGPUnA
         61PT4/SEiRa0dvfG5ZXTtvb8h1hOaRk2t+yeEDafaDkk9EjQJkYCeS9crQNRxRCWcort
         aAg8I9xeN60RG5DNxiap1fpWBA1u1SnGQbGjbTA4XegW5Lz0Od1+UVuo+mogyy7HsT6a
         BzMQ==
X-Gm-Message-State: AB4q+uEfWBPlpn6Zbg+DMy0dwoq9jaWh5okh1t3Ee0rpc18uDyhHJpkG
	HWTVGJKNszst8Tps/hmd8l8tJms/4XydEV4qdt4S9iJmOFY7FwGvXD7SH4zKEQ==
X-Gm-Gg: AZFdTZeuuAxHG80d2b0QP+ZJBimeINR82Uh5utTJMAxkY0t5TQJsNofgKZH49xrAONy
	XAC5FclQTts3cYyrg+AmigXhuyMrkd5PLjelmzK5tYUqoKE3C1FdSqA/MQE+NcSgqnKRoobnsWV
	5oqsmWchG/E6QF8jjzmHRTblV8rw7exTATZ2qHD4qhOlHoLURL/Nz06a9XXYEeJyBYINqiN9V/N
	ZHJSxZ9+2e2yc/CECAN2Q+e/V0bE+WI1ySyCGbAIFKqI1gw18sZQ+xfv19LtvDKRCdGyBOmSD/j
	pohgGk5W1Mn5OejphnCw6hxFayb1TFC7l37dQ3UwIxUZfdwuQ5aDs1r3MLU9LkGtYxEpKCRyutK
	lM7qGSq51TPsZ7Nc8LMlIHjtTvq59d8U5cAdQGaPLn/dbIvSmLC6IbxB20y2QgVbBgMLYQABbe/
	eBg4rfMFOAc998dgeS2MJLbjss/VhwqLOGrMIR7dB3OkTqsaDpFoyQ5rRzsqpDUMdvhZ1qqoBbP
	Lo44f7+ZnaVeMew7ISaaDL+7NCcRL1Dls+FFnJEx3H+TklSn7cEsuhvnlYFYWzfMgt6ieXMUkbD
	aKsIbXrsyOEn0NsYEYR7FEbYbm1vxgdLVhqQ+aQt8W68DSeY2+9EJPYSPkG4EnZGcfDqz7Olj1A
	ogQ==
X-Received: by 2002:a17:90b:3b4e:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b96fe3a395mr1929166a91.15.1797530975645;
        Thu, 17 Dec 2026 10:09:35 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:35 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 2/6] net: dsa: motorcomm: Treat the whole LAG as a hairpin unit
Date: Fri, 18 Dec 2026 02:09:09 +0800
Message-ID: <20261217180916.3472398-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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

The bridge port of a LAG member is the whole LAG, so with hairpin off a
frame must not loop back through any member of the group.

Fixes: 0b42aeb46873 ("net: dsa: yt921x: Add LAG offloading support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index c96512faeca2..409ff5305a93 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1319,12 +1319,26 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
 	return 0;
 }
 
+static u32
+dsa_lag_ports(struct dsa_switch *ds, const struct dsa_lag *lag)
+{
+	struct dsa_port *dp;
+	u32 mask = 0;
+
+	dsa_lag_foreach_port(dp, ds->dst, lag)
+		if (dp->ds == ds)
+			mask |= BIT(dp->index);
+
+	return mask;
+}
+
 /* Make sure to include the CPU port in ports_mask, or your bridge will
  * not have it.
  */
 static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 {
 	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
+	struct dsa_switch *ds = &priv->ds;
 	u32 isolated_mask;
 	u32 ctrl;
 	int port;
@@ -1341,17 +1355,19 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 	/* Block from non-cpu bridge ports ... */
 	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
 		struct yt921x_port *pp = &priv->ports[port];
+		struct dsa_port *dp = dsa_to_port(ds, port);
+		u32 lag_mask;
+
+		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
 
 		/* to non-bridge ports */
 		ctrl = ~ports_mask;
 		/* to isolated ports when isolated */
 		if (pp->isolated)
 			ctrl |= isolated_mask;
-		/* to itself when non-hairpin */
+		/* to itself (or LAG members) when non-hairpin */
 		if (!pp->hairpin)
-			ctrl |= BIT(port);
-		else
-			ctrl &= ~BIT(port);
+			ctrl |= lag_mask;
 
 		res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
 				       ctrl);
-- 
2.53.0

