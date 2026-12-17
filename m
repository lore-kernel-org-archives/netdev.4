Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483764;
	b=rdPBpB8PMkIK9CEvI5/SAigaUW807k9wOk7ZqkU5O0PUUfk7Gnra1vBSg/7/uqlr3YaL
	 of3TCsdX3d9qqPVA/yXeA3bk7UgiUD+GW23/wROqarVA1BA9d3ZCDiOWhD0quqj6ak7XY
	 T5dk7GeISIGW+SKMaGB9G9iFz4CXwgmH3cD5oOeXDooaOgD5ejJj7MDQvJY0Jr3oMtEuO
	 zqEjDOrV7ZRNKwrflqOy/E3rtcb9hGQXIwfnGqZroopbt7vo3GshghMa4q1nw2g0AFZiB
	 3aITTmZwgMHl70hyMCcy4atSwmWsw2qgojzRXKDMFTT+rXouptqP4CyGcWVgjjqeSgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
	b=jBB64c7YYeRF6zT7ikzMMg4TOrJDvD1Uckmt3oNflAZEw717Sv7DeN5GMfo6Gpuid72J
	 du1Ejpg4vFQdnRFUzJNJ+ocx30ylh/TRK1oX1+fFvKblTbpGwcR2H4Y6DM/OqTc9QIvnw
	 t1Nn6TOVUzHaAAim6P+GlNltmOKZsL04X0Ec0tl1di6VPmO1zYgympi+FkzXi/D6SQHWn
	 w8bSEUGxu7lojoGZ8uB6wnyVffM7oiJGwzo9tqnyIYLkqzaa49Op16P5Ez6Sc4x7udaHY
	 Xu3/oC/r4Gd33CXFXlG1E2SqqEqj9VdyaF1rxXSKXsLAiOm23uTDkDpmpPpmPvIFjJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gek2hNM8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41776606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41776606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gek2hNM8
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so395655c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:02:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483763; cv=none;
        d=google.com; s=arc-20260327;
        b=OQw3fSLjKJluvVqXoyFT3TCS6weDM2R1VxcTc/eylC4wxHhu8reOslpYrtgNGhYzBu
         UT9mL5+QfVZUVyqbRI+BYkKzjwm0uzKo9Bt94d9AU3fiuFuOcaoZNv4UcwANX3rb+QH4
         qOjCZBR/ipjJ6IumJSL0x5xTFkJSfYIQ+f8hCtIAz1No2+zliQ1b1YoNbI5rSf3LO0jj
         qE4OOexn0rt/rgk9D5gvibH0b8I6QSZmaXFK8fLlQ87SXxjc2hG5gzHwFrUHKkEibmxT
         LWAyxghRfuOoOXlmfyye0GWU8e0W4i6JV3pDMKo8BwfWEp6ltIXaEBHCQZo/qupJiAh8
         gYXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        fh=SG3rzaV2uBA0YhZnmxpnb9l6pqjhjsT43QL806qQOQ0=;
        b=fAiIV/O6HILXnN+GuX7YUjLWzXHdOc5vPixEt66r1cnDv211vKGVXhlJdHfSzVsQEa
         fVEPjdB5IiTy1yRVYpRyCcVp9Q/CUxrfbZSrx4MGj9CIcHBRKqccnIWin0kaOcXxFWgn
         JNPlXn3CYgRW2pqKMHogTf2mVWoEFQsfirFNZPqBY36UWR3qHMRXqIOzOfqNjtDMuZtp
         2O7HMiDDqPyWzLHeXFFGnb2VSIUMJSSWjxhLriPgo2ZKeLBGdYY9WLGnL2uhnLx31NM5
         GSYQk7Fq1VmDNke9bICF1Iod9l4nIEMfSbPsGDncOQF2afHr9VMrppWSLOmHSojQg+EI
         OqMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483763; x=1798088563; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        b=Gek2hNM86peBhisK5yU4Gj4obbk6r4Ld1sFoioXrXV5LDoya0+Jn3JoL5m/yH9O5KH
         tzvD5grQDJxp2pMJ8ZvSxktZf4561p+0tGtbOK/6ZNGbox4OoQWH9+uvXloR1m3yrEfe
         R1dfsOlP566KC0UhIm+et30JSCbkLsjI7Q7v1PBZ7/E4YpmRf1jm3j0/NvdIeLP97hVR
         icv4RqHg/gMgKYEZ8n87xm2BOrmOHXn686ep/CrVZgpgu8eeL4tpkmazM9mtjQblUgyW
         x4ygGsmmVpfCgi6bAxvg3m9lZzNyCvkvLZ6PfRbWLqdo6VQptlf6o7Kl2yBJvgYpTd3B
         xBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483763; x=1798088563;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        b=MNpe9E5WE/jX6TNgHvSbi2Il5GwOElNY6wb0UlxJB7yK+ZRLFLuqQ5l7uLQIF7vNvF
         BazS6giLPZCowmhN3qzI5G3BuaCc+OV/kx0Wm+yPm7rVwrBSqS0uq3RPPrgSuJ4pgICN
         EsRKg7/DhlxkQGrrM2CCZAqoECd9JkUShlROqtPRg1xGmUhrAK4RvZrUSSa4Lcgu7GZF
         0TJ0VRvULiCxBOKVtg6anwBxTI75H3pfV/3bkrVp5XIR5uH9IZf682G0XgpnUfhuqOhu
         CrbOR14Wio7tro95aIvbhNXhXAB2HZLYVgXmdWT3oVt3yz1TOCJOt1K/PHpY+dFE1JDd
         xy3g==
X-Gm-Message-State: AB4q+uFrelrHvRJv7uDGZBIIW9IaGJkY9lq79kZE/w+hmnhmi+pdMMVI
	hfhJB7atGsxLesfR4MOJhUaBN6/B3YL1KR1EluoGL14aDjGBiaLCPmXUWt5bSFOmdvbw8DUpkNY
	33bMhc07KSuA6sM0sMGcLnmBKqcWc5CIj5aRo3bw=
X-Gm-Gg: AZFdTZfemzaKCnFOAkHOqoQ8sfCCCT23oBqv+bGFAcbEumXg7WmuDKBiRtm7Cwzwn/f
	VEGGa8HX+CmSczK4D5gVAPX9LbMJ2gR0S48tSHch1louD3ByhhO/tvV7pS6ubgailatfpTf7tJX
	UWPmpKvzIz+s5K3ZKgFDI/9+2J7/1mcKS8Z4SpXB9cFrYHEz4OLuIQEhlgvamJ4Goz4c/Tx45Er
	piXS5hqPc5t1pdMH/LWfyWoKXIRmn+sfmAdZ1Qz2zXYR5HSivQPqOJlJ9aqN+HEUgBJDJZl0no7
	dBPkqjdKlPipc75Rxb0vd9vSOdX329VHT82GalBQX3iI1fnzFq6gxsx79AhoCw/Y3/hDLmakurg
	9G6qbhE7rOJ4HIGKE5Kb1fGXyNFI7J55V8PEBhD6rSW+S241fDVcREJ6Jr4BznWX/yy+O8NbKuY
	0I3LjK
X-Received: by 2002:a05:701a:6949:20b0:1b6:deb3:1646 with SMTP id
 a92af1059eb24-1bc038ed3ddmr582776c88.2.1797483763257; Wed, 16 Dec 2026
 21:02:43 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 23:02:42 -0600
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 23:02:42 -0600
X-Gm-Features: Aa3M54qm9fR5oDY_2PQZHSLb_Q4McWZeBJlJbpwRZ5bvNKEugmBtqHkw1dOYygg
Message-ID: <CA+TLk-5Oe6+M85qo+eQB1hV66tqQ0UosSujeA+xhoM8XbEBC8g@mail.gmail.com>
Subject: [PATCH net v2] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the old loop ignored the
error while the index kept incrementing.  The command is available to
unprivileged users, so this is a local denial of service on cxgb4
ports.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT), propagate any other error, and return -EMSGSIZE when the
caller's buffer is too small so a truncated list is not reported as
complete.  Do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

v1 compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree
and applied cleanly to net 3caa9b7e43fc and net-next a53bed0517b2 as of
2026-12-14.  v2 changes only the loop body; it was checked with
patch --dry-run against the same file.  No cxgb4 hardware is available
here, so the hang is verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,29 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		if (adap->ethtool_filters->port[pi->port_id].in_use >
+		    info->rule_cnt)
+			return -EMSGSIZE;
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
+			else if (ret != -ENOENT)
+				return ret;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
