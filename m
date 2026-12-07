Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613466;
	b=lhTDi3mv5Jgyu132QHZUfm5hbqutzN/HUtmSL1+/VAYT/yfNuZ/XuFw5nwlZg8Mpn20S
	 Ja6Z8eBY72WvwunbxcmZU51W4EYwwawmPQmdqnzcFlzNx/wJBGl16oYYqic4AY05N++Ja
	 kvfo2Sz+7GO6vX5O7G8oh2xZ1IfIhzxmEVpiZNl/BHs9S8SDWggJyUBovwS3NTqbeAlWl
	 fT+Ie/jT8hOVLGe7Z60MTfQusZVfmQgcXNcD6UgxppieK0+lAKRFfTOLfgf66WrWG5O8M
	 UsUMQZlXyvHXML6/EgcNRyYd9x7NeC7YgQbUDvENeneiJ6aNI9jUwdzBJgARSi6P1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=r5k4CGNzWhFarQNwNJg3CK8Z/fFeeH2cPQY58DdsvR4=;
	b=jcVCeSX/VuT1k6xSgqJmcoGY/a8LAoV7d898uTxxbQ0hfh0XDJzveizDV+voEj7hV33o
	 La5FFfGRotaTxYorn70zxWE2w+xuqzt8fv85Gg24t5UNdbFKRkdj2z+d1Nr7vlw9Gqor0
	 BVJAHlF27x34CxjgEhra//sqM3eVYsMpqNgdPkVffyeLtxs4m/bq/neKV315swMW018eJ
	 uN2EFLBBzWOswZMi519Z/bRJW3wGc4XwHadvZlYylhmEkrtqvExu/e8YlzBCpnznEzjbD
	 kti8nfJ3RCPqCVIxo+f9L/GjK4YCIn1cfF5ml1EK5sNtoe6kG84+VMNUT3heJu4rtjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl9UnfdC;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA64606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl9UnfdC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so4654279eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613465; x=1797218265; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r5k4CGNzWhFarQNwNJg3CK8Z/fFeeH2cPQY58DdsvR4=;
        b=Xl9UnfdCnm9JsA1Z9Y0bys41VrUQliSaZ8KcjWSYp3Tby3NIxopp69ztg4ipAKL2El
         fVflA1+gvJH8eK9LApNUDNDN8jdpuOMT5U5MDSKTrXhEzg7zehSCWlZr5+pG9Gf/qthU
         v5s1MsuFJuPc9ovcZNXH+t1OYZulqxSGIR++OFFGO+beZ5K7d7rFtyV4aANl+5mjnnIJ
         3nVfww45v2b5nYWbT6oz6QFYoqlB0DUaCJpxCfDQepM4B35tCu//eLRJ8f7YcfB3z3Ak
         BCjNYFhoiyf8zlFqfh4ZNijCucj3LJFBg7CJYrC2nftIBaDSw1O7Nrfeabq9/Z/OqRDY
         /lKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613465; x=1797218265;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5k4CGNzWhFarQNwNJg3CK8Z/fFeeH2cPQY58DdsvR4=;
        b=ltO096n32kc2YE8btrNA8qQdo+VT06+jat2tVRZ9gYKvUjuVb00Tcv3WW3a0o/PaL8
         cVlHbFotccI/SzWjzXzi/Fh3O+FY7pI0l7eo5RSxWIzsS5JV8JANEnip0xSpQjATnDsA
         rW8rXx5tWd2D2Mj+h6mBaVAVaD07pSS84mgmos9qRSpyU+vBE5vDyD18ZYfUsqcdQ8hF
         1y9Ssu9DbeETpkFO/8S/FhyyO8z8DMjz1xug97GEx6L4+006uVoHFgp7lAB02wBSZnwF
         Y8RD46SuxdwWRQZhOS1swwPxUWMiRl2e2genz+heQEYoUxVq6I9sQmT9j2v5HWW3mh++
         WoXA==
X-Gm-Message-State: AB4q+uHXhmWbdoNAxSQUlPdOG6TLro1tvZ287UkCWSm+lEOTRHvefZe1
	ESvu/iu1nMgWhW+6gdNs66dDmquwC7AHcXRZE2arpa+bwbJG5zRhNy7s
X-Gm-Gg: AZFdTZdp0Mpw5vXDW+XZmub43cbpJUAATRth6VNoKQawSJJWejhXQMco3qWbH0ORGQt
	XQSNKsyYuwDK5Ucs95A+qvor3oPcSAqLpESCvI3P/il6qjPwZ71BmCDT8onoKCH9bmArG2wb+v9
	6q2XdHBXbP0Xhsvtbp7GDQwWSSRF2OvQ/VGjMgZjTItPrdL3gQjc6O0olFvmoMpK99Z2YESfMhz
	E/TgA9CMqevqdh2hMP9h+QBWErUzh9j85iML2/HQWwQsHmD0mTijy+HtQHbBqrxJ9LjZkwPrC0Q
	QXAD0dgFkf7a40vZzWyrs4Wa7zzQOoaLMsM0jLPYHa9R40ptDU0RFqI+RYdjCKcopbVwK3kV3hH
	jNxafknM7SOYi6O2mGeZ+CgkOjGkzbB8tO27cM8Wtx/muH7ueuf2HyPmuTUB4YHwZB4B6U3LH8D
	irbTkJdVWPOBKA4WKxodX8w+6VmuALwP2KxT7cI92axrQgiuCiz5RBfO3Pcj1OFrv3/T003Xb6z
	iCHbEAkPNMKnP3A0jTQMP7Lgg9/J/j9sT3xAnL1PNMDLDyqSxWwr6+qH0xh7sw9Q7ClYpA9LxqK
	ClkqwgLHZ5PbEDd5+u4A/nH3GnP1
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr12302726eec.13.1796613464634;
        Sun, 06 Dec 2026 19:17:44 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:40::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm37295586eec.26.2026.12.06.19.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:17:44 -0800 (PST)
Date: Sun, 6 Dec 2026 19:17:42 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, Narcisa Vasile <narcisav.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v3] eth: bnxt: split TX buffers that don't fit in a
 single BD
Message-ID: <axYlVqTNkjNybVau@gmail.com>
References: <20261204060015.15576-1-narcisav.kernel@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204060015.15576-1-narcisav.kernel@gmail.com>

On Thu, Dec 03, 2026 at 10:00:15PM -0800, Narcisa Vasile wrote:
[...]
> v2: https://lore.kernel.org/netdev/20261201030158.28732-1-narcisav.kernel@gmail.com/
> - Remove the check in bnxt_start_xmit() for skbs needing more
>   than TX_MAX_FRAGS data BDs, as it can't trigger (Michael)

Hi Michael, Sashiko found a path that causes this check to trigger:
a VLAN tag pushed into the head after bnxt_features_check() has
counted the BDs, which I reproduced, so I was wrong to say it's
only defensive.

The conditions to hit it are unlikely, but the fact that the skb size
can still change after bnxt_features_check() is reason enough to keep
the check in bnxt_start_xmit() too, since that is where the final skb
is seen.

I dropped your (Michael, Joe) Reviewed-by tags since I re-added
the bnxt_start_xmit() check. Otherwise the code is the same as
the v2 you reviewed.

Let me know if it still looks good to you.

