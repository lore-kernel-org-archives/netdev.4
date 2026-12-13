Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155117;
	b=vXzLNzkjbdzQ2OUf3ocvPTe+LgKWlT9UD4uqqBTPJiOnMAcqDeSaiLI65vC9I36cm8Mk
	 eHHSChA6usarH0njCu60HUSCaUrDCDc2+t17/3vrKiVMsq8cmGPYbt+sIwEV0BljW17sj
	 m1n60HD4d6O+9vH3sUPuD0rOpJmgIV1xK4eplha7rjsyPmXSq+Ims4jyCDdOsgk/fmBAx
	 5SFFvYR845dX5g+c3FLNxNpdYGYCEE2NdylC+JLCroRddEHka9Ui1sURWO4bMNOIdd06V
	 lz9oatNwQSPLewP5ukyT+wjhAK6XFiAtW3L+dJy5XdGMzJ8q3lYmm3lVEy7UKzS/PSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hwQ+mFb3iFkew8gDDEoWYleNPQ0T0GLo2UvE5en3uk=;
	b=EPWQWYmZMeS8N/14L842JiQ6NtODPqepOWNw9aWMdDzECa4aFdhHWpcqs+hK3tH64sYp
	 926/cY8G+krPXIoPQ/ixtGyyAvJAhDZwxngZ8wM11N9UcI7u9GM50Ty9krq8HqyXGiXxO
	 tvb32C282ReVrskVsK73vpmh0vc8lDAMI3YoiiRl42qp3ZvIi0+NgzOHCt0GJyZte/erc
	 XdXfItvc8wIKhzCnE4yWvGZsJ+z09pTGikq4R9q8ajfxIzfZgLfaFCmAuWxUPXDG/AjRC
	 qUGJNi1MFbXljvN0cONHlu8x/hUVbNlzUmSBxyKEDcA505OZdEdmM647Z8kyMND/0FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRRCycQ7;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811C2606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRRCycQ7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0918f9e6cso10846535ad.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155117; x=1797759917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hwQ+mFb3iFkew8gDDEoWYleNPQ0T0GLo2UvE5en3uk=;
        b=PRRCycQ7drzPyxhix0cqrG+rBxY4UQcpen6VZw42+U7ZMkTD1wAqw5qFPx8fZllUfW
         IScZIVBa9Oy6b3KdzWiUmFdw4XOfRGFOUAZ7nujRALWP/ehQ2KfL+KAQB0ECVJHd84LZ
         uwn8N0sZ8+01SgmZSzjui5iAZmAtUsZOlyFgo0rPSeM0iVQXVcTgRXFxnA/7+Zzh0Z2M
         wK6yUQiLLkGvPliU1Xg0tJYrKxgn40w1/aetG14E48VoHIS3Y8/0fG1VeIrR2diEHRMW
         F6Ofkftz2oP5RjUrq8NuYYnAsoTmeHjpYTwuvEqcZSphYN3giII0oRKOhd3Yo/ZbfOy8
         owUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155117; x=1797759917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hwQ+mFb3iFkew8gDDEoWYleNPQ0T0GLo2UvE5en3uk=;
        b=Gpr4E5XAsbE3D0iUZBuHYepx/Skrd7PgnKc6HRTg6kDPVl3wOfYm48MSVYdKNAluTt
         9HDL2pYdJ7LElOyKI1XIydHugAXqnH1YyooKhBymzHJgxjuv0hqF/v2WBDkkDUuIwOaH
         MV31y3cEK5KMJ6DdgIY8GgjweVDADsBRSo7fdlJcSBBF0iLVE0k4DlV8NXFLRWw1swDw
         9CvLHSKjR8Vdwr89drKZTvghqq8sZ0M0w1WfRPYtwJl0wMWVP2+CI+Hox5JvbhldBIvs
         EdXD6wj1rlTZcgc1NNVvZyh1VjWx0gV7x790MKq9EqvJN1R6VMNQdanLstjMwoZgqOL5
         xv0Q==
X-Gm-Message-State: AB4q+uEVm55pSLff6Bz7b08pHDw42pl7V02MOGcHdj4N5sVoFfqnCTuD
	KBYpBfrq91+spDw6k6JrrmWQeJ2BAs+Q6z/bJAv3wAlRcGF/ny2jqS2TV09GDQ==
X-Gm-Gg: AZFdTZeQIep+ablboA9q3Y6hkezqRtgCs5nJku0Utyu3kB8Y7xw/qR7tU5XsLePBOvz
	sRags3L3+RrnS9J4f/qNZIM/BeV463sx9pCZPPEPODfQWbA0SfPTStDsvQkWQJcEREcsB93eoVa
	4p2tU0oGdtpxuqrxKb2q/Jvy1E9VdhlgRvD2Ua5L6p4uPTTIEn1Wau4YC38XJGGlqVxE0SxhOOh
	Jc0TX64FyQIpSf9qzkIG0bIe8h3z8CubRBzp8CDBxvbhj50HayqvJawEhkPl3ouuoC76JaFyJH5
	yxUSez25whG8HIyLVaM8amVCQAiE0A4g4nDh+5cMI8zZKQc8sF9bl9hsCTjKp2qxanfxx6+Ag7O
	3ImeJ4q6Q4/IRIKG7YE7Cl7a20xD68rgTft58aR8uyCVJ4nsU8JlyjBKYa9nA500Wyr0nPba98j
	ZLBMl+Vz/L1rO+VZrXsI0a+W7S3FncwiN1Os2Hg66PXhJdVS0NJSmga/lW4WW1vM1sQ+424JLhX
	XztzMllFTTRbnVsj87FP0kM8O3W1l3tVq6W5zdeEWMSYj9emxGvr2oDsds+GYQCRWyCVNuKIkoK
	8+UnCBI8JSslynFsIFxfkB4i5FlqLzTW6x59HIdW5gyaocftS/Yu+2Y2
X-Received: by 2002:a17:90a:e7c1:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b8e0713e53mr2559174a91.50.1797155116754;
        Sun, 13 Dec 2026 01:45:16 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:16 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 2/6] net: dsa: motorcomm: Treat the whole LAG as a hairpin unit
Date: Sun, 13 Dec 2026 17:44:35 +0800
Message-ID: <20261213094446.1963274-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213094446.1963274-1-mmyangfl@gmail.com>
References: <20261213094446.1963274-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index c96512faeca2..544464a89fc4 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1319,12 +1319,27 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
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
+	struct dsa_port *dp;
 	u32 isolated_mask;
 	u32 ctrl;
 	int port;
@@ -1338,20 +1353,23 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 			isolated_mask |= BIT(port);
 	}
 
+	dp = dsa_to_port(ds, port);
+
 	/* Block from non-cpu bridge ports ... */
 	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
 		struct yt921x_port *pp = &priv->ports[port];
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

