Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625189;
	b=Y86OVQ3iot1VfvMB/5rQtoo1ma2oHB1OC6Nzl1Ixz1CRyU6q6wcda+QV2M95M7S9vmOn
	 NyrfLZtKZiLbT0PnjOU27Ui9LwVeFdaatbsO0rheVLsL/by7Lqx4leEe3ggZAWVQBhgVl
	 Srdt1r9IsO8SXovfa4rynG/l/QqerhHriCGFYFH61VuoshEYebGgurJJstzopnVrjw2QK
	 OTlhcaZA+uP3rc4heoFhRH4BwixzBpMloGrlzEa59lRm7YL61t2mrKi5UCpehMZjhDP6G
	 NzzE590hpli9gr82gZGwrd2S2WqOgCTNp5TLkKvNV06yH3H3h4sPqu8PdhiBHtuudog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
	b=OWXUD4wlAakSzIzmrlho+4fLkQXmFChsKj4sko4k8K63e1W8VFDSZRJzLRioR96pu3de
	 NJle+9E5ixuBRI0dd7IKF+HUN+TYPXZLYhbIUfzo/HuEhD1kqht5KkSHePWa2Q1ob+/2g
	 E/oXQUxJRsb9z+q1Q2UZHH1GLb8NBgr/+d869KELDRpJWkH00ACQDrbW6MJMW31PFUfS0
	 LDpUbKe//18cHpIdREw0G15kpNEf6iVh9eXqVsAMh57hriNwWEHqeH7eWKf4nGCimdVTQ
	 l6HRZ5pCw0s3Ap6P5DJEnNh9ZVuZWY0xLfZkCpYC6mOBLNo/7Ad/Xl2bMKDJKbblD+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrBOIP2y;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66BE606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66BE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrBOIP2y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so17973335e9.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625187; x=1798229987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=YrBOIP2y5pxZ4Ag56N+Db3WP82wL4Vc1p0yh1UBPqRRsMTDyJO2v96tiudJ+jzIpEU
         el2IRpvtzeWM+zSp2kCcsG/WRYxqE8DWBmN8VuK8j5K3gdtYaPinqqxyDIaf0mjDtbOd
         lA524/Ev3aZ/U61qiNprpRv3fNjrTcUQGwUUoBsgF+L0J8drv2Sdk3xz2GFhsP+kO1Un
         P3wgDpvlbn8sZ+Sn4cVnLYFAbrKGZEntGplKnoijdPHxKnQK+/sQXirqKtS4no0lkVjm
         PctBg7ZdpQhfd/CzY6uof7Tokhfv6OPbORKkSjJ5FjSSSGe0ecbnolPrzVniCL+7ysHQ
         qbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625187; x=1798229987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=lsWI+MLRgn5mibR6jU3t9/1VYtKRcApzD6V8Qnn8VNBVjbxIN9pGqJ4ZIQ0BdbziAR
         cgEij2czdZGvNR1+L6YIi3EKg8L1LLVhN6QitPrUvl0S1TLfRucd6q3BiJggWcGllYAl
         NoZ/gANx4EmhjhcXzBNhxKNqdHeghkBWih+PLRbpjhGZ5B759a7IiGLiRxkhH5eYApUw
         DxtRibFAFQ8SpHAHl0SvTiagiuzlzdgymxFrEtsoPumNTJjxlOfsdjp7crIUBhN3IAIR
         QC15tj/gmvqJVgE6a94X05q3n/6erqJXAK5IfF8wDYWgWmwGdrADfvkkBHpdYWJyPxRe
         Sekg==
X-Gm-Message-State: AB4q+uFgWQxsHOZGlKsaBNMC0avt69NOKHX5t/7q6VcZEXSIlS43NhGv
	Sw8ODe6Vr/k6Y/a/iQggvOoh2k8ZWlSYWylgXtPxJqQHIkLnKHX7NkZ4oL8+O/MU
X-Gm-Gg: AZFdTZdS5ShrB/a99kYjAXk9vq6Sv+pBDdoGnFva10vR9BvNig1bYHwEDzVrwPqbNHV
	bntReI0jt+bnH0fH1WL2OlorwgzcwnC9GGWCZGaWbTigVJE379QivBdQrVKEL6Ni1gkSf2UQ+sn
	b5QdKAlg92mGszvR2vSOHx3GB2Xo3sYHO3/Z7bI/pAcU//8MWiD8AysdGpDnO07b4dvelkkEZMK
	lK8DYItQARpYL/EfbvLC11G1BVnm35v9hxjKNdQCknQAAvjQTjrzjtg4wRm0vOYW6rDqnrK4clI
	gbS3vdomRkqWDlcXNkby2mARsAiNI7ZnsinSOaBhl1WB+sv7cwzya4ns03COpe0W9LrmmuFy2q4
	TPBm6Vcru2PNkhkFmA3VoHskhJQXZP+G4BSsv2jqVZXzp39WjUL6mwX4kmRZCxfiLN2PHXPlusU
	/m89iVoOXHxpoBHwznrxk7T4mvJzvtBjsnL7DLWmgewkhBFkhwXFpHmF7pHeY9MMn6rGb6I5PA8
	Q+1Rq8GKfwiCCrk5FZjl8M8/nHtyUGvjbo/M37Tep2ZCSei6wItKCi4uaKLgkECeQZcGKPf5j3H
	0CPbI8I27sXGg15h091qPGpUBaSM77wxZqlfyTFHo7zbnESursSjPINMQz8l5LNQeAUjBNa4LPs
	Jh6jI3DUJCQ0SGoSfJwNr+w6IAE95YR/GAppuBQ==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr122518595e9.26.1797625186625;
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 1/5] net: skbuff: Check the linear length in skb_pull_data()
Date: Fri, 18 Dec 2026 20:19:23 +0000
Message-ID: <20261218201927.1956829-2-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

skb_pull_data() returns a pointer to the bytes it removes. The check
against skb->len counts bytes in fragments, but skb_pull() can only
advance the data pointer within the linear head.

Check skb_headlen() before pulling so a request that spans fragments
returns NULL and leaves the skb intact. With that check in place,
use __skb_pull() directly. The linear length is bounded by skb->len,
so there is no need to test the total length again.

This gives the typed pull in the next patch the same linear bound as
the typed peek. No failure in an existing driver has been observed.

OpenAI Codex drafted the length check, kernel-doc and changelog while
working on typed skb access for KSPP #140.

Fixes: 13244cccc2b6 ("skbuff: introduce skb_pull_data")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/skbuff.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 074058636..2a7576b05 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2790,19 +2790,19 @@ EXPORT_SYMBOL(skb_pull);
  *	@skb: buffer to use
  *	@len: amount of data to remove
  *
- *	This function removes data from the start of a buffer, returning
- *	the memory to the headroom. A pointer to the original data in the buffer
- *	is returned after checking if there is enough data to pull. Once the
- *	data has been pulled future pushes will overwrite the old data.
+ *	Return a pointer to the original data and move @len bytes into the
+ *	headroom. A subsequent push may overwrite the returned data.
+ *	If @len exceeds the linear data length, return %NULL without
+ *	modifying @skb.
  */
 void *skb_pull_data(struct sk_buff *skb, size_t len)
 {
 	void *data = skb->data;
 
-	if (skb->len < len)
+	if (skb_headlen(skb) < len)
 		return NULL;
 
-	skb_pull(skb, len);
+	__skb_pull(skb, len);
 
 	return data;
 }
-- 
2.53.0

